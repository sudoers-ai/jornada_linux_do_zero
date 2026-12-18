# j2: resposta.txt tem o numero de linhas com ERRO (sao 5)
DIR=/trabalho/chamados/j2
if ! tem_arq "$DIR/resposta.txt"; then falhou "falta chamados/j2/resposta.txt com o número de linhas de ERRO"
else
  n=$(labq "tr -cd '0-9' < '$DIR/resposta.txt'")
  if [ "$n" = 5 ]; then passou "resposta.txt diz 5, o número de linhas com ERRO"
  else falhou "resposta.txt diz '${n:-(nada)}', e o certo é 5: conte só as linhas que contêm ERRO (grep -c ERRO app.log)"
  fi
fi
