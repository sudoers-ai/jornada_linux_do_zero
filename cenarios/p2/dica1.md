**Dica 1: onde olhar.** Abra o `carga.sh` (`cat carga.sh`): a primeira linha de código fixa o
valor com `AMBIENTE=producao`. É isso que precisa sair dali. Uma **variável de ambiente** é um valor
que vive fora do script; o script lê com `$AMBIENTE`.
