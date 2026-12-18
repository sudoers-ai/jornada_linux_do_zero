**Dica 3: como resolver.** Na pasta do chamado (`cd chamados/j1`), ache o arquivo e copie:

```bash
alvo=$(find deposito -name 'pedidos-2026-03-09.csv')
cp "$alvo" achado.csv
```

Depois, `make conferir c=j1` (na Jornada, o botão **Conferir**).
