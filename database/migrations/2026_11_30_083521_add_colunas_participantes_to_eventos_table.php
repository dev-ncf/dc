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
            //
            $table->string('province')->nullable();
            $table->unsignedInteger('participants_male')->default(0);
            $table->unsignedInteger('participants_female')->default(0);
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('events', function (Blueprint $table) {
            //
            $table->dropColumn('participants_male');
            $table->dropColumn('participants_female');
            $table->dropColumn('province');
        });
    }
};
