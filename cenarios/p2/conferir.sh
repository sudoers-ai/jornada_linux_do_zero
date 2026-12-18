# p2: o valor saiu do script e virou variavel de ambiente
DIR=/trabalho/chamados/p2
ok=1
if ! tem_arq "$DIR/carga.sh"; then falhou "falta chamados/p2/carga.sh"; ok=0
elif labq "grep -q producao '$DIR/carga.sh'"; then falhou "o carga.sh ainda tem 'producao' escrito dentro dele: tire o valor e deixe o script usar \$AMBIENTE"; ok=0
else passou "o carga.sh não tem mais o valor escrito dentro dele"
fi
if ! tem_arq "$DIR/ambiente.sh"; then falhou "falta chamados/p2/ambiente.sh com export AMBIENTE=producao"; ok=0
elif labq "grep -qE 'export[[:space:]]+AMBIENTE=producao' '$DIR/ambiente.sh'"; then passou "ambiente.sh exporta AMBIENTE=producao"
else falhou "ambiente.sh existe, mas não exporta AMBIENTE=producao (use: export AMBIENTE=producao)"; ok=0
fi
if [ "$ok" = 1 ]; then
  out=$(labq "cd '$DIR' && source ./ambiente.sh 2>/dev/null; bash carga.sh")
  if printf '%s' "$out" | grep -q 'ambiente: producao'; then passou "source ambiente.sh e depois bash carga.sh imprime o ambiente producao"
  else falhou "rodar source ambiente.sh e bash carga.sh não imprimiu 'Rodando a carga no ambiente: producao' (saiu: ${out:-nada})"
  fi
fi
