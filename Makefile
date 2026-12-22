# ==========================================================================
# Linux do zero - atalhos
#
#   make instalar   baixa a imagem pronta da Jornada (so na primeira vez)
#   make subir      liga o seu Linux
#   make ajuda      lista tudo
#
# Cada alvo e um botao na aba Comandos da Jornada. Os scripts estao em scripts/.
# O Linux roda num container (linux_do_zero), sem porta aberta na sua maquina:
# voce entra nele com make terminal, e a conferencia olha a sua pasta /trabalho.
# ==========================================================================

# --- unificacao 2027.1: familia de imagens e momento de dados da Liga -------
# liga.mk le liga.versao (FAMILIA e MOMENTO) e da os alvos instalar, atualizar,
# restaurar-momento, conferir-momento. Este curso nao tem banco: o momento vem
# nos arquivos versionados em dados/ (exportados do momento v1-pequena-2026-03).
LIGA_SERVICO_BANCO := linux
LIGA_CMD_MOMENTO   := cat dados/.momento 2>/dev/null
include liga.mk

# O make atualizar do liga.mk procura chamado aberto em .cenarios.json; este curso guarda os chamados
# em .cenarios/. Este pre-requisito roda antes da receita dele: com chamado aberto e nao resolvido,
# recusa sem trocar nada. (O liga.mk e copia fiel da peca comum: nao se edita aqui.)
.PHONY: sem-chamado-aberto
atualizar: sem-chamado-aberto
sem-chamado-aberto:
	@for a in .cenarios/*.aberto; do \
	  [ -e "$$a" ] || continue; \
	  [ -e "$${a%.aberto}.resolvido" ] && continue; \
	  echo "  Feche ou desfaca os chamados abertos antes de atualizar."; exit 1; \
	done

.DEFAULT_GOAL := ajuda
SHELL := /bin/bash
CONTAINER := linux_do_zero

.PHONY: guarda-apagar ajuda subir parar terminal conferir status limpar cenario dica cenarios \
        testar-trilha testar-cenarios testar-dicas testar-docs testar-voltar \
        testar-sem-solucao testar-com-solucao

ajuda:       ## mostra esta ajuda
	@echo ""
	@echo "  Linux do zero"
	@echo "  ---------------------------------------------------------------"
	@grep -hE '^[a-zA-Z0-9_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36mmake %-18s\033[0m %s\n", $$1, $$2}'
	@echo ""

# ------------------------------------------------------------------ o Linux
subir: .liga.lock liga-aviso   ## sobe o seu Linux e espera ele ficar pronto
	@bash scripts/subir.sh

parar:       ## para o seu Linux; o que esta em /trabalho fica guardado para o proximo make subir
	@docker compose down
	@echo -e "\033[92m✅ Linux parado.\033[0m O seu /trabalho fica guardado: make subir volta de onde parou."

terminal:    ## entra no seu Linux (um bash em /trabalho); saia com exit
	@bash scripts/terminal.sh

# ------------------------------------------------------------------ trilha
conferir:    ## fiz certo? uma etapa (make conferir e=1) ou um chamado (make conferir c=j1)
	@if [ -n "$(c)" ]; then bash scripts/cenario.sh conferir "$(c)"; else bash scripts/conferir.sh $(e); fi

status:      ## onde eu parei? o Linux, as etapas e os chamados
	@bash scripts/status.sh

limpar:      ## APAGA o seu trabalho (a pasta /trabalho) e o container, para recomecar do zero
	@bash scripts/limpar.sh

# ---------------------------------------------------------- chamados do dia a dia
cenario:     ## abre um chamado do dia a dia (make cenario c=j1); c=0 desfaz os abertos
	@test -n "$(c)" || (echo "uso: make cenario c=j1   (c=0 desfaz os abertos; a lista: make cenarios)" && exit 1)
	@bash scripts/cenario.sh abrir "$(c)"

dica:        ## a proxima dica de um chamado (make dica c=j1)
	@test -n "$(c)" || (echo "uso: make dica c=j1" && exit 1)
	@bash scripts/cenario.sh dica "$(c)"

cenarios:    ## os chamados do dia a dia: abertos, resolvidos e as dicas vistas
	@bash scripts/cenario.sh listar

# -------------------------------------------------------------- manutencao / provas
testar-docs:       ## (manutencao) a sentinela da familia de imagens
	@python3 checar_familia.py
	@$(MAKE) --no-print-directory conferir-videos

testar-trilha:     ## (manutencao) cada etapa reprova sem a resposta; s=PASTA confere que aprova com PASTA/eN.sh
	@bash scripts/testar_trilha.sh $(s)

testar-cenarios:   ## (manutencao) abre, reprova e desfaz cada chamado; s=PASTA testa tambem as solucoes
	@bash scripts/testar_cenarios.sh $(s)

testar-dicas:      ## (manutencao) segue a dica 3 de cada chamado ao pe da letra e confere (c=s1 so um)
	@bash scripts/testar_dicas.sh $(c)

testar-voltar:     ## (manutencao) parar e subir de novo nao recria, nao apaga e nao reprova o que ja foi feito (sem Docker)
	@bash scripts/testar_voltar.sh

# Guarda: a prova publica apaga e refaz o seu trabalho (chamados/, .cenarios/ e a pasta /trabalho do laboratório) para testar do zero.
# So roda no CI (CI=true) ou com SIM=1; sem isso explica e sai sem apagar nada.
guarda-apagar:
	@if [ "$${CI:-}" = "true" ] || [ "$(SIM)" = "1" ]; then exit 0; fi; \
	  echo "Esta prova apaga e refaz chamados/, .cenarios/ e a pasta /trabalho do laboratório."; \
	  echo "Nada foi apagado. Rode só numa cópia de teste, com SIM=1 (make testar-sem-solucao SIM=1)."; \
	  exit 1

testar-sem-solucao: guarda-apagar subir   ## (provas) as etapas e os chamados reprovam sem resposta + a sentinela
	@bash scripts/testar_trilha.sh
	@bash scripts/testar_cenarios.sh
	@$(MAKE) --no-print-directory testar-voltar
	@$(MAKE) --no-print-directory testar-docs

testar-com-solucao: subir   ## (provas privadas) com SOLUCOES=<pasta>: as solucoes aprovam
	@test -n "$(SOLUCOES)" || { echo "uso: make testar-com-solucao SOLUCOES=<pasta>"; exit 1; }
	@test -d "$(SOLUCOES)" || { echo "A pasta de soluções não existe: $(SOLUCOES)"; exit 1; }
	@bash scripts/testar_trilha.sh "$(SOLUCOES)"
	@bash scripts/testar_cenarios.sh "$(SOLUCOES)"
