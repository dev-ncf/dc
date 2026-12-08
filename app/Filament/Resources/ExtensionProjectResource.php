<?php

namespace App\Filament\Resources;

use App\Filament\Resources\ExtensionProjectResource\Pages;
use App\Models\ExtensionProject;
use Filament\Forms;
use Filament\Forms\Form;
use Filament\Forms\Get;
use Filament\Forms\Set;
use Filament\Notifications\Notification;
use Filament\Tables;
use Filament\Tables\Table;
use Illuminate\Support\Facades\Storage;

class ExtensionProjectResource extends BaseResource
{
    protected static ?string $model = ExtensionProject::class;
    protected static ?string $navigationIcon = 'heroicon-o-users';
    protected static ?string $navigationGroup = 'PRODUÇÃO CIENTÍFICA';
    protected static ?string $label = 'Projecto de Extensão';
    protected static ?string $pluralLabel = 'Projectos de Extensão';
    protected static ?int $navigationSort = 1;

    public static function form(Form $form): Form
    {
        return $form
            ->schema([
                Forms\Components\Grid::make(3)->schema([

                    // COLUNA DA ESQUERDA (WIZARD - 2 colunas)
                    Forms\Components\Group::make([
                        Forms\Components\Wizard::make([

                            // PASSO 1: IDENTIFICAÇÃO, COORDENADORES E UNIDADES
                            Forms\Components\Wizard\Step::make('Identificação')
                                ->icon('heroicon-o-identification')
                                ->schema([
                                    Forms\Components\TextInput::make('title')
                                        ->label('Título do Projeto de Extensão')
                                        ->required()
                                        ->columnSpanFull(),

                                    // Múltiplos Coordenadores (Researchers)
                                    Forms\Components\Select::make('coordinators')
                                        ->label('Coordenadores (Investigadores / Docentes)')
                                        ->relationship('coordinators', 'name')
                                        ->getOptionLabelFromRecordUsing(
                                            fn ($record) => trim(($record->academic_title ? "{$record->academic_title} " : '') . $record->name)
                                        )
                                        ->multiple()
                                        ->searchable(['name', 'academic_title', 'email'])
                                        ->preload()
                                        ->required()
                                        ->helperText('Pode seleccionar um ou mais coordenadores.'),

                                    // Múltiplas Unidades Orgânicas
                                    Forms\Components\Select::make('organicUnits')
                                        ->label('Faculdades / Unidades Orgânicas')
                                        ->relationship('organicUnits', 'name')
                                        ->getOptionLabelFromRecordUsing(fn ($record) => "{$record->name} ({$record->sigla})")
                                        ->multiple()
                                        ->searchable(['name', 'sigla'])
                                        ->preload()
                                        ->helperText('Pode seleccionar várias unidades envolvidas.'),

                                    Forms\Components\TextInput::make('community_partner')
                                        ->label('Parceiro Comunitário / Beneficiário')
                                        ->helperText('Ex: Associação de Agricultores de Mueda, Hospital Central, etc.')
                                        ->required(),

                                    Forms\Components\TextInput::make('target_beneficiaries')
                                        ->label('Público-Alvo')
                                        ->helperText('Ex: 50 Famílias locais, Estudantes do ensino secundário'),

                                    Forms\Components\Select::make('knowledge_area_id')
                                        ->label('Área Temática')
                                        ->relationship('knowledgeArea', 'name')
                                        ->searchable()
                                        ->preload()
                                        ->required()
                                        ->columnSpanFull(),
                                ])->columns(2),

                            // PASSO 2: RESUMO / OBJECTIVOS OPCIONAIS E DOCUMENTAÇÃO
                            Forms\Components\Wizard\Step::make('Resumo e Impacto')
                                ->icon('heroicon-o-light-bulb')
                                ->schema([
                                    Forms\Components\Textarea::make('abstract')
                                        ->label('Resumo / Objetivos de Extensão (Opcional)')
                                        ->nullable()
                                        ->rows(4)
                                        ->columnSpanFull(),

                                    Forms\Components\Textarea::make('expected_impact')
                                        ->label('Impacto Social Esperado (Opcional)')
                                        ->nullable()
                                        ->rows(3)
                                        ->columnSpanFull(),

                                    Forms\Components\FileUpload::make('project_file_path')
                                        ->label('Relatório / Proposta de Extensão (PDF)')
                                        ->directory('extension-projects/docs')
                                        ->acceptedFileTypes(['application/pdf'])
                                        ->openable()
                                        ->downloadable()
                                        ->required(fn (string $operation): bool => $operation === 'create')
                                        ->columnSpanFull(),
                                ]),

                            // PASSO 3: CRONOGRAMA E FINANCIAMENTO CONDICIONAL
                            Forms\Components\Wizard\Step::make('Cronograma e Financiamento')
                                ->icon('heroicon-o-calendar')
                                ->schema([
                                    Forms\Components\Grid::make(2)->schema([
                                        Forms\Components\DatePicker::make('start_date')->label('Data de Início'),
                                        Forms\Components\DatePicker::make('end_date')->label('Data de Término Prevista'),
                                    ]),

                                    Forms\Components\Radio::make('is_funded')
                                        ->label('O projecto foi financiado?')
                                        ->options([
                                            1 => 'Sim, possui financiamento',
                                            0 => 'Não possui financiamento',
                                        ])
                                        ->inline()
                                        ->default(0)
                                        ->required()
                                        ->live()
                                        ->afterStateUpdated(function ($state, Set $set) {
                                            if (!(bool) $state) {
                                                $set('funding_source', null);
                                                $set('requested_budget', null);
                                            }
                                        }),

                                    Forms\Components\Section::make('Dados do Financiamento')
                                        ->schema([
                                            Forms\Components\TextInput::make('funding_source')
                                                ->label('Fonte de Financiamento / Apoio Institucional')
                                                ->placeholder('Ex: FNI, ONG Parceira, Orçamento Próprio...')
                                                ->required(fn (Get $get): bool => (bool) $get('is_funded')),

                                            Forms\Components\TextInput::make('requested_budget')
                                                ->label('Orçamento / Custo Estimado')
                                                ->numeric()
                                                ->minValue(0)
                                                ->prefix('MZN'),
                                        ])
                                        ->columns(2)
                                        ->visible(fn (Get $get): bool => (bool) $get('is_funded')),
                                ]),
                        ])
                    ])->columnSpan(2),

                    // COLUNA DA DIREITA (CONTROLE ADMINISTRATIVO - 1 coluna)
                    Forms\Components\Group::make([
                        Forms\Components\Section::make('Controle Administrativo')
                            ->schema([
                                Forms\Components\Select::make('status')
                                    ->label('Estado do Projeto')
                                    ->options([
                                        'pending' => 'Pendente',
                                        'approved' => 'Aprovado',
                                        'in_execution' => 'Em Execução',
                                        'completed' => 'Concluído',
                                        'suspended' => 'Suspenso',
                                        'rejected' => 'Rejeitado',
                                    ])
                                    ->default('pending')
                                    ->required()
                                    ->native(false),

                                Forms\Components\Toggle::make('is_public')
                                    ->label('Visível no Portal')
                                    ->helperText('Publicar na vitrine de extensão universitária.')
                                    ->default(true)
                                    ->onColor('success'),

                                Forms\Components\Placeholder::make('created_at')
                                    ->label('Criado em')
                                    ->content(fn ($record) => $record?->created_at?->format('d/m/Y H:i') ?? 'Agora'),
                            ])
                    ])->columnSpan(1),
                ])
            ]);
    }

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                Tables\Columns\TextColumn::make('title')
                    ->label('Título')
                    ->limit(30)
                    ->tooltip(fn ($record) => $record->title)
                    ->searchable()
                    ->sortable(),

                Tables\Columns\TextColumn::make('coordinators.name')
                    ->label('Coordenadores')
                    ->badge()
                    ->color('gray')
                    ->limitList(2)
                    ->expandableLimitedList()
                    ->searchable(),

                Tables\Columns\TextColumn::make('organicUnits.sigla')
                    ->label('Unidades')
                    ->badge()
                    ->color('info')
                    ->placeholder('Geral'),

                Tables\Columns\TextColumn::make('community_partner')
                    ->label('Parceiro Comunitário')
                    ->searchable()
                    ->toggleable(),

                Tables\Columns\IconColumn::make('is_funded')
                    ->label('Financiado')
                    ->boolean()
                    ->trueIcon('heroicon-o-banknotes')
                    ->falseIcon('heroicon-o-minus-circle')
                    ->trueColor('success')
                    ->falseColor('gray'),

                Tables\Columns\TextColumn::make('status')
                    ->label('Estado')
                    ->badge()
                    ->formatStateUsing(fn (string $state): string => match ($state) {
                        'pending' => 'Pendente',
                        'approved' => 'Aprovado',
                        'in_execution' => 'Em Execução',
                        'completed' => 'Concluído',
                        'suspended' => 'Suspenso',
                        'rejected' => 'Rejeitado',
                        default => $state,
                    })
                    ->colors([
                        'warning' => 'pending',
                        'info' => 'approved',
                        'primary' => 'in_execution',
                        'success' => 'completed',
                        'danger' => ['rejected', 'suspended'],
                    ]),

                Tables\Columns\IconColumn::make('is_public')
                    ->label('Público')
                    ->boolean(),
            ])
            ->filters([
                Tables\Filters\SelectFilter::make('status')
                    ->label('Estado')
                    ->options([
                        'pending' => 'Pendente',
                        'approved' => 'Aprovado',
                        'in_execution' => 'Em Execução',
                        'completed' => 'Concluído',
                        'suspended' => 'Suspenso',
                        'rejected' => 'Rejeitado',
                    ]),

                Tables\Filters\TernaryFilter::make('is_funded')
                    ->label('Financiado'),

                Tables\Filters\SelectFilter::make('coordinators')
                    ->relationship('coordinators', 'name')
                    ->multiple()
                    ->searchable()
                    ->preload()
                    ->label('Coordenador (Investigador)'),

                Tables\Filters\SelectFilter::make('organicUnits')
                    ->relationship('organicUnits', 'sigla')
                    ->multiple()
                    ->preload()
                    ->label('Unidade Orgânica'),
            ])
            ->actions([
                Tables\Actions\ActionGroup::make([
                    Tables\Actions\EditAction::make(),

                    Tables\Actions\Action::make('updateStatus')
                        ->label('Alterar Estado')
                        ->icon('heroicon-o-arrow-path')
                        ->color('info')
                        ->fillForm(fn (ExtensionProject $record): array => [
                            'status' => $record->status,
                        ])
                        ->form([
                            Forms\Components\Select::make('status')
                                ->label('Novo Estado')
                                ->options([
                                    'pending' => 'Pendente',
                                    'approved' => 'Aprovado',
                                    'in_execution' => 'Em Execução',
                                    'completed' => 'Concluído',
                                    'suspended' => 'Suspenso',
                                    'rejected' => 'Rejeitado',
                                ])
                                ->required()
                                ->native(false),
                        ])
                        ->action(function (ExtensionProject $record, array $data): void {
                            $record->update(['status' => $data['status']]);

                            Notification::make()
                                ->title('Estado actualizado com sucesso!')
                                ->success()
                                ->send();
                        }),

                    Tables\Actions\Action::make('download')
                        ->label('Baixar Documento')
                        ->icon('heroicon-o-document-arrow-down')
                        ->url(fn (ExtensionProject $record) => Storage::url($record->project_file_path))
                        ->openUrlInNewTab()
                        ->visible(fn (ExtensionProject $record) => filled($record->project_file_path)),

                    Tables\Actions\DeleteAction::make(),
                ]),
            ]);
    }

    public static function getPages(): array
    {
        return [
            'index' => Pages\ListExtensionProjects::route('/'),
            'create' => Pages\CreateExtensionProject::route('/create'),
            'edit' => Pages\EditExtensionProject::route('/{record}/edit'),
        ];
    }
}