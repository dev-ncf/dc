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
            $table->text('partners')->nullable()->after('organizing_institution'); // Parceiros
            $table->text('results_obtained')->nullable()->after('is_completed');    // Resultados obtidos
            $table->text('main_constraints')->nullable()->after('results_obtained'); // Constrangimentos
        });
    }

    public function down(): void
    {
        Schema::table('events', function (Blueprint $table) {
            //
            $table->dropColumn(['partners', 'results_obtained', 'main_constraints']);
        });
    }
};
