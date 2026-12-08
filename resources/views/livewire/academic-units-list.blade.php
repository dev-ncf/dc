<div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8 space-y-6">
    {{-- Cabeçalho --}}
    <div class="flex flex-col md:flex-row md:items-end md:justify-between gap-4">
        <div>
            <h1 class="text-2xl font-bold text-slate-900">
                Unidades Orgânicas Académicas
            </h1>
            <p class="text-sm text-slate-600 mt-1">
                Faculdades e Institutos Superiores da Universidade Rovuma
            </p>
        </div>

        <div class="flex items-center gap-2 text-xs font-semibold">
            <span class="px-3 py-1.5 rounded-full bg-indigo-50 text-indigo-700 border border-indigo-100">
                {{ $faculdadesCount }} Faculdades
            </span>
            <span class="px-3 py-1.5 rounded-full bg-emerald-50 text-emerald-700 border border-emerald-100">
                {{ $institutosCount }} Institutos Superiores
            </span>
        </div>
    </div>

    {{-- Filtros --}}
    <div class="bg-white rounded-2xl border border-slate-200 p-4 shadow-sm">
        <div class="grid grid-cols-1 md:grid-cols-4 gap-3">
            <div class="md:col-span-2">
                <label class="block text-xs font-medium text-slate-500 mb-1">Pesquisar unidade</label>
                <input
                    type="text"
                    wire:model.live.debounce.300ms="search"
                    placeholder="Nome, sigla (ex: FaE, ISDRB) ou cidade..."
                    class="w-full rounded-lg border-slate-300 text-sm focus:border-indigo-500 focus:ring-indigo-500"
                >
            </div>

            <div>
                <label class="block text-xs font-medium text-slate-500 mb-1">Categoria</label>
                <select wire:model.live="type" class="w-full rounded-lg border-slate-300 text-sm focus:border-indigo-500 focus:ring-indigo-500">
                    <option value="">Faculdades e Institutos</option>
                    <option value="faculdade">Apenas Faculdades</option>
                    <option value="extensao">Apenas Institutos Superiores</option>
                </select>
            </div>

            <div>
                <label class="block text-xs font-medium text-slate-500 mb-1">Localização / Campus</label>
                <select wire:model.live="location" class="w-full rounded-lg border-slate-300 text-sm focus:border-indigo-500 focus:ring-indigo-500">
                    <option value="">Todas as cidades</option>
                    @foreach($locations as $loc)
                        <option value="{{ $loc }}">{{ $loc }}</option>
                    @endforeach
                </select>
            </div>
        </div>

        @if($search !== '' || $type !== '' || $location !== '')
            <div class="mt-3 pt-3 border-t border-slate-100 flex justify-end">
                <button
                    type="button"
                    wire:click="resetFilters"
                    class="text-xs font-medium text-slate-500 hover:text-indigo-600 transition"
                >
                    Limpar filtros
                </button>
            </div>
        @endif
    </div>

    {{-- Grelha de Unidades Académicas --}}
    <div wire:loading.class="opacity-50" class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-5 transition-opacity">
        @forelse($units as $unit)
            <div class="bg-white rounded-2xl border border-slate-200 p-5 shadow-sm hover:shadow-md hover:border-indigo-200 transition flex flex-col justify-between">
                <div>
                    <div class="flex items-start justify-between gap-2">
                        <span class="inline-flex items-center px-2.5 py-1 rounded-full text-xs font-semibold {{ $unit['type'] === 'faculdade' ? 'bg-indigo-50 text-indigo-700' : 'bg-emerald-50 text-emerald-700' }}">
                            {{ $unit['type_label'] }}
                        </span>
                        <span class="text-xs font-bold px-2.5 py-1 rounded-md bg-slate-100 text-slate-700">
                            {{ $unit['sigla'] }}
                        </span>
                    </div>

                    <h2 class="mt-3 text-base font-bold text-slate-900 leading-snug">
                        {{ $unit['name'] }}
                    </h2>

                    <p class="mt-1.5 text-xs text-slate-500 flex items-center gap-1">
                        <span>📍</span> {{ $unit['location'] }}
                    </p>
                </div>

                {{-- Indicadores Rápidos --}}
                <div class="mt-5 pt-4 border-t border-slate-100 space-y-3">
                    <div class="grid grid-cols-3 gap-2 text-center text-xs">
                        <div class="bg-slate-50 rounded-lg py-2 px-1">
                            <div class="font-bold text-slate-800 text-sm">{{ $unit['courses_count'] }}</div>
                            <div class="text-slate-500">Cursos PG</div>
                        </div>
                        <div class="bg-slate-50 rounded-lg py-2 px-1">
                            <div class="font-bold text-slate-800 text-sm">{{ $unit['research_lines_count'] }}</div>
                            <div class="text-slate-500">Linhas Pesq.</div>
                        </div>
                        <div class="bg-slate-50 rounded-lg py-2 px-1">
                            <div class="font-bold text-slate-800 text-sm">{{ $unit['publications_count'] }}</div>
                            <div class="text-slate-500">Publicações</div>
                        </div>
                    </div>

                    <div class="flex items-center justify-between text-xs text-slate-500 px-1">
                        <span>{{ $unit['projects_count'] }} projectos</span>
                        <span>{{ $unit['events_count'] }} eventos</span>
                        <span>{{ $unit['training_count'] }} doc. formação</span>
                    </div>

                    <button
                        type="button"
                        wire:click="selectUnit({{ $unit['id'] }})"
                        class="w-full py-2 px-3 rounded-xl text-xs font-semibold bg-slate-900 text-white hover:bg-indigo-700 transition"
                    >
                        Ver cursos e linhas de pesquisa
                    </button>
                </div>
            </div>
        @empty
            <div class="col-span-full bg-white rounded-2xl border border-slate-200 p-10 text-center text-slate-500 text-sm">
                Nenhuma unidade académica encontrada com os filtros seleccionados.
            </div>
        @endforelse
    </div>

    {{-- Modal de Detalhes (Cursos e Linhas de Pesquisa) --}}
    @if($selectedDetails)
        <div
            class="fixed inset-0 z-50 flex items-center justify-center bg-slate-900/60 backdrop-blur-xs p-4"
            wire:click.self="closeModal"
        >
            <div class="bg-white rounded-2xl max-w-2xl w-full max-h-[85vh] overflow-y-auto shadow-xl border border-slate-200 p-6 space-y-5">
                <div class="flex items-start justify-between gap-4 pb-4 border-b border-slate-100">
                    <div>
                        <span class="text-xs font-semibold text-indigo-600 uppercase tracking-wide">
                            {{ $selectedDetails['type_label'] }} · {{ $selectedDetails['unit']->sigla }}
                        </span>
                        <h3 class="text-xl font-bold text-slate-900 mt-1">
                            {{ $selectedDetails['unit']->name }}
                        </h3>
                        <p class="text-xs text-slate-500 mt-0.5">
                            Campus / Cidade: {{ $selectedDetails['unit']->location }}
                        </p>
                    </div>
                    <button
                        type="button"
                        wire:click="closeModal"
                        class="text-slate-400 hover:text-slate-700 text-lg font-bold px-2"
                    >
                        ✕
                    </button>
                </div>

                {{-- Cursos de Pós-Graduação --}}
                <div>
                    <h4 class="text-sm font-bold text-slate-800 mb-2">
                        Cursos de Pós-Graduação ({{ $selectedDetails['courses']->count() }})
                    </h4>
                    @if($selectedDetails['courses']->isNotEmpty())
                        <ul class="space-y-2">
                            @foreach($selectedDetails['courses'] as $course)
                                <li class="p-3 rounded-xl bg-slate-50 border border-slate-100">
                                    <div class="flex items-center justify-between gap-2">
                                        <span class="font-semibold text-sm text-slate-900">{{ $course->name }}</span>
                                        <span class="text-xs font-medium px-2 py-0.5 rounded-full bg-indigo-100 text-indigo-700">
                                            {{ $course->level }}
                                        </span>
                                    </div>
                                    <div class="text-xs text-slate-500 mt-1">
                                        Regime: {{ $course->regime }} · Duração: {{ $course->duration }}
                                    </div>
                                </li>
                            @endforeach
                        </ul>
                    @else
                        <p class="text-xs text-slate-500 italic">Sem cursos de pós-graduação registados para esta unidade.</p>
                    @endif
                </div>

                {{-- Linhas de Pesquisa --}}
                <div>
                    <h4 class="text-sm font-bold text-slate-800 mb-2">
                        Linhas de Pesquisa Activas ({{ $selectedDetails['research_lines']->count() }})
                    </h4>
                    @if($selectedDetails['research_lines']->isNotEmpty())
                        <ul class="space-y-2">
                            @foreach($selectedDetails['research_lines'] as $line)
                                <li class="p-3 rounded-xl bg-slate-50 border border-slate-100">
                                    <div class="font-semibold text-sm text-slate-900">{{ $line->title }}</div>
                                    <div class="text-xs text-slate-600 mt-1 line-clamp-3">
                                        {!! strip_tags($line->description) !!}
                                    </div>
                                </li>
                            @endforeach
                        </ul>
                    @else
                        <p class="text-xs text-slate-500 italic">Sem linhas de pesquisa registadas para esta unidade.</p>
                    @endif
                </div>
            </div>
        </div>
    @endif
</div>