<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Casts\Attribute;

class DocenteEmFormacao extends Model
{
    use HasFactory;

    protected $table = 'docentes_em_formacao';
    protected $guarded = ['id'];
    protected $fillable = [
        'nome_completo',
        'bi_passaporte',
        'data_nascimento',
        'genero',
        'email',
        'telefone',
        'endereco',
        'provincia_estado',
        'pais_origem',
        'nivel_formacao',
        'ano_ingresso',
        'area_actual',
        'area_em_curso',
        'curso',
        'instituicao',
        'pais',
        'cidade',
        'despacho_edital',
        'regime_bolsa',
        'financiador',
        'ano_inicio',
        'ano_previsao_fim',
        'instituicao_origem',
        'curso_formacao',
        'possui_contrato',
        'organic_unit_id',
        'user_id',
        'bi_passaporte',
        'provincia_estado',
        'bolsa_inicio',
        'bolsa_fim',
        'periodicidade_relatorio', // Unidade Orgânica
    ];

    protected $casts = [
        'data_nascimento' => 'date',
        'possui_contrato' => 'boolean',
        'bolsa_inicio' => 'date',
        'bolsa_fim' => 'date',
    ];

    /**
     * Relação com a Unidade Orgânica
     */
    public function organicUnit(): BelongsTo
    {
        return $this->belongsTo(OrganicUnit::class, 'organic_unit_id');
    }

    /**
     * Item 24: Cálculo automático da situação da formação
     */
    protected function situacaoActual(): Attribute
    {
        return Attribute::make(
            get: function () {
                if (!$this->ano_previsao_fim) return 'Sem previsão';

                $anoActual = now()->year;
                $diff = $this->ano_previsao_fim - $anoActual;

                if ($diff > 0) {
                    return "Em curso, {$diff} ano(s) para a conclusão";
                } elseif ($diff === 0) {
                    return "Em curso, conclusão prevista para este ano";
                } else {
                    $atraso = abs($diff);
                    return "Atrasada, {$atraso} ano(s) de atraso";
                }
            }
        );
    }
    public function user(): \Illuminate\Database\Eloquent\Relations\BelongsTo
    {
        return $this->belongsTo(User::class);
    }

    public function relatorios(): \Illuminate\Database\Eloquent\Relations\HasMany
    {
        return $this->hasMany(RelatorioProgresso::class, 'docente_em_formacao_id')
            ->orderByDesc('periodo_fim');
    }

    /**
     * Calcula automaticamente o próximo período sugerido com base na periodicidade
     */
    public function proximoPeriodoSugerido(): array
    {
        $meses = match ($this->periodicidade_relatorio) {
            'trimestral' => 3,
            'anual' => 12,
            default => 6,
        };

        $ultimo = $this->relatorios()->first();

        $inicio = $ultimo?->periodo_fim
            ? $ultimo->periodo_fim->copy()->addDay()
            : ($this->bolsa_inicio?->copy() ?? now()->startOfMonth()->subMonths($meses));

        $fim = $inicio->copy()->addMonths($meses)->subDay();

        return [
            'inicio' => $inicio,
            'fim' => $fim,
            'sequencial' => ($ultimo?->numero_sequencial ?? 0) + 1,
        ];
    }
}
