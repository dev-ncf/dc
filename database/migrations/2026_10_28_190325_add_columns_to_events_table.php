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
            $table->string('modality')->default('Presencial'); // Presencial, Online, Híbrido
            $table->string('location')->nullable()->change(); // Torna nullable caso seja 100% online
            $table->string('link')->nullable(); // URL da reunião/transmissão
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('events', function (Blueprint $table) {
            //
            $table->dropColumn(['modality', 'link']);
        });
    }
};
