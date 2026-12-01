@php
    $item = isset($getRecord) ? $getRecord() : ($record ?? null);
    $start = $startIso ?? ($item?->start_date ? \Carbon\Carbon::parse($item->start_date)->toIso8601String() : null);
    $end = $endIso ?? (($item?->end_date ?? $item?->start_date) ? \Carbon\Carbon::parse($item->end_date ?? $item->start_date)->toIso8601String() : null);
    $completed = $isCompleted ?? (bool) ($item?->is_completed ?? false);
    $compact = $compact ?? isset($getRecord);
@endphp

@once
    <style>
        @keyframes cronoPing {
            0% { transform: scale(1); opacity: 0.75; }
            75%, 100% { transform: scale(2.2); opacity: 0; }
        }
        .crono-ping {
            animation: cronoPing 1.5s cubic-bezier(0, 0, 0.2, 1) infinite;
        }
    </style>
@endonce

<div
    wire:key="crono-{{ md5(($start ?? '') . '|' . ($end ?? '') . '|' . ($completed ? '1' : '0') . '|' . ($compact ? 'c' : 'f')) }}"
    x-data="{
        start: @js($start),
        end: @js($end),
        completed: @js($completed),
        compact: @js($compact),
        titulo: '',
        subtitulo: '',
        tituloCompacto: '',
        relogioCompacto: '',
        mostrarRelogio: false,
        pulsar: false,
        cor: '#64748b',
        bg: 'rgba(100, 116, 139, 0.10)',
        borda: 'rgba(100, 116, 139, 0.25)',
        unidades: [],
        timer: null,
        calcularPartes(ms) {
            const totalSeg = Math.floor(Math.abs(ms) / 1000);
            const d = Math.floor(totalSeg / 86400);
            const h = Math.floor((totalSeg % 86400) / 3600);
            const m = Math.floor((totalSeg % 3600) / 60);
            const s = totalSeg % 60;
            const pad = (n) => String(n).padStart(2, '0');
            return { d, h: pad(h), m: pad(m), s: pad(s) };
        },
        atualizar() {
            if (this.completed) {
                this.titulo = 'Concluído';
                this.subtitulo = 'Relatório pós-realização preenchido';
                this.tituloCompacto = 'Concluído';
                this.mostrarRelogio = false;
                this.pulsar = false;
                this.cor = '#059669';
                this.bg = 'rgba(16, 185, 129, 0.10)';
                this.borda = 'rgba(16, 185, 129, 0.30)';
                return;
            }

            if (!this.start) {
                this.titulo = 'Aguardando Datas';
                this.subtitulo = 'Defina a data de início para ativar o cronómetro';
                this.tituloCompacto = 'Sem data';
                this.mostrarRelogio = false;
                this.pulsar = false;
                this.cor = '#64748b';
                this.bg = 'rgba(100, 116, 139, 0.10)';
                this.borda = 'rgba(100, 116, 139, 0.25)';
                return;
            }

            const agora = Date.now();
            const inicioMs = new Date(this.start).getTime();
            const fimMs = this.end ? new Date(this.end).getTime() : inicioMs;

            let p;
            if (agora < inicioMs) {
                p = this.calcularPartes(inicioMs - agora);
                this.titulo = 'Dentro do Prazo';
                this.subtitulo = 'Contagem regressiva para o início do evento';
                this.tituloCompacto = 'No prazo';
                this.relogioCompacto = (p.d > 0 ? p.d + 'd ' : '') + p.h + ':' + p.m + ':' + p.s;
                this.cor = '#0284c7';
                this.bg = 'rgba(14, 165, 233, 0.10)';
                this.borda = 'rgba(14, 165, 233, 0.30)';
            } else if (agora <= fimMs) {
                p = this.calcularPartes(fimMs - agora);
                this.titulo = 'Em Realização';
                this.subtitulo = 'Evento a decorrer — dentro do prazo';
                this.tituloCompacto = 'Em curso';
                this.relogioCompacto = (p.d > 0 ? p.d + 'd ' : '') + p.h + ':' + p.m + ':' + p.s;
                this.cor = '#d97706';
                this.bg = 'rgba(245, 158, 11, 0.10)';
                this.borda = 'rgba(245, 158, 11, 0.32)';
            } else {
                p = this.calcularPartes(agora - fimMs);
                this.titulo = 'Prazo Expirado — Não Preencheu';
                this.subtitulo = 'O relatório pós-realização tornou-se obrigatório';
                this.tituloCompacto = 'Não preencheu';
                this.relogioCompacto = '+' + (p.d > 0 ? p.d + 'd ' : '') + p.h + ':' + p.m + ':' + p.s;
                this.cor = '#e11d48';
                this.bg = 'rgba(244, 63, 94, 0.10)';
                this.borda = 'rgba(244, 63, 94, 0.32)';
            }

            this.mostrarRelogio = true;
            this.pulsar = true;
            this.unidades = [
                { valor: String(p.d).padStart(2, '0'), label: 'Dias' },
                { valor: p.h, label: 'Horas' },
                { valor: p.m, label: 'Min' },
                { valor: p.s, label: 'Seg' },
            ];
        },
        init() {
            this.atualizar();
            if (!this.completed && this.start) {
                this.timer = setInterval(() => this.atualizar(), 1000);
            }
        },
        destroy() {
            if (this.timer) clearInterval(this.timer);
        }
    }"
>
    @if($compact)
        <!-- MODO COMPACTO (TABELA) -->
        <div
            :style="`display:inline-flex; align-items:center; gap:8px; padding:4px 10px; border-radius:9999px; border:1px solid ${borda}; background:${bg}; color:${cor}; font-size:12px; font-weight:600; white-space:nowrap;`"
        >
            <span style="position:relative; display:inline-flex; align-items:center; justify-content:center; width:8px; height:8px;">
                <span x-show="pulsar" class="crono-ping" :style="`position:absolute; inset:0; border-radius:9999px; background:${cor};`"></span>
                <span :style="`position:relative; width:7px; height:7px; border-radius:9999px; background:${cor};`"></span>
            </span>

            <span x-text="tituloCompacto"></span>

            <span
                x-show="mostrarRelogio"
                x-text="relogioCompacto"
                style="font-family:ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, monospace; font-size:11px; font-weight:700; padding:1px 6px; border-radius:6px; background:rgba(128,128,128,0.12); font-variant-numeric:tabular-nums;"
            ></span>
        </div>
    @else
        <!-- MODO CARTÃO (FORMULÁRIO) -->
        <div
            :style="`display:flex; flex-wrap:wrap; align-items:center; justify-content:space-between; gap:12px; padding:12px 14px; border-radius:12px; border:1px solid ${borda}; background:${bg}; color:${cor};`"
        >
            <div style="display:flex; align-items:center; gap:10px; min-width:0;">
                <span style="position:relative; display:inline-flex; align-items:center; justify-content:center; width:10px; height:10px; flex-shrink:0;">
                    <span x-show="pulsar" class="crono-ping" :style="`position:absolute; inset:0; border-radius:9999px; background:${cor};`"></span>
                    <span :style="`position:relative; width:9px; height:9px; border-radius:9999px; background:${cor};`"></span>
                </span>

                <div style="display:flex; flex-direction:column; gap:2px;">
                    <span x-text="titulo" style="font-size:12px; font-weight:800; letter-spacing:0.04em; text-transform:uppercase; line-height:1.2;"></span>
                    <span x-text="subtitulo" style="font-size:12px; opacity:0.88; line-height:1.3;"></span>
                </div>
            </div>

            <div x-show="mostrarRelogio" style="display:flex; align-items:center; gap:6px;">
                <template x-for="(u, i) in unidades" :key="i">
                    <div
                        :style="`display:flex; flex-direction:column; align-items:center; justify-content:center; min-width:44px; padding:6px 8px; border-radius:8px; background:rgba(128,128,128,0.08); border:1px solid ${borda};`"
                    >
                        <span x-text="u.valor" style="font-family:ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, monospace; font-size:15px; font-weight:800; line-height:1.1; font-variant-numeric:tabular-nums;"></span>
                        <span x-text="u.label" style="font-size:9px; font-weight:700; text-transform:uppercase; opacity:0.75; margin-top:2px; letter-spacing:0.05em;"></span>
                    </div>
                </template>
            </div>
        </div>
    @endif
</div>