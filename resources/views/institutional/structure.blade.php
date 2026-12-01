<x-layouts.app>
    <x-slot:title>Estrutura Orgânica</x-slot:title>

    <div class="max-w-[88rem] mx-auto px-4 py-16">

        <!-- CABEÇALHO -->
        <div class="text-center mb-16">
            <h1 class="text-4xl md:text-5xl font-black text-rovumaBlue capitalize tracking-tight mt-3">
                Organograma
            </h1>
            <div class="h-1 w-20 bg-rovumaGold mx-auto mt-4 rounded-full"></div>
        </div>

        <!-- ÁRVORE HIERÁRQUICA / FLUXOGRAMA -->
        <div class="flex flex-col items-center w-full">

            @foreach($centralLeadership as $order => $leaders)
                @php
                    $isTopLevel = ($order == 0);
                    $leaderCount = count($leaders);

                    // Escala dinâmica conforme a quantidade de líderes no mesmo nível
                    if ($isTopLevel && $leaderCount === 1) {
                        $cardSizeClasses = 'p-8 md:p-10 max-w-md rounded-[2.5rem] shadow-2xl border-2 border-rovumaGold/60 ring-8 ring-amber-50/70 hover:shadow-rovumaGold/20';
                        $photoSizeClasses = 'w-44 h-44 md:w-48 md:h-48 rounded-[2rem] mb-5 border-4 border-rovumaGold/40 ring-4 ring-amber-100';
                        $nameSizeClasses = 'text-xl md:text-2xl';
                        $roleSizeClasses = 'text-xs';
                        $colSpacingClasses = '';
                        $colMaxWidth = 'md:max-w-md';
                    } elseif ($leaderCount <= 3) {
                        $cardSizeClasses = 'p-6 md:p-7 rounded-[2.5rem] shadow-lg hover:shadow-xl border-gray-100';
                        $photoSizeClasses = 'w-32 h-32 md:w-36 md:h-36 rounded-[2rem] mb-5 border-4 border-gray-100 ring-2 ring-gray-50';
                        $nameSizeClasses = 'text-base';
                        $roleSizeClasses = 'text-xs';
                        $colSpacingClasses = 'md:px-4';
                        $colMaxWidth = 'md:max-w-xs';
                    } elseif ($leaderCount === 4) {
                        $cardSizeClasses = 'p-5 rounded-3xl shadow-lg hover:shadow-xl border-gray-100';
                        $photoSizeClasses = 'w-24 h-24 lg:w-28 lg:h-28 rounded-2xl mb-4 border-4 border-gray-100 ring-2 ring-gray-50';
                        $nameSizeClasses = 'text-sm lg:text-base';
                        $roleSizeClasses = 'text-[11px]';
                        $colSpacingClasses = 'md:px-2.5';
                        $colMaxWidth = '';
                    } elseif ($leaderCount === 5) {
                        $cardSizeClasses = 'p-4 rounded-3xl shadow-md hover:shadow-xl border-gray-100';
                        $photoSizeClasses = 'w-20 h-20 lg:w-24 lg:h-24 rounded-2xl mb-3 border-2 border-gray-100 ring-2 ring-gray-50';
                        $nameSizeClasses = 'text-xs lg:text-sm';
                        $roleSizeClasses = 'text-[11px]';
                        $colSpacingClasses = 'md:px-2';
                        $colMaxWidth = '';
                    } else {
                        // 6 ou mais líderes na mesma linha -> modo compacto automático
                        $cardSizeClasses = 'p-3 lg:p-4 rounded-2xl shadow-md hover:shadow-lg border-gray-100';
                        $photoSizeClasses = 'w-16 h-16 lg:w-20 lg:h-20 rounded-xl mb-3 border-2 border-gray-100';
                        $nameSizeClasses = 'text-xs';
                        $roleSizeClasses = 'text-[10px]';
                        $colSpacingClasses = 'md:px-1.5';
                        $colMaxWidth = '';
                    }
                @endphp

                <!-- RAMALHO / CARTÕES DO NÍVEL (1 ÚNICA LINHA NO DESKTOP) -->
                <div class="relative w-full flex flex-col items-center">

                    <div class="flex flex-col md:flex-row md:flex-nowrap justify-center items-center md:items-stretch gap-6 md:gap-0 w-full relative z-10">
                        @foreach($leaders as $index => $leader)
                            <div class="w-full max-w-sm md:w-auto md:flex-1 md:min-w-0 {{ $colMaxWidth }} {{ $colSpacingClasses }} flex flex-col items-center relative">

                                <!-- CONECTORES SUPERIORES PERFEITAMENTE ALINHADOS AO CENTRO DO CARD -->
                                @if(!$isTopLevel)
                                    @if($leaderCount > 1)
                                        {{-- Ramo esquerdo (para todos excepto o primeiro) --}}
                                        @if(!$loop->first)
                                            <div class="hidden md:block absolute top-0 left-0 w-1/2 h-0.5 bg-rovumaGold/60"></div>
                                        @endif
                                        {{-- Ramo direito (para todos excepto o último) --}}
                                        @if(!$loop->last)
                                            <div class="hidden md:block absolute top-0 right-0 w-1/2 h-0.5 bg-rovumaGold/60"></div>
                                        @endif
                                    @endif

                                    <!-- Haste vertical individual + seta -->
                                    <div class="hidden md:block w-0.5 h-6 bg-rovumaGold/60"></div>
                                    <div class="hidden md:flex items-center justify-center text-rovumaGold -mt-2 mb-1">
                                        <svg class="w-3.5 h-3.5 fill-current" viewBox="0 0 20 20">
                                            <path fill-rule="evenodd" d="M5.293 7.293a1 1 0 011.414 0L10 10.586l3.293-3.293a1 1 0 111.414 1.414l-4 4a1 1 0 01-1.414 0l-4-4a1 1 0 010-1.414z" clip-rule="evenodd" />
                                        </svg>
                                    </div>
                                @endif

                                <!-- CARTÃO EXECUTIVO DO LÍDER -->
                                <div class="bg-white border transition-all duration-300 flex flex-col items-center text-center group hover:-translate-y-1.5 w-full h-full min-w-0 {{ $cardSizeClasses }}">

                                    <!-- FOTO COM ANEL DESTAQUE -->
                                    <div class="relative overflow-hidden shrink-0 transition-transform duration-300 group-hover:scale-105 shadow-inner {{ $photoSizeClasses }}">
                                        <img src="{{ asset(''.$leader->image_path) }}"
                                             class="w-full h-full object-cover"
                                             alt="{{ $leader->name }}"
                                             onerror="this.src='https://ui-avatars.com/api/?name={{ urlencode($leader->name) }}&background=003366&color=fff&size=256'">

                                        @if($isTopLevel)
                                            <div class="absolute bottom-2 right-2 bg-rovumaGold text-white p-1.5 rounded-xl shadow-md">
                                                <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 3v4M3 5h4M6 17v4m-2-2h4m5-16l2.286 6.857L21 12l-5.714 2.143L13 21l-2.286-6.857L5 12l5.714-2.143L13 3z"/>
                                                </svg>
                                            </div>
                                        @endif
                                    </div>

                                    <!-- NOME -->
                                    <h3 class="font-black text-rovumaBlue capitalize tracking-tight leading-snug break-words w-full {{ $nameSizeClasses }}">
                                        {{ ($leader->academic_level == 'Licenciado' ? 'Dr. ' : $leader->academic_level) ?? 'Docente' }} {{ $leader->name }}
                                    </h3>

                                    <!-- CARGO / FUNÇÃO -->
                                    <div class="mt-auto pt-2 border-t border-gray-100 w-full">
                                        <p class="text-gray-500 font-bold capitalize tracking-wider leading-snug break-words mt-1 {{ $roleSizeClasses }}">
                                            {{ $leader->position }}
                                        </p>
                                    </div>
                                </div>
                            </div>
                        @endforeach
                    </div>

                </div>

                <!-- CONECTOR VERTICAL TRONCO ENTRE NÍVEIS -->
                @if(!$loop->last)
                    <div class="flex flex-col items-center mt-4 mb-0 relative z-0">
                        <div class="w-0.5 h-8 bg-gradient-to-b from-rovumaGold to-rovumaBlue"></div>

                        <div class="relative flex items-center justify-center">
                            <div class="w-7 h-7 rounded-full bg-white border-2 border-rovumaGold shadow-md flex items-center justify-center">
                                <svg class="w-4 h-4 text-rovumaBlue fill-current transform rotate-180" viewBox="0 0 20 20">
                                    <path fill-rule="evenodd" d="M14.707 12.707a1 1 0 01-1.414 0L10 9.414l-3.293 3.293a1 1 0 01-1.414-1.414l4-4a1 1 0 011.414 0l4 4a1 1 0 010 1.414z" clip-rule="evenodd" />
                                </svg>
                            </div>
                        </div>

                        <div class="w-0.5 h-8 bg-gradient-to-b from-rovumaBlue to-rovumaGold"></div>
                    </div>
                @endif

            @endforeach

        </div>

    </div>
</x-layouts.app>