<?php

namespace App\Filament\Resources;

use App\Filament\Resources\ResearcherResource\Pages;
use App\Models\Researcher;
use Filament\Forms;
use Filament\Forms\Form;
use Filament\Tables;
use Filament\Tables\Table;

class ResearcherResource extends BaseResource
{
    protected static ?string $model = Researcher::class;

    protected static ?string $navigationIcon = 'heroicon-o-user-group';
    protected static ?string $navigationGroup = 'PRODUÇÃO CIENTÍFICA';
    protected static ?string $modelLabel = 'Investigador';
    protected static ?string $pluralModelLabel = 'Investigadores';

    public static function form(Form $form): Form
    {
        return $form
            ->schema([
                Forms\Components\Section::make('Identificação e Contactos')
                    ->schema([
                        Forms\Components\FileUpload::make('photo')
                            ->label('Fotografia')
                            ->image()
                            ->avatar()
                            ->directory('researchers-photos')
                            ->columnSpanFull(),

                        Forms\Components\TextInput::make('name')
                            ->label('Nome Completo')
                            ->required()
                            ->maxLength(255),

                        Forms\Components\TextInput::make('academic_title')
                            ->label('Título Académico')
                            ->placeholder('Ex: Prof. Doutor / Doutor / Mestre')
                            ->default('Doutor')
                            ->maxLength(255),

                        Forms\Components\TextInput::make('phone')
                            ->label('Contacto')
                            ->tel()
                            ->placeholder('Ex: 847204235')
                            ->maxLength(255),

                        Forms\Components\TextInput::make('email')
                            ->label('E-mail')
                            ->email()
                            ->maxLength(255),

                        Forms\Components\TextInput::make('orcid')
                            ->label('ORCID')
                            ->placeholder('0000-0000-0000-0000')
                            ->maxLength(255),
                    ])->columns(2),

                Forms\Components\Section::make('Vínculo e Pesquisa')
                    ->schema([
                        Forms\Components\Select::make('organic_unit_id')
                            ->label('Unidade Orgânica')
                            ->relationship('organicUnit', 'name')
                            ->searchable()
                            ->preload(),

                        Forms\Components\Select::make('researchLines')
                            ->label('Linha de Pesquisa')
                            ->relationship('researchLines', 'title')
                            ->multiple()
                            ->searchable()
                            ->preload(),
                    ])->columns(2),

                Forms\Components\Section::make('Formação Académica ')
                    ->schema([
                        Forms\Components\TextInput::make('thesis_defense_date')
                            ->label('Data de Defesa da Tese')
                            ->placeholder('Ex: 11/11/2001 ou 2014')
                            ->helperText('Aceita data completa, mês/ano ou apenas o ano.')
                            ->maxLength(255),

                        Forms\Components\TextInput::make('training_country')
                            ->label('País de Formação')
                            ->placeholder('Ex: Moçambique, Brasil, Portugal')
                            ->maxLength(255),

                        Forms\Components\TextInput::make('training_university')
                            ->label('Universidade de Formação')
                            ->maxLength(255),

                        Forms\Components\TextInput::make('course')
                            ->label('Curso')
                            ->placeholder('Ex: Direito Público, Geografia, Educação')
                            ->maxLength(255),
                    ])->columns(2),
            ]);
    }

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                Tables\Columns\TextColumn::make('index')
                    ->label('#')
                    ->rowIndex(),

                Tables\Columns\ImageColumn::make('photo')
                    ->label('Foto')
                    ->circular(),

                Tables\Columns\TextColumn::make('name')
                    ->label('Nome Completo')
                    ->searchable()
                    ->sortable(),

                Tables\Columns\TextColumn::make('organicUnit.name')
                    ->label('Unidade Orgânica')
                    ->searchable()
                    ->sortable()
                    ->wrap(),

                Tables\Columns\TextColumn::make('academic_title')
                    ->label('Título')
                    ->badge()
                    ->color('info')
                    ->searchable()
                    ->toggleable(isToggledHiddenByDefault: true),

                Tables\Columns\TextColumn::make('thesis_defense_date')
                    ->label('Data de Defesa')
                    ->searchable()
                    ->sortable(),

                Tables\Columns\TextColumn::make('training_university')
                    ->label('Universidade de Formação')
                    ->searchable()
                    ->wrap(),

                Tables\Columns\TextColumn::make('course')
                    ->label('Curso')
                    ->searchable()
                    ->toggleable(),

                Tables\Columns\TextColumn::make('training_country')
                    ->label('País de Formação')
                    ->badge()
                    ->searchable()
                    ->sortable(),

                Tables\Columns\TextColumn::make('phone')
                    ->label('Contacto')
                    ->searchable()
                    ->toggleable(),

                Tables\Columns\TextColumn::make('researchLines.title')
                    ->label('Linha de Pesquisa')
                    ->badge()
                    ->color('success')
                    ->separator(', ')
                    ->toggleable(),

                Tables\Columns\TextColumn::make('email')
                    ->label('E-mail')
                    ->searchable()
                    ->toggleable(isToggledHiddenByDefault: true),

                Tables\Columns\TextColumn::make('orcid')
                    ->label('ORCID')
                    ->searchable()
                    ->toggleable(isToggledHiddenByDefault: true),
            ])
            ->filters([
                Tables\Filters\SelectFilter::make('organic_unit_id')
                    ->label('Unidade Orgânica')
                    ->relationship('organicUnit', 'name')
                    ->searchable()
                    ->preload(),

                Tables\Filters\SelectFilter::make('researchLines')
                    ->label('Linha de Pesquisa')
                    ->relationship('researchLines', 'title')
                    ->searchable()
                    ->preload(),
            ])
            ->actions([
                Tables\Actions\EditAction::make(),
                Tables\Actions\DeleteAction::make(),
            ])
            ->bulkActions([
                Tables\Actions\BulkActionGroup::make([
                    Tables\Actions\DeleteBulkAction::make(),
                ]),
            ]);
    }

    public static function getRelations(): array
    {
        return [
            //
        ];
    }

    public static function getPages(): array
    {
        return [
            'index' => Pages\ListResearchers::route('/'),
            'create' => Pages\CreateResearcher::route('/create'),
            'edit' => Pages\EditResearcher::route('/{record}/edit'),
        ];
    }
}