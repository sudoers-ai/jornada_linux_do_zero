**Dica 1: onde olhar.** `ls -l backup.sh` mostra as permissões. Se não aparece um `x` (de
*execute*), o sistema não deixa rodar o script sozinho. Uma linha de cron tem cinco campos de tempo:
`minuto hora dia mês dia-da-semana`, e depois o comando. `0 3 * * *` quer dizer "às 3:00, todo
dia".
