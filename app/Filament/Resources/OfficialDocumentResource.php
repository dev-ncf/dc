<?php

namespace App\Filament\Resources;

use App\Filament\Resources\OfficialDocumentResource\Pages;
use App\Models\OfficialDocument;
use Filament\Forms;
use Filament\Forms\Form;
use Filament\Tables;
use Filament\Tables\Table;
use Illuminate\Support\Facades\Storage;

class OfficialDocumentResource extends BaseResource
{
    protected static ?string $model = OfficialDocument::class;
    protected static ?string $navigationIcon = 'heroicon-o-document-text';
    protected static ?string $navigationGroup = 'PORTAL INSTITUCIONAL';
    protected static ?string $label = 'Documento Oficial';
    protected static ?string $pluralLabel = 'Documentos Oficiais';

    public static function form(Form $form): Form
    {
        return $form
            ->schema([
                Forms\Components\Section::make('Carregamento de Documento Oficial')
                    ->schema([
                        Forms\Components\TextInput::make('title')
                            ->label('Título do Documento')
                            ->placeholder('Ex: Regulamento Geral de Pós-Graduação / Ata da Sessão Ordinária')
                            ->required()
                            ->maxLength(255)
                            ->columnSpan(2),

                        Forms\Components\TextInput::make('document_number')
                            ->label('Número / Referência')
                            ->placeholder('Ex: Ata n.º 04/2026 ou Deliberação 12/CC')
                            ->maxLength(100),

                        Forms\Components\Select::make('category')
                            ->label('Tipo / Categoria')
                            ->options(OfficialDocument::CATEGORIES)
                            ->searchable()
                            ->native(false)
                            ->required(),

                        Forms\Components\TextInput::make('version_year')
                            ->label('Ano / Versão')
                            ->numeric()
                            ->default(date('Y'))
                            ->minValue(1990)
                            ->maxValue(2100)
                            ->required(),

                        Forms\Components\DatePicker::make('published_at')
                            ->label('Data de Aprovação / Emissão')
                            ->native(false)
                            ->displayFormat('d/m/Y'),

                        Forms\Components\Select::make('organic_unit_id')
                            ->label('Unidade / Órgão Emissor')
                            ->relationship('organicUnit', 'name')
                            ->searchable()
                            ->preload()
                            ->placeholder('Opcional (ex: Direcção Científica, Reitoria...)')
                            ->columnSpanFull(),

                        Forms\Components\Textarea::make('description')
                            ->label('Breve Descrição / Âmbito')
                            ->rows(3)
                            ->placeholder('Resumo do conteúdo ou finalidade do documento...')
                            ->columnSpanFull(),

                        Forms\Components\FileUpload::make('document_file_path')
                            ->label('Documento Oficial (PDF)')
                            ->directory('official-documents')
                            ->acceptedFileTypes(['application/pdf'])
                            ->maxSize(20480) // 20 MB
                            ->openable()
                            ->downloadable()
                            ->required(fn (string $operation): bool => $operation === 'create')
                            ->columnSpanFull(),

                        Forms\Components\Toggle::make('is_active')
                            ->label('Ativo / Em Vigor')
                            ->default(true),
                    ])
                    ->columns(3),
            ]);
    }

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                Tables\Columns\TextColumn::make('title')
                    ->label('Título')
                    ->searchable()
                    ->sortable()
                    ->limit(45)
                    ->description(fn (OfficialDocument $record): ?string => $record->document_number),

                Tables\Columns\TextColumn::make('category')
                    ->label('Categoria')
                    ->badge()
                    ->formatStateUsing(fn (string $state): string => OfficialDocument::CATEGORIES[$state] ?? $state)
                    ->color(fn (string $state): string => OfficialDocument::CATEGORY_COLORS[$state] ?? 'gray')
                    ->sortable(),

                Tables\Columns\TextColumn::make('organicUnit.sigla')
                    ->label('Órgão / Unidade')
                    ->badge()
                    ->color('gray')
                    ->placeholder('Geral')
                    ->toggleable(),

                Tables\Columns\TextColumn::make('version_year')
                    ->label('Ano')
                    ->sortable(),

                Tables\Columns\IconColumn::make('is_active')
                    ->label('Em Vigor')
                    ->boolean()
                    ->sortable(),
            ])
            ->defaultSort('created_at', 'desc')
            ->filters([
                Tables\Filters\SelectFilter::make('category')
                    ->label('Categoria')
                    ->options(OfficialDocument::CATEGORIES),

                Tables\Filters\SelectFilter::make('version_year')
                    ->label('Ano')
                    ->options(fn () => OfficialDocument::query()
                        ->distinct()
                        ->orderByDesc('version_year')
                        ->pluck('version_year', 'version_year')
                        ->all()
                    ),

                Tables\Filters\SelectFilter::make('organic_unit_id')
                    ->label('Unidade Emissora')
                    ->relationship('organicUnit', 'name'),

                Tables\Filters\TernaryFilter::make('is_active')
                    ->label('Em Vigor'),
            ])
            ->actions([
                Tables\Actions\Action::make('verPdf')
                    ->label('Abrir PDF')
                    ->icon('heroicon-o-arrow-down-tray')
                    ->color('info')
                    ->url(fn (OfficialDocument $record): string => Storage::url($record->document_file_path))
                    ->openUrlInNewTab()
                    ->visible(fn (OfficialDocument $record): bool => !empty($record->document_file_path)),

                Tables\Actions\EditAction::make(),
                Tables\Actions\DeleteAction::make(),
            ]);
    }

    public static function getPages(): array
    {
        return [
            'index'  => Pages\ListOfficialDocuments::route('/'),
            'create' => Pages\CreateOfficialDocument::route('/create'),
            'edit'   => Pages\EditOfficialDocument::route('/{record}/edit'),
        ];
    }
}