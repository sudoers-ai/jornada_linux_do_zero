# Quantos pedidos deram erro na carga da noite?

**De:** Paulo, da Logística

> A carga da madrugada deixou um log em `app.log`. A chefe quer saber quantas linhas deram
> **ERRO**, para decidir se a gente reprocessa. Conta pra mim? Não precisa dizer quais, só quantas.

**Está resolvido quando:** o arquivo `resposta.txt`, na pasta do chamado, tem só o número de linhas com `ERRO` no `app.log`.

## Como resolver

Entre com `make terminal` e vá até `cd chamados/j2`. Conte as linhas com `ERRO`, grave o número em `resposta.txt` e confira com `make conferir c=j2`.
