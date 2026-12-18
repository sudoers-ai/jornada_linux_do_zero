#!/usr/bin/env bash
# make subir - sobe o seu Linux e espera ele ficar pronto. Na primeira vez, o Docker monta a
# imagem (baixa o debian:stable-slim e instala ps, cron, nano e less): leva alguns minutos.
cd "$(dirname "$0")/.." && . scripts/comum.sh
if ! command -v docker >/dev/null 2>&1; then
  echo -e "${R}❌ Docker não encontrado.${F} Instale (veja os pré-requisitos no README) e rode make subir de novo."; exit 1
fi
if ! docker info >/dev/null 2>&1; then
  echo -e "${R}❌ O Docker não está respondendo.${F} Abra o Docker Desktop (no Linux: sudo service docker start) e rode make subir de novo."; exit 1
fi
if ! docker compose version >/dev/null 2>&1; then
  echo -e "${R}❌ Falta o docker compose.${F} Ele vem com o Docker Desktop; no Linux, instale o pacote docker-compose-plugin."; exit 1
fi
docker image inspect jornada_linux_do_zero >/dev/null 2>&1 || echo -e "  ${C}Primeira vez: montando a sua imagem do Linux. Pode levar alguns minutos.${F}"
docker compose up -d --build || { echo; echo -e "${R}❌ O Docker não conseguiu subir o seu Linux.${F} Leia a mensagem acima."; exit 1; }
bash scripts/esperar.sh || exit 1
bash scripts/semear.sh
echo
echo -e "${V}✅ Linux no ar.${F} Entre com make terminal. A trilha começa em trilha/01_navegar/README.md"
