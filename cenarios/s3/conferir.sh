# s3: resumo.txt (contagens) e recente.log (20 ultimas linhas)
DIR=/trabalho/chamados/s3
resumo_esp=$(sed -n 's/^resumo //p' cenarios/s3/esperado.txt)
recente_esp=$(sed -n 's/^recente //p' cenarios/s3/esperado.txt)
if ! tem_arq "$DIR/resumo.txt"; then falhou "falta chamados/s3/resumo.txt (INFO n, WARN n, ERRO n)"
elif [ "$(md5_de "$DIR/resumo.txt")" = "$resumo_esp" ]; then passou "resumo.txt tem as contagens de INFO, WARN e ERRO, nessa ordem"
else falhou "resumo.txt não bate: três linhas, 'INFO n', 'WARN n' e 'ERRO n' nessa ordem, cada n a contagem do nível"
fi
if ! tem_arq "$DIR/recente.log"; then falhou "falta chamados/s3/recente.log (as 20 últimas linhas do app.log)"
elif [ "$(md5_de "$DIR/recente.log")" = "$recente_esp" ]; then passou "recente.log tem as 20 últimas linhas do app.log"
else falhou "recente.log não bate: devem ser exatamente as 20 últimas linhas do app.log (tail -n 20)"
fi
