**Dica 3: como resolver.** Na pasta do chamado (`cd chamados/s1`):

```bash
find export -name '*.csv' -exec sed -i 's/;/,/g' {} +
```

Depois, `make conferir c=s1`.
