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
            // Alerta visível no topo sempre que o curso estiver em atraso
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

            Forms\Components\Tabs::make('Gestão Completa do Curso')
                ->tabs([
                    // =====================================================
                    // ABA 1: DADOS GERAIS & VIGÊNCIA (Funcionalidade base)
                    // =====================================================
                    Forms\Components\Tabs\Tab::make('Geral e Vigência')
                        ->icon('heroicon-o-academic-cap')
                        ->schema([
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
                        ]),

                    // =====================================================
                    // ABA 2: ORGANIZAÇÃO E GESTÃO DO CURSO
                    // =====================================================
                    Forms\Components\Tabs\Tab::make('Organização e Gestão')
                        ->icon('heroicon-o-clipboard-document-check')
                        ->schema([
                            Forms\Components\Section::make('Instrumentos Normativos e Planos Curriculares')
                                ->schema([
                                    Forms\Components\Toggle::make('has_approved_curriculum')
                                        ->label('Plano Curricular Existente e Aprovado?')
                                        ->live()
                                        ->default(false),

                                    Forms\Components\TextInput::make('curriculum_approval_ref')
                                        ->label('Referência / Data de Aprovação')
                                        ->placeholder('Ex: Deliberação n.º 12/CU/2024')
                                        ->visible(fn (Get $get) => (bool) $get('has_approved_curriculum')),

                                    Forms\Components\FileUpload::make('curriculum_plan_file')
                                        ->label('Plano Curricular (PDF)')
                                        ->directory('courses/curricula')
                                        ->acceptedFileTypes(['application/pdf'])
                                        ->openable()
                                        ->downloadable()
                                        ->visible(fn (Get $get) => (bool) $get('has_approved_curriculum'))
                                        ->columnSpanFull(),

                                    Forms\Components\Toggle::make('has_postgrad_regulation')
                                        ->label('Existência de Regulamento da Pós-Graduação?')
                                        ->live()
                                        ->default(false),

                                    Forms\Components\FileUpload::make('regulation_file')
                                        ->label('Regulamento da Pós-Graduação (PDF)')
                                        ->directory('courses/regulations')
                                        ->acceptedFileTypes(['application/pdf'])
                                        ->openable()
                                        ->downloadable()
                                        ->visible(fn (Get $get) => (bool) $get('has_postgrad_regulation'))
                                        ->columnSpanFull(),
                                ])
                                ->columns(2),

                            Forms\Components\Section::make('Coordenação, Comissão Científica e Calendário')
                                ->schema([
                                    Forms\Components\TextInput::make('coordinator_name')
                                        ->label('Coordenador(a) do Curso')
                                        ->placeholder('Nome completo do coordenador'),

                                    Forms\Components\Select::make('coordination_functioning')
                                        ->label('Funcionamento da Coordenação')
                                        ->options([
                                            'regular' => 'Funcionamento Regular (com actas e reuniões)',
                                            'irregular' => 'Funcionamento Irregular',
                                            'nao_constituida' => 'Não Constituída / Inactiva',
                                        ])
                                        ->native(false),

                                    Forms\Components\Toggle::make('scientific_committee_active')
                                        ->label('Comissão Científica em Funcionamento?')
                                        ->helperText('Indique se a comissão reúne regularmente e emite pareceres.')
                                        ->default(false),

                                    Forms\Components\Select::make('academic_calendar_compliance')
                                        ->label('Cumprimento do Calendário Académico')
                                        ->options([
                                            'integral' => 'Cumprido Integralmente',
                                            'parcial' => 'Cumprido Parcialmente',
                                            'incumprimento' => 'Em Incumprimento / Atrasos Severos',
                                        ])
                                        ->native(false),

                                    Forms\Components\Textarea::make('governance_notes')
                                        ->label('Observações sobre Gestão e Calendário')
                                        ->rows(3)
                                        ->placeholder('Registe detalhes sobre reuniões da comissão científica, revisões curriculares ou desvios ao calendário académico...')
                                        ->columnSpanFull(),
                                ])
                                ->columns(2),
                        ]),

                    // =====================================================
                    // ABA 3: CORPO DOCENTE E QUALIFICAÇÃO ACADÉMICA
                    // =====================================================
                    Forms\Components\Tabs\Tab::make('Corpo Docente')
                        ->icon('heroicon-o-users')
                        ->schema([
                            Forms\Components\Section::make('Distribuição por Sexo')
                                ->schema([
                                    Forms\Components\TextInput::make('teachers_male')
                                        ->label('Docentes (Masculino)')
                                        ->numeric()
                                        ->minValue(0)
                                        ->default(0)
                                        ->live(onBlur: true),

                                    Forms\Components\TextInput::make('teachers_female')
                                        ->label('Docentes (Feminino)')
                                        ->numeric()
                                        ->minValue(0)
                                        ->default(0)
                                        ->live(onBlur: true),

                                    Forms\Components\Placeholder::make('total_teachers_preview')
                                        ->label('Total de Docentes')
                                        ->content(function (Get $get): string {
                                            $total = (int) $get('teachers_male') + (int) $get('teachers_female');
                                            return "{$total} docente(s)";
                                        }),
                                ])
                                ->columns(3),

                            Forms\Components\Section::make('Qualificações Académicas e Regime de Contratação')
                                ->schema([
                                    Forms\Components\TextInput::make('teachers_phd')
                                        ->label('Doutores (PhD)')
                                        ->numeric()
                                        ->minValue(0)
                                        ->default(0)
                                        ->live(onBlur: true),

                                    Forms\Components\TextInput::make('teachers_masters')
                                        ->label('Mestres')
                                        ->numeric()
                                        ->minValue(0)
                                        ->default(0)
                                        ->live(onBlur: true),

                                    Forms\Components\TextInput::make('teachers_other_qualifications')
                                        ->label('Licenciados / Especialistas')
                                        ->numeric()
                                        ->minValue(0)
                                        ->default(0)
                                        ->live(onBlur: true),

                                    Forms\Components\TextInput::make('teachers_full_time')
                                        ->label('Regime: Tempo Integral (Efectivos)')
                                        ->numeric()
                                        ->minValue(0)
                                        ->default(0)
                                        ->live(onBlur: true),

                                    Forms\Components\TextInput::make('teachers_part_time')
                                        ->label('Regime: Tempo Parcial / Convidados')
                                        ->numeric()
                                        ->minValue(0)
                                        ->default(0)
                                        ->live(onBlur: true),

                                    Forms\Components\Placeholder::make('teachers_consistency_check')
                                        ->label('Verificação de Consistência')
                                        ->content(function (Get $get): HtmlString {
                                            $totalSexo = (int) $get('teachers_male') + (int) $get('teachers_female');
                                            $totalGrau = (int) $get('teachers_phd') + (int) $get('teachers_masters') + (int) $get('teachers_other_qualifications');
                                            $totalRegime = (int) $get('teachers_full_time') + (int) $get('teachers_part_time');

                                            if ($totalSexo === 0 && $totalGrau === 0 && $totalRegime === 0) {
                                                return new HtmlString('<span class="text-gray-500 text-sm">Aguardando preenchimento.</span>');
                                            }

                                            if ($totalSexo === $totalGrau && $totalSexo === $totalRegime) {
                                                return new HtmlString("<span class='text-green-600 text-sm font-medium'>✓ Totais consistentes ({$totalSexo} docentes).</span>");
                                            }

                                            return new HtmlString(
                                                "<span class='text-amber-600 text-sm font-medium'>⚠️ Atenção: Sexo ({$totalSexo}), Qualificação ({$totalGrau}) e Regime ({$totalRegime}) não coincidem.</span>"
                                            );
                                        }),
                                ])
                                ->columns(3),

                            Forms\Components\Section::make('Investigação e Publicação Científica')
                                ->schema([
                                    Forms\Components\TextInput::make('teachers_with_research')
                                        ->label('N.º de Docentes com Investigação / Publicação Activa')
                                        ->numeric()
                                        ->minValue(0)
                                        ->default(0),

                                    Forms\Components\Textarea::make('research_experience_notes')
                                        ->label('Evidências de Investigação e Publicações')
                                        ->rows(3)
                                        ->placeholder('Ex: Linhas de investigação associadas ao curso, projectos financiados, artigos publicados em revistas indexadas nos últimos 3 anos...')
                                        ->columnSpanFull(),
                                ]),
                        ]),

                    // =====================================================
                    // ABA 4: ACOMPANHAMENTO E DESEMPENHO DOS ESTUDANTES
                    // =====================================================
                    Forms\Components\Tabs\Tab::make('Estudantes e Desempenho')
                        ->icon('heroicon-o-user-group')
                        ->schema([
                            Forms\Components\Section::make('Estudantes Inscritos')
                                ->schema([
                                    Forms\Components\TextInput::make('students_male')
                                        ->label('Inscritos (Masculino)')
                                        ->numeric()
                                        ->minValue(0)
                                        ->default(0)
                                        ->live(onBlur: true),

                                    Forms\Components\TextInput::make('students_female')
                                        ->label('Inscritos (Feminino)')
                                        ->numeric()
                                        ->minValue(0)
                                        ->default(0)
                                        ->live(onBlur: true),

                                    Forms\Components\TextInput::make('students_foreign')
                                        ->label('Estudantes Estrangeiros')
                                        ->numeric()
                                        ->minValue(0)
                                        ->default(0),

                                    Forms\Components\Placeholder::make('total_students_preview')
                                        ->label('Total de Inscritos')
                                        ->content(function (Get $get): string {
                                            $total = (int) $get('students_male') + (int) $get('students_female');
                                            return "{$total} estudante(s)";
                                        }),
                                ])
                                ->columns(4),

                            Forms\Components\Section::make('Indicadores de Desempenho (%)')
                                ->schema([
                                    Forms\Components\TextInput::make('pass_rate')
                                        ->label('Taxa de Aproveitamento')
                                        ->numeric()
                                        ->minValue(0)
                                        ->maxValue(100)
                                        ->step(0.01)
                                        ->suffix('%'),

                                    Forms\Components\TextInput::make('dropout_rate')
                                        ->label('Taxa de Desistência')
                                        ->numeric()
                                        ->minValue(0)
                                        ->maxValue(100)
                                        ->step(0.01)
                                        ->suffix('%'),

                                    Forms\Components\TextInput::make('retention_rate')
                                        ->label('Taxa de Retenção')
                                        ->numeric()
                                        ->minValue(0)
                                        ->maxValue(100)
                                        ->step(0.01)
                                        ->suffix('%'),
                                ])
                                ->columns(3),

                            Forms\Components\Section::make('Acompanhamento e Apoio Académico/Científico')
                                ->schema([
                                    Forms\Components\Select::make('supervisor_monitoring_status')
                                        ->label('Acompanhamento pelos Orientadores')
                                        ->options([
                                            'regular' => 'Regular e Documentado',
                                            'irregular' => 'Irregular / Esporádico',
                                            'insuficiente' => 'Insuficiente',
                                            'nao_aplicavel' => 'Não Aplicável (fase inicial)',
                                        ])
                                        ->native(false),

                                    Forms\Components\CheckboxList::make('academic_support_mechanisms')
                                        ->label('Mecanismos de Apoio Académico e Científico')
                                        ->options([
                                            'tutoria' => 'Tutoria académica individualizada',
                                            'seminarios' => 'Seminários e colóquios de investigação',
                                            'metodologia' => 'Oficinas de metodologia e escrita científica',
                                            'biblioteca_bases' => 'Acesso a bibliotecas e bases científicas',
                                            'bolsas_auxilio' => 'Bolsas de estudo / redução de propinas',
                                            'apoio_psicopedagogico' => 'Apoio psicopedagógico',
                                        ])
                                        ->columns(2)
                                        ->columnSpanFull(),

                                    Forms\Components\Textarea::make('student_monitoring_notes')
                                        ->label('Observações sobre Desempenho e Apoio')
                                        ->rows(3)
                                        ->placeholder('Detalhe causas de desistência/retenção ou acções de apoio implementadas...')
                                        ->columnSpanFull(),
                                ]),
                        ]),

                    // =====================================================
                    // ABA 5: ORIENTAÇÃO DE DISSERTAÇÕES E TESES
                    // =====================================================
                    Forms\Components\Tabs\Tab::make('Dissertações e Teses')
                        ->icon('heroicon-o-document-text')
                        ->schema([
                            Forms\Components\Section::make('Orientadores e Carga de Orientação')
                                ->schema([
                                    Forms\Components\TextInput::make('active_supervisors_count')
                                        ->label('N.º de Orientadores Activos')
                                        ->numeric()
                                        ->minValue(0)
                                        ->default(0)
                                        ->live(onBlur: true),

                                    Forms\Components\TextInput::make('max_students_per_supervisor')
                                        ->label('Limite Máximo por Orientador')
                                        ->numeric()
                                        ->minValue(1)
                                        ->placeholder('Ex: 5'),

                                    Forms\Components\Placeholder::make('supervisor_ratio_preview')
                                        ->label('Rácio Médio Actual')
                                        ->content(function (Get $get): string {
                                            $students = (int) $get('students_male') + (int) $get('students_female');
                                            $supervisors = (int) $get('active_supervisors_count');
                                            if ($supervisors <= 0) {
                                                return 'Sem orientadores registados';
                                            }
                                            $ratio = number_format($students / $supervisors, 1, ',', '.');
                                            return "{$ratio} estudante(s) por orientador";
                                        }),

                                    Forms\Components\Textarea::make('supervisor_assignment_criteria')
                                        ->label('Critérios de Atribuição dos Orientadores')
                                        ->rows(3)
                                        ->placeholder('Ex: Afinidade com a linha de investigação do tema, grau académico de Doutor, aprovação pela Comissão Científica...')
                                        ->columnSpanFull(),
                                ])
                                ->columns(3),

                            Forms\Components\Section::make('Planos de Trabalho e Defesas Públicas')
                                ->schema([
                                    Forms\Components\Select::make('has_work_plans_and_schedules')
                                        ->label('Existência de Planos de Trabalho e Cronogramas')
                                        ->options([
                                            'sim' => 'Sim — Todos os estudantes possuem plano e cronograma',
                                            'parcial' => 'Parcialmente — Apenas parte da turma entregou',
                                            'nao' => 'Não — Sem planos/cronogramas formalizados',
                                        ])
                                        ->native(false),

                                    Forms\Components\TextInput::make('defenses_completed_count')
                                        ->label('Defesas Públicas Realizadas')
                                        ->numeric()
                                        ->minValue(0)
                                        ->default(0),

                                    Forms\Components\Textarea::make('defense_evaluation_procedures')
                                        ->label('Procedimentos de Avaliação e Defesa Pública')
                                        ->rows(4)
                                        ->placeholder('Descreva o processo: submissão do projecto/dissertação, nomeação do júri, parecer dos arguentes, pré-defesa, sessão pública e homologação da acta...')
                                        ->columnSpanFull(),
                                ])
                                ->columns(2),
                        ]),
                ])
                ->persistTabInQueryString()
                ->columnSpanFull(),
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

                // Novas colunas de gestão académica (podem ser mostradas/ocultadas pelo utilizador)
                Tables\Columns\IconColumn::make('has_approved_curriculum')
                    ->label('Plano Aprovado')
                    ->boolean()
                    ->toggleable(isToggledHiddenByDefault: true),

                Tables\Columns\TextColumn::make('total_teachers')
                    ->label('Docentes')
                    ->state(fn (Course $record) => $record->total_teachers)
                    ->badge()
                    ->color('gray')
                    ->tooltip(fn (Course $record) => "M: {$record->teachers_male} | F: {$record->teachers_female} | PhD: {$record->teachers_phd}")
                    ->toggleable(),

                Tables\Columns\TextColumn::make('total_students')
                    ->label('Estudantes')
                    ->state(fn (Course $record) => $record->total_students)
                    ->badge()
                    ->color('info')
                    ->tooltip(fn (Course $record) => "M: {$record->students_male} | F: {$record->students_female} | Estrangeiros: {$record->students_foreign}")
                    ->toggleable(),

                Tables\Columns\TextColumn::make('pass_rate')
                    ->label('Aproveit.')
                    ->formatStateUsing(fn ($state) => $state !== null ? number_format((float) $state, 1, ',', '.') . '%' : '—')
                    ->toggleable(isToggledHiddenByDefault: true),

                Tables\Columns\TextColumn::make('student_supervisor_ratio')
                    ->label('Est./Orient.')
                    ->state(fn (Course $record) => $record->student_supervisor_ratio !== null
                        ? number_format($record->student_supervisor_ratio, 1, ',', '.') . '/orient.'
                        : '—')
                    ->toggleable(isToggledHiddenByDefault: true),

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

                Tables\Filters\TernaryFilter::make('has_approved_curriculum')
                    ->label('Plano Curricular Aprovado'),

                Tables\Filters\SelectFilter::make('academic_calendar_compliance')
                    ->label('Cumprimento do Calendário')
                    ->options([
                        'integral' => 'Cumprido Integralmente',
                        'parcial' => 'Cumprido Parcialmente',
                        'incumprimento' => 'Em Incumprimento',
                    ]),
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