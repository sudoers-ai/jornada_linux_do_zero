# O backup da madrugada não dispara

**De:** Mariana, da Plataforma de Dados

> Escrevi o `backup.sh` para copiar a base toda noite, mas o agendamento nunca roda. Duas coisas:
> o script não está com **permissão de execução**, e falta montar a linha do **cron** que dispara ele
> **todo dia às 3 da manhã**. Deixa a linha pronta no arquivo `agenda.cron` (é o que eu vou passar
> para o `crontab`).

**Está resolvido quando:** o `backup.sh` é executável e o `agenda.cron` tem uma linha de cron que roda o `backup.sh` todo dia às 03:00.

## Como resolver

Entre com `make terminal` e vá até `cd chamados/p3`. Dê a permissão de execução e escreva a linha do cron em `agenda.cron`. Confira com `make conferir c=p3`.
