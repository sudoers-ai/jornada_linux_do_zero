# 🚨 Os chamados do dia a dia: como são feitos

> ⬅️ [README principal](../README.md)

Para quem mantém o repositório. O motor é `scripts/cenario.sh` (bash puro, o mesmo dos outros
repositórios "do zero"). Cada chamado é uma pasta `cenarios/<c>/` com `chamado.md`, `dica1.md` a
`dica3.md`, `abrir.sh`, `desfazer.sh` e `conferir.sh`. Quem confere pelo conteúdo tem também o
`esperado.txt` (um ou mais hashes). As funções que os scripts usam estão em `scripts/comum.sh`:
`passou`, `falhou`, `recusa`, `precisa_linux`, `linux_no_ar`, `lab`/`labq`/`labw` (rodar
comandos dentro do seu Linux), `tem_arq`, `tem_dir`, `executavel`, `md5_de`, `md5_norm` e
`linhas_de`.

Regras:

* O problema de cada chamado aparece em `/trabalho/chamados/<c>/`, dentro do container. O `abrir.sh`
  cria, o `desfazer.sh` apaga. Antes de desfazer ou de abrir de novo, o `cenario.sh` guarda o que o
  aluno mudou em `/trabalho/chamados/<c>.anterior` (depois `.anterior2`...), nunca por cima de outra. Os dados do curso (`/curso`) são montados só para leitura: o aluno
  não consegue estragá-los.
* O repositório do curso nunca ganha commit do aluno: o trabalho dele fica no volume `/trabalho`
  (dentro do Linux), não no repositório. Só `.cenarios/` (o estado dos chamados) fica de fora, no
  `.gitignore`.
* A conferência compara o **resultado** (o conteúdo dos arquivos, ou o estado do sistema), e não o
  texto dos comandos: vale qualquer jeito de chegar lá. A resposta-receita fica na `dica3.md`.
* A última linha da conferência é a que o aluno vê na Jornada: ela diz exatamente o que falta.
* O repositório não sabe de tokens: o relógio e os tokens de conhecimento são da Jornada.

## O esperado

Alguns chamados comparam o conteúdo de um arquivo com um hash guardado (`md5`), para a resposta não
ficar no repositório, que é público. As respostas e as soluções ficam fora dele.

## Testar

Com o Linux no ar (`make subir`):

* `make testar-trilha`: cada etapa reprova sem a resposta; `make testar-trilha s=PASTA` confere
  também que cada `PASTA/eN.sh` (a resposta) faz a etapa passar.
* `make testar-cenarios`: abre, reprova, pede as dicas e desfaz cada chamado;
  `make testar-cenarios s=PASTA` roda também `PASTA/<c>.sh` (a solução) e confere que passa.
* `make testar-dicas`: a dica 3 é a receita, em blocos `bash` que, rodados dentro do seu Linux na
  pasta do chamado, resolvem. O teste segue cada uma ao pé da letra e confere.

* `make testar-voltar` (não precisa do Linux no ar): parar e subir de novo não recria, não apaga e não
  reprova o que o aluno já fez, inclusive quem começou numa versão anterior do curso.

Os testes guardam o seu trabalho (`/trabalho` e `.cenarios/`) e devolvem no fim.
