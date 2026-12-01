<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        // 1. Primeiro nível: Comunidades (25 no total)
        Schema::create('communities', function (Blueprint $table) {
            $table->id();
            $table->unsignedInteger('number')->unique(); // 1 a 25
            $table->string('name');
            $table->string('slug')->unique();
            $table->text('description')->nullable();
            // Liga às 24 unidades orgânicas existentes (null para Documentos normativos)
            $table->foreignId('organic_unit_id')->nullable()->constrained()->nullOnDelete();
            $table->boolean('has_subcommunities')->default(true);
            $table->boolean('is_active')->default(true);
            $table->timestamps();
        });

        // 2. Segundo nível: Sub-comunidades
        Schema::create('sub_communities', function (Blueprint $table) {
            $table->id();
            $table->foreignId('community_id')->constrained()->cascadeOnDelete();
            $table->string('code', 10)->nullable(); // Ex: "1", "2", "3", "4"
            $table->string('name');
            $table->string('slug');
            $table->unsignedInteger('sort_order')->default(0);
            $table->timestamps();

            $table->unique(['community_id', 'slug']);
        });

        // 3. Terceiro nível: Colecções
        Schema::create('collections', function (Blueprint $table) {
            $table->id();
            $table->foreignId('community_id')->constrained()->cascadeOnDelete();
            // Nullable porque a Comunidade 1 (Documentos normativos) não tem sub-comunidade
            $table->foreignId('sub_community_id')->nullable()->constrained('sub_communities')->cascadeOnDelete();
            // Opcional: mapeamento automático para DocumentType existente
            $table->foreignId('document_type_id')->nullable()->constrained()->nullOnDelete();
            $table->string('code', 15)->nullable(); // Ex: "1.1", "2.3", "3.9"
            $table->string('name');
            $table->string('slug');
            $table->unsignedInteger('sort_order')->default(0);
            $table->timestamps();

            $table->index(['community_id', 'sub_community_id']);
        });

        // 4. Atualizar tabela publications
        Schema::table('publications', function (Blueprint $table) {
            $table->foreignId('community_id')->nullable()->after('id')->constrained()->nullOnDelete();
            $table->foreignId('sub_community_id')->nullable()->after('community_id')->constrained('sub_communities')->nullOnDelete();
            $table->foreignId('collection_id')->nullable()->after('sub_community_id')->constrained()->nullOnDelete();
        });
    }

    public function down(): void
    {
        Schema::table('publications', function (Blueprint $table) {
            $table->dropConstrainedForeignId('collection_id');
            $table->dropConstrainedForeignId('sub_community_id');
            $table->dropConstrainedForeignId('community_id');
        });

        Schema::dropIfExists('collections');
        Schema::dropIfExists('sub_communities');
        Schema::dropIfExists('communities');
    }
};