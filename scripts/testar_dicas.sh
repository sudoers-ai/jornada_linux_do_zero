#!/usr/bin/env bash
# ==========================================================================
# (manutencao) a dica 3 resolve o chamado ao pe da letra?
#
#   make testar-dicas           todos os chamados
#   make testar-dicas c=s1      so um
#
# Para cada chamado: abre, roda os blocos bash da dica 3 DENTRO do seu Linux, a
# partir da pasta do chamado, confere e desfaz. Guarda o seu .cenarios/ e devolve.
# Precisa do Linux no ar (make subir).
# ==========================================================================
set -uo pipefail
cd "$(dirname "$0")/.." && . scripts/comum.sh
linux_no_ar || { echo "❌ $(por_que_fora)"; exit 1; }
lista=${1:-j1 j2 j3 p1 p2 p3 s1 s2 s3}
CERCA='```'
guarda=$(mktemp -d); [ -e .cenarios ] && cp -a .cenarios "$guarda/"
bash scripts/cenario.sh abrir 0 >/dev/null
export GUARDAR_VERSAO=nao      # daqui em diante as respostas sao do teste, e nao do aluno
falhas=0
for c in $lista; do
  [ -f "cenarios/$c/dica3.md" ] || { echo "❌ $c: não tem cenarios/$c/dica3.md"; falhas=$((falhas + 1)); continue; }
  if ! bash scripts/cenario.sh abrir "$c" >/dev/null 2>&1; then echo "❌ $c: o chamado não abriu"; falhas=$((falhas + 1)); continue; fi
  bloco=$(awk -v f="$CERCA" 'index($0, f "bash") == 1 {p = 1; next} index($0, f) == 1 {p = 0} p' "cenarios/$c/dica3.md")
  if [ -z "$bloco" ]; then echo "❌ $c: a dica 3 não tem bloco bash"; falhas=$((falhas + 1))
  else
    printf '%s\n' "$bloco" | docker exec -i -w "/trabalho/chamados/$c" "$CONTAINER" bash >/dev/null 2>&1
    if bash scripts/cenario.sh conferir "$c" >/dev/null 2>&1; then echo "✅ $c: a dica 3 resolve"
    else echo "❌ $c: seguindo a dica 3, ainda não"; falhas=$((falhas + 1)); fi
  fi
  bash scripts/cenario.sh abrir 0 >/dev/null 2>&1
done
rm -rf .cenarios; [ -e "$guarda/.cenarios" ] && cp -a "$guarda/.cenarios" .; rm -rf "$guarda"
bash scripts/cenario.sh reabrir
echo
if [ "$falhas" -eq 0 ]; then echo "✅ todas as dicas 3 resolvem o chamado."; else echo "❌ $falhas dica(s) não resolvem."; exit 1; fi
