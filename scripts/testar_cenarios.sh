#!/usr/bin/env bash
# ==========================================================================
# (manutencao) testa os chamados do dia a dia, do jeito que o aluno faria:
#
#   make testar-cenarios            abre, reprova, pede as 3 dicas e desfaz cada chamado
#   make testar-cenarios s=PASTA    e tambem roda PASTA/<c>.sh (a solucao) e confere que passa
#
# As solucoes NAO ficam neste repositorio, que e publico. O seu estado (.cenarios/)
# e guardado antes e devolvido no fim. Precisa do Linux no ar (make subir).
# ==========================================================================
set -uo pipefail
cd "$(dirname "$0")/.." && . scripts/comum.sh
S="${1:-}"
if [ -n "$S" ]; then
  S0="$S"
  S=$(cd "$S" 2>/dev/null && pwd) || { echo "A pasta de soluções não existe: $S0" >&2; exit 1; }
fi
linux_no_ar || { echo "❌ $(por_que_fora)"; exit 1; }
guarda=$(mktemp -d)
[ -e .cenarios ] && cp -a .cenarios "$guarda/"
falhas=0
fal() { echo "  ❌ $*"; falhas=$((falhas + 1)); }
ultima() { sed 's/\x1b\[[0-9;]*m//g' | grep -v '^make' | grep -v '^\s*$' | tail -1; }

bash scripts/cenario.sh abrir 0 >/dev/null
export GUARDAR_VERSAO=nao      # daqui em diante as respostas sao do teste, e nao do aluno
for c in j1 j2 j3 p1 p2 p3 s1 s2 s3; do
  [ -d "cenarios/$c" ] || continue
  for f in chamado.md dica1.md dica2.md dica3.md abrir.sh desfazer.sh conferir.sh; do
    [ -f "cenarios/$c/$f" ] || fal "$c: falta cenarios/$c/$f"
  done
  grep -q '^\*\*De:\*\*' "cenarios/$c/chamado.md" || fal "$c: o chamado.md não tem **De:**"
  bash scripts/cenario.sh conferir "$c" >/dev/null 2>&1 && fal "$c: a conferência passou com o chamado fechado"
  if ! saida=$(bash scripts/cenario.sh abrir "$c" 2>&1); then fal "$c: não abriu: $(echo "$saida" | ultima)"; continue; fi
  if saida=$(bash scripts/cenario.sh conferir "$c" 2>&1); then fal "$c: a conferência passou sem resolver"
  else echo "  ✅ $c reprova o problema: $(echo "$saida" | ultima)"; fi
  for n in 1 2 3; do bash scripts/cenario.sh dica "$c" >/dev/null || fal "$c: make dica falhou na dica $n"; done
  if [ -n "$S" ]; then
    if [ ! -f "$S/$c.sh" ]; then fal "$c: sem solução em $S/$c.sh"; else
      docker exec -i -w "/trabalho/chamados/$c" "$CONTAINER" bash < "$S/$c.sh" >/dev/null 2>&1
      if saida=$(bash scripts/cenario.sh conferir "$c" 2>&1); then echo "  ✅ $c aprova a solução"
      else fal "$c: a solução não passou: $(echo "$saida" | ultima)"; fi
    fi
  fi
  bash scripts/cenario.sh abrir 0 >/dev/null
done

rm -rf .cenarios
[ -e "$guarda/.cenarios" ] && cp -a "$guarda/.cenarios" .
rm -rf "$guarda"
bash scripts/cenario.sh reabrir
echo
if [ "$falhas" -gt 0 ]; then echo "❌ $falhas problema(s) nos chamados."; exit 1; fi
echo "✅ chamados testados${S:+ com as soluções}."
