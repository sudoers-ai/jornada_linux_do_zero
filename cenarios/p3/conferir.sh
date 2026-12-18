# p3: backup.sh executavel e agenda.cron com a linha das 3h
DIR=/trabalho/chamados/p3
if ! tem_arq "$DIR/backup.sh"; then falhou "falta chamados/p3/backup.sh"
elif executavel "$DIR/backup.sh"; then passou "backup.sh é executável"
else falhou "backup.sh não é executável: dê a permissão com chmod +x backup.sh"
fi
if ! tem_arq "$DIR/agenda.cron"; then falhou "falta chamados/p3/agenda.cron"
elif labq "grep -qE '^0 3 \* \* \* .*backup\.sh' '$DIR/agenda.cron'"; then passou "agenda.cron roda o backup.sh todo dia às 03:00"
else falhou "agenda.cron ainda não tem a linha certa: deve começar por '0 3 * * *' e chamar o backup.sh (0 3 * * * = às 3:00, todo dia)"
fi
