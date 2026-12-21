<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('researchers', function (Blueprint $table) {
            $table->string('status')->default('approved')->after('course'); // approved, pending
            $table->boolean('submitted_via_link')->default(false)->after('status');
        });
    }

    public function down(): void
    {
        Schema::table('researchers', function (Blueprint $table) {
            $table->dropColumn(['status', 'submitted_via_link']);
        });
    }
};