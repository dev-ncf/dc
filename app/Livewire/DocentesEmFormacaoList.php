<?php

namespace App\Livewire;

use App\Models\DocenteEmFormacao;
use App\Models\OrganicUnit;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use Livewire\Component;

class DocentesEmFormacaoList extends Component
{
    public string $selectedUnit = '';
    public string $selectedYear = '';

    public function updatedSelectedUnit(): void
    {
        // Disparado quando altera a unidade
    }

    public function updatedSelectedYear(): void
    {
        // Disparado quando altera o ano
    }

    public function render()
    {
        // Query base sempre qualificada com a tabela
        $query = DocenteEmFormacao::query()
            ->when(!empty($this->selectedUnit), function ($q) {
                $q->where('docentes_em_formacao.organic_unit_id', $this->selectedUnit);
            })
            ->when(!empty($this->selectedYear), function ($q) {
                $q->where('docentes_em_formacao.ano_inicio', $this->selectedYear);
            });

        $totalDocentes = (clone $query)->count();

        // 1. Níveis
        $doutoramento = (clone $query)->where('nivel_em_curso', 'like', '%Doutor%')->count();
        $mestrado = (clone $query)->where('nivel_em_curso', 'like', '%Mestrado%')->count();
        $posDoutorado = (clone $query)->where('nivel_em_curso', 'like', '%Pós-doutor%')->count();

        // 2. Situação do Cronograma
        $anoAtual = (int) now()->year;
        $colunaFim = Schema::hasColumn('docentes_em_formacao', 'ano_previsao_fim') ? 'ano_previsao_fim' : 'ano_fim';

        if (Schema::hasColumn('docentes_em_formacao', $colunaFim)) {
            $atrasados = (clone $query)
                ->whereNotNull($colunaFim)
                ->where($colunaFim, '<', $anoAtual)
                ->count();

            $concluemEsteAno = (clone $query)
                ->whereNotNull($colunaFim)
                ->where($colunaFim, '=', $anoAtual)
                ->count();

            $noPrazo = (clone $query)
                ->where(function ($q) use ($colunaFim, $anoAtual) {
                    $q->where($colunaFim, '>', $anoAtual)
                      ->orWhereNull($colunaFim);
                })
                ->count();
        } else {
            $atrasados = 0;
            $concluemEsteAno = 0;
            $noPrazo = $totalDocentes;
        }

        // 3. Distribuição por Género
        $colunaGenero = null;
        if (Schema::hasColumn('docentes_em_formacao', 'genero')) {
            $colunaGenero = 'genero';
        } elseif (Schema::hasColumn('docentes_em_formacao', 'sexo')) {
            $colunaGenero = 'sexo';
        } elseif (Schema::hasColumn('docentes_em_formacao', 'gender')) {
            $colunaGenero = 'gender';
        }

        $porGenero = collect();
        if ($colunaGenero) {
            $porGenero = (clone $query)
                ->select($colunaGenero, DB::raw('count(*) as total'))
                ->groupBy($colunaGenero)
                ->get()
                ->groupBy(function ($item) use ($colunaGenero) {
                    $valor = trim((string) ($item->{$colunaGenero} ?? ''));
                    return $valor !== '' ? $valor : 'Não especificado';
                })
                ->map(function ($grupo, $label) {
                    return (object) [
                        'label' => $label,
                        'total' => $grupo->sum('total'),
                    ];
                })
                ->sortByDesc('total')
                ->values();
        }

        // 4. Países (sem take(5) para contar corretamente Dentro vs Fora)
        $porPais = collect();
        if (Schema::hasColumn('docentes_em_formacao', 'pais')) {
            $porPais = (clone $query)
                ->whereNotNull('pais')
                ->where('pais', '!=', '')
                ->select('pais as label', DB::raw('count(*) as total'))
                ->groupBy('pais')
                ->orderByDesc('total')
                ->get();
        }

        // 5. Anos disponíveis
        $anosDisponiveis = collect();
        if (Schema::hasColumn('docentes_em_formacao', 'ano_inicio')) {
            $anosDisponiveis = DocenteEmFormacao::query()
                ->whereNotNull('ano_inicio')
                ->select('ano_inicio')
                ->distinct()
                ->orderByDesc('ano_inicio')
                ->pluck('ano_inicio');
        }

        $unidades = OrganicUnit::orderBy('name')->get();

        // Dispara evento para o JavaScript atualizar os gráficos
        $this->dispatch('stats-updated', [
            'niveis' => [$doutoramento, $mestrado, $posDoutorado],
            'generosLabels' => $porGenero->pluck('label')->toArray(),
            'generosValores' => $porGenero->pluck('total')->toArray(),
        ]);

        return view('livewire.docentes-em-formacao-list', [
            'totalDocentes'   => $totalDocentes,
            'doutoramento'    => $doutoramento,
            'mestrado'        => $mestrado,
            'posDoutorado'    => $posDoutorado,
            'atrasados'       => $atrasados,
            'concluemEsteAno' => $concluemEsteAno,
            'noPrazo'         => $noPrazo,
            'porGenero'       => $porGenero,
            'porPais'         => $porPais,
            'anosDisponiveis' => $anosDisponiveis,
            'unidades'        => $unidades,
        ]);
    }
}