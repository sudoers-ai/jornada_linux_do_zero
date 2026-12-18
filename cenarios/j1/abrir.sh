# j1: a carga de ontem, perdida numa pasta cheia de arquivos
DIR=/trabalho/chamados/j1
labq "rm -rf '$DIR'; mkdir -p '$DIR/deposito/arquivos/2026/03' '$DIR/deposito/backups' '$DIR/deposito/notas'" \
  || recusa "Não consegui preparar a pasta do chamado."
labq "for i in 1 2 3 4 5; do echo 'anotacao de reuniao' > \"$DIR/deposito/notas/nota_\$i.txt\"; done"
labq "echo 'log de rotina' > '$DIR/deposito/backups/rotina.log'; echo 'leia depois' > '$DIR/deposito/arquivos/leia.txt'"
labq "printf 'nome,uf\nx,SP\n' > '$DIR/deposito/arquivos/vendas-antigas.csv'"
labw "cat > '$DIR/deposito/arquivos/2026/03/pedidos-2026-03-09.csv'" <<'CSV'
id,cliente,valor
1,Loja Azul,120.00
2,Loja Verde,80.00
3,Loja Rosa,200.00
CSV
