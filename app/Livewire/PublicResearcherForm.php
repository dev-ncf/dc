<?php

namespace App\Livewire;

use App\Models\OrganicUnit;
use App\Models\Researcher;
use App\Models\ResearchLine;
use Filament\Forms;
use Filament\Forms\Concerns\InteractsWithForms;
use Filament\Forms\Contracts\HasForms;
use Filament\Forms\Form;
use Livewire\Attributes\Layout;
use Livewire\Attributes\Locked;
use Livewire\Attributes\Title;
use Livewire\Component;

#[Layout('components.layouts.app')]
#[Title('Cadastro de Investigadores')]
class PublicResearcherForm extends Component implements HasForms
{
    use InteractsWithForms;

    public ?array $data = [];

    #[Locked]
    public ?int $researcherId = null;

    #[Locked]
    public ?int $presetOrganicUnitId = null;

    #[Locked]
    public bool $isEditMode = false;

    public bool $submitted = false;

    public function mount(?int $researcher = null): void
    {
        if ($researcher !== null) {
            $record = Researcher::with('researchLines')->findOrFail($researcher);
            $this->researcherId = $record->id;
            $this->isEditMode = true;

            $formData = $record->toArray();
            $formData['researchLines'] = $record->researchLines->pluck('id')->toArray();

            $this->form->fill($formData);
            return;
        }

        $unitId = request()->integer('organic_unit') ?: null;
        $this->presetOrganicUnitId = $unitId;

        $this->form->fill([
            'academic_title' => 'Doutor',
            'organic_unit_id' => $unitId,
        ]);
    }

    public function form(Form $form): Form
    {
        return $form
            ->schema([
                Forms\Components\Section::make('Identificação e Contactos')
                    ->schema([
                        Forms\Components\FileUpload::make('photo')
                            ->label('Fotografia')
                            ->image()
                            ->avatar()
                            ->disk(config('filament.default_filesystem_disk', 'public'))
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
                            ->label('Contacto (WhatsApp / Telefone)')
                            ->tel()
                            ->placeholder('Ex: 847204235')
                            ->maxLength(255),

                        Forms\Components\TextInput::make('email')
                            ->label('E-mail')
                            ->email()
                            ->unique(
                                table: 'researchers',
                                column: 'email',
                                ignorable: fn () => $this->researcherId ? Researcher::find($this->researcherId) : null,
                            )
                            ->validationMessages([
                                'unique' => 'Este e-mail já está registado. Caso precise actualizar os seus dados, solicite o seu link pessoal à coordenação.',
                            ])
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
                            ->options(fn () => OrganicUnit::query()->orderBy('name')->pluck('name', 'id'))
                            ->searchable()
                            ->preload()
                            ->disabled(fn () => $this->presetOrganicUnitId !== null && !$this->isEditMode)
                            ->dehydrated()
                            ->required(),

                        Forms\Components\Select::make('researchLines')
                            ->label('Linha(s) de Pesquisa')
                            ->options(fn () => ResearchLine::query()->orderBy('title')->pluck('title', 'id'))
                            ->multiple()
                            ->searchable()
                            ->preload(),
                    ])->columns(2),

                Forms\Components\Section::make('Formação Académica')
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
            ])
            ->statePath('data');
    }

    public function submit(): void
    {
        $state = $this->form->getState();

        $researchLines = $state['researchLines'] ?? [];
        unset($state['researchLines']);

        if ($this->isEditMode && $this->researcherId) {
            $researcher = Researcher::findOrFail($this->researcherId);
            $researcher->update(array_merge($state, [
                'submitted_via_link' => true,
            ]));
        } else {
            if ($this->presetOrganicUnitId) {
                $state['organic_unit_id'] = $this->presetOrganicUnitId;
            }

            $researcher = Researcher::create(array_merge($state, [
                'status' => 'pending',
                'submitted_via_link' => true,
            ]));
        }

        $researcher->researchLines()->sync($researchLines);

        $this->submitted = true;
    }

    public function render()
    {
        return view('livewire.public-researcher-form');
    }
}