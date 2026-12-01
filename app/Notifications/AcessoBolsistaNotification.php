<?php

namespace App\Notifications;

use Illuminate\Bus\Queueable;
use Illuminate\Notifications\Messages\MailMessage;
use Illuminate\Notifications\Notification;

class AcessoBolsistaNotification extends Notification
{
    use Queueable;

    public function __construct(
        public string $plainPassword,
        public bool $isReset = false,
    ) {}

    public function via(object $notifiable): array
    {
        return ['mail'];
    }

    public function toMail(object $notifiable): MailMessage
    {
        $loginUrl = url('/admin/login');

        return (new MailMessage)
            ->subject('Acesso ao Portal do Bolsista – Direcção Científica (UniRovuma)')
            ->greeting("Prezado(a) {$notifiable->name},")
            ->line($this->isReset
                ? 'A sua senha de acesso ao Portal do Bolsista da Universidade Rovuma foi redefinida.'
                : 'Foi criada a sua conta de acesso ao Portal do Bolsista da Universidade Rovuma para submissão periódica do Relatório de Progresso.')
            ->line("**E-mail:** {$notifiable->email}")
            ->line("**Senha de acesso:** {$this->plainPassword}")
            ->action('Aceder ao Portal do Bolsista', $loginUrl)
            ->line('Por segurança, recomendamos que altere a sua senha no perfil após o primeiro acesso.')
            ->salutation('Atenciosamente, Direcção Científica – Universidade Rovuma');
    }
}