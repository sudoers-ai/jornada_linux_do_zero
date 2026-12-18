**Dica 2: o que fazer.** Monte o `resumo.txt` com três linhas, uma por nível, no formato
`NIVEL quantidade` — por exemplo `echo "INFO $(grep -c INFO app.log)"`. O `$( )` roda o comando
e coloca a saída ali no meio. Faça a primeira com `>` e as outras com `>>`. O `recente.log` sai
do `tail -n 20 app.log > recente.log`.
