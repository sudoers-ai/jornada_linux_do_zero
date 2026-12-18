# 2 · Ver e filtrar o conteúdo

> ⬅️ [Etapa 1](../01_navegar/README.md) · [README principal](../../README.md) · Etapa 2 de 5

## Por que esta etapa

Um arquivo de dados costuma ser grande demais para abrir inteiro. No terminal você espia o começo,
o fim, conta as linhas e **filtra** só o que interessa — sem abrir nada. Nesta etapa você usa o log
de acessos do site da loja e tira dele só as linhas de erro.

> 📺 **Para assistir antes** (opcional). Na playlist **[Curso de Linux para Engenheiro de Dados](https://www.youtube.com/playlist?list=PLD3-a_5KsN3lcgeIpwvuh5MgDvySw6nsC)**, a aula desta etapa:
>
> - [Linux (2.14) - Comandos para o dia a dia](https://www.youtube.com/watch?v=dazW1_hesoU&list=PLD3-a_5KsN3lcgeIpwvuh5MgDvySw6nsC) (8 min)

## Passo a passo

Entre no seu Linux com `make terminal`. Os dados do curso estão em `/curso` (só leitura).

**1. Espie o arquivo.** O log de acessos do site da loja está em `/curso/acessos.log`:

```bash
head /curso/acessos.log      # as primeiras linhas
tail /curso/acessos.log      # as últimas linhas
wc -l /curso/acessos.log     # quantas linhas tem ao todo
```

O `head` mostra o começo; o `tail`, o fim; o `wc -l` conta as linhas (*word count*, com `-l`
de *lines*).

**2. Filtre com grep.** O `grep` mostra só as linhas que contêm um texto:

```bash
grep ERRO /curso/acessos.log
```

Aparecem só as linhas de erro. Esse é o comando mais usado no dia a dia com dados: achar, no meio de
milhares de linhas, as que importam.

**3. Guarde num arquivo.** Até aqui o resultado só apareceu na tela. O sinal `>` manda a saída do
comando para um **arquivo**, em vez da tela:

```bash
grep ERRO /curso/acessos.log > /trabalho/erros.txt
cat /trabalho/erros.txt
```

Isso é **redirecionamento**: o `>` cria o arquivo `erros.txt` (apagando o que houvesse) e grava
ali o que o `grep` encontrou.

> **Se deu errado:** se `erros.txt` saiu vazio, confira que escreveu `ERRO` em maiúsculas — o
> `grep` diferencia maiúsculas de minúsculas. E que o `>` aponta para `/trabalho/erros.txt`
> (a pasta `/curso` é só leitura: não dá para gravar nela).

**4. Confira.** Saia com `exit` e rode:

```bash
make conferir e=2
```

O pedido desta etapa: `/trabalho/erros.txt` com **exatamente as linhas de ERRO** do log, sem mudar o
texto delas.

## Antes de seguir

Saída esperada: **✅ Etapa 2 conferida**.

---

# ➡️ Continue em [trilha/03_pipes/README.md](../03_pipes/README.md)
