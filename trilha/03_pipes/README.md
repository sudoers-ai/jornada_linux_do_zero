# 3 · Redirecionamento e pipes

> ⬅️ [Etapa 2](../02_ver_filtrar/README.md) · [README principal](../../README.md) · Etapa 3 de 5

## Por que esta etapa

A força do terminal é **ligar comandos em fila**: a saída de um vira a entrada do próximo. É o
**pipe** (`|`). Com três ou quatro comandos pequenos em fila, você monta um resumo de um CSV sem
abrir planilha nenhuma. Nesta etapa você conta quantas vendas cada estado teve.

> 📺 **Para assistir antes** (opcional). Na playlist **[Curso de Linux para Engenheiro de Dados](https://www.youtube.com/playlist?list=PLD3-a_5KsN3lcgeIpwvuh5MgDvySw6nsC)**, a aula desta etapa:
>
> - [Linux (2.16) - Saída Padrão e de Erro](https://www.youtube.com/watch?v=NQ6qoKZ_JA4&list=PLD3-a_5KsN3lcgeIpwvuh5MgDvySw6nsC) (7 min)

## Passo a passo

Entre no seu Linux com `make terminal`. O arquivo é `/curso/vendas.csv` (colunas: `data,uf,produto,valor`).

**1. O pipe liga dois comandos.** O `|` pega a saída da esquerda e entrega para o comando da
direita. Veja só as cinco primeiras UFs do arquivo:

```bash
cat /curso/vendas.csv | head -5
```

**2. Pegue uma coluna só.** O `cut` recorta colunas. Com `-d,` (o separador é a vírgula) e
`-f2` (a 2ª coluna, a UF):

```bash
cut -d, -f2 /curso/vendas.csv | head
```

A primeira linha é o cabeçalho (`uf`). Para pular o cabeçalho, use o `tail -n +2` ("da linha 2 em
diante"):

```bash
tail -n +2 /curso/vendas.csv | cut -d, -f2
```

**3. Conte por grupo.** Para contar quantas vezes cada UF aparece, junte dois ajudantes:
`sort` (ordena, deixando as iguais juntas) e `uniq -c` (junta as repetidas e conta):

```bash
tail -n +2 /curso/vendas.csv | cut -d, -f2 | sort | uniq -c
```

Cada linha vira "quantidade UF". Agora ordene da UF com mais vendas para a com menos, com
`sort -rn` (`-n` é numérico, `-r` inverte, do maior para o menor):

```bash
tail -n +2 /curso/vendas.csv | cut -d, -f2 | sort | uniq -c | sort -rn
```

Leia a fila: pula o cabeçalho → recorta a UF → ordena → conta → ordena pela contagem. Cinco comandos
pequenos, um resultado.

**4. Guarde no arquivo.** Mande o resultado para `/trabalho/por_uf.txt` com o `>`:

```bash
tail -n +2 /curso/vendas.csv | cut -d, -f2 | sort | uniq -c | sort -rn > /trabalho/por_uf.txt
cat /trabalho/por_uf.txt
```

> **Se deu errado:** se as contagens vierem fora de ordem, faltou o `sort -rn` no fim. Se cada UF
> aparecer várias vezes em vez de uma, faltou o `sort` **antes** do `uniq -c`: o `uniq` só junta
> linhas iguais que estão **vizinhas**.

**5. Confira.** Saia com `exit` e rode:

```bash
make conferir e=3
```

## Antes de seguir

Saída esperada: **✅ Etapa 3 conferida**.

---

# ➡️ Continue em [trilha/04_permissoes_script/README.md](../04_permissoes_script/README.md)
