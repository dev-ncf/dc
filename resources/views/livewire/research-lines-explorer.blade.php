<div>
    <div class="max-w-7xl mx-auto px-4 py-16">
        {{-- Cabeçalho --}}
        <div class="text-center mb-12">
            <h2 class="text-4xl font-black text-rovumaBlue uppercase tracking-tighter">
                Linhas de Investigação
            </h2>
            <p class="text-rovumaGold font-bold mt-2">
                Explore as áreas de especialização científica da UniRovuma
            </p>
        </div>

        {{-- Menu de Filtro Limpo e Compacto --}}
        <div class="bg-white rounded-2xl shadow-xl shadow-slate-200/60 border border-gray-100 p-4 md:p-5 mb-12">
            <div class="grid grid-cols-1 md:grid-cols-12 gap-4 items-center">
                {{-- Pesquisa --}}
                <div class="md:col-span-5 relative">
                    <span class="absolute inset-y-0 left-0 pl-3.5 flex items-center pointer-events-none text-gray-400">
                        <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"/>
                        </svg>
                    </span>
                    <input
                        type="text"
                        wire:model.live.debounce.300ms="search"
                        placeholder="Pesquisar linha ou tema (ex: Ambiente, Energia...)"
                        class="w-full pl-10 pr-4 py-3 rounded-xl border border-gray-200 bg-gray-50/50 text-sm text-rovumaBlue placeholder-gray-400 focus:bg-white focus:border-rovumaGold focus:ring-2 focus:ring-rovumaGold/20 transition"
                    >
                </div>

                {{-- Select Agrupado por Tipo de Unidade --}}
                <div class="md:col-span-5">
                    @php
                        $groupedUnits = $units->groupBy('type');
                        $typeTitles = [
                            'faculdade' => 'Faculdades',
                            'extensao'  => 'Institutos Superiores',
                            'reitoria'  => 'Centros de Estudos e Unidades Centrais',
                            'centro'    => 'Centros',
                        ];
                    @endphp
                    <select
                        wire:model.live="selectedUnitId"
                        class="w-full px-4 py-3 rounded-xl border border-gray-200 bg-gray-50/50 text-sm font-semibold text-rovumaBlue focus:bg-white focus:border-rovumaGold focus:ring-2 focus:ring-rovumaGold/20 transition"
                    >
                        <option value="">Todas as Unidades Orgânicas</option>

                        @foreach($typeTitles as $typeKey => $typeLabel)
                            @if($groupedUnits->has($typeKey))
                                <optgroup label="{{ $typeLabel }}">
                                    @foreach($groupedUnits->get($typeKey) as $unit)
                                        <option value="{{ $unit->id }}">
                                            {{ $unit->sigla }} — {{ $unit->name }} ({{ $unit->research_lines_count }})
                                        </option>
                                    @endforeach
                                </optgroup>
                            @endif
                        @endforeach
                    </select>
                </div>

                {{-- Contador + Limpar --}}
                <div class="md:col-span-2 flex items-center justify-between md:justify-end gap-3">
                    <span class="text-xs font-bold text-gray-500 whitespace-nowrap">
                        {{ $lines->count() }} {{ $lines->count() === 1 ? 'linha' : 'linhas' }}
                    </span>

                    @if($selectedUnitId || trim($search) !== '')
                        <button
                            type="button"
                            wire:click="clearFilters"
                            class="px-3.5 py-2 rounded-xl bg-rovumaGold/10 text-rovumaGold hover:bg-rovumaGold hover:text-white text-xs font-black uppercase tracking-wider transition cursor-pointer"
                        >
                            Limpar
                        </button>
                    @endif
                </div>
            </div>

            {{-- Atalhos rápidos discretos (aparecem apenas quando há até 8 unidades com linhas) --}}
            @if($units->isNotEmpty() && $units->count() <= 8)
                <div class="flex flex-wrap items-center gap-2 mt-4 pt-4 border-t border-gray-100">
                    <span class="text-[10px] font-black uppercase tracking-widest text-gray-400 mr-1">
                        Unidades:
                    </span>
                    <button
                        type="button"
                        wire:click="$set('selectedUnitId', null)"
                        class="px-3 py-1.5 rounded-lg text-[11px] font-bold transition {{ is_null($selectedUnitId) ? 'bg-rovumaBlue text-white' : 'bg-gray-100 text-gray-600 hover:bg-gray-200' }}"
                    >
                        Todas
                    </button>
                    @foreach($units as $unit)
                        <button
                            type="button"
                            wire:click="$set('selectedUnitId', {{ $unit->id }})"
                            title="{{ $unit->name }}"
                            class="px-3 py-1.5 rounded-lg text-[11px] font-bold transition {{ (int) $selectedUnitId === (int) $unit->id ? 'bg-rovumaGold text-white shadow-sm' : 'bg-gray-100 text-rovumaBlue hover:bg-gray-200' }}"
                        >
                            {{ $unit->sigla }} ({{ $unit->research_lines_count }})
                        </button>
                    @endforeach
                </div>
            @endif
        </div>

        {{-- Grelha de Linhas de Investigação --}}
        <div wire:loading.class="opacity-50" class="grid grid-cols-1 md:grid-cols-2 gap-8 transition-opacity">
            @forelse($lines as $line)
                <div class="bg-white p-8 rounded-[2rem] shadow-sm border border-gray-100 hover:shadow-2xl hover:border-rovumaGold/30 transition-all duration-500 group">
                    <div class="flex justify-between items-start mb-6">
                        <span class="bg-blue-50 text-rovumaBlue text-[10px] font-black px-3 py-1 rounded-lg uppercase">
                            {{ $line->organicUnit?->name ?? 'Unidade Orgânica' }}
                        </span>
                        <svg class="w-6 h-6 text-gray-200 group-hover:text-rovumaGold transition" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19.428 15.428a2 2 0 00-1.022-.547l-2.387-.477a6 6 0 00-3.86.517l-.318.158a6 6 0 01-3.86.517L6.05 15.21a2 2 0 00-1.806.547M8 4h8l-1 1v5.172a2 2 0 00.586 1.414l5 5c1.26 1.26.367 3.414-1.415 3.414H4.828c-1.782 0-2.674-2.154-1.414-3.414l5-5A2 2 0 009 10.172V5L8 4z"></path>
                        </svg>
                    </div>

                    <h3 class="text-2xl font-black text-rovumaBlue leading-tight group-hover:text-rovumaGold transition uppercase tracking-tighter">
                        {{ $line->title }}
                    </h3>

                    <div class="mt-6 text-gray-600 text-sm leading-relaxed line-clamp-4 prose prose-sm">
                        {!! $line->description !!}
                    </div>

                    <div class="mt-8 pt-6 border-t border-gray-50">
                        <a href="{{ url('/projectos') }}" class="inline-flex items-center gap-2 text-xs font-black text-rovumaBlue uppercase tracking-widest group-hover:gap-4 transition-all">
                            Ver projetos desta linha <span>&rarr;</span>
                        </a>
                    </div>
                </div>
            @empty
                <div class="col-span-full text-center py-20 bg-gray-50 rounded-[3rem] border-2 border-dashed border-gray-200 text-gray-400 font-bold">
                    Nenhuma linha de pesquisa encontrada para os filtros aplicados.
                </div>
            @endforelse
        </div>
    </div>
</div>