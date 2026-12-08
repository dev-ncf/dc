<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('courses', function (Blueprint $table) {
            $table->string('edition', 20)->nullable()->after('name'); // Ex: I, II, III, IV
            $table->string('start_date', 7)->nullable()->after('duration'); // Formato YYYY-MM
            $table->string('end_date', 7)->nullable()->after('start_date'); // Formato YYYY-MM
            $table->string('status', 30)->default('por_iniciar')->after('end_date');
            $table->boolean('is_manual_status')->default(false)->after('status');
            $table->text('ponto_situacao')->nullable()->after('is_manual_status');
            $table->timestamp('ponto_situacao_updated_at')->nullable()->after('ponto_situacao');
        });
    }

    public function down(): void
    {
        Schema::table('courses', function (Blueprint $table) {
            $table->dropColumn([
                'edition',
                'start_date',
                'end_date',
                'status',
                'is_manual_status',
                'ponto_situacao',
                'ponto_situacao_updated_at',
            ]);
        });
    }
};