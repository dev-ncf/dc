<!-- Estatísticas Rápidas -->
<section class="max-w-7xl mx-auto px-4 -mt-10 md:-mt-16 relative z-20">
    <div class="grid grid-cols-1 md:grid-cols-3 gap-4 md:gap-6">
        <!-- Card 1: Publicações Académicas -->
        <a href="{{ url('/repositorio') }}"
           class="group bg-white p-6 md:p-8 rounded-xl shadow-2xl border-b-4 border-rovumaGold flex flex-col items-center md:items-start text-center md:text-left hover:-translate-y-1 transition-all duration-300">
            <h3 class="text-rovumaBlue font-black text-4xl md:text-5xl group-hover:text-rovumaGold transition-colors">
                {{ number_format($stats['publications'], 0, ',', '.') }}
            </h3>
            <p class="text-gray-500 font-bold uppercase text-[10px] tracking-[0.2em] mt-2">
                {{ __('Publicações Académicas') }}
            </p>
            <span class="text-[11px] text-gray-400 mt-1">
                {{ __('Repositório Científico Aprovado') }}
            </span>
        </a>

        <!-- Card 2: Projetos de Investigação -->
        <a href="{{ url('/projectos') }}"
           class="group bg-white p-6 md:p-8 rounded-xl shadow-2xl border-b-4 border-rovumaGold flex flex-col items-center md:items-start text-center md:text-left hover:-translate-y-1 transition-all duration-300">
            <h3 class="text-rovumaBlue font-black text-4xl md:text-5xl group-hover:text-rovumaGold transition-colors">
                {{ number_format($stats['projects'], 0, ',', '.') }}
            </h3>
            <p class="text-gray-500 font-bold uppercase text-[10px] tracking-[0.2em] mt-2">
                {{ __('Projetos de Investigação') }}
            </p>
            <span class="text-[11px] text-gray-400 mt-1">
                {{ __(':total no total (Inv., Extensão, Inovação)', ['total' => $stats['all_projects']]) }}
            </span>
        </a>

        <!-- Card 3: Faculdades e Institutos -->
        <a href="{{ url('/estructura') }}"
           class="group bg-white p-6 md:p-8 rounded-xl shadow-2xl border-b-4 border-rovumaGold flex flex-col items-center md:items-start text-center md:text-left hover:-translate-y-1 transition-all duration-300">
            <h3 class="text-rovumaBlue font-black text-4xl md:text-5xl group-hover:text-rovumaGold transition-colors">
                {{ number_format($stats['units'], 0, ',', '.') }}
            </h3>
            <p class="text-gray-500 font-bold uppercase text-[10px] tracking-[0.2em] mt-2">
                {{ __('Faculdades e Institutos') }}
            </p>
            <span class="text-[11px] text-gray-400 mt-1">
                {{ $stats['faculties'] }} {{ __('Faculdades') }} · {{ $stats['institutes'] }} {{ __('Institutos') }}
            </span>
        </a>
    </div>
</section>