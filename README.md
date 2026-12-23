# 🐧 Liga Sudoers — Linux do zero

> 🗺️ **Na Jornada, este curso é «O servidor que só obedece por escrito».** Você vai se virar no terminal do Linux como quem trabalha com dados se vira: achar o arquivo certo, limpar um CSV, ler o log, descobrir o processo preso e deixar a carga rodando sozinha de madrugada.
> Veja onde ele fica no [Mapa da Jornada](https://sudoers-ai.github.io/#/mapa/jornada_linux_do_zero) e [como a Jornada funciona](https://sudoers-ai.github.io/#/como).

> Depois dos [Primeiros passos](https://github.com/sudoers-ai/jornada_primeiros_passos.git) (o terminal,
> o `make` e o Git) e do [SQL](https://github.com/sudoers-ai/jornada_sql_do_zero.git), o Linux do dia a
> dia de quem trabalha com dados: achar um arquivo, limpar um CSV, ler um log, agendar a carga da
> madrugada. Para quem **nunca usou o Linux**. O seu Linux roda num container leve, só seu — você não
> precisa ter Linux na máquina.

## 🎯 O que você vai aprender

* **Navegar e mexer em arquivos** no terminal: `ls`, `cd`, `mkdir`, `cp`, `mv`, `cat`.
* **Ver e filtrar** o conteúdo de arquivos grandes: `head`, `tail`, `wc`, `grep`.
* **Redirecionamento e pipes**: `>`, `>>` e `|` para ligar comandos e guardar resultados.
* **Recortar e resumir** dados: `cut`, `sort`, `uniq`, `awk`.
* **Permissões**, **scripts em bash** e o **cron** para agendar tarefas.
* **Processos** (`ps`, `kill`), **variáveis de ambiente**, **`find`** e **`sed`** para achar e trocar em massa.

## ✅ Pré-requisitos

| O quê | Para quê | Como conferir |
|---|---|---|
| `docker` | rodar o seu Linux num container | `docker --version` |
| `git` | baixar e atualizar o repositório | `git --version` |
| `make` | rodar os comandos | `make --version` |
| `bash` | o terminal | já vem no Linux, no Mac e no WSL |

### 🪟 Estou no Windows

Como nos Primeiros passos, use o **Ubuntu do WSL2**, e não o PowerShell. Se ainda não tem: abra o
PowerShell como administrador, rode `wsl --install`, reinicie e abra o **Ubuntu** pelo menu Iniciar.
Dentro dele: `sudo apt update && sudo apt install -y git make`. Para o Docker, instale o **Docker
Desktop** e, nas configurações dele, ligue a **integração com o WSL2** (*Settings → Resources → WSL
integration*). Clone o repositório na pasta `~/jornada` do Ubuntu, e não em `/mnt/c`: lá tudo fica
lento.

### 🐧 Estou no Linux ou no Mac

Linux: `sudo apt install -y git make` e instale o Docker (`docker.com/get-started`). Para usar o
Docker sem `sudo`: `sudo usermod -aG docker $USER`, e depois saia da sua sessão e entre de novo. Mac:
`xcode-select --install` traz o `git` e o `make`, e instale o **Docker Desktop**.

> **Espaço e memória:** o seu Linux usa a imagem `liga-linux` da Jornada (~210 MB em disco, baixada
> uma vez). Rodando, o container ocupa pouca memória (uns 50 MB): qualquer computador que rode o
> Docker dá conta.

## ▶️ Começando em 5 minutos

**1. Baixe este repositório.** Na sua Jornada, clique em **Instalar** em **Linux do zero** e depois em
**Abrir**. Prefere o terminal, em vez do clique? Abra outra janela (no Windows, o **Ubuntu**, pelo
menu Iniciar, e não o PowerShell) e digite, uma linha de cada vez:

```bash
mkdir -p ~/jornada
cd ~/jornada
git clone https://github.com/sudoers-ai/jornada_linux_do_zero.git
cd jornada_linux_do_zero
```

É a mesma pasta do botão **Instalar**, então a Jornada reconhece a cópia. Se ela já estiver aberta, recarregue a página.

Já baixou em outra pasta e ainda não clicou em **Instalar**? No terminal, crie a pasta com `mkdir -p ~/jornada`, mova o curso com `mv ~/jornada_linux_do_zero ~/jornada/` (se você baixou em outro lugar, troque `~/jornada_linux_do_zero` por ele) e recarregue a página. Se já clicou, peça ajuda na Recepção da Liga antes de mover.

**2. Instale as ferramentas da Jornada** (só na primeira vez). Se clicou em **Instalar**, você não
precisa do `git clone`: digite no terminal da disciplina, dentro da Jornada. Se baixou pelo terminal,
continue na janela do passo 1 (no Windows, o **Ubuntu**). Todos os comandos `make` são nesse lugar:

```bash
make instalar
```

Isso baixa a imagem pronta do seu Linux (um Debian leve com o `ps`, o `cron`, o `nano` e o
`less` já instalados). Depois fica guardado no seu computador.

**3. Suba o seu Linux:**

```bash
make subir
```

No fim, **✅ Linux no ar**.

> **Se deu errado:** "O Docker não está respondendo" quer dizer que o Docker está fechado. No Windows
> e no Mac, abra o Docker Desktop; no Linux, `sudo service docker start`. Depois, `make subir` de novo.

**4. Entre no seu Linux:**

```bash
make terminal
```

Você está dentro do seu Linux, na pasta `/trabalho` (os dados do curso ficam em `/curso`, só
leitura). Para sair, `exit`. Nada do que você fizer aqui sai para fora do container.

**5. Siga a trilha**, uma etapa por vez.

> 📺 **Para começar** (opcional): [Do SQL ao Machine Learning: sua Jornada em Dados](https://www.youtube.com/watch?v=aQd5_vcn18U&list=PLD3-a_5KsN3lcgeIpwvuh5MgDvySw6nsC) (2 min),
> a abertura da playlist **[Curso de Linux para Engenheiro de Dados](https://www.youtube.com/playlist?list=PLD3-a_5KsN3lcgeIpwvuh5MgDvySw6nsC)**.

## 🗺️ A trilha

| Etapa | O que você faz | Conferir |
|---|---|---|
| [1 · Navegar e arrumar arquivos](./trilha/01_navegar/README.md) | `ls`, `cd`, `mkdir`, `mv`: arruma uma pasta de downloads | `make conferir e=1` |
| [2 · Ver e filtrar o conteúdo](./trilha/02_ver_filtrar/README.md) | `head`, `tail`, `wc`, `grep`: tira as linhas de erro de um log | `make conferir e=2` |
| [3 · Redirecionamento e pipes](./trilha/03_pipes/README.md) | `|`, `cut`, `sort`, `uniq`: conta as vendas por estado | `make conferir e=3` |
| [4 · Permissões e um script em bash](./trilha/04_permissoes_script/README.md) | `chmod` e um script que conta as linhas de um CSV | `make conferir e=4` |
| [5 · find e sed: achar e trocar em massa](./trilha/05_find_sed/README.md) | `find` e `sed`: conserta o separador de vários CSVs | `make conferir e=5` |

## 🧭 Onde eu parei? Fiz certo?

* `make status`: o seu Linux, as etapas feitas, os chamados e o próximo passo.
* `make conferir e=N`: confere a etapa N, item por item. A última linha diz o que falta.

Para a entrega contar, clique em **Conferir** no app da Jornada. O `make conferir` no terminal serve para você ver o que falta. No fim, em **Meu trabalho**, clique em **Entregar**, depois em **Copiar a chave**, e cole a chave no grupo da Liga, e não no privado do Oráculo. O Cogno pode fazer uma pergunta: segure a mensagem dele, toque em **Responder** e mande só a letra. Depois ele devolve o crédito (começa com `CREDITO-`): copie a mensagem inteira e cole no campo **Código do Cogno**, em **Meu trabalho**.

## 🚨 Chamados do dia a dia

Depois da trilha, os chamados: alguém da Liga pede algo, e o problema aparece **no seu Linux**, na
pasta `/trabalho/chamados/`. São 9, em três níveis, todos histórias do dia a dia de quem trabalha
com dados:

| | Chamado | O que você treina |
|---|---|---|
| 🟢 `j1` | A carga de ontem sumiu na pasta de downloads | `find` e `cp` |
| 🟢 `j2` | Quantos pedidos deram erro na carga da noite? | `grep -c` e `>` |
| 🟢 `j3` | O relatório só pode ter as vendas de SP | `head`, `grep`, `>>` |
| 🟡 `p1` | A carga da madrugada travou e não larga a máquina | `ps` e `kill` |
| 🟡 `p2` | A configuração não pode ficar escrita no script | variáveis de ambiente: `export` e `source` |
| 🟡 `p3` | O backup da madrugada não dispara | `chmod +x` e o `cron` |
| 🔴 `s1` | O sistema antigo exporta com ponto e vírgula | `find` com `sed -i` |
| 🔴 `s2` | O faturamento por estado, somado | `awk` e `sort` |
| 🔴 `s3` | O log da carga não para de crescer | `grep -c` e `tail` |

| Comando | O que faz |
|---|---|
| `make cenarios` | lista os chamados: abertos, resolvidos e as dicas vistas |
| `make cenario c=j1` | abre o chamado `j1`: cria o problema e mostra o pedido |
| `make dica c=j1` | a próxima dica (são 3: onde olhar, o que fazer, como resolver) |
| `make conferir c=j1` | resolveu? |
| `make cenario c=0` | desfaz os chamados abertos (o que você mudou fica guardado em `chamados/j1.anterior`) |

> 📺 Para o `p1` (processos): [Linux (4.44) - Analisando processos e recursos](https://www.youtube.com/watch?v=eJo3sgCv7aY&list=PLD3-a_5KsN3lcgeIpwvuh5MgDvySw6nsC) (7 min).

> Quem é da Liga Sudoers (Os escolhidos) abre os chamados pela **Jornada**, na tela **Meu trabalho**.
> Lá o chamado tem relógio, cada dica mostra o preço antes de abrir e cada chamado resolvido vale
> 🪙 tokens de conhecimento da Liga.

Para quem mantém o repositório: [como os chamados são feitos](./cenarios/README.md).

## 🧰 Comandos do dia a dia

| Comando | O que faz |
|---|---|
| `make ajuda` | lista todos os comandos |
| `make instalar` | baixa a imagem pronta da Jornada (só na primeira vez) |
| `make subir` | sobe o seu Linux |
| `make terminal` | entra no seu Linux (saia com `exit`) |
| `make parar` | para o Linux; o seu `/trabalho` fica guardado |
| `make status` | onde eu parei? |
| `make conferir e=N` | fiz certo? |
| `make limpar` | **apaga** o seu Linux e o `/trabalho`, para recomeçar do zero |
| `make atualizar` | troca para uma versão nova das ferramentas (feche os chamados abertos antes) |

> **Versão nova?** Se um dia aparecer "há versão nova", é porque a Jornada melhorou as ferramentas.
> Enquanto você estiver no meio de um desafio, nada muda. Quando quiser atualizar, feche os desafios
> abertos e rode `make atualizar`.

### ✍️ Editar arquivo no terminal

Dentro do seu Linux, o editor mais simples é o `nano`: `nano arquivo.txt`, escreva, salve com
**Ctrl+O** e Enter, saia com **Ctrl+X**. Quem quiser conhecer o `vim` (mais poderoso, com uma curva
mais íngreme): 📺 [Linux (2.13) - Usando o VIM](https://www.youtube.com/watch?v=TbcabQmCXY8&list=PLD3-a_5KsN3lcgeIpwvuh5MgDvySw6nsC) (19 min).

### 📦 Instalar programas

No Debian (o seu Linux), programas se instalam com o `apt`. Dentro do contêiner você já é o
administrador (o usuário `root`), então não precisa de `sudo`: `apt update` e depois
`apt install -y NOME`. 📺 [Linux (3.22) - Brincando com o Gerenciador de Pacotes](https://www.youtube.com/watch?v=t_HiDC4IDT8&list=PLD3-a_5KsN3lcgeIpwvuh5MgDvySw6nsC) (7 min).

### 🔐 Acessar outra máquina (ssh)

No trabalho com dados, o servidor que roda a carga quase sempre está em outra máquina. O `ssh`
abre um terminal nela: `ssh usuario@servidor`. 📺 [Linux (4.31) - Usando o SSH no Terminal](https://www.youtube.com/watch?v=6_cvY6R9YHA&list=PLD3-a_5KsN3lcgeIpwvuh5MgDvySw6nsC) (2 min).

## 🚀 Para ir além

Fora do "do zero", mas na mesma playlist, para quem quiser se aprofundar em servidores Linux:

* Instalar o Linux [na nuvem](https://www.youtube.com/watch?v=r6GgKKp7pfs&list=PLD3-a_5KsN3lcgeIpwvuh5MgDvySw6nsC) (4 min) ou [numa máquina virtual](https://www.youtube.com/watch?v=wplGVwqM7QY&list=PLD3-a_5KsN3lcgeIpwvuh5MgDvySw6nsC) (10 min).
* [Redes no terminal](https://www.youtube.com/watch?v=u2w2TZBu9YY&list=PLD3-a_5KsN3lcgeIpwvuh5MgDvySw6nsC) (11 min) e [túneis com ssh](https://www.youtube.com/watch?v=zNR_ozpKyjs&list=PLD3-a_5KsN3lcgeIpwvuh5MgDvySw6nsC) (9 min).
* Disco e armazenamento: [partições](https://www.youtube.com/watch?v=74bIdiCAgiU&list=PLD3-a_5KsN3lcgeIpwvuh5MgDvySw6nsC) (10 min), [filesystem](https://www.youtube.com/watch?v=uYtk-Xs164A&list=PLD3-a_5KsN3lcgeIpwvuh5MgDvySw6nsC) (8 min), [LVM](https://www.youtube.com/watch?v=euVDg-o0pjQ&list=PLD3-a_5KsN3lcgeIpwvuh5MgDvySw6nsC) (34 min) e [swap](https://www.youtube.com/watch?v=xa_hb4Mew6A&list=PLD3-a_5KsN3lcgeIpwvuh5MgDvySw6nsC) (6 min).

---

# ➡️ Comece em [trilha/01_navegar/README.md](./trilha/01_navegar/README.md)

<!-- videos:inicio apoio -->
## 🎬 Cortes de apoio

Cortes rápidos sobre o sistema operacional e o software livre.

**Sistema operacional e software livre**

- [Como o sistema operacional agrupa os bytes em blocos   Dados e Estruturas de Dados](https://www.youtube.com/shorts/t5ynF5pY3To)
- [Programa Livre  Conhecimento Aberto para o Futuro](https://www.youtube.com/shorts/I2GFWTVzZ6s)
- [Por que o Movimento de Software Livre é essencial para o futuro dos usuários de programas](https://www.youtube.com/shorts/3brraRtdZS4)
<!-- videos:fim apoio -->
