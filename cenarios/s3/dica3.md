**Dica 3: como resolver.** Na pasta do chamado (`cd chamados/s3`):

```bash
echo "INFO $(grep -c INFO app.log)" > resumo.txt
echo "WARN $(grep -c WARN app.log)" >> resumo.txt
echo "ERRO $(grep -c ERRO app.log)" >> resumo.txt
tail -n 20 app.log > recente.log
```

Depois, `make conferir c=s3`.
