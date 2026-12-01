<?php

namespace App\Filament\Resources;

use App\Filament\Resources\EventResource\Pages;
use App\Models\Event;
use Carbon\Carbon;
use Filament\Forms;
use Filament\Forms\Form;
use Filament\Resources\Resource;
use Filament\Tables;
use Filament\Tables\Table;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Support\Str;

class EventResource extends BaseResource
{
    protected static ?string $model = Event::class;
    protected static ?string $navigationIcon = 'heroicon-o-calendar-days';
    protected static ?string $navigationGroup = 'Portal Institucional';
    protected static ?string $label = 'Evento Científico';
    protected static ?string $pluralLabel = 'Eventos Científicos';

    protected static function isAdmin(): bool
    {
        $user = auth()->user();

        if (! $user) {
            return false;
        }

        if (method_exists($user, 'hasAnyRole')) {
            return $user->hasAnyRole(['admin', 'Admin', 'super_admin', 'Super Admin', 'super-admin']);
        }

        if (method_exists($user, 'hasRole')) {
            return $user->hasRole('admin') || $user->hasRole('Admin');
        }

        return in_array(strtolower((string) ($user->role ?? '')), ['admin', 'super_admin', 'super-admin'], true);
    }

    // Lista completa com todos os tipos oficiais requeridos
    protected static function getEventTypes(): array
    {
        return [
            'Congresso' => 'Congresso',
            'Conferência' => 'Conferência',
            'Seminário' => 'Seminário',
            'Colóquio' => 'Colóquio',
            'Simpósio' => 'Simpósio',
            'Workshop' => 'Workshop',
            'Palestra' => 'Palestra',
            'Mesa redonda' => 'Mesa redonda',
            'Painel' => 'Painel',
            'Jornada' => 'Jornada',
            'Fórum' => 'Fórum',
            'Olimpíada' => 'Olimpíada',
            'Feira/Exposição' => 'Feira/Exposição',
            'Mini-Curso' => 'Mini-Curso',
            'Lançamento de livro' => 'Lançamento de livro',
            'Capacitação' => 'Capacitação',
            'Aula inaugural' => 'Aula inaugural',
        ];
    }

    protected static function getProvinces(): array
    {
        return [
            'Cabo Delgado' => 'Cabo Delgado',
            'Cidade de Maputo' => 'Cidade de Maputo',
            'Gaza' => 'Gaza',
            'Inhambane' => 'Inhambane',
            'Manica' => 'Manica',
            'Maputo' => 'Maputo',
            'Nampula' => 'Nampula',
            'Niassa' => 'Niassa',
            'Sofala' => 'Sofala',
            'Tete' => 'Tete',
            'Zambézia' => 'Zambézia',
            'Estrangeiro' => 'Estrangeiro',
        ];
    }

    public static function getEloquentQuery(): Builder
    {
        $query = parent::getEloquentQuery();

        if (! static::isAdmin() && filled(auth()->user()?->organic_unit_id)) {
            $query->where('organic_unit_id', auth()->user()->organic_unit_id);
        }

        return $query;
    }

    public static function form(Form $form): Form
    {
        return $form->schema([
            Forms\Components\Tabs::make('Fases do Evento')
                ->tabs([
                    // ==========================================
                    // 1º MOMENTO: DIVULGAÇÃO & DETALHES INICIAIS
                    // ==========================================
                    Forms\Components\Tabs\Tab::make('Divulgação e Planeamento')
                        ->icon('heroicon-o-megaphone')
                        ->schema([
                            Forms\Components\Grid::make(3)->schema([
                                // Coluna Principal (2/3)
                                Forms\Components\Group::make([
                                    Forms\Components\Section::make('Informações Gerais')
                                        ->schema([
                                            Forms\Components\TextInput::make('title')
                                                ->label('Nome do Evento')
                                                ->required()
                                                ->live(onBlur: true)
                                                ->afterStateUpdated(fn($state, Forms\Set $set) => $set('slug', Str::slug($state))),

                                            Forms\Components\TextInput::make('slug')
                                                ->disabled()
                                                ->dehydrated()
                                                ->required(),

                                            Forms\Components\Grid::make(2)->schema([
                                                // 1. Tipo de Evento (Lista completa atualizada)
                                                Forms\Components\Select::make('event_type')
                                                    ->label('Tipo de Evento')
                                                    ->options(static::getEventTypes())
                                                    ->searchable()
                                                    ->preload()
                                                    ->required(),

                                                Forms\Components\Select::make('scope')
                                                    ->label('Abrangência')
                                                    ->options([
                                                        'Local' => 'Local',
                                                        'Regional' => 'Regional',
                                                        'Nacional' => 'Nacional',
                                                        'Internacional' => 'Internacional',
                                                    ])
                                                    ->required(),
                                            ]),

                                            Forms\Components\TextInput::make('scientific_area')
                                                ->label('Área Científica')
                                                ->placeholder('Ex: Ciências Agrárias, Tecnologias de Informação, Saúde'),

                                            Forms\Components\RichEditor::make('description')
                                                ->label('Descrição / Programa do Evento')
                                                ->required()
                                                ->columnSpanFull(),
                                        ]),
                                ])->columnSpan(2),

                                // Coluna Lateral (1/3)
                                Forms\Components\Group::make([
                                    Forms\Components\Section::make('Data e Acesso')
                                        ->schema([
                                            Forms\Components\DateTimePicker::make('start_date')
                                                ->label('Início do Evento')
                                                ->live()
                                                ->required(),

                                            Forms\Components\DateTimePicker::make('end_date')
                                                ->label('Fim do Evento')
                                                ->afterOrEqual('start_date')
                                                ->live(),

                                            // Cronómetro em tempo real
                                            Forms\Components\Placeholder::make('cronometro_prazo')
                                                ->label('Cronómetro / Prazo de Realização')
                                                ->content(function (Forms\Get $get) {
                                                    $startIso = null;
                                                    $endIso = null;

                                                    if (filled($get('start_date'))) {
                                                        try {
                                                            $startIso = Carbon::parse($get('start_date'))->toIso8601String();
                                                        } catch (\Throwable) {
                                                        }
                                                    }

                                                    if (filled($get('end_date'))) {
                                                        try {
                                                            $endIso = Carbon::parse($get('end_date'))->toIso8601String();
                                                        } catch (\Throwable) {
                                                        }
                                                    } else {
                                                        $endIso = $startIso;
                                                    }

                                                    return view('filament.components.cronometro-prazo', [
                                                        'startIso' => $startIso,
                                                        'endIso' => $endIso,
                                                        'isCompleted' => (bool) $get('is_completed'),
                                                        'compact' => false,
                                                    ]);
                                                }),

                                            Forms\Components\Select::make('modality')
                                                ->label('Modalidade')
                                                ->options([
                                                    'Presencial' => 'Presencial',
                                                    'Online' => 'Online (Virtual)',
                                                    'Híbrido' => 'Híbrido (Presencial + Online)',
                                                ])
                                                ->default('Presencial')
                                                ->live()
                                                ->required(),

                                            // Província de Realização
                                            Forms\Components\Select::make('province')
                                                ->label('Província de Realização')
                                                ->options(static::getProvinces())
                                                ->searchable()
                                                ->preload()
                                                ->required(fn(Forms\Get $get) => in_array($get('modality'), ['Presencial', 'Híbrido'])),

                                            // Local Presencial
                                            Forms\Components\TextInput::make('location')
                                                ->label('Local Presencial')
                                                ->placeholder('Ex: Sala de Conferências, Anfiteatro Central')
                                                ->required(fn(Forms\Get $get) => in_array($get('modality'), ['Presencial', 'Híbrido']))
                                                ->visible(fn(Forms\Get $get) => in_array($get('modality'), ['Presencial', 'Híbrido', null])),

                                            // Link Online
                                            Forms\Components\TextInput::make('link')
                                                ->label('Link da Reunião / Transmissão')
                                                ->placeholder('Ex: https://zoom.us/j/... ou Google Meet')
                                                ->url()
                                                ->required(fn(Forms\Get $get) => $get('modality') === 'Online')
                                                ->visible(fn(Forms\Get $get) => in_array($get('modality'), ['Online', 'Híbrido'])),

                                            Forms\Components\FileUpload::make('featured_image')
                                                ->label('Cartaz / Capa de Divulgação')
                                                ->image()
                                                ->directory('events/covers'),

                                            Forms\Components\Toggle::make('is_published')
                                                ->label('Publicar no Portal')
                                                ->helperText('Visível na agenda pública')
                                                ->default(true),
                                        ]),
                                ])->columnSpan(1),
                            ]),
                        ]),

                    // ==========================================
                    // EQUIPA E ORGANIZAÇÃO INSTITUCIONAL
                    // ==========================================
                    Forms\Components\Tabs\Tab::make('Intervenientes e Organização')
                        ->icon('heroicon-o-user-group')
                        ->schema([
                            Forms\Components\Section::make('Instituições Responsáveis e Parcerias')
                                ->schema([
                                    Forms\Components\Grid::make(3)->schema([
                                        Forms\Components\Select::make('organic_unit_id')
                                            ->label('Unidade Orgânica')
                                            ->relationship(
                                                name: 'organicUnit',
                                                titleAttribute: 'name',
                                                modifyQueryUsing: function (Builder $query) {
                                                    if (! static::isAdmin() && filled(auth()->user()?->organic_unit_id)) {
                                                        $query->where('id', auth()->user()->organic_unit_id);
                                                    }
                                                }
                                            )
                                            ->default(fn() => static::isAdmin() ? null : auth()->user()?->organic_unit_id)
                                            ->afterStateHydrated(function (Forms\Set $set, $state) {
                                                if (! static::isAdmin() && blank($state) && filled(auth()->user()?->organic_unit_id)) {
                                                    $set('organic_unit_id', auth()->user()->organic_unit_id);
                                                }
                                            })
                                            ->disabled(fn() => ! static::isAdmin() && filled(auth()->user()?->organic_unit_id))
                                            ->dehydrated()
                                            ->placeholder(fn() => static::isAdmin() ? 'Evento Central (Reitoria)' : 'Selecione a unidade')
                                            ->required(fn() => ! static::isAdmin() && filled(auth()->user()?->organic_unit_id))
                                            ->searchable()
                                            ->preload(),

                                        Forms\Components\TextInput::make('organizing_institution')
                                            ->label('Instituição Organizadora')
                                            ->default('Universidade Rovuma')
                                            ->maxLength(255)
                                            ->placeholder('Ex: Universidade Rovuma'),

                                        Forms\Components\TextInput::make('director_name')
                                            ->label('Nome do Coordenador')
                                            ->placeholder('Nome completo do Coordenador'),
                                    ]),

                                    // Parceiros
                                    Forms\Components\Textarea::make('partners')
                                        ->label('Instituições Parceiras')
                                        ->placeholder('Ex: Fundo Nacional de Investigação (FNI), Ministério da Ciência, ONGs parceiras, etc.')
                                        ->rows(2)
                                        ->columnSpanFull(),
                                ]),

                            Forms\Components\Section::make('Corpo Participante / Comissões')
                                ->description('Insira os nomes e pressione Enter')
                                ->schema([
                                    Forms\Components\TagsInput::make('professors')
                                        ->label('Docentes / Investigadores')
                                        ->placeholder('Adicionar docente...'),

                                    Forms\Components\TagsInput::make('students')
                                        ->label('Estudantes Participantes / Voluntários')
                                        ->placeholder('Adicionar estudante...'),

                                    Forms\Components\TagsInput::make('staff_cta')
                                        ->label('Corpo Técnico Administrativo (CTA)')
                                        ->placeholder('Adicionar membro do CTA...'),
                                ]),
                        ]),

                    // ==========================================
                    // 2º MOMENTO: PÓS-REALIZAÇÃO & EVIDÊNCIAS
                    // ==========================================
                    Forms\Components\Tabs\Tab::make('Pós-Realização & Evidências')
                        ->icon('heroicon-o-clipboard-document-check')
                        ->badge(function (?Event $record) {
                            if (! $record) {
                                return 'Pendente';
                            }
                            if ($record->is_completed) {
                                return 'Concluído';
                            }
                            $prazo = $record->end_date ?? $record->start_date;
                            if ($prazo && now()->gt($prazo)) {
                                return 'Em Atraso';
                            }
                            return 'No Prazo';
                        })
                        ->badgeColor(function (?Event $record) {
                            if (! $record) {
                                return 'gray';
                            }
                            if ($record->is_completed) {
                                return 'success';
                            }
                            $prazo = $record->end_date ?? $record->start_date;
                            if ($prazo && now()->gt($prazo)) {
                                return 'danger';
                            }
                            return 'warning';
                        })
                        ->schema([
                            Forms\Components\Section::make('Relatório de Conclusão')
                                ->description('Preencha esta secção apenas após a realização do evento.')
                                ->schema([
                                    Forms\Components\Placeholder::make('aviso_prazo')
                                        ->hiddenLabel()
                                        ->content(function (Forms\Get $get) {
                                            $startIso = null;
                                            $endIso = null;

                                            if (filled($get('start_date'))) {
                                                try {
                                                    $startIso = Carbon::parse($get('start_date'))->toIso8601String();
                                                } catch (\Throwable) {
                                                }
                                            }
                                            if (filled($get('end_date'))) {
                                                try {
                                                    $endIso = Carbon::parse($get('end_date'))->toIso8601String();
                                                } catch (\Throwable) {
                                                }
                                            } else {
                                                $endIso = $startIso;
                                            }

                                            return view('filament.components.cronometro-prazo', [
                                                'startIso' => $startIso,
                                                'endIso' => $endIso,
                                                'isCompleted' => (bool) $get('is_completed'),
                                                'compact' => false,
                                            ]);
                                        })
                                        ->columnSpanFull(),

                                    Forms\Components\Toggle::make('is_completed')
                                        ->label('Evento foi Realizado?')
                                        ->helperText('Ative esta opção apenas após a realização do evento.')
                                        ->live(),

                                    // Grupo visível e obrigatório apenas se o evento foi realizado
                                    Forms\Components\Group::make([

                                        // Número de Participantes por Género
                                        Forms\Components\Fieldset::make('Número de Participantes por Género')
                                            ->schema([
                                                Forms\Components\TextInput::make('participants_male')
                                                    ->label('Masculino')
                                                    ->numeric()
                                                    ->minValue(0)
                                                    ->default(0)
                                                    ->live()
                                                    ->required(fn(Forms\Get $get) => (bool) $get('is_completed')),

                                                Forms\Components\TextInput::make('participants_female')
                                                    ->label('Feminino')
                                                    ->numeric()
                                                    ->minValue(0)
                                                    ->default(0)
                                                    ->live()
                                                    ->required(fn(Forms\Get $get) => (bool) $get('is_completed')),

                                                Forms\Components\Placeholder::make('participants_total')
                                                    ->label('Total de Participantes')
                                                    ->content(fn(Forms\Get $get): int => (int) ($get('participants_male') ?? 0) + (int) ($get('participants_female') ?? 0)),
                                            ])
                                            ->columns(3)
                                            ->columnSpanFull(),

                                        // Resultados Obtidos
                                        Forms\Components\RichEditor::make('results_obtained')
                                            ->label('Breve Descrição dos Resultados Obtidos')
                                            ->placeholder('Apresente os principais marcos, metas alcançadas, resoluções ou impacto do evento...')
                                            ->columnSpanFull()
                                            ->required(fn(Forms\Get $get) => (bool) $get('is_completed')),

                                        // Principais Recomendações
                                        Forms\Components\RichEditor::make('main_constraints')
                                            ->label('Principais Recomendações')
                                            ->placeholder('Apresente as principais recomendações, lições aprendidas e sugestões para futuras edições...')
                                            ->columnSpanFull(),

                                        // Fotografias de Evidência
                                        Forms\Components\FileUpload::make('evidence_photos')
                                            ->label('Fotografias de Evidência')
                                            ->helperText('Obrigatório carregar no mínimo 2 fotos comprovando o evento.')
                                            ->image()
                                            ->multiple()
                                            ->reorderable()
                                            ->directory('events/evidences')
                                            ->minFiles(2)
                                            ->maxFiles(10)
                                            ->maxSize(51200)
                                            ->required()
                                            ->validationMessages([
                                                'min_files' => 'É obrigatório anexar no mínimo 2 fotografias como evidência.',
                                                'required' => 'As fotos de evidência são obrigatórias para eventos já realizados.',
                                            ])
                                            ->columnSpanFull(),

                                        // PDF da Lista de Participantes
                                        Forms\Components\FileUpload::make('participants_list_pdf')
                                            ->label('Lista de Participantes (PDF)')
                                            ->helperText('Opcional. Folha de presenças digitalizada.')
                                            ->acceptedFileTypes(['application/pdf'])
                                            ->directory('events/participants')
                                            ->maxSize(10240)
                                            ->columnSpanFull(),
                                    ])
                                        ->visible(fn(Forms\Get $get) => (bool) $get('is_completed'))
                                        ->columnSpanFull(),
                                ]),
                        ]),
                ])
                ->columnSpanFull(),
        ]);
    }

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                Tables\Columns\ImageColumn::make('featured_image')
                    ->label('Capa')
                    ->circular(),

                Tables\Columns\TextColumn::make('title')
                    ->label('Título do Evento')
                    ->searchable()
                    ->sortable()
                    ->limit(35),

                Tables\Columns\TextColumn::make('event_type')
                    ->label('Tipo')
                    ->badge()
                    ->color('info')
                    ->sortable(),

                Tables\Columns\TextColumn::make('scope')
                    ->label('Abrangência')
                    ->badge()
                    ->color('gray')
                    ->sortable(),

                Tables\Columns\TextColumn::make('province')
                    ->label('Província')
                    ->searchable()
                    ->sortable()
                    ->toggleable(),

                Tables\Columns\TextColumn::make('start_date')
                    ->label('Início')
                    ->dateTime('d/m/Y H:i')
                    ->sortable(),

                Tables\Columns\ViewColumn::make('cronometro')
                    ->label('Cronómetro / Prazo')
                    ->view('filament.components.cronometro-prazo'),

                Tables\Columns\TextColumn::make('organicUnit.sigla')
                    ->label('Unidade')
                    ->badge()
                    ->color('primary')
                    ->default('CENTRAL'),

                Tables\Columns\IconColumn::make('is_completed')
                    ->label('Realizado')
                    ->boolean()
                    ->trueIcon('heroicon-o-check-circle')
                    ->falseIcon('heroicon-o-clock')
                    ->trueColor('success')
                    ->falseColor('warning')
                    ->sortable(),

                Tables\Columns\IconColumn::make('is_published')
                    ->label('Publicado')
                    ->boolean()
                    ->sortable(),
            ])
            ->filters([
                Tables\Filters\SelectFilter::make('event_type')
                    ->label('Tipo de Evento')
                    ->options(static::getEventTypes()),

                Tables\Filters\SelectFilter::make('scope')
                    ->label('Abrangência')
                    ->options([
                        'Local' => 'Local',
                        'Regional' => 'Regional',
                        'Nacional' => 'Nacional',
                        'Internacional' => 'Internacional',
                    ]),

                Tables\Filters\SelectFilter::make('province')
                    ->label('Província')
                    ->options(static::getProvinces())
                    ->searchable(),

                Tables\Filters\SelectFilter::make('organic_unit_id')
                    ->label('Unidade Orgânica')
                    ->relationship('organicUnit', 'name')
                    ->searchable()
                    ->preload()
                    ->visible(fn() => static::isAdmin()),

                Tables\Filters\TernaryFilter::make('is_completed')
                    ->label('Fase do Evento')
                    ->placeholder('Todos')
                    ->trueLabel('Apenas Realizados (Pós-Evento)')
                    ->falseLabel('Apenas Agendados/Em Divulgação'),

                Tables\Filters\Filter::make('em_atraso')
                    ->label('Em Atraso (Não preencheu)')
                    ->query(fn (Builder $query): Builder => $query
                        ->where('is_completed', false)
                        ->where(function (Builder $q) {
                            $q->where(function (Builder $sub) {
                                $sub->whereNotNull('end_date')->where('end_date', '<', now());
                            })->orWhere(function (Builder $sub) {
                                $sub->whereNull('end_date')->where('start_date', '<', now());
                            });
                        })),
            ])
            ->actions([
                Tables\Actions\ActionGroup::make([
                    Tables\Actions\ViewAction::make(),
                    Tables\Actions\EditAction::make(),

                    Tables\Actions\Action::make('publish')
                        ->label('Publicar Agora')
                        ->icon('heroicon-o-check-badge')
                        ->color('success')
                        ->requiresConfirmation()
                        ->action(fn(Event $record) => $record->update(['is_published' => true]))
                        ->visible(fn(Event $record) => ! $record->is_published),
                ]),
            ])
            ->bulkActions([
                Tables\Actions\BulkActionGroup::make([
                    Tables\Actions\DeleteBulkAction::make(),
                ]),
            ])
            ->defaultSort('start_date', 'desc');
    }

    public static function getPages(): array
    {
        return [
            'index' => Pages\ListEvents::route('/'),
            'create' => Pages\CreateEvent::route('/create'),
            'edit' => Pages\EditEvent::route('/{record}/edit'),
        ];
    }
}