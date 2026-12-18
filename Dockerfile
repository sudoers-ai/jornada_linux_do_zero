# ==========================================================================
# Linux do zero: um Linux de verdade, leve, só para você praticar.
#
# Parte do debian:stable-slim e acrescenta o que o curso usa e a imagem enxuta
# não traz: ps/top (procps), o crontab (cron), um editor no terminal (nano) e o
# less para ler arquivo grande. Nada disso abre porta na sua máquina.
# ==========================================================================
FROM debian:stable-slim

RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      procps cron nano less ca-certificates \
 && rm -rf /var/lib/apt/lists/*

# a sua pasta de trabalho (um volume do Docker guarda o que você faz aqui)
RUN mkdir -p /trabalho
WORKDIR /trabalho
