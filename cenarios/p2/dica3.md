**Dica 3: como resolver.** Na pasta do chamado (`cd chamados/p2`):

```bash
cat > carga.sh <<'FIM'
#!/usr/bin/env bash
echo "Rodando a carga no ambiente: $AMBIENTE"
FIM
cat > ambiente.sh <<'FIM'
export AMBIENTE=producao
FIM
source ambiente.sh
bash carga.sh
```

Depois, `make conferir c=p2`.
