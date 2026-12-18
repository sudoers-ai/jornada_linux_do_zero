**Dica 2: o que fazer.** Pule o cabeçalho (`NR>1`) e vá somando o valor em cada UF:
`awk -F, 'NR>1 {soma[$2]+=$3} END {for (u in soma) print u, soma[u]}' vendas.csv`. Isso dá a UF e o
total; falta ordenar. `sort -k2 -rn` ordena pela 2ª coluna (o total), do maior para o menor
(`-r` inverte, `-n` é numérico).
