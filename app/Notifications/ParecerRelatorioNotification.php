<?php

namespace App\Notifications;

use App\Models\RelatorioProgresso;
use Illuminate\Bus\Queueable;
use Illuminate\Notifications\Messages\MailMessage;
use Illuminate\Notifications\Notification;

class ParecerRelatorioNotification extends Notification
{
    use Queueable;

    public function __construct(public RelatorioProgresso $relatorio) {}

    public function via(object $notifiable): array
    {
        return ['mail'];
    }

    public function toMail(object $notifiable): MailMessage
    {
        $periodo = $this->relatorio->periodo_inicio?->format('d/m/Y') . ' a ' . $this->relatorio->periodo_fim?->format('d/m/Y');
        $aprovado = $this->relatorio->status === 'aprovado';

        $mail = (new MailMessage)
            ->subject($aprovado
                ? 'Relatório de Progresso Aprovado – Direcção Científica'
                : 'Relatório de Progresso Devolvido para Correção – Direcção Científica')
            ->greeting("Prezado(a) {$notifiable->name},")
            ->line("O seu {$this->relatorio->numero_sequencial}.º Relatório de Progresso referente ao período de **{$periodo}** foi " . ($aprovado ? '**APROVADO**.' : '**DEVOLVIDO PARA CORREÇÃO**.'));

        if (filled($this->relatorio->parecer_direccao)) {
            $mail->line("**Parecer da Direcção Científica:** {$this->relatorio->parecer_direccao}");
        }

        return $mail
            ->action('Aceder ao Portal do Bolsista', url('/admin'))
            ->salutation('Atenciosamente, Direcção Científica – Universidade Rovuma');
    }
}