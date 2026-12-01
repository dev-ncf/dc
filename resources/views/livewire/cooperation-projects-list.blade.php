<div>
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-12">

        <!-- CABEÇALHO DA PÁGINA -->
        <div class="text-center max-w-3xl mx-auto mb-12">
            <span
                class="text-xs font-black uppercase tracking-[0.3em] text-rovumaGold bg-amber-50 px-4 py-1.5 rounded-full border border-rovumaGold/20">
                Relações Internacionais e Parcerias
            </span>
            <h1 class="text-3xl sm:text-5xl font-black text-rovumaBlue uppercase tracking-tight mt-3">
                Projetos de Cooperação
            </h1>
            <p class="mt-3 text-sm sm:text-base text-gray-600">
                Iniciativas científicas, redes de mobilidade e parcerias estratégicas da Universidade Rovuma com
                instituições nacionais e internacionais.
            </p>
            <div class="h-1.5 w-20 bg-rovumaGold mx-auto mt-4 rounded-full"></div>
        </div>

        <!-- BARRA DE PESQUISA E FILTROS -->
        <div class="bg-white rounded-3xl shadow-sm border border-gray-200 p-6 mb-10">
            <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4">

                <!-- Pesquisa Textual -->
                <div class="lg:col-span-1">
                    <label class="block text-xs font-bold text-gray-500 uppercase mb-1">Pesquisar</label>
                    <input type="text" wire:model.live.debounce.300ms="search"
                        placeholder="Título, parceiro, país ou financiador..."
                        class="w-full text-sm rounded-xl border-gray-300 focus:border-rovumaBlue focus:ring-rovumaBlue shadow-sm">
                </div>

                <!-- Filtro: Âmbito -->
                <div>
                    <label class="block text-xs font-bold text-gray-500 uppercase mb-1">Âmbito</label>
                    <select wire:model.live="selectedScope"
                        class="w-full text-sm rounded-xl border-gray-300 focus:border-rovumaBlue focus:ring-rovumaBlue shadow-sm">
                        <option value="">Todos os Âmbitos</option>
                        <option value="Nacional">Nacional</option>
                        <option value="Internacional (Bilateral)">Internacional (Bilateral)</option>
                        <option value="Regional (SADC)">Regional (SADC)</option>
                        <option value="Comunidade CPLP">Comunidade CPLP</option>
                        <option value="Multilateral / Consórcio">Multilateral / Consórcio</option>
                    </select>
                </div>

                <!-- Filtro: Modalidade -->
                <div>
                    <label class="block text-xs font-bold text-gray-500 uppercase mb-1">Modalidade</label>
                    <select wire:model.live="selectedModality"
                        class="w-full text-sm rounded-xl border-gray-300 focus:border-rovumaBlue focus:ring-rovumaBlue shadow-sm">
                        <option value="">Todas as Modalidades</option>
                        <option value="Investigação Científica Conjunta">Investigação Conjunta</option>
                        <option value="Mobilidade Académica (Docente/Estudantil)">Mobilidade Académica</option>
                        <option value="Pós-Graduação e Formação Doutoral">Pós-Graduação / Doutoramento</option>
                        <option value="Desenvolvimento Institucional e Infraestrutura">Desenvolvimento Institucional
                        </option>
                    </select>
                </div>

                <!-- Filtro: Faculdade -->
                <div>
                    <label class="block text-xs font-bold text-gray-500 uppercase mb-1">Faculdade / Unidade</label>
                    <select wire:model.live="selectedUnit"
                        class="w-full text-sm rounded-xl border-gray-300 focus:border-rovumaBlue focus:ring-rovumaBlue shadow-sm">
                        <option value="">Todas as Unidades</option>
                        @foreach ($units as $unit)
                            <option value="{{ $unit->id }}">{{ $unit->sigla ?? $unit->name }}</option>
                        @endforeach
                    </select>
                </div>

            </div>
        </div>

        <!-- INDICADOR DE CARREGAMENTO -->
        <div wire:loading class="w-full text-center py-6 text-rovumaBlue font-bold text-sm">
            A carregar projetos de cooperação...
        </div>

        <!-- GRELHA DE CARTÕES (PROJECTS GRID) -->
        <div wire:loading.remove class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8">
            @forelse($projects as $project)
                <div
                    class="bg-white rounded-3xl border border-gray-200/80 shadow-md hover:shadow-xl transition-all duration-300 flex flex-col justify-between overflow-hidden group">

                    <div class="p-6">

                        <!-- TAGS SUPERIORES: ÂMBITO E ESTADO -->
                        <div class="flex items-center justify-between gap-2 mb-4">
                            <span
                                class="text-[10px] font-black uppercase tracking-wider px-2.5 py-1 rounded-full bg-blue-50 text-rovumaBlue border border-blue-200">
                                {{ $project->scope }}
                            </span>

                            @php
                                $statusClasses = match ($project->status) {
                                    'in_progress' => 'bg-green-50 text-green-700 border-green-200',
                                    'completed' => 'bg-gray-100 text-gray-700 border-gray-200',
                                    'approved' => 'bg-amber-50 text-amber-700 border-amber-200',
                                    default => 'bg-gray-50 text-gray-600 border-gray-200',
                                };
                                $statusLabel = match ($project->status) {
                                    'in_progress' => 'Em Execução',
                                    'completed' => 'Concluído',
                                    'approved' => 'Aprovado',
                                    default => 'Em Negociação',
                                };
                            @endphp
                            <span class="text-[10px] font-bold px-2.5 py-1 rounded-full border {{ $statusClasses }}">
                                {{ $statusLabel }}
                            </span>
                        </div>

                        <!-- PARCEIRO EXTERNO E PAÍS -->
                        <div class="flex items-center gap-2 text-xs text-gray-500 font-bold mb-2">
                            <svg class="w-4 h-4 text-rovumaGold shrink-0" fill="none" stroke="currentColor"
                                viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                    d="M3.055 11H5a2 2 0 012 2v1a2 2 0 002 2 2 2 0 012 2v2.945M8 3.935V5.5A2.5 2.5 0 0010.5 8h.5a2 2 0 012 2 2 2 0 104 0 2 2 0 012-2h1.064M15 20.488V18a2 2 0 012-2h3.064M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
                            </svg>
                            <span class="line-clamp-1">{{ $project->partner_institution }}
                                ({{ $project->partner_country }})</span>
                        </div>

                        <!-- TÍTULO DO PROJETO -->
                        <h3
                            class="font-black text-rovumaBlue text-lg leading-snug group-hover:text-rovumaGold transition-colors line-clamp-2 mb-3">
                            {{ $project->title }}
                        </h3>

                        <!-- RESUMO CURTO -->
                        <p class="text-xs text-gray-600 line-clamp-3 mb-6">
                            {{ $project->abstract }}
                        </p>

                        <!-- METADADOS DA UNIROVUMA -->
                        <div class="space-y-2 border-t border-gray-100 pt-4 text-xs">
                            <div class="flex justify-between">
                                <span class="text-gray-400">Modalidade:</span>
                                <span
                                    class="font-bold text-gray-800 line-clamp-1 max-w-[60%] text-right">{{ $project->modality }}</span>
                            </div>
                            <div class="flex justify-between">
                                <span class="text-gray-400">Faculdade:</span>
                                <span
                                    class="font-bold text-gray-800">{{ $project->organicUnit?->sigla ?? 'UniRovuma Geral' }}</span>
                            </div>
                            @if ($project->funding_agency)
                                <div class="flex justify-between">
                                    <span class="text-gray-400">Financiador:</span>
                                    <span class="font-bold text-rovumaGold">{{ $project->funding_agency }}</span>
                                </div>
                            @endif
                        </div>
                    </div>

                    <!-- RODAPÉ DO CARD -->
                    <div class="px-6 py-4 bg-gray-50 border-t border-gray-100 flex items-center justify-between">
                        <span class="text-[11px] text-gray-500 font-medium">
                            {{ $project->start_date ? $project->start_date->format('Y') : '' }}
                            {{ $project->end_date ? '– ' . $project->end_date->format('Y') : '' }}
                        </span>

                        <button wire:click="openProjectModal({{ $project->id }})"
                            class="text-xs font-black uppercase tracking-wider text-rovumaBlue hover:text-rovumaGold transition flex items-center gap-1">
                            Ver Detalhes &rarr;
                        </button>
                    </div>

                </div>
            @empty
                <div
                    class="col-span-full py-16 text-center bg-white rounded-3xl border-2 border-dashed border-gray-200">
                    <svg class="w-12 h-12 mx-auto text-gray-300" fill="none" stroke="currentColor"
                        viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5"
                            d="M19 11H5m14 0a2 2 0 012 2v6a2 2 0 01-2 2H5a2 2 0 01-2-2v-6a2 2 0 012-2m14 0V9a2 2 0 00-2-2M5 11V9a2 2 0 012-2m0 0V5a2 2 0 012-2h6a2 2 0 012 2v2M7 7h10" />
                    </svg>
                    <h3 class="mt-3 text-base font-bold text-gray-800">Nenhum projeto de cooperação encontrado</h3>
                    <p class="text-xs text-gray-500 mt-1">Tente ajustar a pesquisa ou limpar os filtros selecionados.
                    </p>
                </div>
            @endforelse
        </div>

        <!-- PAGINAÇÃO -->
        <div class="mt-12">
            {{ $projects->links() }}
        </div>

        <!-- ============================================== -->
        <!-- MODAL DE DETALHES DO PROJETO                   -->
        <!-- ============================================== -->
        @if ($showModal && $selectedProject)
            <div class="fixed inset-0 z-50 overflow-y-auto" aria-labelledby="modal-title" role="dialog"
                aria-modal="true">
                <!-- Backdrop escuro -->
                <div class="fixed inset-0 bg-gray-900/60 backdrop-blur-sm transition-opacity" wire:click="closeModal">
                </div>

                <div class="flex min-h-full items-center justify-center p-4 text-center sm:p-0">
                    <div
                        class="relative transform overflow-hidden rounded-3xl bg-white text-left shadow-2xl transition-all sm:my-8 sm:w-full sm:max-w-3xl border border-gray-100">

                        <!-- Cabeçalho do Modal -->
                        <div class="bg-gradient-to-r from-rovumaBlue to-blue-900 px-6 py-6 text-white relative">
                            <button wire:click="closeModal"
                                class="absolute top-5 right-5 text-gray-300 hover:text-white transition">
                                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                        d="M6 18L18 6M6 6l12 12" />
                                </svg>
                            </button>
                            <span class="text-xs font-black uppercase tracking-widest text-rovumaGold">
                                {{ $selectedProject->modality }}
                            </span>
                            <h2 class="text-xl sm:text-2xl font-black mt-2 leading-tight">
                                {{ $selectedProject->title }}
                            </h2>
                        </div>

                        <!-- Conteúdo do Modal -->
                        <div class="p-6 sm:p-8 space-y-6 max-h-[70vh] overflow-y-auto">

                            <!-- Bloco da Parceria -->
                            <div
                                class="grid grid-cols-1 sm:grid-cols-2 gap-4 bg-gray-50 p-4 rounded-2xl border border-gray-200">
                                <div>
                                    <span class="text-xs font-bold text-gray-400 uppercase block">Instituição
                                        Parceira</span>
                                    <span
                                        class="font-bold text-gray-900 text-sm">{{ $selectedProject->partner_institution }}</span>
                                    <span class="text-xs text-gray-500 block">{{ $selectedProject->partner_country }}
                                        ({{ $selectedProject->scope }})</span>
                                </div>
                                <div>
                                    <span class="text-xs font-bold text-gray-400 uppercase block">Coordenação
                                        UniRovuma</span>
                                    <span
                                        class="font-bold text-gray-900 text-sm">{{ $selectedProject->coordinator?->name }}</span>
                                    <span
                                        class="text-xs text-gray-500 block">{{ $selectedProject->organicUnit?->name ?? 'Reitoria / Geral' }}</span>
                                </div>
                            </div>

                            <!-- Resumo / Objetivos -->
                            <div>
                                <h4
                                    class="text-xs font-black uppercase tracking-wider text-rovumaBlue border-b pb-1 mb-2">
                                    Objetivos do Projeto
                                </h4>
                                <p class="text-sm text-gray-700 leading-relaxed whitespace-pre-line">
                                    {{ $selectedProject->abstract }}
                                </p>
                            </div>

                            <!-- Resultados Esperados -->
                            @if ($selectedProject->expected_results)
                                <div>
                                    <h4
                                        class="text-xs font-black uppercase tracking-wider text-rovumaBlue border-b pb-1 mb-2">
                                        Resultados e Entregáveis Esperados
                                    </h4>
                                    <p class="text-sm text-gray-700 leading-relaxed whitespace-pre-line">
                                        {{ $selectedProject->expected_results }}
                                    </p>
                                </div>
                            @endif

                            <!-- Financiamento e Cronograma -->
                            <div class="grid grid-cols-1 sm:grid-cols-2 gap-4 border-t border-gray-100 pt-4 text-xs">
                                <div>
                                    <span class="text-gray-400 block font-semibold">Agência de Financiamento:</span>
                                    <span
                                        class="font-bold text-gray-800 text-sm">{{ $selectedProject->funding_agency ?? 'Fundos Próprios / Não especificado' }}</span>
                                </div>
                                <div>
                                    <span class="text-gray-400 block font-semibold">Período de Execução:</span>
                                    <span class="font-bold text-gray-800 text-sm">
                                        {{ $selectedProject->start_date ? $selectedProject->start_date->format('d/m/Y') : 'Início N/D' }}
                                        até
                                        {{ $selectedProject->end_date ? $selectedProject->end_date->format('d/m/Y') : 'Em aberto' }}
                                    </span>
                                </div>
                            </div>

                        </div>

                        <!-- Rodapé do Modal -->
                        <div
                            class="bg-gray-50 px-6 py-4 border-t border-gray-200 flex flex-col sm:flex-row justify-between items-center gap-3">
                            <div>
                                @if ($selectedProject->document_path)
                                    <a href="{{ asset($selectedProject->document_path) }}" target="_blank"
                                        class="text-xs font-bold text-rovumaBlue hover:text-rovumaGold flex items-center gap-1.5 underline">
                                        <svg class="w-4 h-4" fill="none" stroke="currentColor"
                                            viewBox="0 0 24 24">
                                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                                d="M12 10v6m0 0l-3-3m3 3l3-3m2 8H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
                                        </svg>
                                        Baixar Documento da Cooperação (PDF)
                                    </a>
                                @endif
                            </div>

                            <button wire:click="closeModal"
                                class="w-full sm:w-auto px-6 py-2.5 bg-gray-200 hover:bg-gray-300 text-gray-800 rounded-xl font-bold text-xs uppercase tracking-wider transition">
                                Fechar
                            </button>
                        </div>

                    </div>
                </div>
            </div>
        @endif

    </div>
</div>
