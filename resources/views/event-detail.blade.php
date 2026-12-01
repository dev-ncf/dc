<x-layouts.app>
    <x-slot:title>{{ $event->title }}</x-slot:title>

    @php
        // Extração dos totais numéricos (conforme requisito)
        $docentesCount = is_array($event->professors) ? count($event->professors) : 0;
        $estudantesCount = is_array($event->students) ? count($event->students) : 0;
        $ctaCount = is_array($event->staff_cta) ? count($event->staff_cta) : 0;
        $evidencias = is_array($event->evidence_photos) ? $event->evidence_photos : [];
    @endphp

    <!-- TOPO / HERO DO EVENTO -->
    <div class="bg-gradient-to-b from-blue-50/50 to-white border-b border-gray-100">
        <div class="max-w-7xl mx-auto px-4 py-12 md:py-16">
            <div class="flex flex-col lg:flex-row gap-8 items-start justify-between">
                
                <div class="max-w-4xl">
                    <!-- TAGS & STATUS -->
                    <div class="flex flex-wrap items-center gap-2 mb-4 text-xs font-black uppercase">
                        @if($event->is_completed)
                            <span class="bg-emerald-600 text-white px-3.5 py-1.5 rounded-full shadow-sm flex items-center gap-1.5">
                                <svg class="w-3.5 h-3.5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="3" d="M5 13l4 4L19 7"></path></svg>
                                Evento Realizado
                            </span>
                        @else
                            <span class="bg-rovumaBlue text-white px-3.5 py-1.5 rounded-full shadow-sm">
                                Agendado
                            </span>
                        @endif

                        <span class="bg-rovumaGold/10 text-rovumaGold border border-rovumaGold/30 px-3 py-1.5 rounded-full">
                            {{ $event->event_type ?? 'Evento Académico' }}
                        </span>

                        @if($event->scope)
                            <span class="bg-gray-100 text-gray-700 px-3 py-1.5 rounded-full">
                                Âmbito: {{ $event->scope }}
                            </span>
                        @endif

                        @if($event->modality)
                            <span class="bg-blue-100 text-rovumaBlue px-3 py-1.5 rounded-full">
                                {{ $event->modality }}
                            </span>
                        @endif
                    </div>

                    <h1 class="text-3xl md:text-5xl font-black text-rovumaBlue uppercase tracking-tight leading-tight">
                        {{ $event->title }}
                    </h1>

                    @if($event->scientific_area)
                        <p class="mt-3 text-sm font-bold text-gray-500 uppercase tracking-widest flex items-center gap-2">
                            <span class="w-2 h-2 rounded-full bg-rovumaGold"></span>
                            Área Científica: <strong class="text-rovumaBlue">{{ $event->scientific_area }}</strong>
                        </p>
                    @endif
                </div>

                <!-- BADGE DA DATA -->
                <div class="flex-shrink-0 bg-rovumaBlue text-white p-6 rounded-3xl shadow-xl flex lg:flex-col items-center justify-center gap-3 lg:gap-1 min-w-[140px] border-2 border-rovumaGold">
                    <span class="text-xs font-bold uppercase tracking-widest text-rovumaGold">{{ $event->start_date->translatedFormat('M / Y') }}</span>
                    <span class="text-4xl md:text-5xl font-black">{{ $event->start_date->format('d') }}</span>
                    <span class="text-xs font-semibold opacity-75">{{ $event->start_date->format('H:i') }} Horas</span>
                </div>

            </div>
        </div>
    </div>

    <!-- CORPO PRINCIPAL -->
    <div class="max-w-7xl mx-auto px-4 py-12 md:py-16">
        <div class="grid grid-cols-12 gap-8 lg:gap-12">
            
            <!-- CONTEÚDO E EVIDÊNCIAS (8 Colunas) -->
            <div class="col-span-12 lg:col-span-8 space-y-10">
                
                <!-- CAPA / BANNER -->
                @if($event->featured_image)
                    <div class="rounded-3xl overflow-hidden shadow-lg border border-gray-100">
                        <img src="{{ asset('' . $event->featured_image) }}" class="w-full max-h-[460px] object-cover">
                    </div>
                @endif

                <!-- CONTADORES DE PARTICIPANTES (SOMENTE NÚMEROS) -->
                @if(($docentesCount + $estudantesCount + $ctaCount) > 0)
                    <div class="bg-gray-50 p-6 rounded-3xl border border-gray-200">
                        <h4 class="text-xs font-black uppercase tracking-widest text-gray-400 mb-4">
                            Comunidade e Intervenientes Envolvidos
                        </h4>
                        <div class="grid grid-cols-3 gap-4 text-center">
                            
                            <div class="bg-white p-5 rounded-2xl shadow-sm border border-gray-100">
                                <span class="block text-3xl md:text-4xl font-black text-rovumaBlue">{{ $docentesCount }}</span>
                                <span class="text-[11px] font-bold text-gray-500 uppercase tracking-wider mt-1 block">Docentes </span>
                            </div>

                            <div class="bg-white p-5 rounded-2xl shadow-sm border border-gray-100">
                                <span class="block text-3xl md:text-4xl font-black text-rovumaGold">{{ $estudantesCount }}</span>
                                <span class="text-[11px] font-bold text-gray-500 uppercase tracking-wider mt-1 block">Estudantes</span>
                            </div>

                            <div class="bg-white p-5 rounded-2xl shadow-sm border border-gray-100">
                                <span class="block text-3xl md:text-4xl font-black text-gray-700">{{ $ctaCount }}</span>
                                <span class="text-[11px] font-bold text-gray-500 uppercase tracking-wider mt-1 block">Corpo CTA</span>
                            </div>

                        </div>
                    </div>
                @endif

                <!-- DESCRIÇÃO DO EVENTO -->
                <div class="bg-white p-8 md:p-10 rounded-3xl shadow-sm border border-gray-100">
                    <h3 class="text-xl font-black text-rovumaBlue uppercase mb-6 flex items-center gap-3">
                        <span class="w-1.5 h-6 bg-rovumaGold rounded-full"></span>
                        Descrição & Programa
                    </h3>
                    
                    <div class="prose prose-blue max-w-none text-gray-700 leading-relaxed">
                        {!! $event->description !!}
                    </div>
                </div>

                <!-- 2º MOMENTO: EVIDÊNCIAS FOTOGRÁFICAS E LISTA DE PARTICIPANTES -->
                @if($event->is_completed)
                    <div class="bg-white p-8 md:p-10 rounded-3xl shadow-sm border border-emerald-100">
                        <div class="flex items-center justify-between mb-6">
                            <h3 class="text-xl font-black text-emerald-800 uppercase flex items-center gap-3">
                                <span class="w-1.5 h-6 bg-emerald-500 rounded-full"></span>
                                Fotos da Realização do Evento
                            </h3>
                            <span class="text-xs font-bold text-emerald-600 bg-emerald-50 px-3 py-1 rounded-full uppercase">Comprovado</span>
                        </div>

                        <!-- Galeria de Imagens de Evidência -->
                        @if(count($evidencias) > 0)
                            <div class="grid grid-cols-2 sm:grid-cols-3 gap-4 mb-8">
                                @foreach($evidencias as $foto)
                                    <a href="{{ asset('/' . $foto) }}" target="_blank" class="block aspect-video rounded-2xl overflow-hidden shadow-sm group">
                                        <img src="{{ asset('/' . $foto) }}" class="w-full h-full object-cover group-hover:scale-110 transition duration-500">
                                    </a>
                                @endforeach
                            </div>
                        @endif

                        <!-- Download Lista de Participantes em PDF -->
                        @if($event->participants_list_pdf)
                            <div class="bg-gray-50 p-5 rounded-2xl border border-gray-200 flex flex-col sm:flex-row items-center justify-between gap-4">
                                <div class="flex items-center gap-3">
                                    <div class="w-10 h-10 rounded-xl bg-red-100 text-red-600 flex items-center justify-center shrink-0">
                                        <svg class="w-5 h-5" fill="currentColor" viewBox="0 0 20 20"><path d="M4 4a2 2 0 012-2h4.586A2 2 0 0112 2.586L15.414 6A2 2 0 0116 7.414V16a2 2 0 01-2 2H6a2 2 0 01-2-2V4z"></path></svg>
                                    </div>
                                    <div>
                                        <h5 class="text-sm font-black text-rovumaBlue uppercase">Lista de Participantes</h5>
                                        <p class="text-xs text-gray-500">Documento homologado em formato PDF</p>
                                    </div>
                                </div>

                                <a href="{{ asset('storage/' . $event->participants_list_pdf) }}" target="_blank" download
                                   class="px-5 py-2.5 bg-rovumaBlue text-white rounded-xl text-xs font-black uppercase tracking-wider hover:bg-rovumaGold transition shadow-sm">
                                    Baixar Lista (.PDF)
                                </a>
                            </div>
                        @endif
                    </div>
                @endif

            </div>

            <!-- SIDEBAR LOGÍSTICA & ORGANIZAÇÃO (4 Colunas) -->
            <aside class="col-span-12 lg:col-span-4 space-y-6">
                
                <!-- CARD DE ACESSO / LOGÍSTICA -->
                <div class="bg-rovumaBlue p-8 rounded-3xl text-white shadow-xl">
                    <h4 class="text-xs font-black uppercase tracking-widest text-rovumaGold mb-6">Acesso & Horários</h4>
                    
                    <div class="space-y-5 text-sm">
                        
                        <!-- Data Início e Fim -->
                        <div class="flex items-start gap-3">
                            <svg class="w-5 h-5 text-rovumaGold shrink-0 mt-0.5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"></path></svg>
                            <div>
                                <span class="block text-xs uppercase opacity-70">Cronograma</span>
                                <strong class="block">{{ $event->start_date->format('d/m/Y H:i') }}</strong>
                                @if($event->end_date)
                                    <span class="text-xs opacity-70">Até {{ $event->end_date->format('d/m/Y H:i') }}</span>
                                @endif
                            </div>
                        </div>

                        <!-- LOCAL FÍSICO (Se Presencial ou Híbrido) -->
                        @if($event->location)
                            <div class="flex items-start gap-3">
                                <svg class="w-5 h-5 text-rovumaGold shrink-0 mt-0.5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z"></path></svg>
                                <div>
                                    <span class="block text-xs uppercase opacity-70">Local Presencial</span>
                                    <strong class="block">{{ $event->location }}</strong>
                                </div>
                            </div>
                        @endif

                        <!-- LINK ONLINE (Se Online ou Híbrido) -->
                        @if($event->link)
                            <div class="flex items-start gap-3 pt-2 border-t border-white/10">
                                <svg class="w-5 h-5 text-emerald-400 shrink-0 mt-0.5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 6H6a2 2 0 00-2 2v10a2 2 0 002 2h10a2 2 0 002-2v-4M14 4h6m0 0v6m0-6L10 14"></path></svg>
                                <div class="w-full">
                                    <span class="block text-xs uppercase opacity-70">Transmissão Virtual</span>
                                    <a href="{{ $event->link }}" target="_blank" class="mt-2 inline-flex items-center justify-center w-full gap-2 bg-emerald-500 hover:bg-emerald-600 text-white font-bold py-2.5 px-4 rounded-xl text-xs uppercase tracking-wider transition">
                                        Aceder à Reunião Virtual
                                    </a>
                                </div>
                            </div>
                        @endif

                    </div>

                    <!-- BOTÃO DE INSCRIÇÃO OU ESTADO -->
                    <div class="mt-8 pt-6 border-t border-white/10">
                        @if($event->is_completed)
                            <div class="bg-white/10 p-3 rounded-xl text-center text-xs font-bold uppercase text-white/80">
                                Inscrições Encerradas (Evento Concluído)
                            </div>
                        @elseif($event->registration_url)
                            <a href="{{ $event->registration_url }}" target="_blank"
                               class="block w-full text-center bg-rovumaGold hover:bg-white hover:text-rovumaBlue text-white py-3.5 rounded-xl font-black uppercase text-xs tracking-widest transition shadow-lg">
                                Fazer Inscrição Agora
                            </a>
                        @else
                            <div class="bg-white/10 p-3 rounded-xl text-center text-xs font-bold uppercase text-white/80">
                                Entrada Livre
                            </div>
                        @endif
                    </div>
                </div>

                <!-- FICHA TÉCNICA E INSTITUCIONAL -->
                <div class="bg-white p-6 rounded-3xl border border-gray-100 shadow-sm space-y-4">
                    <h4 class="text-xs font-black uppercase tracking-widest text-gray-400">Organização & Responsabilidade</h4>

                    <!-- Unidade Orgânica -->
                    <div>
                        <span class="text-[10px] uppercase font-bold text-gray-400 block">Unidade Promotora</span>
                        <strong class="text-sm text-rovumaBlue font-bold block">
                            {{ $event->organicUnit->name ?? 'Reitoria / Administração Central' }}
                        </strong>
                    </div>

                    <!-- Diretor / Decano -->
                    @if($event->director_name)
                        <div class="pt-3 border-t border-gray-100">
                            <span class="text-[10px] uppercase font-bold text-gray-400 block">Direção / Decano Responsável</span>
                            <strong class="text-sm text-gray-700 block">{{ $event->director_name }}</strong>
                        </div>
                    @endif

                    <!-- Instituição Organizadora / Parceiros -->
                    @if($event->organizing_institution)
                        <div class="pt-3 border-t border-gray-100">
                            <span class="text-[10px] uppercase font-bold text-gray-400 block">Instituição Organizadora / Parceira</span>
                            <strong class="text-sm text-gray-700 block">{{ $event->organizing_institution }}</strong>
                        </div>
                    @endif
                </div>

                <!-- AÇÕES (Imprimir/Partilhar) -->
                <button onclick="window.print()" class="w-full flex items-center justify-center gap-2 border-2 border-gray-200 py-3 rounded-2xl text-xs font-black uppercase tracking-wider text-gray-600 hover:border-rovumaBlue hover:text-rovumaBlue transition">
                    <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 17h2a2 2 0 002-2v-4a2 2 0 00-2-2H5a2 2 0 00-2 2v4a2 2 0 002 2h2m2 4h10a2 2 0 002-2v-3a2 2 0 00-2-2H9a2 2 0 00-2 2v3a2 2 0 002 2zm8-12V5a2 2 0 00-2-2H9a2 2 0 00-2 2v4h10z"></path></svg>
                    Imprimir Ficha do Evento
                </button>

            </aside>

        </div>
    </div>
</x-layouts.app>