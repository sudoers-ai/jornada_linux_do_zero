**Dica 3: como resolver.** Na pasta do chamado (`cd chamados/p3`):

```bash
chmod +x backup.sh
echo '0 3 * * * /trabalho/chamados/p3/backup.sh' > agenda.cron
```

Depois, `make conferir c=p3`.
