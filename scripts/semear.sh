#!/usr/bin/env bash
# Semeia /trabalho na primeira vez: os arquivos "baixados" da etapa 1 e a pasta semicolon/ da
# etapa 5. So cria o que nao existe: nunca mexe no que voce ja arrumou.
cd "$(dirname "$0")/.." && . scripts/comum.sh
linux_no_ar || exit 0
labq 'mkdir -p /trabalho/baixados; for f in /curso/inicio/*; do n=$(basename "$f"); [ -e "/trabalho/baixados/$n" ] || cp "$f" /trabalho/baixados/; done'
labq '[ -d /trabalho/semicolon ] || cp -r /curso/semicolon /trabalho/semicolon'
true
