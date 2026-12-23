# 1 · Navegar e arrumar arquivos

> ⬅️ [README principal](../../README.md) · Etapa 1 de 5

## Por que esta etapa

No trabalho com dados, metade do serviço é mexer em **arquivos e pastas**: achar o CSV certo,
separar o que chegou, jogar fora o que não serve. Tudo isso no **terminal**, sem mouse. Nesta etapa
você aprende a andar pelas pastas (`cd`), ver o que tem (`ls`), criar pastas (`mkdir`) e mover
arquivos (`mv`) — e arruma, de verdade, uma pasta de downloads bagunçada.

> 📺 **Para assistir antes** (opcional). Na playlist **[Curso de Linux para Engenheiro de Dados](https://www.youtube.com/playlist?list=PLD3-a_5KsN3lcgeIpwvuh5MgDvySw6nsC)**, a aula desta etapa:
>
> - [Linux (2.11) - Mostrando comandos básicos](https://www.youtube.com/watch?v=LZ24qnjmzFE&list=PLD3-a_5KsN3lcgeIpwvuh5MgDvySw6nsC) (26 min)

## Passo a passo

**1. Suba o seu Linux** (se ainda não subiu):

```bash
make subir
```

Se é a primeira vez, rode antes `make instalar` (baixa a imagem pronta). No fim de `make subir`,
**✅ Linux no ar**.

**2. Entre no seu Linux:**

```bash
make terminal
```

O começo da linha muda: você está **dentro** do seu Linux, na pasta `/trabalho`. Para sair, a
qualquer momento, digite `exit` (isso não apaga nada).

**3. Olhe em volta.** Três comandos para não se perder:

```bash
pwd        # "onde estou?" — mostra a pasta atual
ls         # "o que tem aqui?" — lista arquivos e pastas
ls -l      # a mesma lista, com detalhes (tamanho, data)
```

Você vai ver uma pasta `baixados`. Entre nela e veja o que tem:

```bash
cd baixados
ls
```

São arquivos soltos: dois `.csv`, um `.log` e um `leia-me.txt`. Leia o recado:

```bash
cat leia-me.txt
```

O `cat` mostra o conteúdo de um arquivo de texto. Para voltar uma pasta: `cd ..` (dois pontos é
"a pasta de cima").

**4. Arrume.** O pedido do `leia-me.txt`: separe os `.csv` numa pasta `csv/` e o `.log` numa
pasta `logs/`. Volte para `/trabalho`, crie as pastas e mova os arquivos:

```bash
cd /trabalho
mkdir csv logs            # cria as duas pastas de uma vez
mv baixados/vendas_jan.csv csv/
mv baixados/vendas_fev.csv csv/
mv baixados/carga.log logs/
```

O `mv` **move** (tira de um lugar e põe no outro). Não confunda com `cp`, que **copia** (deixa nos
dois). Confira que deu certo:

```bash
ls csv
ls logs
ls baixados
```

Em `csv/` devem estar os dois `.csv`; em `logs/`, o `carga.log`; e `baixados/` fica só com o
`leia-me.txt`.

> **Se deu errado:** "No such file or directory" quer dizer que o caminho está errado. Veja onde você
> está com `pwd` e o que tem ali com `ls`. Se copiou em vez de mover (usou `cp`), apague o que
> ficou em `baixados/` com `rm baixados/vendas_jan.csv`.
>
> **Apagou um arquivo sem querer?** O original continua em `/curso/inicio`. Veja os nomes com
> `ls /curso/inicio` e, em `/trabalho`, copie o que falta de volta: `cp /curso/inicio/<arquivo> baixados/`,
> com o nome do arquivo no lugar de `<arquivo>`. Depois, siga o passo 4 com ele.

**5. Saia e confira.** Digite `exit` para sair do Linux e, no terminal de sempre:

```bash
make conferir e=1
```

## Antes de seguir

Saída esperada: **✅ Etapa 1 conferida**. A conferência olha a sua pasta `/trabalho` por dentro. Na
Jornada, o **Conferir** da tela **Meu trabalho** roda este mesmo comando, e só o clique nesse botão conta para a entrega.

---

# ➡️ Continue em [trilha/02_ver_filtrar/README.md](../02_ver_filtrar/README.md)
