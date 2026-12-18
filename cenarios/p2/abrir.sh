# p2: um script com o ambiente escrito dentro dele
DIR=/trabalho/chamados/p2
labq "rm -rf '$DIR'; mkdir -p '$DIR'; rm -f '$DIR/ambiente.sh'" || recusa "Não consegui preparar a pasta do chamado."
labw "cat > '$DIR/carga.sh'" <<'SH'
#!/usr/bin/env bash
AMBIENTE=producao
echo "Rodando a carga no ambiente: $AMBIENTE"
SH
