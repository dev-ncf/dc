<?php

namespace Database\Seeders;

use App\Models\Collection;
use App\Models\Community;
use App\Models\DocumentType;
use App\Models\OrganicUnit;
use App\Models\SubCommunity;
use Illuminate\Database\Seeder;
use Illuminate\Support\Str;

class RepositoryStructureSeeder extends Seeder
{
    public function run(): void
    {
        // ==========================================================
        // COMUNIDADE 1: DOCUMENTOS NORMATIVOS (Sem sub-comunidades)
        // ==========================================================
        $normativos = Community::updateOrCreate(
            ['number' => 1],
            [
                'name' => 'Documentos normativos',
                'slug' => Str::slug('Documentos normativos'),
                'organic_unit_id' => null,
                'has_subcommunities' => false,
                'is_active' => true,
            ]
        );

        $coleccoesNormativas = [
            ['code' => '1.1', 'name' => 'Regulamentos'],
            ['code' => '1.2', 'name' => 'Deliberações'],
            ['code' => '1.3', 'name' => 'Calendários e Agendas'],
            ['code' => '1.4', 'name' => 'Outros documentos normativos'],
        ];

        foreach ($coleccoesNormativas as $index => $col) {
            $docType = DocumentType::firstOrCreate(['name' => $col['name']]);

            Collection::updateOrCreate(
                [
                    'community_id' => $normativos->id,
                    'sub_community_id' => null,
                    'slug' => Str::slug($col['name']),
                ],
                [
                    'code' => $col['code'],
                    'name' => $col['name'],
                    'document_type_id' => $docType->id,
                    'sort_order' => $index + 1,
                ]
            );
        }

        // ==========================================================
        // COMUNIDADES 2 A 25: UNIDADES ORGÂNICAS E CENTROS
        // ==========================================================
        $unidadesOrganicas = [
            2  => 'Centro de Estudo de Ciências Aplicadas, Inovação e Transferência de Tecnologia',
            3  => 'Centro de Estudo em Governação, Conflitos e Direitos Humanos',
            4  => 'Centro de Estudo em Negócio e Empreendedorismo',
            5  => 'Centro de Estudo em Políticas e Práticas Educativas',
            6  => 'Centro de Estudo em Psicologia Aplicada',
            7  => 'Centro de Estudo em Territórios, Ambiente e Recursos Naturais',
            8  => 'Centro de Estudos Linguísticos e Culturais',
            9  => 'Centro de Prática e Treinamento Desportivo',
            10 => 'Centro de Produção e Processamento de Alimentos',
            11 => 'Escola Superior de Ciências Marinhas e Pescas',
            12 => 'Escola Superior de Comunicação, Artes e Design',
            13 => 'Faculdade de Ciências',
            14 => 'Faculdade de Ciências Alimentares e Agrárias',
            15 => 'Faculdade de Ciências de Desporto',
            16 => 'Faculdade de Ciências Económicas e Empresariais',
            17 => 'Faculdade de Ciências Sociais e Filosofia',
            18 => 'Faculdade de Direito',
            19 => 'Faculdade de Educação e Psicologia',
            20 => 'Faculdade de Engenharia',
            21 => 'Faculdade de Letras',
            22 => 'Instituto Superior de Desenvolvimento Rural e Biociências',
            23 => 'Instituto Superior de Educação Aberta e à Distância',
            24 => 'Instituto Superior de Recursos Naturais e Ambiente',
            25 => 'Instituto Superior de Transportes, Logística e Telecomunicações',
        ];

        $estruturaPadrao = [
            [
                'code' => '1',
                'name' => 'Publicações',
                'collections' => [
                    ['code' => '1.1', 'name' => 'Livros'],
                    ['code' => '1.2', 'name' => 'Manuais'],
                    ['code' => '1.3', 'name' => 'Capítulos de livros'],
                    ['code' => '1.4', 'name' => 'Artigos'],
                    ['code' => '1.5', 'name' => 'Outras publicações'],
                ],
            ],
            [
                'code' => '2',
                'name' => 'Trabalhos de conclusão de curso',
                'collections' => [
                    ['code' => '2.1', 'name' => 'Monografias'],
                    ['code' => '2.2', 'name' => 'Dissertações'],
                    ['code' => '2.3', 'name' => 'Teses'],
                    ['code' => '2.4', 'name' => 'Outros trabalhos de conclusão de curso'],
                ],
            ],
            [
                'code' => '3',
                'name' => 'Comunicações orais',
                'collections' => [
                    ['code' => '3.1', 'name' => 'Conferência'],
                    ['code' => '3.2', 'name' => 'Congresso'],
                    ['code' => '3.3', 'name' => 'Simpósio'],
                    ['code' => '3.4', 'name' => 'Colóquio'],
                    ['code' => '3.5', 'name' => 'Seminário'],
                    ['code' => '3.6', 'name' => 'Workshop'],
                    ['code' => '3.7', 'name' => 'Mesa-Redonda'],
                    ['code' => '3.8', 'name' => 'Jornadas Científicas'],
                    ['code' => '3.9', 'name' => 'Outras comunicações orais'],
                ],
            ],
            [
                'code' => '4',
                'name' => 'Linhas de pesquisa',
                'collections' => [
                    ['code' => '4.1', 'name' => 'Linhas de pesquisa'],
                ],
            ],
        ];

        foreach ($unidadesOrganicas as $number => $nomeComunidade) {
            // Tenta associar a OrganicUnit existente pelo nome (ou cria, se preferir)
            $organicUnit = OrganicUnit::where('name', $nomeComunidade)->first();

            $community = Community::updateOrCreate(
                ['number' => $number],
                [
                    'name' => $nomeComunidade,
                    'slug' => Str::slug($nomeComunidade),
                    'organic_unit_id' => $organicUnit?->id,
                    'has_subcommunities' => true,
                    'is_active' => true,
                ]
            );

            foreach ($estruturaPadrao as $subIndex => $subData) {
                $subCommunity = SubCommunity::updateOrCreate(
                    [
                        'community_id' => $community->id,
                        'slug' => Str::slug($subData['name']),
                    ],
                    [
                        'code' => $subData['code'],
                        'name' => $subData['name'],
                        'sort_order' => $subIndex + 1,
                    ]
                );

                foreach ($subData['collections'] as $colIndex => $colData) {
                    $docType = DocumentType::firstOrCreate(['name' => $colData['name']]);

                    Collection::updateOrCreate(
                        [
                            'community_id' => $community->id,
                            'sub_community_id' => $subCommunity->id,
                            'slug' => Str::slug($colData['name']),
                        ],
                        [
                            'code' => $colData['code'],
                            'name' => $colData['name'],
                            'document_type_id' => $docType->id,
                            'sort_order' => $colIndex + 1,
                        ]
                    );
                }
            }
        }
    }
}