**Dica 2: o que fazer.** No `carga.sh`, apague a linha `AMBIENTE=producao` (o `echo` já usa
`$AMBIENTE`). Crie o `ambiente.sh` com `export AMBIENTE=producao` — o `export` faz a variável
valer também para os comandos que o script chama. Para carregar o `ambiente.sh` na sua sessão, use
`source ambiente.sh` (o `source` roda o arquivo na sessão de agora, então a variável fica valendo).
