# j3: o arquivo de vendas de todos os estados
DIR=/trabalho/chamados/j3
labq "rm -rf '$DIR'; mkdir -p '$DIR'" || recusa "Não consegui preparar a pasta do chamado."
labw "cat > '$DIR/vendas.csv'" <<'CSV'
data,uf,valor
2026-03-01,SP,120
2026-03-02,MG,80
2026-03-03,SP,200
2026-03-04,RJ,50
2026-03-05,SP,75
2026-03-06,BA,90
CSV
