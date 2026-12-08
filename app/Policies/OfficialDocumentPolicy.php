<?php

namespace App\Policies;

use App\Models\User;
use App\Models\OfficialDocument;
use Illuminate\Auth\Access\HandlesAuthorization;

class OfficialDocumentPolicy
{
    use HandlesAuthorization;

    /**
     * Determine whether the user can view any models.
     */
    public function viewAny(User $user): bool
    {
        return $user->can('view_any_official::document');
    }

    /**
     * Determine whether the user can view the model.
     */
    public function view(User $user, OfficialDocument $officialDocument): bool
    {
        return $user->can('view_official::document');
    }

    /**
     * Determine whether the user can create models.
     */
    public function create(User $user): bool
    {
        return $user->can('create_official::document');
    }

    /**
     * Determine whether the user can update the model.
     */
    public function update(User $user, OfficialDocument $officialDocument): bool
    {
        return $user->can('update_official::document');
    }

    /**
     * Determine whether the user can delete the model.
     */
    public function delete(User $user, OfficialDocument $officialDocument): bool
    {
        return $user->can('delete_official::document');
    }

    /**
     * Determine whether the user can bulk delete.
     */
    public function deleteAny(User $user): bool
    {
        return $user->can('delete_any_official::document');
    }

    /**
     * Determine whether the user can permanently delete.
     */
    public function forceDelete(User $user, OfficialDocument $officialDocument): bool
    {
        return $user->can('force_delete_official::document');
    }

    /**
     * Determine whether the user can permanently bulk delete.
     */
    public function forceDeleteAny(User $user): bool
    {
        return $user->can('force_delete_any_official::document');
    }

    /**
     * Determine whether the user can restore.
     */
    public function restore(User $user, OfficialDocument $officialDocument): bool
    {
        return $user->can('restore_official::document');
    }

    /**
     * Determine whether the user can bulk restore.
     */
    public function restoreAny(User $user): bool
    {
        return $user->can('restore_any_official::document');
    }

    /**
     * Determine whether the user can replicate.
     */
    public function replicate(User $user, OfficialDocument $officialDocument): bool
    {
        return $user->can('replicate_official::document');
    }

    /**
     * Determine whether the user can reorder.
     */
    public function reorder(User $user): bool
    {
        return $user->can('reorder_official::document');
    }
}
