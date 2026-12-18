**Dica 3: como resolver.** Na pasta do chamado (`cd chamados/j3`):

```bash
head -1 vendas.csv > sp.csv
grep ',SP,' vendas.csv >> sp.csv
```

Depois, `make conferir c=j3`.
