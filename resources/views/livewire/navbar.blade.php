<div class="sticky top-0 z-50 w-full" 
     x-data="{ scrolled: false, mobileMenu: false }" 
     x-init="window.pageYOffset > 10 ? scrolled = true : scrolled = false"
     @scroll.window="window.pageYOffset > 10 ? scrolled = true : scrolled = false">
    
    <nav :class="{ 'shadow-xl': scrolled, 'shadow-sm': !scrolled }" 
         class="bg-white border-b border-gray-100 transition-all duration-300">
        
        <!-- Topo Azul Fino (Marca UniRovuma) -->
        <div class="bg-rovumaBlue h-1.5 w-full"></div>

        <div class="max-w-7xl mx-auto px-4">
            <div class="flex justify-between items-center h-20">
                
                <!-- 1. LOGO E IDENTIDADE -->
                <a href="/" class="flex items-center gap-3 shrink-0 group">
                    <img src="{{ asset('images/logo-rovuma.png') }}" alt="UniRovuma" class="h-12 md:h-14 w-auto transition-transform group-hover:scale-105">
                    <div class="flex flex-col border-l-2 border-gray-100 pl-3">
                        <span class="text-rovumaBlue font-black text-base md:text-lg leading-none uppercase tracking-tighter">Universidade Rovuma</span>
                        <span class="text-rovumaGold font-bold text-[13px] uppercase tracking-[0.2em] mt-0.5">{{ __('Direcção Científica') }}</span>
                    </div>
                </a>

                <!-- 2. MENU DESKTOP -->
                <div class="hidden lg:flex items-center space-x-1">
                    @foreach($navigation as $item)
                        <!-- Usa o componente recursivo nav-item -->
                        <x-nav-item :item="$item" />
                    @endforeach

                    <!-- Seletor de Idioma Desktop -->
                    <div class="flex items-center ml-2 border border-gray-200 rounded-full p-0.5 bg-gray-50 text-[10px] font-black">
                        <a href="{{ route('lang.switch', 'pt') }}" 
                           class="px-2.5 py-1 rounded-full transition {{ app()->getLocale() === 'pt' ? 'bg-rovumaBlue text-white shadow-xs' : 'text-gray-500 hover:text-rovumaBlue' }}">
                            PT
                        </a>
                        <a href="{{ route('lang.switch', 'en') }}" 
                           class="px-2.5 py-1 rounded-full transition {{ app()->getLocale() === 'en' ? 'bg-rovumaBlue text-white shadow-xs' : 'text-gray-500 hover:text-rovumaBlue' }}">
                            EN
                        </a>
                    </div>
                    
                    <!-- Botão de Iniciar Sessão -->
                    <a href="/admin/login" class="ml-3 bg-rovumaGold text-white px-5 py-2 rounded-full text-[10px] font-black hover:bg-rovumaBlue transition shadow-md uppercase tracking-wider shrink-0">
                        {{ __('Iniciar Sessão') }}
                    </a>
                </div>

                <!-- 3. BOTÃO MOBILE (Seletor + Hambúrguer) -->
                <div class="lg:hidden flex items-center gap-2">
                    <div class="flex items-center border border-gray-200 rounded-full p-0.5 bg-gray-50 text-[10px] font-black">
                        <a href="{{ route('lang.switch', 'pt') }}" class="px-2 py-0.5 rounded-full {{ app()->getLocale() === 'pt' ? 'bg-rovumaBlue text-white' : 'text-gray-500' }}">PT</a>
                        <a href="{{ route('lang.switch', 'en') }}" class="px-2 py-0.5 rounded-full {{ app()->getLocale() === 'en' ? 'bg-rovumaBlue text-white' : 'text-gray-500' }}">EN</a>
                    </div>

                    <button @click="mobileMenu = !mobileMenu" class="text-rovumaBlue p-2 focus:outline-none" aria-label="Menu">
                        <svg x-show="!mobileMenu" class="w-7 h-7" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h16"></path></svg>
                        <svg x-show="mobileMenu" x-cloak class="w-7 h-7" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path></svg>
                    </button>
                </div>
            </div>
        </div>

        <!-- 4. MENU MOBILE -->
        <div x-show="mobileMenu" 
             x-transition:enter="transition ease-out duration-300"
             x-transition:enter-start="opacity-0 -translate-y-4"
             x-transition:enter-end="opacity-100 translate-y-0"
             @click.away="mobileMenu = false"
             x-cloak
             class="lg:hidden bg-white border-t border-gray-100 shadow-2xl overflow-y-auto max-h-[85vh]">
            
            <div class="px-6 py-6 space-y-3">
                @foreach($navigation as $item)
                    @php
                        $itemLabel = is_array($item->label) 
                            ? ($item->label[app()->getLocale()] ?? reset($item->label)) 
                            : __($item->label);
                        $hasChildren = isset($item->children) && $item->children->count() > 0;
                    @endphp

                    <div x-data="{ subOpen: false }">
                        <div class="flex justify-between items-center py-2">
                            <a href="{{ url($item->url ?? '#') }}" class="text-rovumaBlue font-black uppercase text-sm tracking-tight">
                                {{ $itemLabel }}
                            </a>
                            @if($hasChildren)
                                <button type="button" @click="subOpen = !subOpen" class="p-2 bg-gray-100 rounded-lg text-rovumaGold">
                                    <svg :class="{'rotate-180': subOpen}" class="w-4 h-4 transition-transform duration-200" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 9l-7 7-7-7"></path>
                                    </svg>
                                </button>
                            @endif
                        </div>

                        <!-- Dropdown Mobile sem depender de x-collapse -->
                        @if($hasChildren)
                            <div x-show="subOpen" 
                                 x-transition:enter="transition ease-out duration-150"
                                 x-transition:enter-start="opacity-0 -translate-y-2"
                                 x-transition:enter-end="opacity-100 translate-y-0"
                                 x-cloak 
                                 class="mt-1 ml-2 space-y-1 border-l-2 border-rovumaGold/40 pl-3 bg-gray-50/60 rounded-r-lg py-2">
                                @foreach($item->children as $child)
                                    @php
                                        $childLabel = is_array($child->label) 
                                            ? ($child->label[app()->getLocale()] ?? reset($child->label)) 
                                            : __($child->label);
                                    @endphp
                                    <a href="{{ url($child->url) }}" class="block py-1.5 text-gray-700 text-xs font-bold uppercase tracking-tight hover:text-rovumaGold">
                                        {{ $childLabel }}
                                    </a>
                                @endforeach
                            </div>
                        @endif
                    </div>
                @endforeach

                <div class="pt-6 border-t border-gray-100">
                    <a href="/admin/login" class="block w-full text-center bg-rovumaBlue text-white py-3.5 rounded-xl font-black uppercase tracking-widest shadow-lg active:scale-95 transition text-xs">
                        {{ __('Portal do Investigador') }}
                    </a>
                </div>
            </div>
        </div>
    </nav>
</div>