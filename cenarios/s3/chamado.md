# O log da carga não para de crescer

**De:** Paulo, da Logística

> O `app.log` da carga virou um monstro e ninguém lê. Preciso de duas coisas: um `resumo.txt`
> dizendo quantas linhas são de `INFO`, de `WARN` e de `ERRO` (uma linha para cada, nessa ordem,
> no formato `NIVEL quantidade`), e um `recente.log` só com as **20 últimas** linhas, para a gente
> olhar o fim sem abrir o arquivo inteiro.

**Está resolvido quando:** o `resumo.txt` tem as três linhas `INFO n`, `WARN n` e `ERRO n` (nessa ordem, com a contagem de cada nível), e o `recente.log` tem exatamente as 20 últimas linhas do `app.log`.

## Como resolver

Entre com `make terminal` e vá até `cd chamados/s3`. Monte o `resumo.txt` e o `recente.log` e confira com `make conferir c=s3`.
