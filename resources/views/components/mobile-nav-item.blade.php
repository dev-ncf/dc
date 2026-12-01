@props(['item', 'depth' => 0])

@php
    $label = is_array($item->label)
        ? ($item->label[app()->getLocale()] ?? reset($item->label))
        : __($item->label);

    $hasChildren = isset($item->children) && $item->children->count() > 0;
    $rawUrl = $item->url ?? '#';
    $isPlaceholderLink = blank($item->url) || $item->url === '#';

    // Recuos e cores visíveis em fundo claro para todos os níveis
    $indents = [
        'ml-0',
        'ml-3 border-l-2 border-rovumaGold/40 pl-3',
        'ml-3 border-l-2 border-rovumaBlue/20 pl-3',
    ];
    $currentIndent = $indents[$depth] ?? 'ml-3 border-l-2 border-rovumaBlue/20 pl-3';

    $textSizes = [
        'text-sm font-black',
        'text-xs font-bold',
        'text-[11px] font-semibold',
    ];
    $currentTextSize = $textSizes[$depth] ?? 'text-[11px] font-medium';
@endphp

<div x-data="{ subOpen: false }" class="space-y-1">
    <div class="flex justify-between items-center gap-2 py-2 px-3 rounded-lg transition-colors {{ $depth === 0 ? 'bg-gray-50/80 hover:bg-gray-100' : 'hover:bg-gray-50' }}">
        
        @if($hasChildren && $isPlaceholderLink)
            {{-- Se for apenas um agrupador (# ou null), tocar no texto também abre/fecha o submenu --}}
            <button type="button"
                    @click="subOpen = !subOpen"
                    class="flex-1 text-left text-rovumaBlue uppercase tracking-tight {{ $currentTextSize }}">
                {{ $label }}
            </button>
        @else
            <a href="{{ url($rawUrl) }}"
               class="flex-1 text-rovumaBlue uppercase tracking-tight {{ $currentTextSize }}">
                {{ $label }}
            </a>
        @endif

        @if($hasChildren)
            <button type="button"
                    @click.stop="subOpen = !subOpen"
                    aria-label="Abrir submenu"
                    class="shrink-0 p-1.5 bg-white shadow-sm border border-gray-200 rounded-md text-rovumaGold focus:outline-none">
                <svg :class="{ 'rotate-180': subOpen }"
                     class="w-4 h-4 transition-transform duration-200"
                     fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M19 9l-7 7-7-7"></path>
                </svg>
            </button>
        @endif
    </div>

    @if($hasChildren)
        <div x-show="subOpen"
             x-cloak
             x-transition:enter="transition ease-out duration-150"
             x-transition:enter-start="opacity-0 -translate-y-1"
             x-transition:enter-end="opacity-100 translate-y-0"
             class="mt-1 space-y-1 {{ $currentIndent }}">
            @foreach($item->children as $child)
                @php
                    $childHasChildren = isset($child->children) && $child->children->count() > 0;
                    $childLabel = is_array($child->label)
                        ? ($child->label[app()->getLocale()] ?? reset($child->label))
                        : __($child->label);
                @endphp

                @if($childHasChildren)
                    <x-mobile-nav-item :item="$child" :depth="$depth + 1" />
                @else
                    <a href="{{ url($child->url ?? '#') }}"
                       class="block py-2 px-3 text-gray-600 hover:text-rovumaBlue hover:bg-gray-50 rounded-md text-xs font-bold uppercase tracking-tighter transition">
                        {{ $childLabel }}
                    </a>
                @endif
            @endforeach
        </div>
    @endif
</div>