# O relatório só pode ter as vendas de SP

**De:** Eduardo, da Diretoria Comercial

> Vou apresentar as vendas de **São Paulo** para a diretoria. Tenho o arquivo `vendas.csv` com
> tudo, de todos os estados. Me manda um `sp.csv` só com o cabeçalho e as linhas de SP, sem
> mexer no resto?

**Está resolvido quando:** o arquivo `sp.csv`, na pasta do chamado, tem a primeira linha (o cabeçalho) e só as linhas em que a UF é `SP`, na mesma ordem do `vendas.csv`.

## Como resolver

Entre com `make terminal` e vá até `cd chamados/j3`. Monte o `sp.csv` e confira com `make conferir c=j3`.
