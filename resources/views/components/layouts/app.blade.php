<!DOCTYPE html>
<html lang="{{ str_replace('_', '-', app()->getLocale()) }}">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>{{ $title ?? __('Direcção Científica') }} | Direcção Científica - Universidade Rovuma</title>
    <link rel="shortcut icon" href="{{asset('images/logo-rovuma.png')}}" type="image/x-icon">
    
    <!-- Tailwind CSS via CDN -->
    <script src="https://cdn.tailwindcss.com"></script>
    @vite(['resources/css/app.css', 'resources/js/app.js'])
    <script>
        tailwind.config = {
            theme: {
                extend: {
                    colors: {
                        rovumaBlue: '#003366',
                        rovumaGold: '#f39c12',
                    }
                }
            }
        }
    </script>
    
    <!-- Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap" rel="stylesheet">
    <style>body { font-family: 'Inter', sans-serif; }</style>
     
       @filamentStyles
    @livewireStyles
</head>
<body class="bg-gray-50 text-gray-900 flex flex-col min-h-screen">

    <!-- Barra de Seleção de Idioma (Topo) -->
    <div class="bg-rovumaBlue/95 text-white text-xs border-b border-white/10">
        <div class="max-w-7xl mx-auto px-4 py-1.5 flex justify-end items-center gap-3">
            <span class="text-gray-300">{{ __('Idioma') }}:</span>
            <div class="flex items-center gap-2">
                <a href="{{ route('lang.switch', 'pt') }}" 
                   class="px-2 py-0.5 rounded transition {{ app()->getLocale() === 'pt' ? 'bg-rovumaGold text-white font-bold' : 'text-gray-300 hover:text-white' }}">
                    PT
                </a>
                <span class="text-gray-500">|</span>
                <a href="{{ route('lang.switch', 'en') }}" 
                   class="px-2 py-0.5 rounded transition {{ app()->getLocale() === 'en' ? 'bg-rovumaGold text-white font-bold' : 'text-gray-300 hover:text-white' }}">
                    EN
                </a>
            </div>
        </div>
    </div>

    <!-- Componente Livewire da Navbar -->
    <livewire:navbar />

    <!-- Conteúdo Dinâmico -->
    <main id="content" class="flex-grow">
        {{ $slot }}
    </main>

    <!-- Rodapé Institucional -->
    <footer class="bg-rovumaBlue text-white pt-12 pb-6">
        <div class="max-w-7xl mx-auto px-4 grid grid-cols-1 md:grid-cols-4 gap-8">
            <div class="col-span-1 md:col-span-1">
                <img src="{{ asset('images/logo-rovuma.png') }}" class="h-16 mb-4" alt="Universidade Rovuma">
                <p class="text-sm text-gray-300">
                    {{ __('Qualidade. Excelência. Referência.') }}
                </p>
            </div>
            
            <!-- Links da Direcção -->
            <div class="col-span-1">
                <h4 class="font-bold border-b border-rovumaGold pb-2 mb-4">{{ __('A Direcção') }}</h4>
                <ul class="text-sm space-y-2 text-gray-300">
                    <li><a href="/historial" class="hover:text-rovumaGold transition">{{ __('Historial') }}</a></li>
                    <li><a href="/estructura" class="hover:text-rovumaGold transition">{{ __('Visão e Missão') }}</a></li>
                </ul>
            </div>
            
            <!-- Contactos -->
            <div class="col-span-1">
                <h4 class="font-bold border-b border-rovumaGold pb-2 mb-4">{{ __('Contactos') }}</h4>
                <p class="text-sm text-gray-300">Email: dc@unirovuma.ac.mz</p>
                <p class="text-sm text-gray-300">Nampula, Moçambique</p>
            </div>
        </div>

        <div class="text-center mt-10 text-xs text-gray-400 border-t border-gray-700 pt-6">
            &copy; {{ date('Y') }} {{ __('Direcção Científica') }} - Universidade Rovuma. {{ __('Todos os direitos reservados.') }}
        </div>
    </footer>

    @livewireScripts
    @filamentScripts
</body>
</html>