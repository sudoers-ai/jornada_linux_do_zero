#!/usr/bin/env bash
# make status - onde eu parei?
cd "$(dirname "$0")/.." && . scripts/comum.sh
echo; echo -e "  ${N}Onde eu parei?${F}"
no_ar=1
if linux_no_ar; then echo -e "  ${V}✅${F} Linux no ar"; else no_ar=0; echo -e "  ${A}⚠️ ${F} $(por_que_fora)"; fi
proxima=""
for e in 1 2 3 4 5; do
  if [ "$no_ar" = 1 ] && bash scripts/conferir.sh $e >/dev/null 2>&1; then echo -e "  ${V}✅${F} etapa $e"
  else echo -e "  ${C}⬜ etapa $e${F}"; [ -n "$proxima" ] || proxima=$e; fi
done
bash scripts/cenario.sh listar
if [ "$no_ar" = 0 ]; then echo -e "  Próximo passo: make subir (as etapas só são conferidas com o Linux no ar)"
elif [ -n "$proxima" ]; then echo -e "  Próximo passo: a etapa $proxima (make conferir e=$proxima diz o que falta)"
else echo -e "  ${V}🏁 Trilha concluída.${F} Agora, os chamados: make cenario c=j1"; fi
echo
