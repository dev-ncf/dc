<div class="max-w-4xl mx-auto px-4 py-10">
    {{-- Cabeçalho da Página --}}
    <div class="text-center mb-8">

        <h1 class="text-2xl md:text-3xl font-bold text-rovumaBlue">
            {{ $isEditMode ? 'Actualização de Dados' : 'Registo de Investigador / Professor Doutor' }}
        </h1>

        <p class="mt-2 text-sm md:text-base text-gray-600 max-w-2xl mx-auto">
            {{ $isEditMode
                ? 'Verifique e complete os seus dados académicos e de investigação abaixo.'
                : 'Preencha os seus dados pessoais, vínculo e formação académica para integrar a base de investigadores.' }}
        </p>
    </div>

    @if ($submitted)
        {{-- Cartão de Confirmação --}}
        <div class="bg-white border border-green-200 rounded-2xl p-8 md:p-10 text-center shadow-sm">
            <div class="w-16 h-16 mx-auto mb-4 rounded-full bg-green-100 text-green-600 flex items-center justify-center text-3xl">
                ✓
            </div>

            <h2 class="text-xl font-bold text-gray-900 mb-2">
                {{ $isEditMode ? 'Dados actualizados com sucesso!' : 'Registo submetido com sucesso!' }}
            </h2>

            <p class="text-gray-600 text-sm md:text-base max-w-lg mx-auto">
                {{ $isEditMode
                    ? 'Obrigado por actualizar o seu perfil de investigador. Pode fechar esta página ou navegar para o portal.'
                    : 'Os seus dados foram recebidos e serão validados pela Direcção Científica. Obrigado pela colaboração!' }}
            </p>

            <div class="mt-6">
                <a href="/"
                   class="inline-flex items-center px-5 py-2.5 rounded-lg bg-rovumaBlue text-white text-sm font-semibold hover:opacity-90 transition">
                    Voltar à Página Inicial
                </a>
            </div>
        </div>
    @else
        {{-- Formulário Filament --}}
        <form wire:submit="submit" class="space-y-6">
            {{ $this->form }}

            <div class="flex items-center justify-end gap-3 pt-4 border-t border-gray-200">
                <button type="submit"
                        wire:loading.attr="disabled"
                        class="inline-flex items-center gap-2 px-6 py-3 rounded-lg bg-rovumaBlue hover:bg-rovumaBlue/90 text-white font-semibold text-sm shadow-sm transition disabled:opacity-60 cursor-pointer">
                    <span wire:loading.remove>
                        {{ $isEditMode ? 'Guardar Alterações' : 'Submeter Dados' }}
                    </span>
                    <span wire:loading>
                        A guardar dados...
                    </span>
                </button>
            </div>
        </form>
    @endif

    <x-filament-actions::modals />
</div>