<?php

namespace App\Filament\Resources;

use App\Filament\Resources\PublicationResource\Pages;
use App\Models\Collection;
use App\Models\Community;
use App\Models\Course;
use App\Models\Publication;
use App\Models\SubCommunity;
use Filament\Forms;
use Filament\Forms\Form;
use Filament\Forms\Get;
use Filament\Forms\Set;
use Filament\Resources\Resource;
use Filament\Tables;
use Filament\Tables\Table;
use Illuminate\Support\Str;

class PublicationResource extends BaseResource
{
    protected static ?string $model = Publication::class;

    protected static ?string $navigationIcon = 'heroicon-o-document-text';
    protected static ?string $navigationGroup = 'PRODUÇÃO CIENTÍFICA';
    protected static ?string $label = 'Publicação';
    protected static ?string $pluralLabel = 'Publicações';
    protected static ?int $navigationSort = 5;

    /**
     * Auxiliar para identificar o nome da colecção selecionada
     */
    protected static function selectedCollectionName(Get $get): string
    {
        $collectionId = $get('collection_id');
        if (! $collectionId) {
            return '';
        }

        return strtolower(Collection::find($collectionId)?->name ?? '');
    }

    public static function form(Form $form): Form
    {
        return $form->schema([
            Forms\Components\Tabs::make('Metadados da Publicação')
                ->tabs([

                    // ==========================================
                    // ABA 1: IDENTIFICAÇÃO E ENQUADRAMENTO (3 NÍVEIS)
                    // ==========================================
                    Forms\Components\Tabs\Tab::make('Identificação da Obra')
                        ->icon('heroicon-o-identification')
                        ->schema([
                            Forms\Components\TextInput::make('title')
                                ->label('Título do Trabalho / Artigo / Documento')
                                ->required()
                                ->columnSpanFull()
                                ->live(onBlur: true)
                                ->afterStateUpdated(fn ($state, Set $set) => $set('slug', Str::slug($state))),

                            Forms\Components\TextInput::make('slug')
                                ->label('Slug (URL Amigável)')
                                ->disabled()
                                ->dehydrated()
                                ->required(),

                            // NÍVEL 1: COMUNIDADE
                            Forms\Components\Select::make('community_id')
                                ->label('1. Comunidade (Unidade / Normativos)')
                                ->options(fn () => Community::orderBy('number')->pluck('name', 'id'))
                                ->searchable()
                                ->preload()
                                ->live()
                                ->afterStateUpdated(function ($state, Set $set) {
                                    $set('sub_community_id', null);
                                    $set('collection_id', null);
                                    $set('document_type_id', null);

                                    // Sincroniza automaticamente a Unidade Orgânica na Aba 2
                                    $community = Community::find($state);
                                    $set('organic_unit_id', $community?->organic_unit_id);
                                    $set('course_id', null);
                                })
                                ->required(),

                            // NÍVEL 2: SUB-COMUNIDADE (Oculta se for Documentos normativos)
                            Forms\Components\Select::make('sub_community_id')
                                ->label('2. Sub-comunidade')
                                ->options(function (Get $get) {
                                    $communityId = $get('community_id');
                                    if (! $communityId) {
                                        return [];
                                    }

                                    return SubCommunity::where('community_id', $communityId)
                                        ->orderBy('sort_order')
                                        ->pluck('name', 'id');
                                })
                                ->live()
                                ->hidden(function (Get $get) {
                                    $communityId = $get('community_id');
                                    if (! $communityId) {
                                        return true;
                                    }

                                    return ! Community::find($communityId)?->has_subcommunities;
                                })
                                ->required(function (Get $get) {
                                    $communityId = $get('community_id');
                                    return (bool) Community::find($communityId)?->has_subcommunities;
                                })
                                ->afterStateUpdated(function (Set $set) {
                                    $set('collection_id', null);
                                    $set('document_type_id', null);
                                }),

                            // NÍVEL 3: COLECÇÃO
                            Forms\Components\Select::make('collection_id')
                                ->label('3. Colecção (Tipo de Produto)')
                                ->options(function (Get $get) {
                                    $communityId = $get('community_id');
                                    if (! $communityId) {
                                        return [];
                                    }

                                    $community = Community::find($communityId);
                                    if (! $community) {
                                        return [];
                                    }

                                    if (! $community->has_subcommunities) {
                                        return Collection::where('community_id', $communityId)
                                            ->whereNull('sub_community_id')
                                            ->orderBy('sort_order')
                                            ->pluck('name', 'id');
                                    }

                                    $subId = $get('sub_community_id');
                                    if (! $subId) {
                                        return [];
                                    }

                                    return Collection::where('sub_community_id', $subId)
                                        ->orderBy('sort_order')
                                        ->pluck('name', 'id');
                                })
                                ->live()
                                ->disabled(fn (Get $get) => ! $get('community_id'))
                                ->afterStateUpdated(function ($state, Set $set) {
                                    // Mantém document_type_id sincronizado por retrocompatibilidade
                                    $collection = Collection::find($state);
                                    $set('document_type_id', $collection?->document_type_id);
                                })
                                ->required(),

                            // Mantido oculto e sincronizado com a Colecção
                            Forms\Components\Hidden::make('document_type_id')
                                ->dehydrated(),

                            Forms\Components\Select::make('knowledge_area_id')
                                ->label('Área Científica')
                                ->relationship('knowledgeArea', 'name')
                                ->searchable()
                                ->preload()
                                ->required(function (Get $get) {
                                    // Opcional para Documentos Normativos
                                    $community = Community::find($get('community_id'));
                                    return $community?->has_subcommunities ?? true;
                                }),

                            Forms\Components\TextInput::make('publication_year')
                                ->label('Ano de Publicação')
                                ->numeric()
                                ->default(now()->year)
                                ->required(),

                            Forms\Components\TextInput::make('issuing_institution')
                                ->label('Instituição de Vínculo / Origem')
                                ->default('Universidade Rovuma')
                                ->required(),
                        ])->columns(2),

                    // ==========================================
                    // ABA 2: AUTORIA E VÍNCULO ACADÉMICO
                    // ==========================================
                    Forms\Components\Tabs\Tab::make('Autoria e Vínculo')
                        ->icon('heroicon-o-user-group')
                        ->schema([
                            Forms\Components\TextInput::make('author_name')
                                ->label('Nome do Autor Principal / Órgão Emissor')
                                ->placeholder('Ex: Macuácua, Alberto (ou Reitoria / Conselho Universitário)')
                                ->required(),

                            Forms\Components\Select::make('author_degree')
                                ->label('Habilitações Literárias')
                                ->options([
                                    'Licenciatura' => 'Licenciatura',
                                    'Mestrado' => 'Mestrado',
                                    'Doutoramento' => 'Doutoramento',
                                    'Pós-Doutoramento' => 'Pós-Doutoramento',
                                    'Outro' => 'Outro',
                                ])
                                ->default('Licenciatura')
                                ->hidden(fn (Get $get) => Community::find($get('community_id'))?->has_subcommunities === false)
                                ->required(fn (Get $get) => Community::find($get('community_id'))?->has_subcommunities !== false),

                            Forms\Components\TextInput::make('advisor_name')
                                ->label('Orientador (aplicável para Monografias, Dissertações e Teses)')
                                ->hidden(fn (Get $get) => Community::find($get('community_id'))?->has_subcommunities === false),

                            Forms\Components\Select::make('organic_unit_id')
                                ->label('Unidade Orgânica')
                                ->relationship('organicUnit', 'name')
                                ->searchable()
                                ->preload()
                                ->live()
                                ->nullable()
                                ->helperText('Preenchido automaticamente pela Comunidade, quando aplicável.'),

                            Forms\Components\Select::make('course_id')
                                ->label('Curso / Departamento')
                                ->options(fn (Get $get) => Course::where('organic_unit_id', $get('organic_unit_id'))->pluck('name', 'id'))
                                ->searchable()
                                ->preload()
                                ->hidden(fn (Get $get) => ! $get('organic_unit_id'))
                                ->nullable(),
                        ])->columns(2),

                    // ==========================================
                    // ABA 3: METADADOS ESPECÍFICOS (Tabelas 7.1, 7.2 e 7.3)
                    // ==========================================
                    Forms\Components\Tabs\Tab::make('Indexação e Veiculação')
                        ->icon('heroicon-o-globe-alt')
                        ->schema([
                            Forms\Components\TextInput::make('publication_country')
                                ->label('País de Publicação')
                                ->default('Moçambique')
                                ->required(),

                            Forms\Components\TextInput::make('url')
                                ->label('Link Web da Publicação')
                                ->url()
                                ->placeholder('https://doi.org/... ou https://scielo.org/...'),

                            Forms\Components\TextInput::make('doi')
                                ->label('Número DOI')
                                ->placeholder('Ex: 10.xxxx/xxxxx'),

                            // --- ARTIGO CIENTÍFICO ---
                            Forms\Components\Section::make('Metadados da Revista Científica (Tabela 7.3)')
                                ->icon('heroicon-o-newspaper')
                                ->visible(fn (Get $get) => str_contains(static::selectedCollectionName($get), 'artigo'))
                                ->schema([
                                    Forms\Components\TextInput::make('journal_name')
                                        ->label('Nome da Revista')
                                        ->required(fn (Get $get) => str_contains(static::selectedCollectionName($get), 'artigo')),

                                    Forms\Components\TextInput::make('volume_issue')
                                        ->label('Edição e Ano de Publicação (Volume / N.º / Páginas)')
                                        ->placeholder('Ex: Vol. 3, N.º 1, pp. 15-28 (2025)')
                                        ->required(fn (Get $get) => str_contains(static::selectedCollectionName($get), 'artigo')),

                                    Forms\Components\TextInput::make('issn')
                                        ->label('Número de ISSN')
                                        ->placeholder('Ex: 2410-1234'),
                                ])->columns(3),

                            // --- CAPÍTULO DE LIVRO ---
                            Forms\Components\Section::make('Metadados da Obra Coletiva (Tabela 7.2)')
                                ->icon('heroicon-o-bookmark')
                                ->visible(function (Get $get) {
                                    $name = static::selectedCollectionName($get);
                                    return str_contains($name, 'capítulo') || str_contains($name, 'capitulo');
                                })
                                ->schema([
                                    Forms\Components\TextInput::make('book_title')
                                        ->label('Título do Livro Mãe (Onde saiu o capítulo)')
                                        ->columnSpanFull()
                                        ->required(function (Get $get) {
                                            $name = static::selectedCollectionName($get);
                                            return str_contains($name, 'capítulo') || str_contains($name, 'capitulo');
                                        }),
                                ]),

                            // --- LIVROS, MANUAIS E CAPÍTULOS ---
                            Forms\Components\Section::make('Editora e ISBN (Livros, Manuais e Capítulos)')
                                ->icon('heroicon-o-book-open')
                                ->visible(function (Get $get) {
                                    $name = static::selectedCollectionName($get);
                                    return str_contains($name, 'livro')
                                        || str_contains($name, 'manual')
                                        || str_contains($name, 'manuais')
                                        || str_contains($name, 'capítulo')
                                        || str_contains($name, 'capitulo');
                                })
                                ->schema([
                                    Forms\Components\TextInput::make('publisher')
                                        ->label('Editora / Chancela')
                                        ->placeholder('Ex: Editora Universitária Rovuma'),

                                    Forms\Components\TextInput::make('isbn')
                                        ->label('Número de ISBN')
                                        ->placeholder('Ex: 978-989-xxx-xxx-x'),
                                ])->columns(2),
                        ])->columns(3),

                    // ==========================================
                    // ABA 4: RESUMO, FICHEIRO E ESTADO
                    // ==========================================
                    Forms\Components\Tabs\Tab::make('Conteúdo e Ficheiro')
                        ->icon('heroicon-o-arrow-up-tray')
                        ->schema([
                            Forms\Components\Textarea::make('abstract')
                                ->label('Resumo / Descrição')
                                ->rows(5)
                                ->required()
                                ->columnSpanFull(),

                            Forms\Components\TagsInput::make('keywords')
                                ->label('Palavras-chave')
                                ->placeholder('Adicionar palavra e pressionar Enter')
                                ->columnSpanFull(),

                            Forms\Components\FileUpload::make('file_path')
                                ->label('Documento PDF (Máx. 20MB)')
                                ->directory('repository')
                                ->acceptedFileTypes(['application/pdf'])
                                ->maxSize(20480)
                                ->required(fn (string $operation) => $operation === 'create')
                                ->columnSpan(2),

                            Forms\Components\Select::make('status')
                                ->label('Estado da Validação')
                                ->options([
                                    'pending' => 'Pendente',
                                    'approved' => 'Aprovado',
                                    'rejected' => 'Rejeitado',
                                ])
                                ->default('pending')
                                ->required(),
                        ])->columns(3),

                ])->columnSpanFull(),
        ]);
    }

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                Tables\Columns\TextColumn::make('title')
                    ->label('Título')
                    ->searchable()
                    ->limit(35)
                    ->tooltip(fn (Publication $record): string => $record->title),

                Tables\Columns\TextColumn::make('author_name')
                    ->label('Autor')
                    ->description(fn (Publication $record): string => $record->author_degree ?? 'Não especificado')
                    ->searchable(),

                Tables\Columns\TextColumn::make('community.name')
                    ->label('Comunidade')
                    ->limit(25)
                    ->tooltip(fn (Publication $record): string => $record->community?->name ?? '')
                    ->sortable(),

                Tables\Columns\TextColumn::make('subCommunity.name')
                    ->label('Sub-comunidade')
                    ->placeholder('—')
                    ->toggleable(isToggledHiddenByDefault: true),

                Tables\Columns\TextColumn::make('collection.name')
                    ->label('Colecção')
                    ->badge()
                    ->color('info')
                    ->sortable(),

                Tables\Columns\TextColumn::make('publication_year')
                    ->label('Ano')
                    ->sortable(),

                Tables\Columns\TextColumn::make('status')
                    ->label('Estado')
                    ->badge()
                    ->color(fn (string $state): string => match ($state) {
                        'approved' => 'success',
                        'rejected' => 'danger',
                        default => 'warning',
                    })
                    ->formatStateUsing(fn (string $state): string => match ($state) {
                        'approved' => 'Aprovado',
                        'rejected' => 'Rejeitado',
                        default => 'Pendente',
                    }),
            ])
            ->filters([
                Tables\Filters\SelectFilter::make('community_id')
                    ->label('Comunidade')
                    ->options(fn () => Community::orderBy('number')->pluck('name', 'id'))
                    ->searchable(),

                Tables\Filters\SelectFilter::make('sub_community_id')
                    ->label('Sub-comunidade')
                    ->options(fn () => SubCommunity::select('name')->distinct()->pluck('name', 'name')->toArray())
                    ->query(function ($query, array $data) {
                        if (! empty($data['value'])) {
                            $query->whereHas('subCommunity', fn ($q) => $q->where('name', $data['value']));
                        }
                    }),

                Tables\Filters\SelectFilter::make('collection_name')
                    ->label('Colecção')
                    ->options(fn () => Collection::select('name')->distinct()->pluck('name', 'name')->toArray())
                    ->query(function ($query, array $data) {
                        if (! empty($data['value'])) {
                            $query->whereHas('collection', fn ($q) => $q->where('name', $data['value']));
                        }
                    }),

                Tables\Filters\SelectFilter::make('status')
                    ->label('Estado de Validação')
                    ->options([
                        'pending' => 'Pendente',
                        'approved' => 'Aprovado',
                        'rejected' => 'Rejeitado',
                    ]),

                Tables\Filters\SelectFilter::make('publication_year')
                    ->label('Ano de Publicação')
                    ->options(fn () => Publication::distinct()->orderByDesc('publication_year')->pluck('publication_year', 'publication_year')->toArray()),
            ])
            ->actions([
                Tables\Actions\Action::make('aprovar')
                    ->label('Aprovar')
                    ->icon('heroicon-o-check-circle')
                    ->color('success')
                    ->action(fn (Publication $record) => $record->update(['status' => 'approved']))
                    ->requiresConfirmation()
                    ->visible(fn (Publication $record): bool => $record->status !== 'approved'),

                Tables\Actions\Action::make('rejeitar')
                    ->label('Rejeitar')
                    ->icon('heroicon-o-x-circle')
                    ->color('danger')
                    ->action(fn (Publication $record) => $record->update(['status' => 'rejected']))
                    ->requiresConfirmation()
                    ->visible(fn (Publication $record): bool => $record->status !== 'rejected'),

                Tables\Actions\ViewAction::make(),
                Tables\Actions\EditAction::make(),
            ])
            ->bulkActions([
                Tables\Actions\BulkActionGroup::make([
                    Tables\Actions\DeleteBulkAction::make(),
                ]),
            ]);
    }

    public static function getPages(): array
    {
        return [
            'index' => Pages\ListPublications::route('/'),
            'create' => Pages\CreatePublication::route('/create'),
            'edit' => Pages\EditPublication::route('/{record}/edit'),
        ];
    }
}