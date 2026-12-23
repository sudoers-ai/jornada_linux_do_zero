#!/usr/bin/env bash
# make conferir e=N - "fiz certo?" Olha a sua pasta /trabalho por dentro do Linux; nao muda nada.
cd "$(dirname "$0")/.." && . scripts/comum.sh
e="$1"
case "$e" in
  1) titulo="Navegar e arrumar arquivos"; pasta=trilha/01_navegar; seguinte="trilha/02_ver_filtrar/README.md" ;;
  2) titulo="Ver e filtrar o conteúdo"; pasta=trilha/02_ver_filtrar; seguinte="trilha/03_pipes/README.md" ;;
  3) titulo="Redirecionamento e pipes"; pasta=trilha/03_pipes; seguinte="trilha/04_permissoes_script/README.md" ;;
  4) titulo="Permissões e um script em bash"; pasta=trilha/04_permissoes_script; seguinte="trilha/05_find_sed/README.md" ;;
  5) titulo="find e sed: achar e trocar em massa"; pasta=trilha/05_find_sed; seguinte="o README principal: os chamados do dia a dia" ;;
  *) echo "uso: make conferir e=N   (N é a etapa, de 1 a 5)   ou   make conferir c=j1   (um chamado)"; exit 2 ;;
esac

if ! linux_no_ar; then
  falhou "$(por_que_fora)"
else
  passou "o seu Linux está no ar"
  case "$e" in
    1)
      ok=1
      for par in "vendas_jan.csv" "vendas_fev.csv"; do
        if [ "$(md5_de "/trabalho/csv/$par")" = "$(md5_de "/curso/inicio/$par")" ] && [ -n "$(md5_de "/trabalho/csv/$par")" ]; then
          passou "csv/$par está na pasta csv/, inteiro"
        else falhou "falta csv/$par na pasta csv/ (mova os .csv de baixados/ para csv/ com mv)"; ok=0; fi
      done
      if [ "$(md5_de "/trabalho/logs/carga.log")" = "$(md5_de "/curso/inicio/carga.log")" ] && [ -n "$(md5_de "/trabalho/logs/carga.log")" ]; then
        passou "logs/carga.log está na pasta logs/, inteiro"
      else falhou "falta logs/carga.log na pasta logs/ (mova o .log de baixados/ para logs/)"; ok=0; fi
      # antes, o make subir recriava em baixados/ o que o aluno ja tinha movido. Essa copia nao conta
      # contra ele: e igual a do curso e a que esta no destino, e mais NOVA que a do destino (quem usou
      # cp no lugar de mv tem o contrario: a do destino e a mais nova).
      soltos=$(labq 'cd /trabalho/baixados || exit 0
        for f in *.csv *.log; do
          [ -e "$f" ] || continue
          case "$f" in *.csv) d="/trabalho/csv/$f" ;; *) d="/trabalho/logs/$f" ;; esac
          if [ "$f" -nt "$d" ] && [ -f "$d" ] && cmp -s "$f" "$d" && cmp -s "$f" "/curso/inicio/$f"; then echo recriado; else echo sobra; fi
        done')
      sobra=$(printf '%s\n' "$soltos" | grep -c '^sobra$')
      if [ "$ok" = 1 ] && [ -z "$soltos" ]; then passou "a pasta baixados/ não tem mais .csv nem .log soltos"
      elif [ "${sobra:-0}" != 0 ]; then falhou "ainda há .csv ou .log em baixados/: use mv (mover), não cp (copiar)"; fi
      ;;
    2)
      esp=$(cat "$pasta/esperado.txt" 2>/dev/null)
      if ! tem_arq /trabalho/erros.txt; then falhou "falta o arquivo /trabalho/erros.txt (grave nele só as linhas com ERRO do log)"
      elif [ "$(md5_de /trabalho/erros.txt)" = "$esp" ]; then passou "erros.txt tem exatamente as linhas de ERRO do log"
      else
        n=$(linhas_de /trabalho/erros.txt)
        falhou "erros.txt não bate: ele tem $(plural "$n" linha linhas), e deve ter só as linhas que contêm ERRO, sem mudar o texto delas"
      fi
      ;;
    3)
      esp=$(cat "$pasta/esperado.txt" 2>/dev/null)
      if ! tem_arq /trabalho/por_uf.txt; then falhou "falta o arquivo /trabalho/por_uf.txt (a contagem de vendas por UF)"
      elif [ "$(md5_norm /trabalho/por_uf.txt)" = "$esp" ]; then passou "por_uf.txt tem a contagem certa por UF, do maior para o menor"
      else falhou "por_uf.txt não bate: cada linha é a quantidade e a UF, da UF com mais vendas para a com menos (tail -n +2 pula o cabeçalho; cut pega a UF; sort | uniq -c conta; sort -rn ordena)"
      fi
      ;;
    4)
      esp=$(cat "$pasta/esperado.txt" 2>/dev/null)
      if ! tem_arq /trabalho/contar.sh; then falhou "falta o script /trabalho/contar.sh"
      elif ! executavel /trabalho/contar.sh; then falhou "contar.sh existe, mas não é executável: dê a permissão com chmod +x contar.sh"
      else
        passou "contar.sh existe e é executável"
        saiu=$(labq "/trabalho/contar.sh /curso/vendas.csv 2>/dev/null | tr -cd '0-9'")
        if [ "$saiu" = "$esp" ]; then passou "rodando ./contar.sh /curso/vendas.csv dá $esp (as linhas de dados, sem o cabeçalho)"
        else falhou "./contar.sh /curso/vendas.csv deu '${saiu:-(nada)}', e o certo é $esp: o script deve contar as linhas sem o cabeçalho (wc -l menos 1, ou tail -n +2 | wc -l), usando o arquivo que vem em \$1"; fi
        tottxt=$(labq "test -f /trabalho/total.txt && tr -cd '0-9' < /trabalho/total.txt")
        if [ "$tottxt" = "$esp" ]; then passou "total.txt guarda o número $esp"
        else falhou "falta gravar o resultado em /trabalho/total.txt (./contar.sh /curso/vendas.csv > total.txt)"; fi
      fi
      ;;
    5)
      while read -r nome hash; do
        [ -n "$nome" ] || continue
        got=$(md5_de "/trabalho/semicolon/$nome")
        if [ "$got" = "$hash" ]; then passou "semicolon/$nome agora usa vírgula"
        else falhou "semicolon/$nome ainda não bate: troque o ; por , em todos os .csv da pasta"; fi
      done < "$pasta/esperado.txt"
      aindatem=$(labq "grep -l ';' /trabalho/semicolon/*.csv 2>/dev/null | wc -l | tr -d ' '")
      [ "${aindatem:-0}" = 0 ] || falhou "ainda há ';' em algum .csv de semicolon/"
      ;;
  esac
fi
echo
if [ -n "$FALHAS" ]; then echo -e "${R}❌ Etapa $e ainda não: $FALHAS${F}"; exit 1; fi
echo -e "${V}✅ Etapa $e conferida ($titulo).${F} Siga para: $seguinte"
