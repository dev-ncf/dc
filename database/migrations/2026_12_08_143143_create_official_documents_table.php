<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('official_documents', function (Blueprint $table) {
            $table->id();
            $table->string('title');
            $table->string('document_number')->nullable(); // Ex: Deliberação n.º 05/2026, Ata n.º 02/2026
            $table->string('category'); // politica, regulamento, ata, deliberacao, despacho, etc.
            $table->foreignId('organic_unit_id')->nullable()->constrained('organic_units')->nullOnDelete();
            $table->text('description')->nullable();
            $table->string('document_file_path');
            $table->unsignedSmallInteger('version_year')->default(date('Y'));
            $table->date('published_at')->nullable();
            $table->boolean('is_active')->default(true);
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('official_documents');
    }
};