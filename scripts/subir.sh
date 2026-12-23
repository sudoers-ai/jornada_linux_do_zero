#!/usr/bin/env bash
# make subir - sobe o seu Linux e espera ele ficar pronto. A imagem vem pronta da Jornada
# (make instalar baixa na primeira vez); aqui so ligamos o container.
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
docker compose up -d || { echo; echo -e "${R}❌ O Docker não conseguiu subir o seu Linux.${F} Leia a mensagem acima."; exit 1; }
bash scripts/esperar.sh || exit 1
bash scripts/semear.sh || exit 1
echo
echo -e "${V}✅ Linux no ar.${F} Entre com make terminal. A trilha começa em trilha/01_navegar/README.md"
