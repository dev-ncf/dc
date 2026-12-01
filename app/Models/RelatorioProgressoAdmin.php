<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class RelatorioProgressoAdmin extends Model
{
    protected $table = 'relatorios_progresso';

    protected $fillable = [
        'docente_em_formacao_id',
        'periodo_inicio',
        'periodo_fim',
        'numero_sequencial',
        'bi_passaporte',
        'provincia_estado',
        'bolsa_inicio',
        'bolsa_fim',
        'disciplinas_previstas',
        'disciplinas_realizadas',
        'andamento_dissertacao',
        'exames_realizados',
        'outras_actividades',
        'constrangimentos',
        'anexos',
        'local_assinatura',
        'status',
        'parecer_direccao',
        'submitted_at',
        'reviewed_at',
        'reviewed_by',
    ];

    protected $casts = [
        'periodo_inicio' => 'date',
        'periodo_fim' => 'date',
        'bolsa_inicio' => 'date',
        'bolsa_fim' => 'date',
        'submitted_at' => 'datetime',
        'reviewed_at' => 'datetime',
        'disciplinas_previstas' => 'array',
        'disciplinas_realizadas' => 'array',
        'anexos' => 'array',
    ];

    public const TIPOS_ANEXOS = [
        'historico_escolar' => 'Histórico Escolar',
        'artigo_primeira_pagina' => 'Cópia da primeira página do artigo publicado',
        'capitulo_primeira_pagina' => 'Cópia da primeira página do capítulo de livro publicado',
        'capa_livro' => 'Cópia da capa do livro publicado',
        'certificado_participacao_evento' => 'Certificado de participação em evento',
        'certificado_organizacao_evento' => 'Certificado de organização de evento',
    ];

    public function docente(): BelongsTo
    {
        return $this->belongsTo(DocenteEmFormacao::class, 'docente_em_formacao_id');
    }

    public function reviewer(): BelongsTo
    {
        return $this->belongsTo(User::class, 'reviewed_by');
    }
}