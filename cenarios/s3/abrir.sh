# s3: um log grande, com INFO, WARN e ERRO
DIR=/trabalho/chamados/s3
labq "rm -rf '$DIR'; mkdir -p '$DIR'" || recusa "Não consegui preparar a pasta do chamado."
labw "cat > '$DIR/app.log'" <<'LOG'
2026-03-09 01:00:00 INFO carga iniciada
2026-03-09 01:00:01 INFO conectando no banco
2026-03-09 01:00:02 INFO lendo arquivo 1
2026-03-09 01:00:03 WARN arquivo 1 com linha vazia
2026-03-09 01:00:04 INFO lendo arquivo 2
2026-03-09 01:00:05 ERRO arquivo 2 ilegivel
2026-03-09 01:00:06 INFO lendo arquivo 3
2026-03-09 01:00:07 INFO lendo arquivo 4
2026-03-09 01:00:08 WARN arquivo 4 muito grande
2026-03-09 01:00:09 ERRO timeout no banco
2026-03-09 01:00:10 INFO reconectando
2026-03-09 01:00:11 INFO gravando lote 1
2026-03-09 01:00:12 ERRO lote 1 recusado
2026-03-09 01:00:13 INFO gravando lote 2
2026-03-09 01:00:14 WARN gravacao lenta
2026-03-09 01:00:15 INFO gravando lote 3
2026-03-09 01:00:16 ERRO lote 3 duplicado
2026-03-09 01:00:17 INFO gravando lote 4
2026-03-09 01:00:18 WARN disco quase cheio
2026-03-09 01:00:19 ERRO sem espaco em disco
2026-03-09 01:00:20 INFO liberando espaco
2026-03-09 01:00:21 INFO gravando lote 5
2026-03-09 01:00:22 ERRO lote 5 sem chave
2026-03-09 01:00:23 INFO carga encerrada
LOG
