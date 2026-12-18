# p1: o processo travado precisa ter sido encerrado
DIR=/trabalho/chamados/p1
if labq "pgrep -f '^carga_madrugada_jdz' >/dev/null"; then
  falhou "o processo carga_madrugada_jdz ainda está rodando: ache o PID (ps aux | grep carga_madrugada_jdz) e encerre com kill"
else
  passou "o processo carga_madrugada_jdz não está mais rodando"
fi
