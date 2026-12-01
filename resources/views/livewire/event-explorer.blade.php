<div>
    <div class="max-w-7xl mx-auto px-4 py-12 md:py-16">

        <!-- HEADER DA AGENDA -->
        <div
            class="mb-10 border-b border-gray-100 pb-8 flex flex-col lg:flex-row justify-between items-start lg:items-end gap-6">
            <div>
                <span class="text-xs font-black uppercase tracking-[0.25em] text-rovumaGold">Portal Académico &
                    Investigação</span>
                <h2 class="text-4xl md:text-5xl font-black text-rovumaBlue uppercase tracking-tighter mt-1">Agenda
                    Científica</h2>
                <p class="text-gray-500 font-medium mt-1">Conferências, Palestras, Seminários e Atividades de Extensão
                </p>
            </div>

            <!-- ABAS: AGENDADOS VS REALIZADOS -->
            <div class="flex items-center gap-2 bg-gray-100 p-1.5 rounded-2xl w-full sm:w-auto">
                <button wire:click="$set('statusFilter', 'upcoming')"
                    class="flex-1 sm:flex-initial px-5 py-2.5 rounded-xl text-xs font-black uppercase tracking-wider transition-all {{ $statusFilter === 'upcoming' ? 'bg-rovumaBlue text-white shadow-md' : 'text-gray-600 hover:text-rovumaBlue' }}">
                    Próximos Eventos
                </button>
                <button wire:click="$set('statusFilter', 'completed')"
                    class="flex-1 sm:flex-initial px-5 py-2.5 rounded-xl text-xs font-black uppercase tracking-wider transition-all {{ $statusFilter === 'completed' ? 'bg-rovumaBlue text-white shadow-md' : 'text-gray-600 hover:text-rovumaBlue' }}">
                    Eventos Realizados (Arquivo)
                </button>
            </div>
        </div>

        <!-- FILTROS E AÇÃO -->
        <div class="mb-10 flex flex-col md:flex-row gap-4 items-center justify-between">
            <div class="grid grid-cols-1 sm:grid-cols-2 gap-3 w-full md:w-auto">
                <!-- Filtro por Unidade Orgânica -->
                <select wire:model.live="unitFilter"
                    class="rounded-xl border border-gray-200 bg-white px-4 py-2.5 text-xs font-bold text-rovumaBlue focus:border-rovumaGold focus:ring-0 shadow-sm">
                    <option value="">Todas as Unidades Orgânicas</option>
                    @foreach ($units as $unit)
                        <option value="{{ $unit->id }}">{{ $unit->sigla ?? $unit->name }}</option>
                    @endforeach
                </select>

                <!-- Filtro por Tipo de Evento -->
                <select wire:model.live="typeFilter"
                    class="rounded-xl border border-gray-200 bg-white px-4 py-2.5 text-xs font-bold text-rovumaBlue focus:border-rovumaGold focus:ring-0 shadow-sm">
                    <option value="">Todos os Tipos de Evento</option>
                    <option value="Congresso">Congresso</option>
                    <option value="Conferência">Conferência</option>
                    <option value="Seminário">Seminário</option>
                    <option value="Colóquio">Colóquio</option>
                    <option value="Simpósio">Simpósio</option>
                    <option value="Workshop">Workshop</option>
                    <option value="Palestra">Palestra</option>
                    <option value="Mesa redonda">Mesa redonda</option>
                    <option value="Painel">Painel</option>
                    <option value="Jornada">Jornada</option>
                    <option value="Fórum">Fórum</option>
                    <option value="Olimpíada">Olimpíada</option>
                    <option value="Feira/Exposição">Feira/Exposição</option>
                    <option value="Mini-Curso">Mini-Curso</option>
                    <option value="Lançamento de livro">Lançamento de livro</option>
                    <option value="Capacitação">Capacitação</option>
                    <option value="Aula inaugural">Aula inaugural</option>
                </select>
            </div>


        </div>

        <!-- LISTAGEM EM CARDS MODERNOS -->
        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8">
            @forelse($events as $event)
                <div
                    class="bg-white rounded-[2rem] border border-gray-100 shadow-sm hover:shadow-xl transition-all duration-300 flex flex-col overflow-hidden group">

                    <!-- IMAGEM / BANNER -->
                    <div class="relative h-48 bg-gray-100 overflow-hidden">
                        @if ($event->featured_image)
                            <img src="{{ asset('' . $event->featured_image) }}"
                                class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-500">
                        @else
                            <div
                                class="w-full h-full bg-gradient-to-br from-rovumaBlue to-blue-900 flex items-center justify-center text-white/20">
                                <svg class="w-16 h-16" fill="currentColor" viewBox="0 0 24 24">
                                    <path
                                        d="M19 4h-1V2h-2v2H8V2H6v2H5c-1.11 0-1.99.9-1.99 2L3 20c0 1.1.89 2 2 2h14c1.1 0 2-.9 2-2V6c0-1.1-.9-2-2-2zm0 16H5V10h14v10z">
                                    </path>
                                </svg>
                            </div>
                        @endif

                        <!-- Badge de Estado (Realizado vs Agendado) -->
                        <div class="absolute top-4 left-4 flex flex-wrap gap-2">
                            @if ($event->is_completed)
                                <span
                                    class="bg-emerald-600 text-white text-[10px] font-black uppercase px-3 py-1 rounded-full shadow">Realizado</span>
                            @else
                                <span
                                    class="bg-rovumaBlue text-white text-[10px] font-black uppercase px-3 py-1 rounded-full shadow">Agendado</span>
                            @endif

                            @if ($event->modality)
                                <span
                                    class="bg-white/90 backdrop-blur text-rovumaBlue text-[10px] font-black uppercase px-2.5 py-1 rounded-full shadow">
                                    {{ $event->modality }}
                                </span>
                            @endif
                        </div>

                        <!-- Data Formato Miniatura -->
                        <div
                            class="absolute bottom-4 right-4 bg-white/95 backdrop-blur px-3 py-1.5 rounded-xl text-center shadow-lg">
                            <span
                                class="block text-[10px] font-black uppercase text-rovumaGold leading-none">{{ $event->start_date->translatedFormat('M') }}</span>
                            <span
                                class="block text-xl font-black text-rovumaBlue leading-tight">{{ $event->start_date->format('d') }}</span>
                        </div>
                    </div>

                    <!-- CONTEÚDO DO CARD -->
                    <div class="p-6 flex-grow flex flex-col justify-between">
                        <div>
                            <div class="flex items-center gap-2 text-[10px] font-black uppercase text-gray-400 mb-2">
                                <span class="text-rovumaGold">{{ $event->organicUnit->sigla ?? 'CENTRAL' }}</span>
                                <span>•</span>
                                <span>{{ $event->event_type ?? 'Evento' }}</span>
                                @if ($event->scope)
                                    <span>•</span>
                                    <span>{{ $event->scope }}</span>
                                @endif
                            </div>

                            <h3
                                class="text-xl font-black text-rovumaBlue group-hover:text-rovumaGold transition-colors leading-tight line-clamp-2">
                                <a href="{{ route('event.show', $event->slug) }}">
                                    {{ $event->title }}
                                </a>
                            </h3>

                            <!-- Localização ou Formato Online -->
                            <div class="mt-4 flex items-center gap-2 text-xs font-semibold text-gray-500">
                                @if ($event->modality === 'Online')
                                    <svg class="w-4 h-4 text-emerald-500 shrink-0" fill="none" stroke="currentColor"
                                        viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                            d="M15 10l4.553-2.276A1 1 0 0121 8.618v6.764a1 1 0 01-1.447.894L15 14M5 18h8a2 2 0 002-2V8a2 2 0 00-2-2H5a2 2 0 00-2 2v8a2 2 0 002 2z">
                                        </path>
                                    </svg>
                                    <span class="truncate">Transmissão Virtual / Online</span>
                                @else
                                    <svg class="w-4 h-4 text-rovumaGold shrink-0" fill="none" stroke="currentColor"
                                        viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                            d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z">
                                        </path>
                                    </svg>
                                    <span class="truncate">{{ $event->location ?? 'UniRovuma' }}</span>
                                @endif
                            </div>
                        </div>

                        <!-- INDICADORES NUMÉRICOS DE PARTICIPAÇÃO -->
                        @php
                            $docentesCount = is_array($event->professors) ? count($event->professors) : 0;
                            $estudantesCount = is_array($event->students) ? count($event->students) : 0;
                            $ctaCount = is_array($event->staff_cta) ? count($event->staff_cta) : 0;
                            $totalMembros = $docentesCount + $estudantesCount + $ctaCount;
                        @endphp

                        <div
                            class="mt-6 pt-4 border-t border-gray-100 flex items-center justify-between text-xs font-bold text-gray-400">
                            @if ($totalMembros > 0)
                                <div class="flex items-center gap-3">
                                    @if ($docentesCount > 0)
                                        <span title="{{ $docentesCount }} Docentes">🎓 {{ $docentesCount }}</span>
                                    @endif
                                    @if ($estudantesCount > 0)
                                        <span title="{{ $estudantesCount }} Estudantes">👥
                                            {{ $estudantesCount }}</span>
                                    @endif
                                    @if ($ctaCount > 0)
                                        <span title="{{ $ctaCount }} Membros CTA">💼 {{ $ctaCount }}</span>
                                    @endif
                                </div>
                            @else
                                <span class="text-[11px] text-gray-400 italic">UniRovuma</span>
                            @endif

                            <a href="{{ route('event.show', $event->slug) }}"
                                class="text-rovumaBlue font-black uppercase text-[11px] hover:text-rovumaGold transition">
                                Ver Detalhes &rarr;
                            </a>
                        </div>
                    </div>
                </div>
            @empty
                <div
                    class="col-span-full py-20 text-center bg-gray-50 rounded-3xl border-2 border-dashed border-gray-200">
                    <p class="text-gray-400 font-bold uppercase tracking-wider text-sm">Nenhum evento encontrado para os
                        critérios selecionados.</p>
                </div>
            @endforelse
        </div>

        <div class="mt-12">
            {{ $events->links() }}
        </div>
    </div>
</div>
