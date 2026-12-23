# p1: o processo travado precisa ter sido encerrado
DIR=/trabalho/chamados/p1
boot_agora=$(docker inspect -f '{{.State.StartedAt}}' "$CONTAINER" 2>/dev/null)
boot_abriu=$(cat "$ESTADO/p1.boot" 2>/dev/null)
# (quem ja tinha resolvido antes de parar o Linux continua resolvido)
if [ -n "$boot_abriu" ] && [ "$boot_agora" != "$boot_abriu" ] && [ ! -f "$ESTADO/p1.resolvido" ]; then
  falhou "o seu Linux foi reiniciado e o processo sumiu sozinho: abra de novo com make cenario c=p1"
elif labq "pgrep -f '^carga_madrugada_jdz' >/dev/null"; then
  falhou "o processo carga_madrugada_jdz ainda está rodando: ache o PID (ps aux | grep carga_madrugada_jdz) e encerre com kill"
else
  passou "o processo carga_madrugada_jdz não está mais rodando"
fi
