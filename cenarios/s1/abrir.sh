# s1: seis CSVs separados por ponto e virgula
DIR=/trabalho/chamados/s1
labq "rm -rf '$DIR'; mkdir -p '$DIR/export'" || recusa "Não consegui preparar a pasta do chamado."
labw "cat > '$DIR/export/lojas_norte.csv'" <<'CSV'
loja;uf;total
Loja A;AM;120
Loja B;PA;90
CSV
labw "cat > '$DIR/export/lojas_sul.csv'" <<'CSV'
loja;uf;total
Loja C;RS;75
Loja D;SC;60
CSV
labw "cat > '$DIR/export/lojas_sudeste.csv'" <<'CSV'
loja;uf;total
Loja E;SP;300
Loja F;MG;150
Loja G;RJ;110
CSV
labw "cat > '$DIR/export/lojas_nordeste.csv'" <<'CSV'
loja;uf;total
Loja H;BA;80
CSV
labw "cat > '$DIR/export/lojas_centro.csv'" <<'CSV'
loja;uf;total
Loja I;GO;45
CSV
labw "cat > '$DIR/export/lojas_online.csv'" <<'CSV'
loja;uf;total
Loja J;SP;500
CSV
