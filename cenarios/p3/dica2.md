**Dica 2: o que fazer.** `chmod +x backup.sh` dá a permissão de execução. Para a agenda, escreva
no `agenda.cron` uma linha começando por `0 3 * * *` seguida do caminho do script. Depois, no dia a
dia, `crontab agenda.cron` registra a agenda e `crontab -l` mostra o que está agendado.
