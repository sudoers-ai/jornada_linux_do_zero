# p3: um script de backup sem permissao e uma agenda vazia
DIR=/trabalho/chamados/p3
labq "rm -rf '$DIR'; mkdir -p '$DIR'" || recusa "Não consegui preparar a pasta do chamado."
labw "cat > '$DIR/backup.sh'" <<'SH'
#!/usr/bin/env bash
cp /curso/vendas.csv /trabalho/chamados/p3/backup-vendas.csv
echo "backup feito"
SH
labq "chmod 644 '$DIR/backup.sh'; : > '$DIR/agenda.cron'"
