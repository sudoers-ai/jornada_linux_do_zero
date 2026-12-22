#!/usr/bin/env bash
# ==========================================================================
# (manutencao) parar e voltar nao estraga o trabalho do aluno:
#
#   make testar-voltar
#
# Confere tambem que o make atualizar recusa com chamado aberto e que desfazer (c=0) ou abrir de novo
# um chamado guarda a resposta do aluno.
#
# Nao precisa do Docker: roda os scripts de verdade (semear.sh, conferir.sh, cenario.sh) numa copia
# do curso, com um "docker" de mentira que executa os comandos numa pasta temporaria no lugar de
# /trabalho. O seu Linux e o seu trabalho nao sao tocados.
# ==========================================================================
set -uo pipefail
cd "$(dirname "$0")/.." || exit 1
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
mkdir -p "$T/curso" "$T/bin" "$T/trabalho"
cp -R scripts trilha cenarios dados Makefile liga.mk liga.versao docker-compose.yml "$T/curso/"
cat > "$T/bin/docker" <<'FALSO'
#!/usr/bin/env bash
echo "$*" >> "$FALSO_T/chamadas"
case "$1" in
  inspect) case "$*" in *StartedAt*) cat "$FALSO_T/boot" ;; *) cat "$FALSO_T/estado" ;; esac ;;
  exec)    for c in "$@"; do :; done     # o comando e o ultimo argumento
           c=${c//\/trabalho/$FALSO_T/trabalho}; c=${c//\/curso\//$FALSO_T/curso/dados/}
           cd "$FALSO_T/trabalho" && exec bash -c "$c" ;;
esac
FALSO
# a conferencia do p1 procura um processo: aqui ele nunca existe, mesmo com o p1 aberto no seu Linux
printf '#!/bin/sh\nexit 1\n' > "$T/bin/pgrep"
chmod +x "$T/bin/docker" "$T/bin/pgrep"
export FALSO_T="$T" PATH="$T/bin:$PATH"
echo primeira > "$T/boot"; echo running/healthy > "$T/estado"
W="$T/trabalho"; cd "$T/curso" || exit 1

falhas=0
certo()  { if "${@:2}"; then echo "  ✅ $1"; else echo "  ❌ $1"; falhas=$((falhas + 1)); fi; }
nao()    { ! "$@"; }
passa()  { bash scripts/conferir.sh "$1" >/dev/null 2>&1; }
chamado() { bash scripts/cenario.sh conferir "$1" >/dev/null 2>&1; }
subir()  { bash scripts/semear.sh; }
zerar()  { rm -rf "$W"; mkdir "$W"; }
arrumar() { mkdir "$W/csv" "$W/logs"; mv "$W"/baixados/*.csv "$W/csv/"; mv "$W"/baixados/*.log "$W/logs/"; }
retrato() { (cd "$W" && find . -type f ! -name '.semea*' -exec md5sum {} + | sort -k2); }
igual()  { [ "$(retrato)" = "$1" ]; }

echo "  primeira vez"
subir
certo "semeia baixados/ e semicolon/" test -f "$W/baixados/vendas_jan.csv" -a -f "$W/baixados/leia-me.txt" -a -f "$W/semicolon/c.csv"
certo "a etapa 1 reprova sem nada feito" nao passa 1

echo "  parar e voltar"
arrumar
certo "a etapa 1 passa" passa 1
rm "$W/baixados/leia-me.txt" "$W/semicolon/c.csv"; echo "minha linha" >> "$W/semicolon/a.csv"
antes=$(retrato); subir; subir
certo "nada seu e recriado, apagado nem mudado" igual "$antes"
certo "a etapa 1 continua passando" passa 1
rm -rf "$W/baixados" "$W/semicolon"
antes=$(retrato); subir
certo "a pasta que voce apagou nao volta" igual "$antes"

echo "  recomecar do zero (make limpar apaga a pasta toda)"
zerar; subir
certo "semeia de novo" test -f "$W/baixados/carga.log" -a -f "$W/semicolon/a.csv"

echo "  quem usou cp no lugar de mv"
mkdir "$W/csv" "$W/logs"; touch -t 202601010000 "$W"/baixados/*
cp "$W"/baixados/*.csv "$W/csv/"; cp "$W/baixados/carga.log" "$W/logs/"
certo "a etapa 1 reprova" nao passa 1
subir
certo "a etapa 1 reprova depois de voltar" nao passa 1

echo "  quem comecou antes da marca e atualiza"
zerar; cp -R dados/inicio "$W/baixados"; cp -R dados/semicolon "$W/semicolon"
antes=$(retrato); subir
certo "sem nada feito: nada muda" igual "$antes"
rm -f "$W/.semeado"; arrumar
antes=$(retrato); subir
certo "etapa 1 feita: nada e recriado" igual "$antes"
certo "etapa 1 feita: passa" passa 1
rm -f "$W/.semeado"; touch -t 202601010000 "$W"/csv/* "$W"/logs/*
cp dados/inicio/*.csv dados/inicio/*.log "$W/baixados/"      # o que o make subir antigo recriava
certo "etapa 1 feita e arquivos ja recriados: passa antes do make subir" passa 1
antes=$(retrato); subir
certo "etapa 1 feita e arquivos ja recriados: nada e apagado" igual "$antes"
certo "etapa 1 feita e arquivos ja recriados: passa depois do make subir" passa 1
echo "nova,linha" >> "$W/baixados/vendas_jan.csv"
certo "um arquivo diferente solto em baixados/ ainda reprova" nao passa 1

echo "  primeira vez interrompida no meio"
zerar; mkdir "$W/baixados"; : > "$W/.semeando"; cp dados/inicio/carga.log "$W/baixados/"
subir
certo "o proximo make subir termina" test -f "$W/baixados/vendas_fev.csv" -a -f "$W/semicolon/b.csv" -a -f "$W/.semeado"

echo "  chamado p1 (o processo some quando o Linux para)"
mkdir -p .cenarios; : > .cenarios/p1.aberto; echo primeira > .cenarios/p1.boot; echo segunda > "$T/boot"
certo "aberto e nao resolvido: parar o Linux nao resolve" nao chamado p1
: > .cenarios/p1.resolvido
certo "ja resolvido: continua resolvido depois de voltar" chamado p1

echo "  a primeira copia falha (disco cheio, por exemplo)"
zerar
liga() { bash scripts/subir.sh > "$T/saida" 2>&1; }
printf '#!/bin/sh\necho pela metade > baixados/carga.log\necho "cp: sem espaco" >&2\nexit 1\n' > "$T/bin/cp"; chmod +x "$T/bin/cp"
certo "o make subir sai com erro" nao liga
certo "nao diz que o Linux esta no ar" nao grep -q 'Linux no ar' "$T/saida"
certo "diz o motivo" grep -q 'cp: sem espaco' "$T/saida"
rm "$T/bin/cp"
certo "o proximo make subir termina" liga
certo "e nenhum arquivo ficou pela metade" cmp -s dados/inicio/carga.log "$W/baixados/carga.log"

echo "  desfazer com o Linux ainda subindo, ou parado"
rm -rf .cenarios; J="$W/chamados/j3"
abre() { bash scripts/cenario.sh abrir "$1" > "$T/saida" 2>&1; }
abre j3; echo "minha" > "$J/sp.csv"
for e in running/starting exited/; do
  echo "$e" > "$T/estado"
  certo "$e: recusa" nao abre 0
  certo "$e: nada e apagado e o chamado segue aberto" test -f "$J/sp.csv" -a -f .cenarios/j3.aberto
done
echo running/starting > "$T/estado"; abre 0
certo "subindo: a mensagem diz para esperar" grep -q 'ainda está subindo' "$T/saida"
echo running/healthy > "$T/estado"; abre 0
certo "pronto: desfaz e guarda" test -f "$J.anterior/sp.csv" -a ! -e "$J"
rm -rf "$W/chamados" .cenarios; echo exited/ > "$T/estado"
certo "sem chamado aberto, nao precisa do Linux" abre 0
echo running/healthy > "$T/estado"

echo "  desfazer e abrir de novo um chamado"
rm -rf .cenarios
tem()  { [ "$(cat "$1" 2>/dev/null)" = "$2" ]; }
abre j3; echo "primeira" > "$J/sp.csv"; abre 0
certo "desfazer guarda a resposta" tem "$J.anterior/sp.csv" primeira
certo "desfazer diz onde ela ficou" grep -q 'ficou em chamados/j3.anterior' "$T/saida"
certo "desfazer tira a pasta do chamado" test ! -e "$J"
abre j3
certo "abrir de novo comeca limpo" test -f "$J/vendas.csv" -a ! -e "$J/sp.csv"
abre 0
certo "sem mudanca, nada novo e guardado" test ! -e "$J.anterior2"
abre j3; echo "segunda" > "$J/sp.csv"; abre j3
certo "abrir por cima guarda a resposta" tem "$J.anterior2/sp.csv" segunda
certo "a primeira resposta guardada fica como estava" tem "$J.anterior/sp.csv" primeira
abre p3; chmod +x "$W/chamados/p3/backup.sh"; abre 0
certo "so a permissao mudou: tambem guarda" test -x "$W/chamados/p3.anterior/backup.sh"

echo "  make atualizar"
atualizar() { make --no-print-directory atualizar >/dev/null 2>&1; }
baixou()    { grep -q 'compose pull' "$T/chamadas"; }
rm -rf .cenarios; mkdir .cenarios; : > .cenarios/j1.aberto
printf 'FAMILIA=antiga\nMOMENTO=antigo\n' > .liga.lock; : > "$T/chamadas"
certo "com chamado aberto: recusa" nao atualizar
certo "com chamado aberto: a versao fixada nao muda" grep -q '^FAMILIA=antiga$' .liga.lock
certo "com chamado aberto: nada e baixado" nao baixou
: > .cenarios/j1.resolvido
certo "com o chamado resolvido: atualiza" atualizar
certo "com o chamado resolvido: a versao fixada muda" nao grep -q '^FAMILIA=antiga$' .liga.lock
rm -rf .cenarios
certo "sem chamado: atualiza" atualizar

echo
if [ "$falhas" -gt 0 ]; then echo "❌ $falhas problema(s) ao parar e voltar."; exit 1; fi
echo "✅ parar e voltar testado."
