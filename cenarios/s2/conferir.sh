# s2: faturamento.txt = soma por UF, do maior para o menor
DIR=/trabalho/chamados/s2
esp=$(cat cenarios/s2/esperado.txt 2>/dev/null)
if ! tem_arq "$DIR/faturamento.txt"; then falhou "falta chamados/s2/faturamento.txt (a soma por UF, do maior para o menor)"
elif [ "$(md5_norm "$DIR/faturamento.txt")" = "$esp" ]; then passou "faturamento.txt tem o total por UF, do maior para o menor"
else falhou "faturamento.txt não bate: uma linha por UF, no formato 'UF total' (a soma dos valores), ordenado do maior total para o menor"
fi
