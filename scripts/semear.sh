#!/usr/bin/env bash
# Semeia /trabalho SO na primeira vez: os arquivos "baixados" da etapa 1 e a pasta semicolon/ da
# etapa 5. Depois disso, make parar e make subir nunca recriam nem apagam nada seu.
#
# A marca fica dentro do proprio /trabalho: .semeando enquanto copia (se a copia for interrompida,
# o proximo make subir termina) e .semeado quando acabou. O make limpar apaga a pasta com a marca,
# e o make subir seguinte semeia de novo. Quem comecou antes de a marca existir ja tem baixados/ ou
# semicolon/: so ganha a marca.
cd "$(dirname "$0")/.." && . scripts/comum.sh
# Se a copia falhar, diz o motivo e sai com erro: o make subir nao pode dizer que esta tudo pronto.
if ! linux_no_ar; then echo -e "${R}❌ $(maiuscula "$(por_que_fora)").${F}"; exit 1; fi
if ! motivo=$(lab '
  cd /trabalho || exit 1
  [ ! -e .semeado ] || exit 0
  if [ ! -e .semeando ] && { [ -e baixados ] || [ -e semicolon ]; }; then : > .semeado || exit 1; exit 0; fi
  : > .semeando && mkdir -p baixados semicolon || exit 1
  copia() {   # so o que falta; uma copia pela metade nao fica
    n=$(basename "$1"); [ -e "$2/$n" ] || cp "$1" "$2/" || { rm -f "$2/$n"; exit 1; }
  }
  for f in /curso/inicio/*;    do copia "$f" baixados;  done
  for f in /curso/semicolon/*; do copia "$f" semicolon; done
  mv .semeando .semeado' 2>&1); then
  echo
  echo -e "${R}❌ O seu Linux ligou, mas não consegui copiar os arquivos do curso para /trabalho.${F}"
  [ -z "$motivo" ] || echo "  O motivo: $(printf '%s\n' "$motivo" | tail -1)"
  echo "  Nada seu foi apagado. Veja se há espaço livre no disco e rode make subir de novo."
  exit 1
fi
