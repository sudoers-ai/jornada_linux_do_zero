# O sistema antigo exporta com ponto e vírgula

**De:** Mariana, da Plataforma de Dados

> Todo mês o sistema antigo cospe uns CSVs separados por **ponto e vírgula** (`;`), e a nossa
> ferramenta só lê separado por **vírgula** (`,`). São seis arquivos na pasta `export/`.
> Troca o `;` por `,` em todos, de uma vez? Fazer um por um não dá.

**Está resolvido quando:** todos os `.csv` da pasta `export/` usam vírgula no lugar do ponto e vírgula, e nenhum tem mais `;`.

## Como resolver

Entre com `make terminal` e vá até `cd chamados/s1`. Troque o separador em todos os arquivos de uma vez e confira com `make conferir c=s1`.
