@props(['item', 'isChild' => false])

@php
    $label = is_array($item->label) 
        ? ($item->label[app()->getLocale()] ?? reset($item->label)) 
        : __($item->label);
    $hasChildren = isset($item->children) && $item->children->count() > 0;
@endphp

<div class="relative group/parent" 
     x-data="{ open: false }" 
     @mouseenter="open = true" 
     @mouseleave="open = false">
    
    <a href="{{ url($item->url ?? '#') }}" 
       class="{{ $isChild 
            ? 'w-full px-4 py-2.5 text-white/90 hover:text-white hover:bg-rovumaGold/30 text-[11px] font-medium flex items-center justify-between border-b border-white/5 last:border-0' 
            : 'px-2 py-2 text-rovumaBlue font-semibold text-[11px] xl:text-xs uppercase hover:text-rovumaGold transition flex items-center gap-1 tracking-tight ' . (request()->is(ltrim($item->url, '/')) ? 'text-rovumaGold' : '') }}">
       
        <span>{{ $label }}</span>

        @if($hasChildren)
            @if($isChild)
                <!-- Seta para a direita no sub-menu -->
                <svg class="w-3 h-3 text-rovumaGold transition-transform duration-200" :class="{'rotate-90': open}" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M9 5l7 7-7 7"></path>
                </svg>
            @else
                <!-- Seta para baixo no menu principal -->
                <svg class="w-3.5 h-3.5 transition-transform duration-300 text-gray-500 group-hover/parent:text-rovumaGold" :class="{'rotate-180': open}" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 9l-7 7-7-7"></path>
                </svg>
            @endif
        @endif
    </a>

    <!-- Dropdown / Sub-menu -->
    @if($hasChildren)
        <!-- pt-1 cria uma zona segura para o rato não perder o hover -->
        <div class="absolute {{ $isChild ? 'left-full top-0 pl-1' : 'left-0 top-full pt-1' }} z-50">
            <div x-show="open" 
                 x-transition:enter="transition ease-out duration-200"
                 x-transition:enter-start="opacity-0 translate-y-1 scale-95"
                 x-transition:enter-end="opacity-100 translate-y-0 scale-100"
                 x-transition:leave="transition ease-in duration-100"
                 x-transition:leave-start="opacity-100 scale-100"
                 x-transition:leave-end="opacity-0 scale-95"
                 x-cloak
                 class="w-60 bg-rovumaBlue rounded-b-xl shadow-2xl py-2 border-t-2 border-rovumaGold ring-1 ring-black/10">
                
                @foreach($item->children as $child)
                    @if(isset($child->children) && $child->children->count() > 0)
                        <!-- Sub-menu recursivo -->
                        <x-nav-item :item="$child" :isChild="true" />
                    @else
                        @php
                            $childLabel = is_array($child->label) 
                                ? ($child->label[app()->getLocale()] ?? reset($child->label)) 
                                : __($child->label);
                        @endphp
                        <a href="{{ url($child->url) }}" 
                           class="block px-5 py-2.5 text-white/95 text-[11px] font-bold hover:bg-rovumaGold transition border-b border-white/5 last:border-0 uppercase tracking-wide">
                            {{ $childLabel }}
                        </a>
                    @endif
                @endforeach
            </div>
        </div>
    @endif
</div>