<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('courses', function (Blueprint $table) {
            $table->timestamp('finalized_at')->nullable()->after('ponto_situacao_updated_at');
            $table->text('finalization_notes')->nullable()->after('finalized_at');
        });
    }

    public function down(): void
    {
        Schema::table('courses', function (Blueprint $table) {
            $table->dropColumn(['finalized_at', 'finalization_notes']);
        });
    }
};