<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('publication_access_logs', function (Blueprint $table) {
            $table->id();
            $table->foreignId('publication_id')->constrained()->cascadeOnDelete();
            $table->enum('type', ['view', 'download']); // view ou download
            $table->string('country')->nullable();      // Ex: Brasil, Moçambique, Portugal
            $table->string('city')->nullable();         // Ex: São Paulo, Maputo, Lisboa
            $table->string('ip_address', 45)->nullable(); // IPv4 ou IPv6
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('publication_access_logs');
    }
};