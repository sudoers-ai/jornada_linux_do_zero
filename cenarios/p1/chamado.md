# A carga da madrugada travou e não larga a máquina

**De:** Paulo, da Logística

> O servidor está lento desde a madrugada. Parece que a carga da noite travou e ficou rodando
> sem fim, comendo a máquina. O processo se chama `carga_madrugada_jdz`. Acha ele e encerra,
> por favor. Depois a gente investiga por que travou.

**Está resolvido quando:** o processo `carga_madrugada_jdz` não está mais rodando.

## Como resolver

Entre com `make terminal`. Liste os processos, ache o `carga_madrugada_jdz`, descubra o número dele (o **PID**) e encerre. Depois, `make conferir c=p1`.
