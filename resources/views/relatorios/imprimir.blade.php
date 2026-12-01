<!DOCTYPE html>
<html lang="pt">
<head>
    <meta charset="UTF-8">
    <title>Relatório de Progresso do Bolsista</title>
    <style>
        @page { size: A4; margin: 18mm; }
        body { font-family: "Times New Roman", Times, serif; font-size: 11.5pt; color: #111; line-height: 1.4; margin: 0; padding: 20px; background: #f3f4f6; }
        .page { max-width: 210mm; margin: 0 auto; background: #fff; padding: 18mm; box-shadow: 0 2px 12px rgba(0,0,0,0.08); }
        .header { text-align: center; margin-bottom: 18px; }
        .header h1 { font-size: 13pt; margin: 0; text-transform: uppercase; }
        .header h2 { font-size: 12pt; margin: 2px 0; text-transform: uppercase; }
        .header p { font-size: 9.5pt; margin: 2px 0 12px; }
        .doc-title { font-size: 12.5pt; font-weight: bold; text-transform: uppercase; margin: 10px 0 4px; text-decoration: underline; }
        .section-title { font-size: 11.5pt; font-weight: bold; margin: 16px 0 6px; text-transform: uppercase; }
        .sub-title { font-size: 11pt; font-weight: bold; margin: 10px 0 6px; }
        table { width: 100%; border-collapse: collapse; margin-bottom: 10px; font-size: 10.5pt; }
        th, td { border: 1px solid #333; padding: 5px 7px; vertical-align: top; text-align: left; }
        th { background: #f5f5f5; font-weight: bold; }
        .center { text-align: center; }
        .box { border: 1px solid #333; padding: 8px 10px; min-height: 55px; white-space: pre-line; }
        .anexos { list-style: none; padding: 0; margin: 6px 0; }
        .anexos li { margin-bottom: 4px; }
        .signature { margin-top: 35px; text-align: center; }
        .no-print { text-align: center; margin-bottom: 15px; }
        .btn-print { background: #003366; color: #fff; border: none; padding: 10px 22px; font-weight: bold; border-radius: 6px; cursor: pointer; font-family: sans-serif; }
        @media print {
            body { background: #fff; padding: 0; }
            .page { box-shadow: none; padding: 0; margin: 0; max-width: 100%; }
            .no-print { display: none; }
        }
    </style>
</head>
<body>
    <div class="no-print">
        <button class="btn-print" onclick="window.print()">Imprimir / Guardar como PDF</button>
    </div>

    @php
        $docente = $relatorio->docente;
        $anexosMarcados = collect($relatorio->anexos ?? [])->pluck('tipo')->all();
    @endphp

    <div class="page">
        <div class="header">
            <img src="{{ asset('images/logo-rovuma.png') }}" alt="Logo da Universidade Rovuma" style="max-height: 60px; margin-bottom: 6px;">
            <h1>UNIVERSIDADE ROVUMA</h1>
            <h2>DIRECÇÃO CIENTÍFICA</h2>
            <p>Campus Universitário de Napipine, e-mail: dc@unirovuma.ac.mz, Nampula, Moçambique</p>

            <div class="doc-title">RELATÓRIO DE PROGRESSO DO BOLSISTA</div>
            <div>
                <strong>Período relatado:</strong>
                {{ $relatorio->periodo_inicio?->format('d/m/Y') }} a {{ $relatorio->periodo_fim?->format('d/m/Y') }}
            </div>
        </div>

        <div class="section-title">I. IDENTIFICAÇÃO DO BOLSISTA</div>
        <table>
            <tr>
                <th style="width: 38%;">Nome completo</th>
                <td>{{ $docente->nome_completo }}</td>
            </tr>
            <tr>
                <th>Unidade Orgânica de origem</th>
                <td>{{ $docente->organicUnit?->name ?? '—' }}</td>
            </tr>
            <tr>
                <th>N.º de Bilhete de Identidade/Passaporte</th>
                <td>{{ $relatorio->bi_passaporte ?? $docente->bi_passaporte ?? '—' }}</td>
            </tr>
            <tr>
                <th>Nível que frequenta</th>
                <td>{{ $docente->nivel_em_curso }}</td>
            </tr>
            <tr>
                <th>Programa/Curso que frequenta</th>
                <td>{{ $docente->curso }}</td>
            </tr>
            <tr>
                <th>Universidade/Instituição de formação</th>
                <td>{{ $docente->instituicao }}</td>
            </tr>
            <tr>
                <th>Província/Estado</th>
                <td>{{ $relatorio->provincia_estado ?? $docente->provincia_estado ?? $docente->cidade }}</td>
            </tr>
            <tr>
                <th>País</th>
                <td>{{ $docente->pais }}</td>
            </tr>
            <tr>
                <th>Entidade que financia a bolsa</th>
                <td>{{ $docente->financiador ?: 'Não especificado' }}</td>
            </tr>
            <tr>
                <th>Vigência da bolsa</th>
                <td>
                    Início: {{ ($relatorio->bolsa_inicio ?? $docente->bolsa_inicio)?->format('d/m/Y') ?? '___/___/20___' }}
                    &nbsp;&nbsp;&nbsp;
                    Fim: {{ ($relatorio->bolsa_fim ?? $docente->bolsa_fim)?->format('d/m/Y') ?? '___/___/20___' }}
                </td>
            </tr>
            <tr>
                <th>Regime da bolsa</th>
                <td>
                    ({{ $docente->regime_bolsa === 'Parcial' ? ' X ' : '   ' }}) Parcial
                    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                    ({{ $docente->regime_bolsa === 'Integral' ? ' X ' : '   ' }}) Integral
                </td>
            </tr>
        </table>

        <div class="section-title">II. RELAÇÃO DE DISCIPLINAS PREVISTAS E FREQUENTADAS NO PERÍODO</div>

        <div class="sub-title">2.1. DISCIPLINAS PREVISTAS NO PERÍODO</div>
        <table>
            <thead>
                <tr>
                    <th rowspan="2" class="center" style="width: 7%;">N.º</th>
                    <th rowspan="2" style="width: 43%;">Nome da disciplina</th>
                    <th colspan="2" class="center" style="width: 22%;">Tipo de disciplina</th>
                    <th rowspan="2">Observações</th>
                </tr>
                <tr>
                    <th class="center">Obrigatória</th>
                    <th class="center">Optativa</th>
                </tr>
            </thead>
            <tbody>
                @forelse(($relatorio->disciplinas_previstas ?? []) as $idx => $disc)
                    <tr>
                        <td class="center">{{ $idx + 1 }}</td>
                        <td>{{ $disc['nome_disciplina'] ?? '' }}</td>
                        <td class="center">{{ ($disc['tipo'] ?? '') === 'Obrigatória' ? 'X' : '' }}</td>
                        <td class="center">{{ ($disc['tipo'] ?? '') === 'Optativa' ? 'X' : '' }}</td>
                        <td>{{ $disc['observacoes'] ?? '' }}</td>
                    </tr>
                @empty
                    <tr><td colspan="5" class="center">Sem disciplinas previstas registadas neste período.</td></tr>
                @endforelse
            </tbody>
        </table>

        <div class="sub-title">2.2. DISCIPLINAS REALIZADAS NO PERÍODO</div>
        <table>
            <thead>
                <tr>
                    <th class="center" style="width: 7%;">N.º</th>
                    <th>Nome da disciplina</th>
                    <th>Nome do Professor</th>
                    <th>Actividades realizadas</th>
                    <th>Resultado</th>
                    <th>Observações</th>
                </tr>
            </thead>
            <tbody>
                @forelse(($relatorio->disciplinas_realizadas ?? []) as $idx => $disc)
                    <tr>
                        <td class="center">{{ $idx + 1 }}</td>
                        <td>{{ $disc['nome_disciplina'] ?? '' }}</td>
                        <td>{{ $disc['nome_professor'] ?? '' }}</td>
                        <td>{{ $disc['actividades_realizadas'] ?? '' }}</td>
                        <td>{{ $disc['resultado'] ?? '' }}</td>
                        <td>{{ $disc['observacoes'] ?? '' }}</td>
                    </tr>
                @empty
                    <tr><td colspan="6" class="center">Sem disciplinas realizadas registadas neste período.</td></tr>
                @endforelse
            </tbody>
        </table>

        <div class="section-title">III. ANDAMENTO DA DISSERTAÇÃO/TESE</div>
        <div class="box">{{ $relatorio->andamento_dissertacao ?: '—' }}</div>

        <div class="section-title">IV. EXAMES REALIZADOS NO PERÍODO</div>
        <div class="box">{{ $relatorio->exames_realizados ?: '—' }}</div>

        <div class="section-title">V. OUTRAS ACTIVIDADES REALIZADAS NO PERÍODO</div>
        <div class="box">{{ $relatorio->outras_actividades ?: '—' }}</div>

        <div class="section-title">VI. CONSTRANGIMENTOS</div>
        <div class="box">{{ $relatorio->constrangimentos ?: '—' }}</div>

        <div class="section-title">VII. ANEXOS</div>
        <ul class="anexos">
            @foreach(\App\Models\RelatorioProgresso::TIPOS_ANEXOS as $key => $label)
                <li>({{ in_array($key, $anexosMarcados, true) ? ' X ' : '   ' }}) {{ $label }}</li>
            @endforeach
        </ul>

        <div class="signature">
            <p>{{ $relatorio->local_assinatura ?: 'Nampula' }}, {{ ($relatorio->submitted_at ?? $relatorio->created_at)->format('d/m/Y') }}</p>
            <br><br>
            <p>_____________________________________________</p>
            <p><strong>{{ $docente->nome_completo }}</strong></p>
        </div>
    </div>
</body>
</html>