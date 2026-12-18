# s1: todos os CSVs de export/ passaram a usar virgula
DIR=/trabalho/chamados/s1
while read -r nome hash; do
  [ -n "$nome" ] || continue
  got=$(md5_de "$DIR/export/$nome")
  if [ "$got" = "$hash" ]; then passou "export/$nome agora usa vírgula"
  else falhou "export/$nome ainda não bate: troque todos os ; por , (sed -i) em todos os .csv de export/"
  fi
done < cenarios/s1/esperado.txt
aindatem=$(labq "grep -l ';' '$DIR'/export/*.csv 2>/dev/null | wc -l | tr -d ' '")
[ "${aindatem:-0}" = 0 ] || falhou "ainda há ';' em algum arquivo de export/"
