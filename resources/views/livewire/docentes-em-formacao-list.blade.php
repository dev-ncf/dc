<div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">

    <!-- CABEÇALHO E FILTROS -->
    <div class="mb-8 border-b border-gray-200 pb-6 flex flex-col md:flex-row justify-between items-start md:items-end gap-4">
        <div>
            <span class="text-xs font-black uppercase tracking-widest text-rovumaGold">Plano de Capacitação Institucional</span>
            <h1 class="text-3xl font-black text-rovumaBlue uppercase tracking-tight mt-1">
                Docentes em Formação
            </h1>
            <p class="text-sm text-gray-500 font-medium mt-1">
                Indicadores em tempo real da Direcção Científica — UniRovuma.
            </p>
        </div>

        <!-- FILTROS COM WIRE:MODEL.LIVE -->
        <div class="flex flex-col sm:flex-row gap-3 w-full md:w-auto items-center">
            
            <!-- Loading Indicator -->
            <div wire:loading class="text-xs font-bold text-rovumaGold animate-pulse">
                A atualizar dados...
            </div>

            <!-- Filtro Unidade -->
            <select wire:model.live="selectedUnit"
                class="w-full sm:w-auto rounded-xl border border-gray-200 bg-white px-4 py-2.5 text-xs font-bold text-rovumaBlue focus:border-rovumaGold focus:ring-0 shadow-sm cursor-pointer">
                <option value="">Todas as Unidades Orgânicas</option>
                @foreach ($unidades as $unidade)
                    <option value="{{ $unidade->id }}">{{ $unidade->sigla ?? $unidade->name }}</option>
                @endforeach
            </select>

            <!-- Filtro Ano -->
            <select wire:model.live="selectedYear"
                class="w-full sm:w-auto rounded-xl border border-gray-200 bg-white px-4 py-2.5 text-xs font-bold text-rovumaBlue focus:border-rovumaGold focus:ring-0 shadow-sm cursor-pointer">
                <option value="">Todos os Anos de Início</option>
                @foreach ($anosDisponiveis as $ano)
                    <option value="{{ $ano }}">{{ $ano }}</option>
                @endforeach
            </select>

            @if($selectedUnit || $selectedYear)
                <button wire:click="$set('selectedUnit', ''); $set('selectedYear', '');"
                    class="text-xs font-bold text-red-500 hover:text-red-700 underline px-2 py-1">
                    Limpar
                </button>
            @endif
        </div>
    </div>

    <!-- CARDS DE MÉTRICAS (KPIs) -->
    <div class="grid grid-cols-2 md:grid-cols-4 gap-4 md:gap-6 mb-10">
        <!-- Total -->
        <div class="bg-rovumaBlue text-white p-6 rounded-3xl shadow-lg relative overflow-hidden">
            <span class="text-xs font-bold uppercase tracking-wider text-rovumaGold block">Total Docentes</span>
            <span class="text-4xl md:text-5xl font-black mt-2 block">{{ $totalDocentes }}</span>
            <span class="text-[11px] text-white/70 mt-1 block">Registos encontrados</span>
        </div>

        <!-- Mestrado -->
        <div class="bg-white p-6 rounded-3xl shadow-sm border border-gray-200 flex flex-col justify-between">
            <div>
                <span class="text-xs font-black uppercase tracking-wider text-gray-400 block">Mestrado</span>
                <span class="text-4xl font-black text-rovumaGold mt-2 block">{{ $mestrado }}</span>
            </div>
            <div class="mt-3 text-[11px] font-bold text-gray-500">
                {{ $totalDocentes > 0 ? round(($mestrado / $totalDocentes) * 100, 1) : 0 }}% do total
            </div>
        </div>

        <!-- Doutoramento -->
        <div class="bg-white p-6 rounded-3xl shadow-sm border border-gray-200 flex flex-col justify-between">
            <div>
                <span class="text-xs font-black uppercase tracking-wider text-gray-400 block">Doutoramento</span>
                <span class="text-4xl font-black text-rovumaBlue mt-2 block">{{ $doutoramento }}</span>
            </div>
            <div class="mt-3 text-[11px] font-bold text-gray-500">
                {{ $totalDocentes > 0 ? round(($doutoramento / $totalDocentes) * 100, 1) : 0 }}% do total
            </div>
        </div>

        <!-- Pós-Doutoramento -->
        <div class="bg-white p-6 rounded-3xl shadow-sm border border-gray-200 flex flex-col justify-between">
            <div>
                <span class="text-xs font-black uppercase tracking-wider text-gray-400 block">Pós-Doutoramento</span>
                <span class="text-4xl font-black text-gray-700 mt-2 block">{{ $posDoutorado }}</span>
            </div>
            <div class="mt-3 text-[11px] font-bold text-gray-500">
                {{ $totalDocentes > 0 ? round(($posDoutorado / $totalDocentes) * 100, 1) : 0 }}% do total
            </div>
        </div>
    </div>

    <!-- PAINEL DE GRÁFICOS (com wire:ignore nos containers do canvas) -->
    <div class="grid grid-cols-1 lg:grid-cols-12 gap-8 mb-10">

        <!-- Coluna Esquerda: Nível de Formação (Percentual) e Cronograma (5 Colunas) -->
        <div class="lg:col-span-5 space-y-8">
            
            <div class="bg-white p-6 rounded-3xl shadow-sm border border-gray-200">
                <h3 class="text-sm font-black uppercase tracking-wider text-rovumaBlue mb-4 flex items-center gap-2">
                    <span class="w-2 h-2 rounded-full bg-rovumaGold"></span>
                    Nível de Formação (%)
                </h3>
                
                <!-- wire:ignore para o Livewire não destruir o canvas do Chart.js -->
                <div class="h-64 relative" wire:ignore>
                    <canvas id="chartNivel"></canvas>
                </div>
            </div>

            

        </div>

        <!-- Coluna Direita: Pizza por Género e Destinos (7 Colunas) -->
        <div class="lg:col-span-7 bg-white p-6 rounded-3xl shadow-sm border border-gray-200 flex flex-col justify-between">
            <div>
                <h3 class="text-sm font-black uppercase tracking-wider text-rovumaBlue mb-6 flex items-center gap-2">
                    <span class="w-2 h-2 rounded-full bg-rovumaBlue"></span>
                    Distribuição por Género
                </h3>

                <!-- wire:ignore para o Livewire não destruir o canvas do Chart.js -->
                <div class="h-80 relative" wire:ignore>
                    <canvas id="chartGenero"></canvas>
                </div>
            </div>

            <!-- Destinos: Dentro (Moçambique) vs Fora -->
            <div class="mt-8 pt-6 border-t border-gray-100">
                <span class="text-xs font-black uppercase tracking-wider text-gray-400 block mb-3">Local de Formação</span>

                @php
                    $dentro = 0;
                    $fora = 0;
                    foreach ($porPais as $pais) {
                        $nomePais = mb_strtolower(trim($pais->label ?? ''), 'UTF-8');
                        if ($nomePais === 'moçambique' || $nomePais === 'mocambique') {
                            $dentro += $pais->total;
                        } else {
                            $fora += $pais->total;
                        }
                    }
                @endphp

                @if($porPais->isNotEmpty())
                    <div class="grid grid-cols-2 gap-4">
                        <div class="bg-gray-50 p-4 rounded-2xl border border-gray-100 text-center">
                            <span class="block text-2xl font-black text-rovumaBlue">{{ $dentro }}</span>
                            <span class="block text-xs font-bold text-gray-500 uppercase tracking-wider mt-1">Dentro</span>
                        </div>
                        <div class="bg-gray-50 p-4 rounded-2xl border border-gray-100 text-center">
                            <span class="block text-2xl font-black text-rovumaGold">{{ $fora }}</span>
                            <span class="block text-xs font-bold text-gray-500 uppercase tracking-wider mt-1">Fora</span>
                        </div>
                    </div>
                @else
                    <div class="text-xs text-gray-400 italic">Sem registos de país com os filtros atuais.</div>
                @endif
            </div>
        </div>

    </div>

    <!-- SCRIPT DE INICIALIZAÇÃO E ATUALIZAÇÃO REATIVA DOS GRÁFICOS -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <script>
        let chartNivel = null;
        let chartGenero = null;

        // Plugin simples para desenhar a percentagem dentro das fatias
        const pluginPercentual = {
            id: 'pluginPercentual',
            afterDatasetsDraw(chart) {
                const { ctx } = chart;
                const dataset = chart.data.datasets[0];
                const meta = chart.getDatasetMeta(0);

                ctx.save();
                ctx.font = 'bold 12px sans-serif';
                ctx.fillStyle = '#FFFFFF';
                ctx.textAlign = 'center';
                ctx.textBaseline = 'middle';

                meta.data.forEach((element, index) => {
                    const valor = dataset.data[index];
                    if (valor > 0) {
                        const pos = element.tooltipPosition();
                        ctx.fillText(valor + '%', pos.x, pos.y);
                    }
                });
                ctx.restore();
            }
        };

        function montarGraficos(dadosNivel, labelsGenero, valoresGenero) {
            // 1. Gráfico de Nível de Formação (Percentual)
            const ctxNivel = document.getElementById('chartNivel');
            if (ctxNivel) {
                if (chartNivel) chartNivel.destroy();

                const totalNivel = dadosNivel.reduce((acc, val) => acc + Number(val || 0), 0);
                const percentuaisNivel = dadosNivel.map(val =>
                    totalNivel > 0 ? Number(((val / totalNivel) * 100).toFixed(1)) : 0
                );

                chartNivel = new Chart(ctxNivel, {
                    type: 'doughnut',
                    data: {
                        labels: ['Doutoramento', 'Mestrado', 'Pós-Doutoramento'],
                        datasets: [{
                            data: percentuaisNivel,
                            backgroundColor: ['#002B49', '#D4AF37', '#64748B'],
                            borderWidth: 0
                        }]
                    },
                    options: {
                        responsive: true,
                        maintainAspectRatio: false,
                        plugins: {
                            legend: {
                                position: 'bottom',
                                labels: { font: { size: 11, weight: 'bold' } }
                            },
                            tooltip: {
                                callbacks: {
                                    label: function(context) {
                                        const qtd = dadosNivel[context.dataIndex] ?? 0;
                                        return ` ${context.label}: ${context.raw}% (${qtd} docentes)`;
                                    }
                                }
                            }
                        },
                        cutout: '60%'
                    },
                    plugins: [pluginPercentual]
                });
            }

            // 2. Gráfico por Género (Pizza)
            const ctxGenero = document.getElementById('chartGenero');
            if (ctxGenero) {
                if (chartGenero) chartGenero.destroy();

                chartGenero = new Chart(ctxGenero, {
                    type: 'pie',
                    data: {
                        labels: labelsGenero,
                        datasets: [{
                            label: 'Docentes em Formação',
                            data: valoresGenero,
                            backgroundColor: ['#002B49', '#D4AF37', '#64748B'],
                            borderWidth: 2,
                            borderColor: '#FFFFFF'
                        }]
                    },
                    options: {
                        responsive: true,
                        maintainAspectRatio: false,
                        plugins: {
                            legend: {
                                position: 'bottom',
                                labels: { font: { size: 12, weight: 'bold' } }
                            }
                        }
                    }
                });
            }
        }

        // Montagem inicial quando a página carrega
        document.addEventListener('DOMContentLoaded', () => {
            montarGraficos(
                [{{ $doutoramento }}, {{ $mestrado }}, {{ $posDoutorado }}],
                @json($porGenero->pluck('label')),
                @json($porGenero->pluck('total'))
            );
        });

        // Escuta o evento Livewire disparado quando os filtros mudam
        document.addEventListener('livewire:init', () => {
            Livewire.on('stats-updated', (event) => {
                const dados = Array.isArray(event) ? event[0] : event;
                montarGraficos(dados.niveis, dados.generosLabels, dados.generosValores);
            });
        });
    </script>
</div>