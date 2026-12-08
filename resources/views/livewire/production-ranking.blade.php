<div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8 space-y-6">
    {{-- Cabeçalho --}}
    <div class="flex flex-col md:flex-row md:items-center md:justify-between gap-4">
        <div>
            <h1 class="text-2xl font-bold text-slate-900">
                Ranking de Produção Científica, Eventos e Projectos
            </h1>
            <p class="text-sm text-slate-600 mt-1">
                Pontuação ponderada: <span class="font-medium text-slate-800">Projecto (5 pts)</span> ·
                <span class="font-medium text-slate-800">Publicação (3 pts)</span> ·
                <span class="font-medium text-slate-800">Evento (2 pts)</span>
            </p>
        </div>

        {{-- Seletor de Abas --}}
        <div class="inline-flex rounded-xl bg-slate-100 p-1 border border-slate-200">
            <button type="button" wire:click="setTab('units')"
                class="px-4 py-2 text-sm font-semibold rounded-lg transition {{ $tab === 'units' ? 'bg-white text-indigo-700 shadow-sm' : 'text-slate-600 hover:text-slate-900' }}">
                Por Unidade Orgânica
            </button>
            <button type="button" wire:click="setTab('researchers')"
                class="px-4 py-2 text-sm font-semibold rounded-lg transition {{ $tab === 'researchers' ? 'bg-white text-indigo-700 shadow-sm' : 'text-slate-600 hover:text-slate-900' }}">
                Por Investigador / Docente
            </button>
        </div>
    </div>

    {{-- Filtros --}}
    <div class="bg-white rounded-2xl border border-slate-200 p-4 shadow-sm">
        <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-5 gap-3">
            {{-- Pesquisa --}}
            <div class="lg:col-span-2">
                <label class="block text-xs font-medium text-slate-500 mb-1">Pesquisar</label>
                <input type="text" wire:model.live.debounce.300ms="search"
                    placeholder="{{ $tab === 'units' ? 'Nome, sigla ou cidade da unidade...' : 'Nome do investigador, docente ou unidade...' }}"
                    class="w-full rounded-lg border-slate-300 text-sm focus:border-indigo-500 focus:ring-indigo-500">
            </div>

            {{-- Ano --}}
            <div>
                <label class="block text-xs font-medium text-slate-500 mb-1">Ano</label>
                <select wire:model.live="year"
                    class="w-full rounded-lg border-slate-300 text-sm focus:border-indigo-500 focus:ring-indigo-500">
                    <option value="">Todos os anos</option>
                    @foreach ($years as $y)
                        <option value="{{ $y }}">{{ $y }}</option>
                    @endforeach
                </select>
            </div>

            {{-- Tipo de Unidade --}}
            <div>
                <label class="block text-xs font-medium text-slate-500 mb-1">Tipo de Unidade</label>
                <select wire:model.live="unitType"
                    class="w-full rounded-lg border-slate-300 text-sm focus:border-indigo-500 focus:ring-indigo-500">
                    <option value="">Todas</option>
                    <option value="faculdade">Faculdades</option>
                    <option value="extensao">Institutos / Extensões</option>
                    <option value="reitoria">Centros / Reitoria</option>
                </select>
            </div>

            {{-- Estado dos Registos --}}
            <div>
                <label class="block text-xs font-medium text-slate-500 mb-1">Critério de Estado</label>
                <select wire:model.live="statusMode"
                    class="w-full rounded-lg border-slate-300 text-sm focus:border-indigo-500 focus:ring-indigo-500">
                    <option value="realized_and_active">Aprovados / Publicados / Em Curso</option>
                    <option value="realized_only">Apenas Concluídos / Realizados</option>
                    <option value="all">Todos os Registos</option>
                </select>
            </div>
        </div>

        <div class="mt-3 flex flex-wrap items-center justify-between gap-2 pt-3 border-t border-slate-100">
            <div>
                @if ($tab === 'researchers')
                    <label class="inline-flex items-center gap-2 text-xs text-slate-600 cursor-pointer">
                        <input type="checkbox" wire:model.live="onlyRegisteredResearchers"
                            class="rounded border-slate-300 text-indigo-600 focus:ring-indigo-500">
                        Mostrar apenas investigadores/docentes registados no portal
                    </label>
                @endif
            </div>
            <button type="button" wire:click="resetFilters"
                class="text-xs font-medium text-slate-500 hover:text-indigo-600 transition">
                Limpar filtros
            </button>
        </div>
    </div>

    {{-- Pódio Top 3 --}}
    @if ($topThree->isNotEmpty() && $topThree->sum('total') > 0)
        <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
            @foreach ($topThree as $index => $top)
                @php
                    $medals = [
                        0 => [
                            'badge' => '1.º Lugar',
                            'ring' => 'border-amber-300 bg-amber-50/40',
                            'pill' => 'bg-amber-100 text-amber-800',
                        ],
                        1 => [
                            'badge' => '2.º Lugar',
                            'ring' => 'border-slate-300 bg-slate-50/60',
                            'pill' => 'bg-slate-200 text-slate-800',
                        ],
                        2 => [
                            'badge' => '3.º Lugar',
                            'ring' => 'border-orange-200 bg-orange-50/40',
                            'pill' => 'bg-orange-100 text-orange-800',
                        ],
                    ];
                    $style = $medals[$index];
                @endphp
                <div class="rounded-2xl border {{ $style['ring'] }} p-5 shadow-sm flex flex-col justify-between">
                    <div>
                        <div class="flex items-center justify-between gap-2">
                            <span class="px-2.5 py-1 text-xs font-bold rounded-full {{ $style['pill'] }}">
                                {{ $style['badge'] }}
                            </span>
                            <span class="text-sm font-bold text-indigo-700">{{ $top['score'] }} pts</span>
                        </div>
                        <h3 class="mt-3 text-base font-bold text-slate-900 line-clamp-2">
                            {{ $top['name'] }}
                        </h3>
                        <p class="text-xs text-slate-500 mt-0.5">
                            @if ($tab === 'units')
                                {{ $top['sigla'] }} · {{ $top['location'] }}
                            @else
                                {{ $top['title'] }} · {{ $top['unit_sigla'] }}
                            @endif
                        </p>
                    </div>

                    <div class="mt-4 pt-3 border-t border-slate-200/70 grid grid-cols-3 text-center text-xs">
                        <div>
                            <div class="font-bold text-slate-800 text-sm">{{ $top['publications'] }}</div>
                            <div class="text-slate-500">Publicações</div>
                        </div>
                        <div>
                            <div class="font-bold text-slate-800 text-sm">{{ $top['events'] }}</div>
                            <div class="text-slate-500">Eventos</div>
                        </div>
                        <div>
                            <div class="font-bold text-slate-800 text-sm">{{ $top['projects'] }}</div>
                            <div class="text-slate-500">Projectos</div>
                        </div>
                    </div>
                </div>
            @endforeach
        </div>
    @endif

    {{-- Tabela Completa --}}
    <div class="bg-white rounded-2xl border border-slate-200 shadow-sm overflow-hidden">
        <div wire:loading.class="opacity-50" class="overflow-x-auto transition-opacity">
            <table class="min-w-full divide-y divide-slate-200 text-sm">
                <thead class="bg-slate-50 text-xs uppercase tracking-wider text-slate-500">
                    <tr>
                        <th class="px-4 py-3 text-left w-14">#</th>
                        <th class="px-4 py-3 text-left">
                            {{ $tab === 'units' ? 'Unidade Orgânica' : 'Investigador / Docente' }}
                        </th>
                        <th class="px-4 py-3 text-center cursor-pointer hover:text-indigo-700"
                            wire:click="sort('publications')">
                            Publicações {!! $sortBy === 'publications' ? ($sortDirection === 'desc' ? '↓' : '↑') : '' !!}
                        </th>
                        <th class="px-4 py-3 text-center cursor-pointer hover:text-indigo-700"
                            wire:click="sort('events')">
                            Eventos {!! $sortBy === 'events' ? ($sortDirection === 'desc' ? '↓' : '↑') : '' !!}
                        </th>
                        <th class="px-4 py-3 text-center cursor-pointer hover:text-indigo-700"
                            wire:click="sort('projects')">
                            Projectos {!! $sortBy === 'projects' ? ($sortDirection === 'desc' ? '↓' : '↑') : '' !!}
                        </th>
                        @if ($tab === 'units')
                            <th class="px-4 py-3 text-center hidden lg:table-cell">Detalhe Projectos (Inv/Ext/Inov/Coop)
                            </th>
                        @endif
                        <th class="px-4 py-3 text-center cursor-pointer hover:text-indigo-700"
                            wire:click="sort('total')">
                            Total {!! $sortBy === 'total' ? ($sortDirection === 'desc' ? '↓' : '↑') : '' !!}
                        </th>
                        <th class="px-4 py-3 text-right cursor-pointer hover:text-indigo-700"
                            wire:click="sort('score')">
                            Pontuação {!! $sortBy === 'score' ? ($sortDirection === 'desc' ? '↓' : '↑') : '' !!}
                        </th>
                    </tr>
                </thead>
                <tbody class="divide-y divide-slate-100">
                    @forelse($rows as $i => $row)
                        <tr class="hover:bg-slate-50/80 transition">
                            <td class="px-4 py-3 font-bold text-slate-500">
                                {{ $i + 1 }}º
                            </td>

                            <td class="px-4 py-3">
                                @if ($tab === 'units')
                                    <div class="font-semibold text-slate-900">{{ $row['name'] }}</div>
                                    <div class="text-xs text-slate-500">
                                        <span class="font-medium text-indigo-600">{{ $row['sigla'] }}</span> ·
                                        {{ ucfirst($row['type']) }} · {{ $row['location'] }}
                                        @if ($row['views_downloads'] > 0)
                                            · {{ $row['views_downloads'] }} acessos no repositório
                                        @endif
                                    </div>
                                @else
                                    <div class="flex items-center gap-3">
                                        @if ($row['photo'])
                                            <img src="{{ asset('storage/' . $row['photo']) }}"
                                                alt="{{ $row['name'] }}"
                                                class="h-9 w-9 rounded-full object-cover border border-slate-200">
                                        @else
                                            <div
                                                class="h-9 w-9 rounded-full bg-indigo-50 text-indigo-700 flex items-center justify-center font-bold text-xs border border-indigo-100">
                                                {{ mb_strtoupper(mb_substr($row['name'], 0, 2, 'UTF-8'), 'UTF-8') }}
                                            </div>
                                        @endif
                                        <div>
                                            <div class="font-semibold text-slate-900">{{ $row['name'] }}</div>
                                            <div class="text-xs text-slate-500">
                                                {{ $row['title'] }} · <span
                                                    class="font-medium text-slate-700">{{ $row['unit_sigla'] }}</span>
                                            </div>
                                        </div>
                                    </div>
                                @endif
                            </td>

                            <td class="px-4 py-3 text-center">
                                <span
                                    class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-semibold {{ $row['publications'] > 0 ? 'bg-blue-50 text-blue-700' : 'bg-slate-100 text-slate-400' }}">
                                    {{ $row['publications'] }}
                                </span>
                            </td>

                            <td class="px-4 py-3 text-center">
                                <span
                                    class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-semibold {{ $row['events'] > 0 ? 'bg-emerald-50 text-emerald-700' : 'bg-slate-100 text-slate-400' }}">
                                    {{ $row['events'] }}
                                </span>
                            </td>

                            <td class="px-4 py-3 text-center">
                                <span
                                    class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-semibold {{ $row['projects'] > 0 ? 'bg-purple-50 text-purple-700' : 'bg-slate-100 text-slate-400' }}">
                                    {{ $row['projects'] }}
                                </span>
                            </td>

                            @if ($tab === 'units')
                                <td class="px-4 py-3 text-center text-xs text-slate-500 hidden lg:table-cell">
                                    {{ $row['research_projects'] }} /
                                    {{ $row['extension_projects'] }} /
                                    {{ $row['innovation_projects'] }} /
                                    {{ $row['cooperation_projects'] }}
                                </td>
                            @endif

                            <td class="px-4 py-3 text-center font-semibold text-slate-800">
                                {{ $row['total'] }}
                            </td>

                            <td class="px-4 py-3 text-right font-bold text-indigo-700">
                                {{ $row['score'] }} pts
                            </td>
                        </tr>
                    @empty
                        <tr>
                            <td colspan="{{ $tab === 'units' ? 8 : 7 }}"
                                class="px-4 py-10 text-center text-slate-500">
                                Nenhum registo encontrado com os filtros seleccionados.
                            </td>
                        </tr>
                    @endforelse
                </tbody>
            </table>
        </div>
    </div>
</div>
