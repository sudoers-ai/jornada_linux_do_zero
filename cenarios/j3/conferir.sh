# j3: sp.csv = cabecalho + linhas de SP
DIR=/trabalho/chamados/j3
esp=$(cat cenarios/j3/esperado.txt 2>/dev/null)
if ! tem_arq "$DIR/sp.csv"; then falhou "falta chamados/j3/sp.csv com o cabeçalho e as vendas de SP"
elif [ "$(md5_de "$DIR/sp.csv")" = "$esp" ]; then passou "sp.csv tem o cabeçalho e só as vendas de SP, na ordem certa"
else falhou "sp.csv não bate: a primeira linha é o cabeçalho e depois só as linhas de SP, sem mudar nada (não inclua outros estados nem repita o cabeçalho)"
fi
