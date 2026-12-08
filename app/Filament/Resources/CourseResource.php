<?php

namespace App\Filament\Resources;

use App\Filament\Resources\CourseResource\Pages;
use App\Models\Course;
use Closure;
use Filament\Forms;
use Filament\Forms\Form;
use Filament\Forms\Get;
use Filament\Forms\Set;
use Filament\Notifications\Notification;
use Filament\Tables;
use Filament\Tables\Table;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Support\HtmlString;

class CourseResource extends BaseResource
{
    protected static ?string $model = Course::class;
    protected static ?string $navigationIcon = 'heroicon-o-academic-cap';
    protected static ?string $navigationGroup = 'CONFIGURAÇÃO ACADEMICA';
    protected static ?string $label = 'Curso';

    public static function form(Form $form): Form
    {
        return $form->schema([
            // Alerta visível no formulário quando o tempo acabou sem finalizar
            Forms\Components\Placeholder::make('alerta_atraso')
                ->label('')
                ->content(function (?Course $record) {
                    if (!$record || !$record->is_overdue) {
                        return null;
                    }

                    $msg = e($record->delay_info);
                    return new HtmlString(
                        "<div class='p-4 rounded-xl bg-red-50 border border-red-200 text-red-800 text-sm font-medium'>
                            ⚠️ <strong>Curso em Atraso:</strong> {$msg}. Utilize o botão <strong>Finalizar Curso</strong> quando o programa estiver concluído.
                        </div>"
                    );
                })
                ->visible(fn (?Course $record) => (bool) $record?->is_overdue)
                ->columnSpanFull(),

            Forms\Components\Section::make('Informações Gerais do Curso')
                ->schema([
                    Forms\Components\TextInput::make('name')
                        ->label('Nome do Curso')
                        ->required()
                        ->placeholder('Ex: Mestrado em Informática Educacional')
                        ->columnSpan(2),

                    Forms\Components\TextInput::make('edition')
                        ->label('Edição (Numeração Romana)')
                        ->placeholder('Ex: I, II, III, IV')
                        ->datalist(['I', 'II', 'III', 'IV', 'V', 'VI', 'VII', 'VIII', 'IX', 'X'])
                        ->maxLength(20)
                        ->dehydrateStateUsing(fn (?string $state) => $state ? strtoupper(trim($state)) : null)
                        ->rule('regex:/^M{0,4}(CM|CD|D?C{0,3})(XC|XL|L?X{0,3})(IX|IV|V?I{0,3})$/i')
                        ->validationMessages([
                            'regex' => 'Informe uma numeração romana válida (ex: I, II, III, IV, V...).',
                        ])
                        ->required(),

                    Forms\Components\Select::make('level')
                        ->label('Nível Académico')
                        ->options([
                            'Licenciatura' => 'Licenciatura',
                            'Mestrado' => 'Mestrado',
                            'Doutoramento' => 'Doutoramento',
                            'Pós-Graduação' => 'Pós-Graduação',
                        ])
                        ->required()
                        ->native(false),

                    Forms\Components\TextInput::make('regime')
                        ->label('Regime')
                        ->default('Pós-Laboral')
                        ->required(),

                    Forms\Components\TextInput::make('duration')
                        ->label('Duração')
                        ->placeholder('Ex: 2 Anos / 4 Semestres'),

                    Forms\Components\Select::make('organic_unit_id')
                        ->label('Faculdade / Unidade Orgânica')
                        ->relationship('organicUnit', 'name')
                        ->searchable()
                        ->preload()
                        ->required()
                        ->columnSpanFull(),
                ])
                ->columns(3),

            Forms\Components\Section::make('Vigência, Estado e Ponto de Situação')
                ->schema([
                    Forms\Components\TextInput::make('start_date')
                        ->label('Início (Mês e Ano)')
                        ->type('month')
                        ->live()
                        ->afterStateUpdated(function (Get $get, Set $set, ?Course $record) {
                            if (!$get('is_manual_status') && !$record?->finalized_at) {
                                $set('status', Course::calculateStatusFromDates($get('start_date'), $get('end_date')));
                            }
                        })
                        ->required(),

                    Forms\Components\TextInput::make('end_date')
                        ->label('Fim Previsto (Mês e Ano)')
                        ->type('month')
                        ->live()
                        ->rule(function (Get $get) {
                            return function (string $attribute, $value, Closure $fail) use ($get) {
                                $start = $get('start_date');
                                if ($start && $value && $value < $start) {
                                    $fail('O mês/ano de fim deve ser igual ou posterior ao início.');
                                }
                            };
                        })
                        ->afterStateUpdated(function (Get $get, Set $set, ?Course $record) {
                            if (!$get('is_manual_status') && !$record?->finalized_at) {
                                $set('status', Course::calculateStatusFromDates($get('start_date'), $get('end_date')));
                            }
                        }),

                    Forms\Components\Toggle::make('is_manual_status')
                        ->label('Suspender / Cancelar Manualmente?')
                        ->helperText('Desligado = Estado automático pelas datas (até clicar em Finalizar).')
                        ->disabled(fn (?Course $record) => $record?->finalized_at !== null)
                        ->live()
                        ->afterStateUpdated(function (bool $state, Get $get, Set $set) {
                            if (!$state) {
                                $set('status', Course::calculateStatusFromDates($get('start_date'), $get('end_date')));
                            }
                        })
                        ->default(false),

                    Forms\Components\Select::make('status')
                        ->label('Estado do Curso')
                        ->options([
                            'por_iniciar' => 'Por Iniciar',
                            'em_curso'    => 'Em Curso',
                            'atrasado'    => 'Em Atraso',
                            'finalizado'  => 'Finalizado',
                            'suspenso'    => 'Suspenso',
                            'cancelado'   => 'Cancelado',
                        ])
                        ->default(fn (Get $get) => Course::calculateStatusFromDates($get('start_date'), $get('end_date')))
                        ->disabled(fn (Get $get, ?Course $record) => $record?->finalized_at !== null || !$get('is_manual_status'))
                        ->dehydrated()
                        ->native(false),

                    Forms\Components\Textarea::make('ponto_situacao')
                        ->label('Ponto de Situação do Curso')
                        ->rows(3)
                        ->placeholder('Ex: Turma a frequentar o 2.º semestre; estudantes em fase de elaboração da dissertação.')
                        ->columnSpanFull(),
                ])
                ->columns(2),

            Forms\Components\Section::make('Apresentação')
                ->schema([
                    Forms\Components\RichEditor::make('description')
                        ->label('Apresentação / Descrição do Programa')
                        ->required()
                        ->columnSpanFull(),
                ]),
        ]);
    }

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                Tables\Columns\TextColumn::make('name')
                    ->label('Curso')
                    ->sortable()
                    ->searchable()
                    ->wrap(),

                Tables\Columns\TextColumn::make('edition')
                    ->label('Edição')
                    ->formatStateUsing(fn (?string $state) => $state ? "{$state} Edição" : '—')
                    ->badge()
                    ->color('gray')
                    ->sortable(),

                Tables\Columns\TextColumn::make('level')
                    ->label('Nível')
                    ->badge()
                    ->color('info')
                    ->sortable(),

                Tables\Columns\TextColumn::make('organicUnit.sigla')
                    ->label('Unidade')
                    ->tooltip(fn (Course $record) => $record->organicUnit?->name)
                    ->badge()
                    ->color('primary')
                    ->sortable(),

                Tables\Columns\TextColumn::make('periodo')
                    ->label('Vigência (Mês/Ano)')
                    ->state(function (Course $record): string {
                        $inicio = Course::formatMonthYear($record->start_date);
                        $fim = Course::formatMonthYear($record->end_date);
                        return "{$inicio} — {$fim}";
                    }),

                Tables\Columns\TextColumn::make('current_status')
                    ->label('Estado / Atraso')
                    ->badge()
                    ->icon(fn (string $state) => match ($state) {
                        'atrasado'   => 'heroicon-o-exclamation-triangle',
                        'finalizado' => 'heroicon-o-check-circle',
                        default      => null,
                    })
                    ->formatStateUsing(fn (string $state) => Course::STATUS_LABELS[$state] ?? $state)
                    ->color(fn (string $state) => Course::STATUS_COLORS[$state] ?? 'gray')
                    ->description(fn (Course $record) => $record->delay_info),

                Tables\Columns\TextColumn::make('ponto_situacao')
                    ->label('Ponto de Situação')
                    ->limit(45)
                    ->tooltip(fn (?string $state) => $state)
                    ->placeholder('Sem registo')
                    ->toggleable(),
            ])
            ->filters([
                Tables\Filters\SelectFilter::make('level')
                    ->label('Filtrar por Nível')
                    ->options([
                        'Licenciatura' => 'Licenciatura',
                        'Mestrado' => 'Mestrado',
                        'Doutoramento' => 'Doutoramento',
                        'Pós-Graduação' => 'Pós-Graduação',
                    ]),

                Tables\Filters\SelectFilter::make('status')
                    ->label('Filtrar por Estado')
                    ->options(Course::STATUS_LABELS)
                    ->query(function (Builder $query, array $data): Builder {
                        $value = $data['value'] ?? null;
                        if (!$value) {
                            return $query;
                        }

                        $current = now()->format('Y-m');

                        return match ($value) {
                            'finalizado' => $query->whereNotNull('finalized_at'),
                            'suspenso', 'cancelado' => $query->whereNull('finalized_at')
                                ->where('is_manual_status', true)
                                ->where('status', $value),
                            'atrasado' => $query->whereNull('finalized_at')
                                ->where(fn ($q) => $q->where('is_manual_status', false)->orWhereNotIn('status', ['suspenso', 'cancelado']))
                                ->whereNotNull('end_date')
                                ->where('end_date', '<', $current),
                            'por_iniciar' => $query->whereNull('finalized_at')
                                ->where(fn ($q) => $q->where('is_manual_status', false)->orWhereNotIn('status', ['suspenso', 'cancelado']))
                                ->where(fn ($q) => $q->whereNull('start_date')->orWhere('start_date', '>', $current)),
                            'em_curso' => $query->whereNull('finalized_at')
                                ->where(fn ($q) => $q->where('is_manual_status', false)->orWhereNotIn('status', ['suspenso', 'cancelado']))
                                ->whereNotNull('start_date')
                                ->where('start_date', '<=', $current)
                                ->where(fn ($q) => $q->whereNull('end_date')->orWhere('end_date', '>=', $current)),
                            default => $query,
                        };
                    }),

                Tables\Filters\SelectFilter::make('organic_unit_id')
                    ->label('Filtrar por Faculdade')
                    ->relationship('organicUnit', 'name'),
            ])
            ->actions([
                // BOTÃO DE FINALIZAR O GERAL (mantém-se visível mesmo se estiver em atraso)
                Tables\Actions\Action::make('finalizar')
                    ->label('Finalizar')
                    ->icon('heroicon-o-check-circle')
                    ->color(fn (Course $record) => $record->is_overdue ? 'danger' : 'success')
                    ->visible(fn (Course $record) => $record->finalized_at === null)
                    ->modalHeading(fn (Course $record) => "Finalizar Curso — {$record->name}")
                    ->modalDescription(fn (Course $record) => $record->is_overdue
                        ? "⚠️ Atenção: {$record->delay_info}. Confirme abaixo para concluir o curso."
                        : 'Ao confirmar, este curso será marcado como oficialmente Finalizado.')
                    ->fillForm(fn (Course $record): array => [
                        'ponto_situacao' => $record->ponto_situacao,
                    ])
                    ->form([
                        Forms\Components\Textarea::make('ponto_situacao')
                            ->label('Ponto de Situação Final')
                            ->rows(3)
                            ->placeholder('Ex: Todas as defesas concluídas e actas homologadas.'),

                        Forms\Components\Textarea::make('finalization_notes')
                            ->label('Observações de Encerramento')
                            ->rows(2)
                            ->placeholder('Observações adicionais sobre a finalização geral...'),
                    ])
                    ->action(function (Course $record, array $data): void {
                        $record->update([
                            'finalized_at' => now(),
                            'is_manual_status' => false,
                            'status' => 'finalizado',
                            'ponto_situacao' => $data['ponto_situacao'] ?? $record->ponto_situacao,
                            'finalization_notes' => $data['finalization_notes'] ?? null,
                        ]);

                        Notification::make()
                            ->title('Curso finalizado com sucesso!')
                            ->success()
                            ->send();
                    }),

                // Botão para Mudança de Curso (edição, datas, suspender/cancelar, ponto de situação)
                Tables\Actions\Action::make('mudarCurso')
                    ->label('Mudar Curso')
                    ->icon('heroicon-o-arrow-path')
                    ->color('warning')
                    ->modalHeading(fn (Course $record) => "Actualizar Situação — {$record->name}")
                    ->fillForm(fn (Course $record): array => [
                        'edition' => $record->edition,
                        'start_date' => $record->start_date,
                        'end_date' => $record->end_date,
                        'is_manual_status' => $record->is_manual_status,
                        'status' => $record->current_status,
                        'ponto_situacao' => $record->ponto_situacao,
                    ])
                    ->form([
                        Forms\Components\Grid::make(3)->schema([
                            Forms\Components\TextInput::make('edition')
                                ->label('Edição (Romana)')
                                ->datalist(['I', 'II', 'III', 'IV', 'V', 'VI', 'VII', 'VIII', 'IX', 'X'])
                                ->dehydrateStateUsing(fn (?string $state) => $state ? strtoupper(trim($state)) : null)
                                ->rule('regex:/^M{0,4}(CM|CD|D?C{0,3})(XC|XL|L?X{0,3})(IX|IV|V?I{0,3})$/i'),

                            Forms\Components\TextInput::make('start_date')
                                ->label('Início (Mês/Ano)')
                                ->type('month')
                                ->live(),

                            Forms\Components\TextInput::make('end_date')
                                ->label('Fim Previsto (Mês/Ano)')
                                ->type('month')
                                ->live(),
                        ]),

                        Forms\Components\Toggle::make('is_manual_status')
                            ->label('Suspender / Cancelar Manualmente?')
                            ->visible(fn (Course $record) => $record->finalized_at === null)
                            ->live(),

                        Forms\Components\Select::make('status')
                            ->label('Estado Manual')
                            ->options([
                                'suspenso'  => 'Suspenso',
                                'cancelado' => 'Cancelado',
                            ])
                            ->visible(fn (Get $get, Course $record) => $record->finalized_at === null && $get('is_manual_status'))
                            ->required(fn (Get $get, Course $record) => $record->finalized_at === null && $get('is_manual_status'))
                            ->native(false),

                        Forms\Components\Textarea::make('ponto_situacao')
                            ->label('Ponto de Situação')
                            ->rows(4)
                            ->placeholder('Descreva a situação actual do curso...'),
                    ])
                    ->action(function (Course $record, array $data): void {
                        $isManual = (bool) ($data['is_manual_status'] ?? false);

                        $record->update([
                            'edition' => $data['edition'],
                            'start_date' => $data['start_date'],
                            'end_date' => $data['end_date'],
                            'is_manual_status' => $record->finalized_at ? false : $isManual,
                            'status' => $record->finalized_at
                                ? 'finalizado'
                                : ($isManual ? $data['status'] : Course::calculateStatusFromDates($data['start_date'], $data['end_date'])),
                            'ponto_situacao' => $data['ponto_situacao'],
                        ]);

                        Notification::make()
                            ->title('Situação do curso actualizada com sucesso!')
                            ->success()
                            ->send();
                    }),

                Tables\Actions\EditAction::make(),
                Tables\Actions\DeleteAction::make(),
            ]);
    }

    public static function getPages(): array
    {
        return [
            'index' => Pages\ListCourses::route('/'),
            'create' => Pages\CreateCourse::route('/create'),
            'edit' => Pages\EditCourse::route('/{record}/edit'),
        ];
    }
}