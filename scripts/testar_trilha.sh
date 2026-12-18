#!/usr/bin/env bash
# ==========================================================================
# (manutencao) a conferencia de cada etapa reprova sem a resposta e aprova a resposta:
#
#   make testar-trilha              sem a resposta, cada etapa reprova
#   make testar-trilha s=PASTA      e com PASTA/eN.sh (a resposta), cada etapa aprova
#
# As respostas NAO ficam neste repositorio, que e publico. A sua pasta /trabalho e
# guardada antes e devolvida no fim. Precisa do Linux no ar (make subir).
# ==========================================================================
set -uo pipefail
cd "$(dirname "$0")/.." && . scripts/comum.sh
S="${1:-}"
if [ -n "$S" ]; then
  S0="$S"
  S=$(cd "$S" 2>/dev/null && pwd) || { echo "A pasta de soluções não existe: $S0" >&2; exit 1; }
fi
linux_no_ar || { echo "❌ $(por_que_fora)"; exit 1; }
falhas=0
fal() { echo "  ❌ $*"; falhas=$((falhas + 1)); }
ultima() { sed 's/\x1b\[[0-9;]*m//g' | grep -v '^\s*$' | tail -1; }

# guarda /trabalho e deixa limpo e semeado
labq 'cd /trabalho && tar czf /tmp/guarda_trilha.tgz . 2>/dev/null'
labq 'rm -rf /trabalho/* /trabalho/.[!.]* 2>/dev/null; true'
bash scripts/semear.sh >/dev/null 2>&1

for e in 1 2 3 4 5; do
  if saida=$(bash scripts/conferir.sh "$e" 2>&1); then fal "etapa $e: passou sem a resposta"
  else echo "  ✅ etapa $e, sem a resposta: $(echo "$saida" | ultima)"; fi
  if [ -n "$S" ]; then
    if [ ! -f "$S/e$e.sh" ]; then fal "etapa $e: sem resposta em $S/e$e.sh"; continue; fi
    labq 'rm -rf /trabalho/* /trabalho/.[!.]* 2>/dev/null; true'
    bash scripts/semear.sh >/dev/null 2>&1
    docker exec -i -w /trabalho "$CONTAINER" bash < "$S/e$e.sh" >/dev/null 2>&1
    if saida=$(bash scripts/conferir.sh "$e" 2>&1) && echo "$saida" | ultima | grep -q "^✅ Etapa $e conferida"; then
      echo "  ✅ etapa $e aprova a resposta: $(echo "$saida" | ultima)"
    else fal "etapa $e: a resposta não passou: $(echo "$saida" | ultima)"; fi
  fi
done

# devolve /trabalho
labq 'rm -rf /trabalho/* /trabalho/.[!.]* 2>/dev/null; true'
labq 'cd /trabalho && tar xzf /tmp/guarda_trilha.tgz 2>/dev/null; rm -f /tmp/guarda_trilha.tgz'
echo
if [ "$falhas" -gt 0 ]; then echo "❌ $falhas problema(s) na trilha."; exit 1; fi
echo "✅ trilha testada${S:+ com as respostas}."
