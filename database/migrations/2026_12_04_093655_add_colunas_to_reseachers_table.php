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
        Schema::table('researchers', function (Blueprint $table) {
            //
            $table->foreignId('organic_unit_id')->nullable()->constrained('organic_units')->nullOnDelete();
            $table->string('thesis_defense_date')->nullable();
            $table->string('training_university')->nullable();
            $table->string('course')->nullable();
            $table->string('training_country')->nullable();
            $table->string('orcid')->nullable();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('researchers', function (Blueprint $table) {
            //
            $table->dropForeign(['organic_unit_id']);
            $table->dropColumn([
                'organic_unit_id',
                'thesis_defense_date',
                'training_university',
                'course',
                'training_country',
                'orcid',
            ]);
        });
    }
};
