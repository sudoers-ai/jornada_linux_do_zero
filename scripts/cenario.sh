#!/usr/bin/env bash
# ==========================================================================
# Os chamados do dia a dia: um problema de verdade, criado no seu Linux.
#
#   make cenario c=j1     abre o chamado j1 (cria o problema e mostra o pedido)
#   make dica c=j1        a proxima dica (sao 3: onde olhar, o que esta errado,
#                         como resolver)
#   make conferir c=j1    resolveu? sem estragar o resto?
#   make cenarios         os chamados: abertos, resolvidos e as dicas vistas
#   make cenario c=0      desfaz os chamados abertos (o que voce mudou fica em
#                         /trabalho/chamados/<c>.anterior)
#
# Cada chamado e uma pasta em cenarios/<c>/ (veja cenarios/README.md). O problema
# aparece em /trabalho/chamados/<c>/, dentro do seu Linux. O estado fica em
# .cenarios/, fora do git. O repositorio nao sabe de tokens: o relogio e os
# tokens de conhecimento sao da Jornada.
# ==========================================================================
set -uo pipefail
cd "$(dirname "$0")/.." && . scripts/comum.sh

ESTADO=.cenarios
ORDEM="j1 j2 j3 p1 p2 p3 s1 s2 s3"
mkdir -p "$ESTADO"

NB=$(printf '\033[1m'); NFIM=$(printf '\033[0m'); CRASE=$(printf '\140')

existentes() { local c; for c in $ORDEM; do [ -f "cenarios/$c/chamado.md" ] && echo "$c"; done; return 0; }
existe()     { [ -n "$1" ] && [ -f "cenarios/$1/chamado.md" ]; }
titulo()     { sed -n 's/^# //p' "cenarios/$1/chamado.md" | head -1; }
agora()      { date +%Y-%m-%dT%H:%M:%S; }
md() {
  sed -E -e '/^[[:space:]]*<!--.*-->[[:space:]]*$/d' -e "/^${CRASE}${CRASE}${CRASE}/d" -e "s/^#+ (.*)/${NB}\1${NFIM}/" -e "s/\*\*([^*]+)\*\*/${NB}\1${NFIM}/g" \
         -e 's/^>/│/' -e 's/^/  /' "$1" | tr -d "$CRASE"
}
desconhecido() {
  echo -e "${R}❌ Chamado desconhecido: ${1:-(vazio)}.${F} Os que existem: $(existentes | tr '\n' ' ')"
  exit 1
}
# os scripts de cada chamado usam, de comum.sh: passou, falhou, recusa, precisa_linux,
# linux_no_ar, lab, labq, tem_arq, tem_dir, executavel, md5_de, md5_norm, linhas_de.
# a pasta do chamado dentro do Linux:
dir_chamado() { echo "/trabalho/chamados/$1"; }

# ---- desfazer e abrir de novo apagam a pasta do chamado: antes, o que o aluno mudou nela e guardado
retrato() {   # os arquivos da pasta, com conteudo e permissao
  labq "cd '$(dir_chamado "$1")' && { find . -printf '%m %y %p\n'; find . -type f -exec md5sum {} +; } | sort"
}
guardar() {   # copia a pasta para <c>.anterior (.anterior2, .anterior3...), nunca por cima de outra
  local c="$1" destino n=2
  [ "${GUARDAR_VERSAO:-sim}" = sim ] || return 0
  precisa_linux      # subindo, o Linux ja aceita apagar: sem poder copiar antes, nao se mexe em nada
  case "$(labq "if [ -d '$(dir_chamado "$c")' ]; then echo tem; else echo nao; fi")" in
    tem) ;;
    nao) return 0 ;;
    *)   recusa "Não consegui olhar a pasta chamados/$c. Nada foi apagado." ;;
  esac
  [ "$(retrato "$c")" != "$(cat "$ESTADO/$c.inicial" 2>/dev/null)" ] || return 0
  destino="$c.anterior"
  while labq "[ -e '/trabalho/chamados/$destino' ]"; do destino="$c.anterior$n"; n=$((n + 1)); done
  labq "cp -a '$(dir_chamado "$c")' '/trabalho/chamados/$destino'" \
    || recusa "Não consegui guardar a sua versão de chamados/$c. Nada foi apagado."
  echo -e "  ${C}A versão que você tinha de chamados/$c ficou em chamados/$destino${F}"
}
preparar() {   # cria o problema e anota como a pasta comecou
  guardar "$1"
  ( CHAMADO=$1; . "cenarios/$1/abrir.sh" ) || return 1
  retrato "$1" > "$ESTADO/$1.inicial"
}

abrir() {
  local c="$1" x feitos=""
  if [ "$c" = 0 ]; then
    for x in $(existentes); do
      [ -f "$ESTADO/$x.aberto" ] || continue
      guardar "$x"
      ( CHAMADO=$x; . "cenarios/$x/desfazer.sh" )
      rm -f "$ESTADO/$x.aberto"; feitos="$feitos $x"
    done
    if [ -z "$feitos" ]; then echo "  Nenhum chamado aberto. Para ver todos: make cenarios"; return 0; fi
    echo -e "${V}✅ Desfeito(s):$feitos.${F} O que você criou em /trabalho continua lá."
    return 0
  fi
  existe "$c" || desconhecido "$c"
  precisa_linux
  preparar "$c" || exit 1
  agora > "$ESTADO/$c.aberto"
  rm -f "$ESTADO/$c.resolvido"
  echo
  md "cenarios/$c/chamado.md"
  echo
  echo -e "  ${N}📂 Onde fica:${F} $(dir_chamado "$c")/   ${C}(entre com make terminal e vá até lá: cd chamados/$c)${F}"
  echo
  echo -e "  ${N}✅ Conferir:${F} make conferir c=$c      ${N}💡 Travou?${F} make dica c=$c"
  echo
  echo -e "${V}✅ Chamado $c aberto.${F}"
}

reabrir() {
  local x feitos=""
  for x in $(existentes); do
    [ -f "$ESTADO/$x.aberto" ] || continue
    preparar "$x" >/dev/null 2>&1 && feitos="$feitos $x"
  done
  [ -z "$feitos" ] || echo "  (os chamados abertos voltaram ao começo:$feitos)"
}

dica() {
  local c="$1" n i
  existe "$c" || desconhecido "$c"
  if [ ! -f "$ESTADO/$c.aberto" ] && [ ! -f "$ESTADO/$c.resolvido" ]; then
    echo -e "${R}❌ Abra o chamado primeiro:${F} make cenario c=$c"; exit 1
  fi
  n=$(cat "$ESTADO/$c.dicas" 2>/dev/null || echo 0)
  if [ "$n" -ge 3 ]; then
    echo "  Você já viu as 3 dicas. Aqui estão de novo:"; echo
    for i in 1 2 3; do md "cenarios/$c/dica$i.md"; echo; done
    return 0
  fi
  n=$((n + 1))
  echo; md "cenarios/$c/dica$n.md"; echo
  echo "$n" > "$ESTADO/$c.dicas"
  if [ "$n" -lt 3 ]; then echo -e "  ${C}(dica $n de 3; a próxima: make dica c=$c)${F}"; else echo -e "  ${C}(dica 3 de 3)${F}"; fi
}

listar() {
  local nivel l nome deste c s d
  echo; echo -e "  ${N}Chamados do dia a dia${F}  ${C}(abra um com: make cenario c=j1)${F}"
  for nivel in "j:🟢 Júnior" "p:🟡 Pleno" "s:🔴 Sênior"; do
    l=${nivel%%:*}; nome=${nivel#*:}; echo
    deste=$(existentes | grep "^$l" || true)
    if [ -z "$deste" ]; then echo -e "  $nome  ${C}(ainda não chegaram)${F}"; continue; fi
    echo "  $nome"
    for c in $deste; do
      if [ -f "$ESTADO/$c.resolvido" ]; then s="${V}✅ resolvido${F}"
      elif [ -f "$ESTADO/$c.aberto" ]; then s="${A}⏳ aberto${F}"
      else s="${C}—${F}"; fi
      d=$(cat "$ESTADO/$c.dicas" 2>/dev/null || echo 0)
      [ "$d" -gt 0 ] && s="$s ${C}· $d dica(s)${F}"
      echo -e "    $c  $(titulo "$c")  $s"
    done
  done
  echo
}

conferir() {
  local c="$1"
  existe "$c" || desconhecido "$c"
  if [ ! -f "$ESTADO/$c.aberto" ]; then
    echo -e "${R}❌ O chamado $c não está aberto. Abra com: make cenario c=$c${F}"; exit 1
  fi
  precisa_linux
  echo; echo -e "  ${N}$c${F} — $(titulo "$c")"
  CHAMADO=$c
  . "cenarios/$c/conferir.sh"
  echo
  if [ -n "$FALHAS" ]; then echo -e "${R}❌ Ainda não: $FALHAS${F}"; exit 1; fi
  agora > "$ESTADO/$c.resolvido"
  echo -e "${V}✅ Chamado $c resolvido.${F}"
}

case "${1:-}" in
  abrir|conferir) "$1" "$(echo "${2:-}" | tr 'A-Z' 'a-z')" ;;
  dica)    dica "$(echo "${2:-}" | tr 'A-Z' 'a-z')" ;;
  listar)  listar ;;
  reabrir) reabrir ;;
  *) echo "uso: bash scripts/cenario.sh abrir|dica|conferir <c>   |   bash scripts/cenario.sh listar"; exit 2 ;;
esac
