<div>
    <div class="max-w-7xl mx-auto px-4 py-16">
        {{-- Cabeçalho --}}
        <div class="text-center mb-12">
            <h2 class="text-4xl font-black text-rovumaBlue uppercase tracking-tighter">
                Documentos Oficiais
            </h2>
            <p class="text-rovumaGold font-bold mt-2">
                Políticas, regulamentos, atas, deliberações e demais instrumentos normativos
            </p>
        </div>

        {{-- Barra de Filtros --}}
        <div class="bg-white rounded-2xl shadow-xl shadow-slate-200/60 border border-gray-100 p-4 md:p-6 mb-10 space-y-4">
            {{-- Pesquisa + Ano + Unidade + Limpar --}}
            <div class="grid grid-cols-1 md:grid-cols-12 gap-4 items-center">
                <div class="md:col-span-5 relative">
                    <span class="absolute inset-y-0 left-0 pl-3.5 flex items-center pointer-events-none text-gray-400">
                        <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"/>
                        </svg>
                    </span>
                    <input
                        type="text"
                        wire:model.live.debounce.300ms="search"
                        placeholder="Pesquisar título, n.º do documento ou assunto..."
                        class="w-full pl-10 pr-4 py-3 rounded-xl border border-gray-200 bg-gray-50/50 text-sm text-rovumaBlue placeholder-gray-400 focus:bg-white focus:border-rovumaGold focus:ring-2 focus:ring-rovumaGold/20 transition"
                    >
                </div>

                <div class="md:col-span-3">
                    <select
                        wire:model.live="year"
                        class="w-full px-4 py-3 rounded-xl border border-gray-200 bg-gray-50/50 text-sm font-semibold text-rovumaBlue focus:bg-white focus:border-rovumaGold focus:ring-2 focus:ring-rovumaGold/20 transition"
                    >
                        <option value="">Todos os Anos</option>
                        @foreach($years as $y)
                            <option value="{{ $y }}">Ano {{ $y }}</option>
                        @endforeach
                    </select>
                </div>

                <div class="md:col-span-3">
                    <select
                        wire:model.live="organicUnitId"
                        class="w-full px-4 py-3 rounded-xl border border-gray-200 bg-gray-50/50 text-sm font-semibold text-rovumaBlue focus:bg-white focus:border-rovumaGold focus:ring-2 focus:ring-rovumaGold/20 transition"
                    >
                        <option value="">Todos os Órgãos / Unidades</option>
                        @foreach($units as $unit)
                            <option value="{{ $unit->id }}">{{ $unit->sigla }} — {{ $unit->name }}</option>
                        @endforeach
                    </select>
                </div>

                <div class="md:col-span-1 flex justify-end">
                    @if($search !== '' || $category !== '' || $year !== '' || $organicUnitId !== '')
                        <button
                            type="button"
                            wire:click="clearFilters"
                            class="w-full md:w-auto px-3.5 py-3 rounded-xl bg-rovumaGold/10 text-rovumaGold hover:bg-rovumaGold hover:text-white text-xs font-black uppercase tracking-wider transition cursor-pointer"
                        >
                            Limpar
                        </button>
                    @endif
                </div>
            </div>

            {{-- Abas por Categoria --}}
            <div class="flex flex-wrap items-center gap-2 pt-3 border-t border-gray-100">
                <button
                    type="button"
                    wire:click="setCategory('')"
                    class="px-3.5 py-2 rounded-xl text-xs font-bold transition cursor-pointer {{ $category === '' ? 'bg-rovumaBlue text-white shadow-sm' : 'bg-gray-100 text-gray-600 hover:bg-gray-200' }}"
                >
                    Todos ({{ $totalActive }})
                </button>

                @foreach($categories as $key => $label)
                    @php $count = $categoryCounts[$key] ?? 0; @endphp
                    @if($count > 0 || $category === $key)
                        <button
                            type="button"
                            wire:click="setCategory('{{ $key }}')"
                            class="px-3.5 py-2 rounded-xl text-xs font-bold transition cursor-pointer {{ $category === $key ? 'bg-rovumaGold text-white shadow-sm' : 'bg-gray-100 text-rovumaBlue hover:bg-gray-200' }}"
                        >
                            {{ $label }} ({{ $count }})
                        </button>
                    @endif
                @endforeach
            </div>
        </div>

        {{-- Grelha de Documentos --}}
        <div wire:loading.class="opacity-50" class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6 transition-opacity">
            @forelse($documents as $doc)
                @php
                    $pdfUrl = $doc->document_file_path ? \Illuminate\Support\Facades\Storage::url($doc->document_file_path) : null;
                @endphp

                <div class="bg-white rounded-3xl border border-gray-100 p-7 shadow-sm hover:shadow-xl hover:border-rovumaGold/40 transition-all duration-300 flex flex-col justify-between group">
                    <div>
                        {{-- Topo do Card: Categoria + Ano --}}
                        <div class="flex items-center justify-between gap-2 mb-4">
                            <span class="bg-blue-50 text-rovumaBlue text-[10px] font-black px-3 py-1 rounded-lg uppercase tracking-wider">
                                {{ $doc->category_label }}
                            </span>
                            <span class="text-xs font-black text-rovumaGold bg-amber-50 px-2.5 py-1 rounded-lg">
                                {{ $doc->version_year }}
                            </span>
                        </div>

                        {{-- Número / Referência --}}
                        @if($doc->document_number)
                            <div class="text-[11px] font-bold text-gray-400 uppercase tracking-wider mb-1">
                                {{ $doc->document_number }}
                            </div>
                        @endif

                        {{-- Título --}}
                        <h3 class="text-lg font-black text-rovumaBlue leading-snug group-hover:text-rovumaGold transition-colors">
                            {{ $doc->title }}
                        </h3>

                        {{-- Unidade Emissora & Data --}}
                        <div class="mt-2 flex flex-wrap items-center gap-x-3 gap-y-1 text-xs text-gray-500">
                            <span>{{ $doc->organicUnit?->name ?? 'Institucional / Geral' }}</span>
                            @if($doc->published_at)
                                <span>• {{ $doc->published_at->format('d/m/Y') }}</span>
                            @endif
                        </div>

                        {{-- Descrição --}}
                        @if($doc->description)
                            <p class="mt-4 text-sm text-gray-600 leading-relaxed line-clamp-3">
                                {{ $doc->description }}
                            </p>
                        @endif
                    </div>

                    {{-- Botões de Acção --}}
                    @if($pdfUrl)
                        <div class="mt-6 pt-5 border-t border-gray-100 flex items-center gap-2">
                            <button
                                type="button"
                                wire:click="openPreview({{ $doc->id }})"
                                class="flex-1 inline-flex items-center justify-center gap-1.5 px-4 py-2.5 rounded-xl bg-gray-100 hover:bg-rovumaBlue hover:text-white text-rovumaBlue text-xs font-black uppercase tracking-wider transition cursor-pointer"
                            >
                                <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"/>
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z"/>
                                </svg>
                                Ler
                            </button>

                            <a
                                href="{{ $pdfUrl }}"
                                target="_blank"
                                download
                                class="flex-1 inline-flex items-center justify-center gap-1.5 px-4 py-2.5 rounded-xl bg-rovumaBlue hover:bg-rovumaGold text-white text-xs font-black uppercase tracking-wider transition"
                            >
                                <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 16v1a3 3 0 003 3h10a3 3 0 003-3v-1m-4-4l-4 4m0 0l-4-4m4 4V4"/>
                                </svg>
                                PDF
                            </a>
                        </div>
                    @endif
                </div>
            @empty
                <div class="col-span-full text-center py-20 bg-gray-50 rounded-[2.5rem] border-2 border-dashed border-gray-200 text-gray-400 font-bold">
                    Nenhum documento oficial encontrado para os filtros aplicados.
                </div>
            @endforelse
        </div>

        {{-- Paginação --}}
        <div class="mt-10">
            {{ $documents->links() }}
        </div>
    </div>

    {{-- Modal de Pré-visualização de PDF --}}
    @if($previewDocument && $previewUrl)
        <div
            class="fixed inset-0 z-50 flex items-center justify-center bg-slate-900/75 backdrop-blur-xs p-4"
            wire:click.self="closePreview"
        >
            <div class="bg-white rounded-2xl w-full max-w-5xl h-[88vh] flex flex-col overflow-hidden shadow-2xl">
                <div class="px-6 py-4 border-b border-gray-100 flex items-center justify-between gap-4">
                    <div>
                        <span class="text-[10px] font-black uppercase tracking-wider text-rovumaGold">
                            {{ $previewDocument->category_label }} · {{ $previewDocument->version_year }}
                        </span>
                        <h3 class="text-base font-black text-rovumaBlue line-clamp-1">
                            {{ $previewDocument->title }}
                        </h3>
                    </div>

                    <div class="flex items-center gap-2">
                        <a
                            href="{{ $previewUrl }}"
                            target="_blank"
                            download
                            class="px-3.5 py-2 rounded-xl bg-rovumaBlue text-white hover:bg-rovumaGold text-xs font-black uppercase tracking-wider transition"
                        >
                            Descarregar PDF
                        </a>
                        <button
                            type="button"
                            wire:click="closePreview"
                            class="px-3 py-2 rounded-xl bg-gray-100 hover:bg-gray-200 text-gray-600 font-bold text-sm cursor-pointer"
                        >
                            ✕
                        </button>
                    </div>
                </div>

                <div class="flex-1 bg-slate-100">
                    <iframe
                        src="{{ $previewUrl }}"
                        class="w-full h-full border-0"
                        title="{{ $previewDocument->title }}"
                    ></iframe>
                </div>
            </div>
        </div>
    @endif
</div>