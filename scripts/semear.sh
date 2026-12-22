#!/usr/bin/env bash
# Semeia /trabalho SO na primeira vez: os arquivos "baixados" da etapa 1 e a pasta semicolon/ da
# etapa 5. Depois disso, make parar e make subir nunca recriam nem apagam nada seu.
#
# A marca fica dentro do proprio /trabalho: .semeando enquanto copia (se a copia for interrompida,
# o proximo make subir termina) e .semeado quando acabou. O make limpar apaga a pasta com a marca,
# e o make subir seguinte semeia de novo. Quem comecou antes de a marca existir ja tem baixados/ ou
# semicolon/: so ganha a marca.
cd "$(dirname "$0")/.." && . scripts/comum.sh
linux_no_ar || exit 0
labq '
  cd /trabalho || exit 0
  [ ! -e .semeado ] || exit 0
  if [ ! -e .semeando ] && { [ -e baixados ] || [ -e semicolon ]; }; then : > .semeado; exit 0; fi
  : > .semeando && mkdir -p baixados semicolon || exit 1
  for f in /curso/inicio/*;    do n=$(basename "$f"); [ -e "baixados/$n" ]  || cp "$f" baixados/  || exit 1; done
  for f in /curso/semicolon/*; do n=$(basename "$f"); [ -e "semicolon/$n" ] || cp "$f" semicolon/ || exit 1; done
  mv .semeando .semeado'
true
