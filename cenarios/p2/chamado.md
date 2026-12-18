# A configuração não pode ficar escrita dentro do script

**De:** Marta, que cuida da segurança

> O script `carga.sh` tem o ambiente (`producao`) escrito dentro dele. Hoje é "produção",
> amanhã é "teste", e ninguém vai querer editar o script toda vez — fora que coisa de configuração
> não pode ficar no código. Tire o valor de dentro do script: ele deve ler de uma **variável de
> ambiente** chamada `AMBIENTE`. Deixe o valor num arquivo `ambiente.sh` à parte.

**Está resolvido quando:** o `carga.sh` não tem mais o valor escrito dentro dele (usa `$AMBIENTE`), o `ambiente.sh` exporta `AMBIENTE=producao`, e rodar `source ambiente.sh` e depois `bash carga.sh` imprime `Rodando a carga no ambiente: producao`.

## Como resolver

Entre com `make terminal` e vá até `cd chamados/p2`. Edite o `carga.sh` (com `nano carga.sh`), crie o `ambiente.sh` e confira com `make conferir c=p2`.
