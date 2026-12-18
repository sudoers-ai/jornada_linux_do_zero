# p1: sobe um processo que "travou" e fica rodando no seu Linux
DIR=/trabalho/chamados/p1
labq "rm -rf '$DIR'; mkdir -p '$DIR'" || recusa "Não consegui preparar a pasta do chamado."
labq "echo 'A carga da madrugada travou e ficou rodando. Encerre o processo carga_madrugada_jdz.' > '$DIR/leia-me.txt'"
labq "pkill -f '^carga_madrugada_jdz' 2>/dev/null; true"
labq "setsid bash -c 'exec -a carga_madrugada_jdz sleep 100000' </dev/null >/dev/null 2>&1 & disown; true"
sleep 1
labq "pgrep -f '^carga_madrugada_jdz' >/dev/null" || recusa "Não consegui iniciar o processo do chamado."
# guarda o horário em que o Linux subiu: se ele reiniciar, o processo some sozinho (não vale)
docker inspect -f '{{.State.StartedAt}}' "$CONTAINER" > "$ESTADO/p1.boot" 2>/dev/null
