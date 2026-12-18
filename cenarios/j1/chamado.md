# A carga de ontem sumiu na pasta de downloads

**De:** Rafa, do time de dados

> Baixei um monte de coisa ontem e agora preciso da carga de pedidos de ontem (9 de março),
> o arquivo `pedidos-2026-03-09.csv`. Ele está em algum lugar dentro de `deposito/`, no meio
> de pastas e mais pastas. Acha pra mim e deixa uma cópia fácil de achar?

**Está resolvido quando:** o arquivo `achado.csv`, na pasta do chamado, é uma cópia fiel do `pedidos-2026-03-09.csv` que estava perdido.

## Como resolver

Entre no seu Linux com `make terminal` e vá até a pasta do chamado (`cd chamados/j1`). Ache o arquivo, copie para `achado.csv` e confira com `make conferir c=j1`.
