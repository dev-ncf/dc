<x-layouts.app>
    <x-slot:title>Estatísticas - {{ $publication->title }}</x-slot:title>

    <div class="min-h-screen bg-gray-50 py-12">
        <div class="max-w-6xl mx-auto px-4 sm:px-6 lg:px-8">

            <!-- Botão Voltar -->
            <div class="mb-6">
                <a href="{{ route('publication.show', $publication->slug) }}"
                    class="inline-flex items-center gap-2 text-xs font-black uppercase text-rovumaBlue hover:text-rovumaGold transition">
                    ← Voltar à Publicação
                </a>
            </div>

            <!-- Header da Publicação -->
            <div class="bg-white p-8 rounded-3xl border border-gray-100 shadow-sm mb-8">
                <span
                    class="inline-flex items-center px-3 py-1 rounded-full text-[10px] font-black bg-rovumaGold/10 text-rovumaGold uppercase tracking-widest mb-3">
                    Relatório Geográfico
                </span>
                <h1 class="text-2xl md:text-3xl font-black text-rovumaBlue uppercase tracking-tight leading-snug">
                    {{ $publication->title }}
                </h1>
                <p class="text-gray-400 text-xs font-bold uppercase mt-2">
                    Autor: {{ $publication->author_name }} | Ano: {{ $publication->publication_year }}
                </p>
            </div>

            <!-- Resumo e Abas -->
            <div class="flex flex-col md:flex-row md:items-center justify-between gap-4 mb-8">
                <!-- Abas (Views vs Downloads) -->
                <div class="flex gap-2 bg-gray-200/60 p-1.5 rounded-2xl w-fit">
                    <a href="{{ route('publication.stats', [$publication->slug, 'tab' => 'views']) }}"
                        class="px-6 py-2.5 rounded-xl text-xs font-black uppercase transition {{ $tab === 'views' ? 'bg-rovumaBlue text-white shadow-md' : 'text-gray-500 hover:text-rovumaBlue' }}">
                        Visualizações ({{ $publication->views()->count() }})
                    </a>
                    <a href="{{ route('publication.stats', [$publication->slug, 'tab' => 'downloads']) }}"
                        class="px-6 py-2.5 rounded-xl text-xs font-black uppercase transition {{ $tab === 'downloads' ? 'bg-rovumaBlue text-white shadow-md' : 'text-gray-500 hover:text-rovumaBlue' }}">
                        Downloads ({{ $publication->downloads()->count() }})
                    </a>
                </div>
            </div>

            @php
                $isViews = $tab === 'views';
                $countries = $isViews ? $viewsByCountry : $downloadsByCountry;
                $cities = $isViews ? $viewsByCity : $downloadsByCity;
                $total = $isViews ? $publication->views()->count() : $publication->downloads()->count();
            @endphp

            @if ($total == 0)
                <div class="text-center py-20 bg-white rounded-3xl border-2 border-dashed border-gray-200">
                    <p class="text-gray-400 font-bold uppercase text-sm">Ainda não existem registos de
                        {{ $isViews ? 'visualizações' : 'downloads' }} para este documento.</p>
                </div>
            @else
                <div class="grid grid-cols-12 gap-8">

                    <!-- Coluna da Esquerda: Acessos por País (7 Colunas) -->
                    <div class="col-span-12 lg:col-span-7 bg-white p-8 rounded-3xl border border-gray-100 shadow-sm">
                        <h3
                            class="text-sm font-black text-rovumaBlue uppercase tracking-widest mb-6 flex items-center justify-between">
                            <span>Distribuição por País</span>
                            <span class="text-xs text-gray-400 font-bold">Total: {{ $total }}</span>
                        </h3>

                        <div class="space-y-5">
                            @foreach ($countries as $item)
                                @php
                                    $percent = $total > 0 ? round(($item->total / $total) * 100) : 0;
                                @endphp
                                <div>
                                    <div class="flex justify-between items-center text-xs font-bold mb-1.5">
                                        <span class="text-rovumaBlue uppercase tracking-wide">
                                            {{ $item->country ?? 'Desconhecido' }}
                                        </span>
                                        <span class="text-gray-500">
                                            {{ $item->total }} ({{ $percent }}%)
                                        </span>
                                    </div>
                                    <div class="w-full bg-gray-100 h-2.5 rounded-full overflow-hidden">
                                        <div class="bg-rovumaGold h-full rounded-full transition-all duration-500"
                                            style="width: {{ $percent }}%"></div>
                                    </div>
                                </div>
                            @endforeach
                        </div>
                    </div>

                    <!-- Coluna da Direita: Principais Cidades (5 Colunas) -->
                    <div class="col-span-12 lg:col-span-5 bg-white p-8 rounded-3xl border border-gray-100 shadow-sm">
                        <h3 class="text-sm font-black text-rovumaBlue uppercase tracking-widest mb-6">
                            Principais Cidades
                        </h3>

                        <div class="divide-y divide-gray-50">
                            @forelse($cities as $cityItem)
                                <div class="py-3.5 flex justify-between items-center text-xs">
                                    <div>
                                        <p class="font-bold text-rovumaBlue">{{ $cityItem->city ?? 'Desconhecido' }}
                                        </p>
                                        <p class="text-[10px] text-gray-400 uppercase font-semibold">
                                            {{ $cityItem->country }}</p>
                                    </div>
                                    <span class="px-3 py-1 bg-gray-50 text-rovumaBlue font-black rounded-lg text-xs">
                                        {{ $cityItem->total }}
                                    </span>
                                </div>
                            @empty
                                <p class="text-gray-400 text-xs italic py-4">Sem dados de cidades.</p>
                            @endforelse
                        </div>
                    </div>

                </div>
            @endif

        </div>
    </div>
</x-layouts.app>
