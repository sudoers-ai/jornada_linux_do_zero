# 5 · find e sed: achar e trocar em massa

> ⬅️ [Etapa 4](../04_permissoes_script/README.md) · [README principal](../../README.md) · Etapa 5 de 5

## Por que esta etapa

Duas ferramentas fecham a caixa de primeiros socorros de quem mexe em dados: o `find`, que acha
arquivos em qualquer pasta, e o `sed`, que troca texto dentro dos arquivos. Juntos, resolvem o
clássico "preciso trocar uma coisa em vários arquivos de uma vez". Nesta etapa você conserta vários
CSVs que vieram com o separador errado.

> 📺 **Para assistir antes** (opcional). Na playlist **[Curso de Linux para Engenheiro de Dados](https://www.youtube.com/playlist?list=PLD3-a_5KsN3lcgeIpwvuh5MgDvySw6nsC)**, a aula desta etapa:
>
> - [Linux (3.25) - Usando o terminal como um Hacker](https://www.youtube.com/watch?v=-wbqOLnwEiE&list=PLD3-a_5KsN3lcgeIpwvuh5MgDvySw6nsC) (9 min)

## Passo a passo

Entre no seu Linux com `make terminal`. Na sua pasta há uma pasta `semicolon` com três CSVs.

**1. Veja o problema.** O `find` lista os arquivos de uma pasta e das de dentro:

```bash
find semicolon -name '*.csv'
```

Olhe um deles:

```bash
cat semicolon/a.csv
```

As colunas estão separadas por **ponto e vírgula** (`;`), e a maioria das ferramentas espera
**vírgula** (`,`).

**2. Troque o texto com sed.** O `sed 's/;/,/g'` troca `;` por `,`. Leia a receita:
`s` de *substitute*, depois `/de_que/para_que/`, e o `g` no fim de *global* (troca todas as
ocorrências da linha, não só a primeira). Por enquanto, só na tela:

```bash
sed 's/;/,/g' semicolon/a.csv
```

**3. Grave a troca no arquivo.** O `sed -i` (*in place*) muda o próprio arquivo:

```bash
sed -i 's/;/,/g' semicolon/a.csv
cat semicolon/a.csv
```

**4. Faça em todos de uma vez.** Deixe o `find` achar os arquivos e rodar o `sed` em cada um. O
`{}` é cada arquivo encontrado:

```bash
find semicolon -name '*.csv' -exec sed -i 's/;/,/g' {} +
```

Confira que não sobrou nenhum `;`:

```bash
grep ';' semicolon/*.csv
```

Se não aparecer nada, todos foram trocados (o `grep` não achou mais `;`).

> **Se deu errado:** se o `grep ';'` ainda mostrar linhas, rode de novo o comando do passo 4 — ele
> pode ser repetido sem problema. Se aparecer "No such file or directory", confira que está em
> `/trabalho` (`cd /trabalho`) e que a pasta se chama `semicolon`.

**5. Confira.** Saia com `exit` e rode:

```bash
make conferir e=5
```

## Antes de seguir

```bash
make conferir e=5
make status
```

O `make status` deve terminar com **🏁 Trilha concluída**.

---

# ➡️ Agora, os chamados: volte ao [README principal](../../README.md#-chamados-do-dia-a-dia) e abra o `j1`
