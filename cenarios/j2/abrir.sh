# j2: o log da carga da noite, com algumas linhas de ERRO
DIR=/trabalho/chamados/j2
labq "rm -rf '$DIR'; mkdir -p '$DIR'" || recusa "Não consegui preparar a pasta do chamado."
labw "cat > '$DIR/app.log'" <<'LOG'
2026-03-09 02:00:01 INFO carga iniciada
2026-03-09 02:00:02 INFO lendo pedidos
2026-03-09 02:00:03 ERRO timeout no item 4
2026-03-09 02:00:04 WARN gravacao lenta
2026-03-09 02:00:05 ERRO item 7 com preco invalido
2026-03-09 02:00:06 INFO seguindo
2026-03-09 02:00:07 ERRO item 9 sem cliente
2026-03-09 02:00:08 INFO quase la
2026-03-09 02:00:09 ERRO item 12 duplicado
2026-03-09 02:00:10 ERRO falha ao gravar no banco
2026-03-09 02:00:11 INFO carga encerrada
LOG
