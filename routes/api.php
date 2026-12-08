<?php

use App\Http\Controllers\Api\RepositoryController;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;

Route::get('/user', function (Request $request) {
    return $request->user();
})->middleware('auth:sanctum');

// Rotas públicas de leitura do Repositório (v1)
Route::prefix('v1')->middleware('throttle:60,1')->group(function () {
    // Árvore de comunidades, sub-comunidades, colecções e anos
    Route::get('/repository/filters', [RepositoryController::class, 'filters']);
    Route::get('/repository/tree', [RepositoryController::class, 'tree']);

    // Listagem, download e detalhe de publicações
    Route::get('/publications', [RepositoryController::class, 'index']);
    Route::get('/publications/{id}/download', [RepositoryController::class, 'download'])
        ->whereNumber('id')
        ->name('api.publications.download');
    Route::get('/publications/{slug}', [RepositoryController::class, 'show'])
        ->name('api.publications.show');
});