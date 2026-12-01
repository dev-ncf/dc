<?php

use App\Models\DocenteEmFormacao;
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        $docenteTable = (new DocenteEmFormacao())->getTable();

        Schema::table($docenteTable, function (Blueprint $table) {
            $table->foreignId('user_id')->nullable()->after('id')->constrained()->nullOnDelete();
            $table->string('bi_passaporte')->nullable()->after('nome_completo');
            $table->string('provincia_estado')->nullable()->after('pais');
            $table->date('bolsa_inicio')->nullable()->after('ano_inicio');
            $table->date('bolsa_fim')->nullable()->after('ano_previsao_fim');
            $table->enum('periodicidade_relatorio', ['trimestral', 'semestral', 'anual'])
                ->default('semestral')
                ->after('possui_contrato');
        });

        Schema::create('relatorios_progresso', function (Blueprint $table) use ($docenteTable) {
            $table->id();
            $table->foreignId('docente_em_formacao_id')
                ->constrained($docenteTable)
                ->cascadeOnDelete();

            // Período relatado
            $table->date('periodo_inicio');
            $table->date('periodo_fim');
            $table->unsignedInteger('numero_sequencial')->default(1);

            // I. Snapshot de Identificação do Bolsista (pré-preenchido do perfil)
            $table->string('bi_passaporte')->nullable();
            $table->string('provincia_estado')->nullable();
            $table->date('bolsa_inicio')->nullable();
            $table->date('bolsa_fim')->nullable();

            // II. Disciplinas (2.1 Previstas e 2.2 Realizadas)
            $table->json('disciplinas_previstas')->nullable();
            $table->json('disciplinas_realizadas')->nullable();

            // III, IV, V e VI
            $table->longText('andamento_dissertacao')->nullable();
            $table->longText('exames_realizados')->nullable();
            $table->longText('outras_actividades')->nullable();
            $table->longText('constrangimentos')->nullable();

            // VII. Anexos (tipo + ficheiro comprovativo)
            $table->json('anexos')->nullable();

            // Local, Data e Estado da Submissão
            $table->string('local_assinatura')->nullable();
            $table->enum('status', ['rascunho', 'submetido', 'aprovado', 'devolvido'])
                ->default('rascunho');
            $table->text('parecer_direccao')->nullable();
            $table->timestamp('submitted_at')->nullable();
            $table->timestamp('reviewed_at')->nullable();
            $table->foreignId('reviewed_by')->nullable()->constrained('users')->nullOnDelete();

            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('relatorios_progresso');

        $docenteTable = (new DocenteEmFormacao())->getTable();
        Schema::table($docenteTable, function (Blueprint $table) {
            $table->dropConstrainedForeignId('user_id');
            $table->dropColumn([
                'bi_passaporte',
                'provincia_estado',
                'bolsa_inicio',
                'bolsa_fim',
                'periodicidade_relatorio',
            ]);
        });
    }
};