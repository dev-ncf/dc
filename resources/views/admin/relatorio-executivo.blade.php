<!DOCTYPE html>
<html lang="pt">
<head>
    <meta charset="UTF-8">
    <title>Relatório Estatístico Executivo – UniRovuma</title>
    <style>
        @page { size: A4; margin: 16mm; }
        body { font-family: Arial, sans-serif; color: #1e293b; font-size: 10.5pt; margin: 0; padding: 20px; background: #f1f5f9; }
        .page { max-width: 210mm; margin: 0 auto; background: #fff; padding: 16mm; box-shadow: 0 2px 10px rgba(0,0,0,0.08); }
        .top { text-align: center; border-bottom: 3px solid #003366; padding-bottom: 12px; margin-bottom: 18px; }
        .top h1 { margin: 0; color: #003366; font-size: 14pt; text-transform: uppercase; }
        .top p { margin: 4px 0 0; font-size: 9.5pt; color: #475569; }
        .meta { display: flex; justify-content: space-between; font-size: 9.5pt; background: #f8fafc; padding: 8px 12px; border: 1px solid #e2e8f0; margin-bottom: 16px; }
        .kpis { display: grid; grid-template-columns: repeat(4, 1fr); gap: 10px; margin-bottom: 20px; }
        .kpi { border: 1px solid #cbd5e1; border-top: 3px solid #d97706; padding: 10px; text-align: center; }
        .kpi strong { display: block; font-size: 16pt; color: #003366; }
        .kpi span { font-size: 8.5pt; text-transform: uppercase; color: #64748b; }
        h2 { font-size: 11pt; color: #003366; text-transform: uppercase; border-left: 4px solid #d97706; padding-left: 8px; margin: 18px 0 8px; }
        table { width: 100%; border-collapse: collapse; margin-bottom: 14px; font-size: 9.5pt; }
        th, td { border: 1px solid #cbd5e1; padding: 6px 8px; text-align: left; }
        th { background: #003366; color: #fff; }
        .num { text-align: right; font-weight: bold; }
        .no-print { text-align: center; margin-bottom: 14px; }
        .btn { background: #003366; color: #fff; border: none; padding: 10px 20px; border-radius: 6px; font-weight: bold; cursor: pointer; }
        @media print { body { background: #fff; padding: 0; } .page { box-shadow: none; padding: 0; } .no-print { display: none; } }
    </style>
</head>
<body>
    <div class="no-print">
        <button class="btn" onclick="window.print()">Imprimir / Guardar PDF</button>
    </div>

    <div class="page">
        <div class="top">
            <h1>Universidade Rovuma — Direcção Científica</h1>
            <p>Relatório Estatístico Executivo de Produção Científica, Eventos e Formação</p>
        </div>

        <div class="meta">
            <div><strong>Ano:</strong> {{ $year ?: 'Todos os anos' }}</div>
            <div><strong>Unidade:</strong> {{ $unitName }}</div>
            <div><strong>Emitido em:</strong> {{ now()->format('d/m/Y H:i') }}</div>
        </div>

        <div class="kpis">
            <div class="kpi">
                <strong>{{ $publications->count() }}</strong>
                <span>Publicações</span>
            </div>
            <div class="kpi">
                <strong>{{ $events->count() }}</strong>
                <span>Eventos</span>
            </div>
            <div class="kpi">
                <strong>{{ $events->sum('participants_male') + $events->sum('participants_female') }}</strong>
                <span>Participantes</span>
            </div>
            <div class="kpi">
                <strong>{{ $docentes->count() }}</strong>
                <span>Bolsistas</span>
            </div>
        </div>

        <h2>1. Produção Científica por Tipo / Colecção</h2>
        <table>
            <thead><tr><th>Tipo / Colecção</th><th class="num">Total</th><th class="num">Aprovadas</th></tr></thead>
            <tbody>
                @foreach($publications->groupBy(fn($p) => $p->collection?->name ?? $p->documentType?->name ?? 'Outros') as $tipo => $grupo)
                    <tr>
                        <td>{{ $tipo }}</td>
                        <td class="num">{{ $grupo->count() }}</td>
                        <td class="num">{{ $grupo->whereIn('status', ['approved', 'published'])->count() }}</td>
                    </tr>
                @endforeach
            </tbody>
        </table>

        <h2>2. Eventos Científicos e Participação por Género</h2>
        <table>
            <thead><tr><th>Tipologia</th><th class="num">Eventos</th><th class="num">Realizados</th><th class="num">Homens</th><th class="num">Mulheres</th><th class="num">Total Part.</th></tr></thead>
            <tbody>
                @foreach($events->groupBy('event_type') as $tipo => $grupo)
                    @php
                        $m = $grupo->sum('participants_male');
                        $f = $grupo->sum('participants_female');
                    @endphp
                    <tr>
                        <td>{{ $tipo }}</td>
                        <td class="num">{{ $grupo->count() }}</td>
                        <td class="num">{{ $grupo->where('is_completed', true)->count() }}</td>
                        <td class="num">{{ $m }}</td>
                        <td class="num">{{ $f }}</td>
                        <td class="num">{{ $m + $f }}</td>
                    </tr>
                @endforeach
            </tbody>
        </table>

        <h2>3. Docentes em Formação e Relatórios de Progresso</h2>
        <table>
            <thead><tr><th>Nível em Curso</th><th class="num">Masculino</th><th class="num">Feminino</th><th class="num">Total</th></tr></thead>
            <tbody>
                @foreach(['Mestrado', 'Doutorado', 'Pós-doutorado'] as $nivel)
                    @php $g = $docentes->where('nivel_em_curso', $nivel); @endphp
                    <tr>
                        <td>{{ $nivel }}</td>
                        <td class="num">{{ $g->where('sexo', 'Masculino')->count() }}</td>
                        <td class="num">{{ $g->where('sexo', 'Feminino')->count() }}</td>
                        <td class="num">{{ $g->count() }}</td>
                    </tr>
                @endforeach
            </tbody>
        </table>

        <p style="font-size: 9.5pt;">
            <strong>Relatórios de Bolsistas:</strong>
            {{ $relatorios->where('status', 'aprovado')->count() }} Aprovados •
            {{ $relatorios->where('status', 'submetido')->count() }} Aguardando Revisão •
            {{ $relatorios->where('status', 'devolvido')->count() }} Devolvidos.
        </p>
    </div>
</body>
</html>