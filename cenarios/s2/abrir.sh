# s2: vendas de varios estados, para somar por UF
DIR=/trabalho/chamados/s2
labq "rm -rf '$DIR'; mkdir -p '$DIR'" || recusa "Não consegui preparar a pasta do chamado."
labw "cat > '$DIR/vendas.csv'" <<'CSV'
data,uf,valor
2026-03-01,SP,100
2026-03-02,MG,90
2026-03-03,RJ,70
2026-03-04,SP,50
2026-03-05,BA,40
2026-03-06,MG,20
2026-03-07,SP,30
2026-03-08,BA,5
CSV
