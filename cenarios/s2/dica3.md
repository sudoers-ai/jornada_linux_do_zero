**Dica 3: como resolver.** Na pasta do chamado (`cd chamados/s2`):

```bash
awk -F, 'NR>1 {soma[$2]+=$3} END {for (u in soma) print u, soma[u]}' vendas.csv | sort -k2 -rn > faturamento.txt
```

Depois, `make conferir c=s2`.
