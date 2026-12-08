<?php

namespace App\Livewire;

use Illuminate\Support\Collection;
use Illuminate\Support\Facades\DB;
use Livewire\Attributes\Url;
use Livewire\Component;

class ProductionRanking extends Component
{
    #[Url]
    public string $tab = 'units'; // 'units' | 'researchers'

    #[Url]
    public string $search = '';

    #[Url]
    public string $year = '';

    #[Url]
    public string $unitType = '';

    #[Url]
    public string $statusMode = 'realized_and_active'; // 'realized_only' | 'realized_and_active' | 'all'

    #[Url]
    public string $sortBy = 'score'; // 'score' | 'total' | 'publications' | 'events' | 'projects'

    #[Url]
    public string $sortDirection = 'desc';

    public bool $onlyRegisteredResearchers = false;

    public function setTab(string $tab): void
    {
        $this->tab = in_array($tab, ['units', 'researchers'], true) ? $tab : 'units';
        $this->search = '';
    }

    public function sort(string $column): void
    {
        if ($this->sortBy === $column) {
            $this->sortDirection = $this->sortDirection === 'desc' ? 'asc' : 'desc';
        } else {
            $this->sortBy = $column;
            $this->sortDirection = 'desc';
        }
    }

    public function resetFilters(): void
    {
        $this->reset(['search', 'year', 'unitType', 'onlyRegisteredResearchers']);
        $this->statusMode = 'realized_and_active';
        $this->sortBy = 'score';
        $this->sortDirection = 'desc';
    }

    /**
     * Anos disponíveis nas tabelas de produção.
     */
    public function getAvailableYearsProperty(): array
    {
        $pubYears = DB::table('publications')
            ->whereNull('deleted_at')
            ->distinct()
            ->pluck('publication_year')
            ->filter()
            ->map(fn ($y) => (int) $y);

        $eventYears = DB::table('events')
            ->selectRaw('DISTINCT YEAR(start_date) as y')
            ->pluck('y')
            ->filter()
            ->map(fn ($y) => (int) $y);

        $projYears = DB::table('research_projects')
            ->whereNull('deleted_at')
            ->selectRaw('DISTINCT COALESCE(YEAR(start_date), YEAR(created_at)) as y')
            ->pluck('y')
            ->filter()
            ->map(fn ($y) => (int) $y);

        return $pubYears->merge($eventYears)
            ->merge($projYears)
            ->unique()
            ->sortDesc()
            ->values()
            ->all();
    }

    /**
     * Ranking por Unidade Orgânica.
     */
    public function getUnitRankingProperty(): Collection
    {
        $unitsQuery = DB::table('organic_units')
            ->select('id', 'name', 'sigla', 'type', 'location');

        if ($this->unitType !== '') {
            $unitsQuery->where('type', $this->unitType);
        }

        $units = $unitsQuery->get()->keyBy('id')->map(function ($u) {
            return [
                'id' => $u->id,
                'name' => trim($u->name),
                'sigla' => $u->sigla,
                'type' => $u->type,
                'location' => $u->location,
                'publications' => 0,
                'views_downloads' => 0,
                'events' => 0,
                'research_projects' => 0,
                'extension_projects' => 0,
                'innovation_projects' => 0,
                'cooperation_projects' => 0,
                'projects' => 0,
                'total' => 0,
                'score' => 0,
            ];
        });

        // 1. Publicações (com fallback de unidade via comunidade ou utilizador)
        $pubs = DB::table('publications as p')
            ->leftJoin('communities as c', 'c.id', '=', 'p.community_id')
            ->leftJoin('users as u', 'u.id', '=', 'p.user_id')
            ->whereNull('p.deleted_at')
            ->when($this->statusMode !== 'all', fn ($q) => $q->where('p.status', 'approved'))
            ->when($this->year !== '', fn ($q) => $q->where('p.publication_year', (int) $this->year))
            ->selectRaw('COALESCE(p.organic_unit_id, c.organic_unit_id, u.organic_unit_id) as unit_id, COUNT(p.id) as total')
            ->groupBy('unit_id')
            ->get();

        foreach ($pubs as $row) {
            if ($row->unit_id && $units->has($row->unit_id)) {
                $item = $units->get($row->unit_id);
                $item['publications'] += (int) $row->total;
                $units->put($row->unit_id, $item);
            }
        }

        // Acessos (Visualizações + Downloads) do repositório por unidade
        $accesses = DB::table('publication_access_logs as pal')
            ->join('publications as p', 'p.id', '=', 'pal.publication_id')
            ->leftJoin('communities as c', 'c.id', '=', 'p.community_id')
            ->leftJoin('users as u', 'u.id', '=', 'p.user_id')
            ->whereNull('p.deleted_at')
            ->when($this->statusMode !== 'all', fn ($q) => $q->where('p.status', 'approved'))
            ->when($this->year !== '', fn ($q) => $q->where('p.publication_year', (int) $this->year))
            ->selectRaw('COALESCE(p.organic_unit_id, c.organic_unit_id, u.organic_unit_id) as unit_id, COUNT(pal.id) as total')
            ->groupBy('unit_id')
            ->get();

        foreach ($accesses as $row) {
            if ($row->unit_id && $units->has($row->unit_id)) {
                $item = $units->get($row->unit_id);
                $item['views_downloads'] += (int) $row->total;
                $units->put($row->unit_id, $item);
            }
        }

        // 2. Eventos
        $events = DB::table('events as e')
            ->leftJoin('users as u', 'u.id', '=', 'e.user_id')
            ->when($this->statusMode === 'realized_only', fn ($q) => $q->where('e.is_published', 1)->where('e.is_completed', 1))
            ->when($this->statusMode === 'realized_and_active', fn ($q) => $q->where('e.is_published', 1))
            ->when($this->year !== '', fn ($q) => $q->whereYear('e.start_date', (int) $this->year))
            ->selectRaw('COALESCE(e.organic_unit_id, u.organic_unit_id) as unit_id, COUNT(e.id) as total')
            ->groupBy('unit_id')
            ->get();

        foreach ($events as $row) {
            if ($row->unit_id && $units->has($row->unit_id)) {
                $item = $units->get($row->unit_id);
                $item['events'] += (int) $row->total;
                $units->put($row->unit_id, $item);
            }
        }

        // 3a. Projectos de Investigação
        $researchProjs = DB::table('research_projects as rp')
            ->leftJoin('users as u', 'u.id', '=', 'rp.coordinator_id')
            ->whereNull('rp.deleted_at')
            ->when($this->statusMode === 'realized_only', fn ($q) => $q->whereIn('rp.status', ['completed', 'in_execution', 'funded']))
            ->when($this->statusMode === 'realized_and_active', fn ($q) => $q->whereNotIn('rp.status', ['rejected', 'pending_validation']))
            ->when($this->year !== '', fn ($q) => $q->whereRaw('COALESCE(YEAR(rp.start_date), YEAR(rp.created_at)) = ?', [(int) $this->year]))
            ->selectRaw('COALESCE(rp.organic_unit_id, u.organic_unit_id) as unit_id, COUNT(rp.id) as total')
            ->groupBy('unit_id')
            ->get();

        foreach ($researchProjs as $row) {
            if ($row->unit_id && $units->has($row->unit_id)) {
                $item = $units->get($row->unit_id);
                $item['research_projects'] += (int) $row->total;
                $units->put($row->unit_id, $item);
            }
        }

        // 3b. Projectos de Extensão (organic_unit vem do coordenador)
        $extensionProjs = DB::table('extension_projects as ep')
            ->join('users as u', 'u.id', '=', 'ep.coordinator_id')
            ->when($this->statusMode === 'realized_only', fn ($q) => $q->whereIn('ep.status', ['completed', 'in_execution', 'in_progress', 'approved']))
            ->when($this->statusMode === 'realized_and_active', fn ($q) => $q->whereNotIn('ep.status', ['rejected', 'canceled']))
            ->when($this->year !== '', fn ($q) => $q->whereRaw('COALESCE(YEAR(ep.start_date), YEAR(ep.created_at)) = ?', [(int) $this->year]))
            ->selectRaw('u.organic_unit_id as unit_id, COUNT(ep.id) as total')
            ->groupBy('unit_id')
            ->get();

        foreach ($extensionProjs as $row) {
            if ($row->unit_id && $units->has($row->unit_id)) {
                $item = $units->get($row->unit_id);
                $item['extension_projects'] += (int) $row->total;
                $units->put($row->unit_id, $item);
            }
        }

        // 3c. Projectos de Inovação (organic_unit vem do inventor)
        $innovationProjs = DB::table('innovation_projects as ip')
            ->join('users as u', 'u.id', '=', 'ip.inventor_id')
            ->when($this->statusMode === 'realized_only', fn ($q) => $q->whereIn('ip.status', ['completed', 'in_execution', 'in_progress', 'approved']))
            ->when($this->statusMode === 'realized_and_active', fn ($q) => $q->whereNotIn('ip.status', ['rejected', 'canceled']))
            ->when($this->year !== '', fn ($q) => $q->whereYear('ip.created_at', (int) $this->year))
            ->selectRaw('u.organic_unit_id as unit_id, COUNT(ip.id) as total')
            ->groupBy('unit_id')
            ->get();

        foreach ($innovationProjs as $row) {
            if ($row->unit_id && $units->has($row->unit_id)) {
                $item = $units->get($row->unit_id);
                $item['innovation_projects'] += (int) $row->total;
                $units->put($row->unit_id, $item);
            }
        }

        // 3d. Projectos de Cooperação (coordinator_id aponta para researchers)
        $coopProjs = DB::table('cooperation_projects as cp')
            ->leftJoin('researchers as r', 'r.id', '=', 'cp.coordinator_id')
            ->when($this->statusMode === 'realized_only', fn ($q) => $q->whereIn('cp.status', ['completed', 'in_progress', 'approved']))
            ->when($this->statusMode === 'realized_and_active', fn ($q) => $q->whereNotIn('cp.status', ['canceled', 'suspended']))
            ->when($this->year !== '', fn ($q) => $q->whereRaw('COALESCE(YEAR(cp.start_date), YEAR(cp.created_at)) = ?', [(int) $this->year]))
            ->selectRaw('COALESCE(cp.organic_unit_id, r.organic_unit_id) as unit_id, COUNT(cp.id) as total')
            ->groupBy('unit_id')
            ->get();

        foreach ($coopProjs as $row) {
            if ($row->unit_id && $units->has($row->unit_id)) {
                $item = $units->get($row->unit_id);
                $item['cooperation_projects'] += (int) $row->total;
                $units->put($row->unit_id, $item);
            }
        }

        // Calcular totais, pontuação e aplicar pesquisa/ordenação
        return $units->map(function ($u) {
            $u['projects'] = $u['research_projects'] + $u['extension_projects'] + $u['innovation_projects'] + $u['cooperation_projects'];
            $u['total'] = $u['publications'] + $u['events'] + $u['projects'];
            // Pontuação ponderada: Projecto = 5 pts | Publicação = 3 pts | Evento = 2 pts
            $u['score'] = ($u['projects'] * 5) + ($u['publications'] * 3) + ($u['events'] * 2);
            return $u;
        })
        ->when($this->search !== '', function (Collection $col) {
            $term = mb_strtolower(trim($this->search), 'UTF-8');
            return $col->filter(fn ($u) =>
                str_contains(mb_strtolower($u['name'], 'UTF-8'), $term) ||
                str_contains(mb_strtolower($u['sigla'], 'UTF-8'), $term) ||
                str_contains(mb_strtolower($u['location'], 'UTF-8'), $term)
            );
        })
        ->sortBy([
            [$this->sortBy, $this->sortDirection],
            ['total', 'desc'],
            ['name', 'asc'],
        ])
        ->values();
    }

    /**
     * Ranking por Investigador / Docente / Researcher.
     */
    public function getResearcherRankingProperty(): Collection
    {
        $unitMap = DB::table('organic_units')->get()->keyBy('id');

        $profiles = collect();        // key: string ('r_1', 'u_2', 'ext_hash')
        $emailToKey = [];             // email lowercase => profile key
        $nameToKey = [];              // normalized name => profile key
        $researcherIdToKey = [];      // researchers.id => profile key
        $userIdToKey = [];            // users.id => profile key

        // 1. Carregar Researchers oficiais
        $researchers = DB::table('researchers')->get();
        foreach ($researchers as $r) {
            $key = 'r_' . $r->id;
            $normName = $this->normalizeName($r->name);
            $email = $r->email ? mb_strtolower(trim($r->email), 'UTF-8') : null;
            $unit = $r->organic_unit_id ? $unitMap->get($r->organic_unit_id) : null;

            $profiles->put($key, [
                'key' => $key,
                'name' => trim($r->name),
                'title' => $r->academic_title ?: 'Investigador',
                'email' => $email,
                'photo' => $r->photo,
                'unit_id' => $r->organic_unit_id,
                'unit_sigla' => $unit?->sigla ?? '—',
                'unit_name' => $unit?->name ?? 'Sem unidade associada',
                'registered' => true,
                'publications' => 0,
                'events' => 0,
                'projects' => 0,
                'total' => 0,
                'score' => 0,
            ]);

            $researcherIdToKey[$r->id] = $key;
            if ($email) {
                $emailToKey[$email] = $key;
            }
            if ($normName !== '') {
                $nameToKey[$normName] = $key;
            }
        }

        // 2. Carregar Utilizadores (docentes/investigadores ou coordenadores) e unificar por e-mail/nome
        $users = DB::table('users')->where('is_active', 1)->get();
        foreach ($users as $u) {
            $email = mb_strtolower(trim($u->email), 'UTF-8');
            $normName = $this->normalizeName($u->name);

            $matchedKey = $emailToKey[$email] ?? $nameToKey[$normName] ?? null;

            if ($matchedKey) {
                $userIdToKey[$u->id] = $matchedKey;
                $profile = $profiles->get($matchedKey);
                if (!$profile['unit_id'] && $u->organic_unit_id) {
                    $unit = $unitMap->get($u->organic_unit_id);
                    $profile['unit_id'] = $u->organic_unit_id;
                    $profile['unit_sigla'] = $unit?->sigla ?? '—';
                    $profile['unit_name'] = $unit?->name ?? 'Sem unidade associada';
                    $profiles->put($matchedKey, $profile);
                }
                continue;
            }

            // Só cria perfil autónomo se for docente/investigador ou tiver produção associada
            if (in_array($u->user_type, ['docente', 'investigador'], true)) {
                $key = 'u_' . $u->id;
                $unit = $u->organic_unit_id ? $unitMap->get($u->organic_unit_id) : null;

                $profiles->put($key, [
                    'key' => $key,
                    'name' => trim($u->name),
                    'title' => ucfirst($u->user_type),
                    'email' => $email,
                    'photo' => null,
                    'unit_id' => $u->organic_unit_id,
                    'unit_sigla' => $unit?->sigla ?? '—',
                    'unit_name' => $unit?->name ?? 'Sem unidade associada',
                    'registered' => true,
                    'publications' => 0,
                    'events' => 0,
                    'projects' => 0,
                    'total' => 0,
                    'score' => 0,
                ]);

                $userIdToKey[$u->id] = $key;
                $emailToKey[$email] = $key;
                if ($normName !== '') {
                    $nameToKey[$normName] = $key;
                }
            }
        }

        // Helper para garantir perfil para autores/coordenadores dinâmicos
        $resolveOrCreateByUser = function (?int $userId, ?string $fallbackName = null, ?int $unitId = null) use (&$profiles, &$userIdToKey, &$nameToKey, $users, $unitMap): ?string {
            if ($userId && isset($userIdToKey[$userId])) {
                return $userIdToKey[$userId];
            }
            if ($userId) {
                $u = $users->firstWhere('id', $userId);
                if ($u) {
                    $key = 'u_' . $u->id;
                    $resolvedUnitId = $unitId ?? $u->organic_unit_id;
                    $unit = $resolvedUnitId ? $unitMap->get($resolvedUnitId) : null;

                    $profiles->put($key, [
                        'key' => $key,
                        'name' => trim($u->name),
                        'title' => ucfirst($u->user_type),
                        'email' => mb_strtolower($u->email, 'UTF-8'),
                        'photo' => null,
                        'unit_id' => $resolvedUnitId,
                        'unit_sigla' => $unit?->sigla ?? '—',
                        'unit_name' => $unit?->name ?? 'Sem unidade associada',
                        'registered' => in_array($u->user_type, ['docente', 'investigador'], true),
                        'publications' => 0,
                        'events' => 0,
                        'projects' => 0,
                        'total' => 0,
                        'score' => 0,
                    ]);
                    $userIdToKey[$u->id] = $key;
                    $nameToKey[$this->normalizeName($u->name)] = $key;
                    return $key;
                }
            }
            if ($fallbackName && trim($fallbackName) !== '') {
                $norm = $this->normalizeName($fallbackName);
                if (isset($nameToKey[$norm])) {
                    return $nameToKey[$norm];
                }
                if (!$this->onlyRegisteredResearchers) {
                    $key = 'ext_' . md5($norm);
                    $unit = $unitId ? $unitMap->get($unitId) : null;
                    $profiles->put($key, [
                        'key' => $key,
                        'name' => trim($fallbackName),
                        'title' => 'Autor / Colaborador',
                        'email' => null,
                        'photo' => null,
                        'unit_id' => $unitId,
                        'unit_sigla' => $unit?->sigla ?? '—',
                        'unit_name' => $unit?->name ?? '—',
                        'registered' => false,
                        'publications' => 0,
                        'events' => 0,
                        'projects' => 0,
                        'total' => 0,
                        'score' => 0,
                    ]);
                    $nameToKey[$norm] = $key;
                    return $key;
                }
            }
            return null;
        };

        $increment = function (?string $key, string $field, ?int $unitId = null) use (&$profiles, $unitMap): void {
            if (!$key || !$profiles->has($key)) {
                return;
            }
            $item = $profiles->get($key);
            $item[$field] += 1;
            if (!$item['unit_id'] && $unitId) {
                $unit = $unitMap->get($unitId);
                $item['unit_id'] = $unitId;
                $item['unit_sigla'] = $unit?->sigla ?? '—';
                $item['unit_name'] = $unit?->name ?? '—';
            }
            $profiles->put($key, $item);
        };

        // 3. Publicações (atribuídas ao author_name real, evitando atribuir ao admin que apenas submeteu)
        $pubs = DB::table('publications as p')
            ->leftJoin('communities as c', 'c.id', '=', 'p.community_id')
            ->whereNull('p.deleted_at')
            ->when($this->statusMode !== 'all', fn ($q) => $q->where('p.status', 'approved'))
            ->when($this->year !== '', fn ($q) => $q->where('p.publication_year', (int) $this->year))
            ->select('p.author_name', 'p.author_qualification', 'p.user_id', DB::raw('COALESCE(p.organic_unit_id, c.organic_unit_id) as unit_id'))
            ->get();

        foreach ($pubs as $p) {
            $normAuthor = $this->normalizeName($p->author_name);
            $key = $nameToKey[$normAuthor] ?? null;

            if (!$key) {
                $key = $resolveOrCreateByUser(null, $p->author_name, $p->unit_id);
                if ($key && $p->author_qualification && $profiles->has($key)) {
                    $prof = $profiles->get($key);
                    $prof['title'] = $p->author_qualification;
                    $profiles->put($key, $prof);
                }
            }
            $increment($key, 'publications', $p->unit_id);
        }

        // 4. Eventos (atribui ao user_id se não nulo e também aos docentes listados no JSON `professors`)
        $events = DB::table('events')
            ->when($this->statusMode === 'realized_only', fn ($q) => $q->where('is_published', 1)->where('is_completed', 1))
            ->when($this->statusMode === 'realized_and_active', fn ($q) => $q->where('is_published', 1))
            ->when($this->year !== '', fn ($q) => $q->whereYear('start_date', (int) $this->year))
            ->select('user_id', 'organic_unit_id', 'professors')
            ->get();

        foreach ($events as $e) {
            $creditedKeys = [];

            if ($e->user_id) {
                $k = $resolveOrCreateByUser((int) $e->user_id, null, $e->organic_unit_id);
                if ($k) {
                    $creditedKeys[$k] = true;
                }
            }

            $profs = json_decode($e->professors ?? '[]', true);
            if (is_array($profs)) {
                foreach ($profs as $profName) {
                    if (is_string($profName) && trim($profName) !== '') {
                        $k = $resolveOrCreateByUser(null, $profName, $e->organic_unit_id);
                        if ($k) {
                            $creditedKeys[$k] = true;
                        }
                    }
                }
            }

            foreach (array_keys($creditedKeys) as $k) {
                $increment($k, 'events', $e->organic_unit_id);
            }
        }

        // 5a. Projectos de Investigação
        $researchProjs = DB::table('research_projects')
            ->whereNull('deleted_at')
            ->when($this->statusMode === 'realized_only', fn ($q) => $q->whereIn('status', ['completed', 'in_execution', 'funded']))
            ->when($this->statusMode === 'realized_and_active', fn ($q) => $q->whereNotIn('status', ['rejected', 'pending_validation']))
            ->when($this->year !== '', fn ($q) => $q->whereRaw('COALESCE(YEAR(start_date), YEAR(created_at)) = ?', [(int) $this->year]))
            ->select('coordinator_id', 'organic_unit_id')
            ->get();

        foreach ($researchProjs as $rp) {
            $k = $resolveOrCreateByUser($rp->coordinator_id ? (int) $rp->coordinator_id : null, null, $rp->organic_unit_id);
            $increment($k, 'projects', $rp->organic_unit_id);
        }

        // 5b. Projectos de Extensão
        $extensionProjs = DB::table('extension_projects')
            ->when($this->statusMode === 'realized_only', fn ($q) => $q->whereIn('status', ['completed', 'in_execution', 'in_progress', 'approved']))
            ->when($this->statusMode === 'realized_and_active', fn ($q) => $q->whereNotIn('status', ['rejected', 'canceled']))
            ->when($this->year !== '', fn ($q) => $q->whereRaw('COALESCE(YEAR(start_date), YEAR(created_at)) = ?', [(int) $this->year]))
            ->select('coordinator_id')
            ->get();

        foreach ($extensionProjs as $ep) {
            $k = $resolveOrCreateByUser((int) $ep->coordinator_id);
            $increment($k, 'projects');
        }

        // 5c. Projectos de Inovação
        $innovationProjs = DB::table('innovation_projects')
            ->when($this->statusMode === 'realized_only', fn ($q) => $q->whereIn('status', ['completed', 'in_execution', 'in_progress', 'approved']))
            ->when($this->statusMode === 'realized_and_active', fn ($q) => $q->whereNotIn('status', ['rejected', 'canceled']))
            ->when($this->year !== '', fn ($q) => $q->whereYear('created_at', (int) $this->year))
            ->select('inventor_id')
            ->get();

        foreach ($innovationProjs as $ip) {
            $k = $resolveOrCreateByUser((int) $ip->inventor_id);
            $increment($k, 'projects');
        }

        // 5d. Projectos de Cooperação (coordinator_id => researchers.id)
        $coopProjs = DB::table('cooperation_projects')
            ->when($this->statusMode === 'realized_only', fn ($q) => $q->whereIn('status', ['completed', 'in_progress', 'approved']))
            ->when($this->statusMode === 'realized_and_active', fn ($q) => $q->whereNotIn('status', ['canceled', 'suspended']))
            ->when($this->year !== '', fn ($q) => $q->whereRaw('COALESCE(YEAR(start_date), YEAR(created_at)) = ?', [(int) $this->year]))
            ->select('coordinator_id', 'organic_unit_id')
            ->get();

        foreach ($coopProjs as $cp) {
            $k = $researcherIdToKey[$cp->coordinator_id] ?? null;
            $increment($k, 'projects', $cp->organic_unit_id);
        }

        // Calcular totais e filtrar
        return $profiles->map(function ($p) {
            $p['total'] = $p['publications'] + $p['events'] + $p['projects'];
            $p['score'] = ($p['projects'] * 5) + ($p['publications'] * 3) + ($p['events'] * 2);
            return $p;
        })
        ->filter(function ($p) {
            // Exibir apenas quem tem produção OU se estiver a pesquisar explicitamente
            if ($this->search === '' && $p['total'] === 0) {
                return false;
            }
            if ($this->onlyRegisteredResearchers && !$p['registered']) {
                return false;
            }
            if ($this->unitType !== '' && $p['unit_id']) {
                $unit = DB::table('organic_units')->where('id', $p['unit_id'])->first();
                if ($unit && $unit->type !== $this->unitType) {
                    return false;
                }
            }
            return true;
        })
        ->when($this->search !== '', function (Collection $col) {
            $term = mb_strtolower(trim($this->search), 'UTF-8');
            return $col->filter(fn ($p) =>
                str_contains(mb_strtolower($p['name'], 'UTF-8'), $term) ||
                str_contains(mb_strtolower($p['unit_name'], 'UTF-8'), $term) ||
                str_contains(mb_strtolower($p['unit_sigla'], 'UTF-8'), $term)
            );
        })
        ->sortBy([
            [$this->sortBy, $this->sortDirection],
            ['total', 'desc'],
            ['name', 'asc'],
        ])
        ->values();
    }

    private function normalizeName(?string $name): string
    {
        if (!$name) {
            return '';
        }
        $clean = preg_replace('/\s+/', ' ', trim($name));
        return mb_strtolower($clean, 'UTF-8');
    }

    public function render()
    {
        $rows = $this->tab === 'units'
            ? $this->unitRanking
            : $this->researcherRanking;

        return view('livewire.production-ranking', [
            'rows' => $rows,
            'topThree' => $rows->take(3),
            'years' => $this->availableYears,
        ]);
    }
}