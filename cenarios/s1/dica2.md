**Dica 2: o que fazer.** `sed -i` (de *in place*) grava a troca no próprio arquivo. Para fazer
em todos de uma vez, deixe o `find` achar os arquivos e o `sed` agir em cada um:
`find export -name '*.csv' -exec sed -i 's/;/,/g' {} +`. O `{}` é cada arquivo que o find achou.
