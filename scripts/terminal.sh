#!/usr/bin/env bash
# make terminal - entra no seu Linux, um bash na pasta /trabalho. Saia com exit.
cd "$(dirname "$0")/.." && . scripts/comum.sh
precisa_linux
echo -e "  ${C}Você está DENTRO do seu Linux, na pasta /trabalho. Os dados do curso estão em /curso (só leitura). Saia com exit.${F}"
exec docker exec -it -w /trabalho "$CONTAINER" bash
