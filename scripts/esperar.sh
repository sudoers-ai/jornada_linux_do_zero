#!/usr/bin/env bash
# Espera o seu Linux ficar pronto.
cd "$(dirname "$0")/.." && . scripts/comum.sh
LIMITE=120; inicio=$(date +%s); esperou=0
while :; do
  case "$(estado_linux)" in
    pronto)
      [ "$esperou" = 1 ] && echo -e "\r  ${V}✅${F} Linux pronto                              "
      exit 0 ;;
    sem-docker) echo -e "${R}❌ O Docker não está respondendo.${F} Abra o Docker Desktop (no Linux: sudo service docker start) e rode make subir."; exit 1 ;;
    ausente)    echo -e "${R}❌ O seu Linux não está no ar.${F} Rode: make subir"; exit 1 ;;
    parado)     echo -e "${R}❌ O seu Linux não está rodando.${F} Rode make subir. Se parar de novo, o motivo está em: docker logs $CONTAINER --tail 30"; exit 1 ;;
  esac
  agora=$(date +%s)
  if [ $((agora - inicio)) -ge "$LIMITE" ]; then
    echo; echo -e "${R}❌ O Linux não ficou pronto em ${LIMITE}s.${F} O motivo está em: docker logs $CONTAINER --tail 30"; exit 1
  fi
  esperou=1
  echo -ne "\r  ${A}⏳${F} esperando o Linux ... ${C}$((agora - inicio))s${F}   "
  sleep 2
done
