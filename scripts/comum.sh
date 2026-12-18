#!/usr/bin/env bash
# Cores e funcoes usadas pelos scripts. Nada aqui muda o seu trabalho em /trabalho.
V="\033[92m"; A="\033[93m"; R="\033[91m"; C="\033[90m"; N="\033[1m"; F="\033[0m"
CONTAINER=linux_do_zero

# ---- o que as conferencias usam: cada ✅ e cada ❌; a primeira falha vira a ultima linha
FALHAS=""
passou() { echo -e "  ${V}✅${F} $*"; }
falhou() { echo -e "  ${R}❌${F} $*"; [ -n "$FALHAS" ] || FALHAS="$*"; }
recusa() { echo; echo -e "${R}❌ $*${F}"; exit 1; }          # falta um pre-requisito
maiuscula() { printf '%s' "$1" | awk '{ print toupper(substr($0, 1, 1)) substr($0, 2) }'; }

# ------------------------------------------------------------------ o Linux (container)
# pronto, subindo, parado, ausente ou sem-docker
estado_linux() {
  command -v docker >/dev/null 2>&1 || { echo sem-docker; return; }
  local e
  e=$(docker inspect -f '{{.State.Status}}/{{if .State.Health}}{{.State.Health.Status}}{{end}}' "$CONTAINER" 2>/dev/null)
  if [ -z "$e" ]; then
    if docker info >/dev/null 2>&1; then echo ausente; else echo sem-docker; fi
    return
  fi
  case "$e" in
    running/healthy) echo pronto ;;
    running/)        echo pronto ;;
    running/*)       echo subindo ;;
    *)               echo parado ;;
  esac
}
linux_no_ar() { [ "$(estado_linux)" = pronto ]; }
por_que_fora() {
  case "$(estado_linux)" in
    sem-docker) echo "o Docker não está respondendo: abra o Docker Desktop (no Linux, sudo service docker start) e rode make subir" ;;
    subindo)    echo "o seu Linux ainda está subindo: espere uns segundos e tente de novo" ;;
    *)          echo "o seu Linux não está no ar: rode make subir" ;;
  esac
}
precisa_linux() { linux_no_ar || recusa "$(maiuscula "$(por_que_fora)")."; }

# ---- rodar um comando DENTRO do seu Linux, na pasta /trabalho, como voce faria
lab()  { docker exec -w /trabalho "$CONTAINER" bash -lc "$1"; }
labq() { docker exec -w /trabalho "$CONTAINER" bash -lc "$1" 2>/dev/null; }
# escreve um arquivo dentro do Linux: o conteudo vem pela entrada (labw "cat > x" <<'EOF' ...)
labw() { docker exec -i -w /trabalho "$CONTAINER" bash -lc "$1"; }

tem_arq()    { labq "test -f '$1'"; }
tem_dir()    { labq "test -d '$1'"; }
executavel() { labq "test -x '$1'"; }

# md5 (32 hex) do conteudo de um arquivo, como visto dentro do Linux; vazio se nao existe
md5_de() { labq "test -f '$1' && md5sum < '$1' | cut -c1-32"; }
# md5 do conteudo normalizado: espacos das pontas tirados e espacos repetidos virando um so
md5_norm() { labq "test -f '$1' && sed -e 's/[[:space:]][[:space:]]*/ /g' -e 's/^ //' -e 's/ $//' '$1' | md5sum | cut -c1-32"; }
linhas_de() { labq "test -f '$1' && wc -l < '$1' | tr -d ' '" || echo 0; }

plural() { if [ "$1" = 1 ]; then echo "1 $2"; else echo "$1 $3"; fi; }
