#!/usr/bin/env bash
# make limpar - APAGA o seu trabalho (a pasta /trabalho) e o container deste curso.
cd "$(dirname "$0")/.." && . scripts/comum.sh
bash scripts/cenario.sh abrir 0 >/dev/null 2>&1
rm -rf .cenarios
if ! docker info >/dev/null 2>&1; then
  echo -e "${A}⚠️  O seu estado local foi apagado, mas o Linux não: o Docker não está respondendo.${F} Abra o Docker e rode make limpar de novo."; exit 1
fi
if ! saida=$(docker compose down -v --remove-orphans 2>&1); then
  echo "$saida"; echo
  echo -e "${R}❌ O Docker não conseguiu apagar o seu Linux.${F} Leia a mensagem acima e rode make limpar de novo."; exit 1
fi
echo -e "${V}✅ Pronto:${F} o seu Linux e a pasta /trabalho foram apagados. Recomece pela etapa 1 (make subir)."
