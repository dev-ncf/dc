<?php

namespace App\Services;

use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Cache;

class GeoLocationService
{
    public static function getLocation(?string $ip): array
    {
        // Verifica se é ambiente local / rede privada
        $isLocal = !$ip || in_array($ip, ['127.0.0.1', '::1']) || str_starts_with($ip, '192.168.') || str_starts_with($ip, '10.');

        
        $url = $isLocal 
            ? "http://ip-api.com/json/?fields=status,country,city" 
            : "http://ip-api.com/json/{$ip}?fields=status,country,city";

        $cacheKey = "ip_geo_" . ($isLocal ? 'localhost_dev' : $ip);

        return Cache::remember($cacheKey, 86400, function () use ($url) {
            try {
                $response = Http::timeout(4)->get($url);

                if ($response->successful() && $response->json('status') === 'success') {
                    return [
                        'country' => $response->json('country'),
                        'city'    => $response->json('city'),
                    ];
                }
            } catch (\Throwable $e) {
                report($e);
            }

            return [
                'country' => 'Desconhecido',
                'city'    => 'Desconhecido',
            ];
        });
    }
}