# j1: achado.csv e a copia fiel do arquivo perdido
DIR=/trabalho/chamados/j1
fonte="$DIR/deposito/arquivos/2026/03/pedidos-2026-03-09.csv"
if ! tem_arq "$DIR/achado.csv"; then falhou "falta chamados/j1/achado.csv: ache a carga de ontem e copie para achado.csv"
elif [ "$(md5_de "$DIR/achado.csv")" = "$(md5_de "$fonte")" ]; then passou "achado.csv é a carga de ontem (pedidos-2026-03-09.csv), inteira"
else falhou "achado.csv existe, mas não é a carga certa: o arquivo perdido é o pedidos-2026-03-09.csv"
fi
