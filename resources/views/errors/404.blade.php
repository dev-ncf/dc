<x-layouts.app>
    {{-- Define o título da página no <title> do Layout --}}
    <x-slot:title>
        {{ __('Página Não Encontrada') }}
    </x-slot:title>

    {{-- Conteúdo do Erro (vai para o {{ $slot }} do layout) --}}
    <div class="flex items-center justify-center px-6 py-16 md:py-24">
        <div class="max-w-xl w-full bg-white p-8 md:p-14 rounded-3xl md:rounded-[3rem] shadow-xl border border-gray-100 text-center space-y-8">

            <!-- ÍCONE / NÚMERO 404 -->
            <div class="relative">
                <span class="text-8xl md:text-9xl font-black text-rovumaBlue/10 block select-none">
                    404
                </span>
                <div class="absolute inset-0 flex items-center justify-center">
                    <div class="w-20 h-20 bg-amber-50 rounded-2xl flex items-center justify-center text-rovumaGold shadow-inner">
                        <svg class="w-10 h-10" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-3L13.732 4c-.77-1.333-2.694-1.333-3.464 0L3.34 16c-.77 1.333.192 3 1.732 3z">
                            </path>
                        </svg>
                    </div>
                </div>
            </div>

            <!-- MENSAGEM -->
            <div class="space-y-3">
                <h1 class="text-2xl md:text-3xl font-black text-rovumaBlue uppercase tracking-tight">
                    {{ __('Página Não Encontrada') }}
                </h1>
                <p class="text-gray-500 text-sm leading-relaxed">
                    {{ __('A página que procura pode ter sido removida, o link está incorreto ou temporariamente indisponível no portal da Universidade Rovuma.') }}
                </p>
            </div>

            <!-- BOTÕES DE ACÇÃO -->
            <div class="flex flex-col sm:flex-row gap-3 pt-4">
                <a href="{{ url('/') }}"
                    class="flex-1 bg-rovumaBlue text-white py-3.5 px-6 rounded-2xl font-bold text-xs uppercase tracking-widest hover:bg-rovumaGold transition shadow-md hover:shadow-lg text-center">
                    {{ __('Ir à Página Principal') }}
                </a>
                <a href="javascript:history.back()"
                    class="flex-1 bg-gray-100 text-gray-700 py-3.5 px-6 rounded-2xl font-bold text-xs uppercase tracking-widest hover:bg-gray-200 transition text-center">
                    {{ __('Regressar Atrás') }}
                </a>
            </div>
        </div>
    </div>
</x-layouts.app>