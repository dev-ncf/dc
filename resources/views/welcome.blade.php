<x-layouts.app>
    <x-slot:title>{{ __('Início') }}</x-slot:title>

    @php
        $resolveImage = function (?string $path): string {
            if (blank($path)) {
                return asset('images/campus.jpg');
            }
            if (str_starts_with($path, 'http://') || str_starts_with($path, 'https://')) {
                return $path;
            }
            if (file_exists(public_path($path))) {
                return asset($path);
            }
            return asset('storage/' . ltrim($path, '/'));
        };

        $slides = collect();

        // 1. Adicionar Eventos ao Carrossel
        foreach (($events ?? collect()) as $event) {
            $eventLocation = match ($event->modality) {
                'Online' => 'Online',
                'Híbrido' => trim(($event->province ? $event->province . ' / ' : '') . 'Híbrido'),
                default => trim(($event->location ? $event->location . ' - ' : '') . ($event->province ?? '')),
            };

            $slides->push([
                'kind' => 'event',
                'badge' => $event->event_type ?? __('Evento Científico'),
                'sub_badge' => $event->scope,
                'title' => $event->title,
                'excerpt' => \Illuminate\Support\Str::limit(trim(strip_tags($event->description ?? '')), 170),
                'image' => $resolveImage($event->featured_image),
                'date' => $event->start_date ? \Carbon\Carbon::parse($event->start_date)->format('d/m/Y • H:i') : null,
                'meta' => $eventLocation ?: $event->modality,
                'url' => \Illuminate\Support\Facades\Route::has('eventos.show')
                    ? route('eventos.show', $event->slug)
                    : url('/evento/' . $event->slug),
                'cta' => __('Ver Evento'),
            ]);
        }

        // 2. Adicionar Últimas Notícias ao Carrossel
        foreach (($news ?? collect())->take(4) as $post) {
            $slides->push([
                'kind' => 'news',
                'badge' => $post->type ?? __('Notícia Científica'),
                'sub_badge' => __('Notícia'),
                'title' => $post->title,
                'excerpt' => \Illuminate\Support\Str::limit(trim(strip_tags($post->content ?? '')), 170),
                'image' => $resolveImage($post->featured_image),
                'date' => $post->created_at?->format('d/m/Y'),
                'meta' => null,
                'url' => url('/noticia/' . $post->slug),
                'cta' => __('Ler Artigo'),
            ]);
        }

        // 3. Fallback caso ainda não existam eventos nem notícias publicadas
        if ($slides->isEmpty()) {
            $slides->push([
                'kind' => 'default',
                'badge' => __('Direcção Científica'),
                'sub_badge' => __('Universidade Rovuma'),
                'title' => __('Impulsionando a Ciência e a Investigação no Norte de Moçambique'),
                'excerpt' => __('Descubra projetos, publicações e editais científicos da Universidade Rovuma.'),
                'image' => asset('images/campus.jpg'),
                'date' => null,
                'meta' => null,
                'url' => route('repositorio'),
                'cta' => __('Ver Repositório'),
            ]);
        }
    @endphp

    <!-- Hero Carrossel de Eventos e Notícias -->
    <section
        x-data="{
            current: 0,
            total: {{ $slides->count() }},
            timer: null,
            start() {
                if (this.total <= 1) return;
                this.stop();
                this.timer = setInterval(() => this.next(), 6000);
            },
            stop() {
                if (this.timer) {
                    clearInterval(this.timer);
                    this.timer = null;
                }
            },
            next() {
                this.current = (this.current + 1) % this.total;
            },
            prev() {
                this.current = (this.current - 1 + this.total) % this.total;
            },
            goTo(index) {
                this.current = index;
                this.start();
            }
        }"
        x-init="start()"
        @mouseenter="stop()"
        @mouseleave="start()"
        class="relative bg-rovumaBlue min-h-[540px] md:h-[620px] overflow-hidden"
    >
        <!-- Slides -->
        @foreach($slides as $index => $slide)
            <div
                x-show="current === {{ $index }}"
                x-transition:enter="transition ease-out duration-700"
                x-transition:enter-start="opacity-0 scale-105"
                x-transition:enter-end="opacity-100 scale-100"
                x-transition:leave="transition ease-in duration-500"
                x-transition:leave-start="opacity-100"
                x-transition:leave-end="opacity-0"
                class="absolute inset-0 flex items-center"
                @if($index > 0) x-cloak @endif
            >
                <!-- Imagem de Fundo + Gradiente de Contraste -->
                <img src="{{ $slide['image'] }}"
                     alt="{{ $slide['title'] }}"
                     class="absolute inset-0 w-full h-full object-cover">
                <div class="absolute inset-0 bg-gradient-to-r from-rovumaBlue/95 via-rovumaBlue/85 to-rovumaBlue/50"></div>

                <!-- Conteúdo do Slide -->
                <div class="max-w-7xl w-full mx-auto px-4 sm:px-6 lg:px-8 relative z-10 text-white pb-20 md:pb-24 pt-12">
                    <div class="max-w-3xl text-center md:text-left mx-auto md:mx-0">

                        <!-- Badges de Tipo (Evento / Notícia) -->
                        <div class="flex flex-wrap items-center justify-center md:justify-start gap-2 mb-4">
                            <span class="px-3 py-1 rounded-full text-[10px] font-black uppercase tracking-widest {{ $slide['kind'] === 'event' ? 'bg-rovumaGold text-white' : 'bg-white text-rovumaBlue' }}">
                                {{ $slide['kind'] === 'event' ? __('Evento') : ($slide['kind'] === 'news' ? __('Notícia') : __('Destaque')) }}
                            </span>

                            @if($slide['badge'])
                                <span class="px-3 py-1 rounded-full text-[10px] font-bold uppercase tracking-widest bg-white/15 text-white border border-white/20">
                                    {{ $slide['badge'] }}
                                </span>
                            @endif

                            @if($slide['sub_badge'])
                                <span class="px-3 py-1 rounded-full text-[10px] font-bold uppercase tracking-widest bg-black/25 text-rovumaGold">
                                    {{ $slide['sub_badge'] }}
                                </span>
                            @endif
                        </div>

                        <!-- Título -->
                        <h1 class="text-2xl sm:text-4xl lg:text-5xl font-black leading-tight uppercase tracking-tighter line-clamp-3">
                            {{ $slide['title'] }}
                        </h1>

                        <!-- Data e Local (quando aplicável) -->
                        @if($slide['date'] || $slide['meta'])
                            <div class="mt-4 flex flex-wrap items-center justify-center md:justify-start gap-x-5 gap-y-2 text-xs sm:text-sm font-bold text-rovumaGold">
                                @if($slide['date'])
                                    <span class="inline-flex items-center gap-1.5">
                                        <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"></path>
                                        </svg>
                                        {{ $slide['date'] }}
                                    </span>
                                @endif

                                @if($slide['meta'])
                                    <span class="inline-flex items-center gap-1.5 text-gray-200">
                                        <svg class="w-4 h-4 text-rovumaGold" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z"></path>
                                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z"></path>
                                        </svg>
                                        {{ $slide['meta'] }}
                                    </span>
                                @endif
                            </div>
                        @endif

                        <!-- Resumo -->
                        @if($slide['excerpt'])
                            <p class="mt-4 text-sm sm:text-base md:text-lg text-gray-200 max-w-2xl mx-auto md:mx-0 line-clamp-3">
                                {{ $slide['excerpt'] }}
                            </p>
                        @endif

                        <!-- Botões de Ação -->
                        <div class="mt-8 flex flex-col sm:flex-row justify-center md:justify-start gap-3">
                            <a href="{{ $slide['url'] }}"
                               class="bg-rovumaGold px-7 py-3.5 rounded-lg font-black hover:bg-white hover:text-rovumaBlue transition shadow-lg text-xs sm:text-sm uppercase tracking-wider">
                                {{ $slide['cta'] }} &rarr;
                            </a>
                            <a href="{{ route('repositorio') }}"
                               class="border-2 border-white/80 px-7 py-3.5 rounded-lg font-bold hover:bg-white hover:text-rovumaBlue transition text-white text-xs sm:text-sm uppercase tracking-wider">
                                {{ __('Ver Repositório') }}
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        @endforeach

        <!-- Controlos do Carrossel (Setas + Indicadores) -->
        @if($slides->count() > 1)
            <!-- Seta Anterior -->
            <button type="button"
                    @click="prev()"
                    aria-label="{{ __('Anterior') }}"
                    class="hidden md:flex absolute left-4 top-1/2 -translate-y-1/2 z-20 w-11 h-11 rounded-full bg-black/30 hover:bg-rovumaGold text-white items-center justify-center backdrop-blur-sm transition">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M15 19l-7-7 7-7"></path>
                </svg>
            </button>

            <!-- Seta Próximo -->
            <button type="button"
                    @click="next()"
                    aria-label="{{ __('Próximo') }}"
                    class="hidden md:flex absolute right-4 top-1/2 -translate-y-1/2 z-20 w-11 h-11 rounded-full bg-black/30 hover:bg-rovumaGold text-white items-center justify-center backdrop-blur-sm transition">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M9 5l7 7-7 7"></path>
                </svg>
            </button>

            <!-- Indicadores (Dots) posicionados acima das estatísticas -->
            <div class="absolute bottom-14 md:bottom-20 left-0 right-0 z-20 flex items-center justify-center gap-2">
                @foreach($slides as $index => $slide)
                    <button type="button"
                            @click="goTo({{ $index }})"
                            :class="current === {{ $index }} ? 'w-8 bg-rovumaGold' : 'w-2.5 bg-white/40 hover:bg-white/70'"
                            class="h-2.5 rounded-full transition-all duration-300"
                            aria-label="Slide {{ $index + 1 }}">
                    </button>
                @endforeach
            </div>
        @endif
    </section>

    <!-- Estatísticas Rápidas -->
    <section class="max-w-7xl mx-auto px-4 -mt-10 md:-mt-16 relative z-20">
        <div class="grid grid-cols-1 md:grid-cols-3 gap-4 md:gap-6">
            <!-- Card 1 -->
            <div class="bg-white p-6 md:p-8 rounded-xl shadow-2xl border-b-4 border-rovumaGold flex flex-col items-center md:items-start text-center md:text-left">
                <h3 class="text-rovumaBlue font-black text-4xl md:text-5xl">{{ $stats['publications'] }}</h3>
                <p class="text-gray-500 font-bold uppercase text-[10px] tracking-[0.2em] mt-2">
                    {{ __('Publicações Académicas') }}
                </p>
            </div>
            <!-- Card 2 -->
            <div class="bg-white p-6 md:p-8 rounded-xl shadow-2xl border-b-4 border-rovumaGold flex flex-col items-center md:items-start text-center md:text-left">
                <h3 class="text-rovumaBlue font-black text-4xl md:text-5xl">{{ $stats['projects'] }}</h3>
                <p class="text-gray-500 font-bold uppercase text-[10px] tracking-[0.2em] mt-2">
                    {{ __('Projetos de Investigação') }}
                </p>
            </div>
            <!-- Card 3 -->
            <div class="bg-white p-6 md:p-8 rounded-xl shadow-2xl border-b-4 border-rovumaGold flex flex-col items-center md:items-start text-center md:text-left">
                <h3 class="text-rovumaBlue font-black text-4xl md:text-5xl">{{ $stats['units'] }}</h3>
                <p class="text-gray-500 font-bold uppercase text-[10px] tracking-[0.2em] mt-2">
                    {{ __('Faculdades e Unidades') }}
                </p>
            </div>
        </div>
    </section>

    <!-- Componente Livewire de Cartões Institucionais -->
    <livewire:institutional-cards />
    <livewire:academic-units-list />
    <livewire:production-ranking />

    <!-- Últimas Notícias -->
    <section class="py-16 md:py-24 max-w-7xl mx-auto px-4">
        <div class="flex flex-col md:flex-row items-center gap-4 mb-12">
            <h2 class="text-2xl md:text-3xl font-black text-rovumaBlue uppercase tracking-tighter text-center md:text-left">
                {{ __('Últimas Notícias Científicas') }}
            </h2>
            <div class="hidden md:block h-1 flex-grow bg-gray-100 rounded-full"></div>
        </div>

        <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-8">
            @foreach($news as $post)
                <div class="bg-white rounded-2xl shadow-sm border border-gray-100 overflow-hidden group hover:shadow-xl transition-all duration-300">
                    <div class="relative h-48 overflow-hidden">
                        <img src="{{ asset('' . $post->featured_image) }}"
                             alt="{{ $post->title }}"
                             class="w-full h-full object-cover group-hover:scale-110 transition duration-500">
                        <div class="absolute top-3 left-3 bg-rovumaBlue text-white text-[9px] font-bold px-2 py-1 rounded-md uppercase tracking-wider">
                            {{ $post->created_at->format('d/m/Y') }}
                        </div>
                    </div>

                    <div class="p-5">
                        <span class="text-[10px] font-black text-rovumaGold uppercase tracking-widest">{{ $post->type }}</span>
                        <h3 class="font-bold text-lg mt-2 text-rovumaBlue leading-tight line-clamp-2 h-14 group-hover:text-rovumaGold transition">
                            {{ $post->title }}
                        </h3>
                        <p class="text-sm text-gray-500 mt-3 line-clamp-3 leading-relaxed">
                            {!! strip_tags($post->content) !!}
                        </p>
                        <div class="mt-6 pt-4 border-t border-gray-50">
                            <a href="/noticia/{{ $post->slug }}" class="flex items-center gap-2 font-black text-[10px] text-rovumaBlue uppercase tracking-widest hover:text-rovumaGold transition">
                                {{ __('Ler Artigo') }} <span>&rarr;</span>
                            </a>
                        </div>
                    </div>
                </div>
            @endforeach
        </div>

        <!-- Botão Ver Todas (Apenas visível em mobile) -->
        <div class="mt-12 text-center md:hidden">
            <a href="/noticias" class="text-rovumaBlue font-bold text-sm underline">
                {{ __('Ver todas as notícias') }}
            </a>
        </div>
    </section>
</x-layouts.app>