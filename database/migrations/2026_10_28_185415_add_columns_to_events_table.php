<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::table('events', function (Blueprint $table) {
    // 1º Momento: Geral e Organização
            $table->string('event_type')->nullable(); // Palestra, Workshop, etc.
            $table->string('scope')->nullable(); // Local, Regional, Nacional, Internacional
            $table->string('scientific_area')->nullable();
            $table->string('organizing_institution')->nullable();
            $table->string('director_name')->nullable();
            $table->json('professors')->nullable();
            $table->json('students')->nullable();
            $table->json('staff_cta')->nullable();

            // 2º Momento: Pós-Realização
            $table->boolean('is_completed')->default(false); // Evento já realizado?
            $table->json('evidence_photos')->nullable(); // Mínimo 2 fotos
            $table->string('participants_list_pdf')->nullable(); // Opcional PDF
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('events', function (Blueprint $table) {
            //
            $table->dropColumn([
                'event_type',
                'scope',
                'scientific_area',
                'organizing_institution',
                'director_name',
                'professors',
                'students',
                'staff_cta',
                'is_completed',
                'evidence_photos',
                'participants_list_pdf'
            ]);
        });
    }
};
