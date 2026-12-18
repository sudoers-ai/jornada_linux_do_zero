# 4 · Permissões e um script em bash

> ⬅️ [Etapa 3](../03_pipes/README.md) · [README principal](../../README.md) · Etapa 4 de 5

## Por que esta etapa

Quando a mesma sequência de comandos vira rotina, você guarda ela num **script**: um arquivo de texto
com os comandos, que roda sozinho. Mas, para o Linux deixar um arquivo **rodar**, ele precisa da
**permissão de execução**. Nesta etapa você escreve um script que conta as linhas de um CSV, dá a ele
a permissão e roda.

> 📺 **Para assistir antes** (opcional). Na playlist **[Curso de Linux para Engenheiro de Dados](https://www.youtube.com/playlist?list=PLD3-a_5KsN3lcgeIpwvuh5MgDvySw6nsC)**, a aula desta etapa:
>
> - [Linux (3.18) - Um pouco mais sobre diretórios e permissões](https://www.youtube.com/watch?v=QCXl7D6_G30&list=PLD3-a_5KsN3lcgeIpwvuh5MgDvySw6nsC) (15 min)

## Passo a passo

Entre no seu Linux com `make terminal`.

**1. Escreva o script.** Crie `/trabalho/contar.sh` com o editor `nano`:

```bash
nano /trabalho/contar.sh
```

Digite estas três linhas:

```bash
#!/usr/bin/env bash
# conta as linhas de dados de um CSV (sem o cabeçalho)
tail -n +2 "$1" | wc -l
```

Salve com **Ctrl+O** e Enter, saia com **Ctrl+X**. Duas coisas importantes:
a primeira linha (o `#!`, chamado *shebang*) diz que o arquivo é um script de **bash**; o `$1` é o
**primeiro valor** que você passa ao script na hora de rodar (aqui, o caminho do CSV).

**2. Dê a permissão de execução.** Veja as permissões:

```bash
ls -l /trabalho/contar.sh
```

Não há `x` (de *execute*): o arquivo ainda não pode rodar sozinho. O `chmod +x` dá essa permissão:

```bash
chmod +x /trabalho/contar.sh
ls -l /trabalho/contar.sh
```

Agora aparece o `x`. O `chmod` é *change mode*: muda as permissões de um arquivo.

**3. Rode o script.** Passe o CSV do curso como o `$1`:

```bash
/trabalho/contar.sh /curso/vendas.csv
```

Deve sair o número de linhas de dados do `vendas.csv` (sem contar o cabeçalho). Guarde o número
num arquivo:

```bash
/trabalho/contar.sh /curso/vendas.csv > /trabalho/total.txt
cat /trabalho/total.txt
```

> **Se deu errado:** "Permission denied" quer dizer que faltou o `chmod +x` (passo 2).
> "No such file or directory" na primeira linha quer dizer que o *shebang* está torto: a primeira
> linha é exatamente `#!/usr/bin/env bash`.

**4. Confira.** Saia com `exit` e rode:

```bash
make conferir e=4
```

A conferência roda o seu `contar.sh` e vê se ele dá o número certo.

## Antes de seguir

Saída esperada: **✅ Etapa 4 conferida**.

---

# ➡️ Continue em [trilha/05_find_sed/README.md](../05_find_sed/README.md)
