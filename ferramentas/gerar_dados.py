#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Gerador dos dados do curso Linux do Zero a partir do momento da Liga.

(manutencao) NAO roda no dia a dia do aluno: os arquivos que ele usa ja estao
versionados em dados/. Esta ferramenta mostra COMO foram feitos, a partir do
momento v1-pequena-2026-03 (a loja do comeco da Liga Sudoers), e permite
refaze-los byte a byte se o momento mudar.

Produz dois arquivos em dados/:

  vendas.csv   EXPORTACAO do momento: uma linha por pedido da loja pequena
               (colunas data,uf,valor), ordenada por data e id. So le o
               momento; nao inventa nada.

  acessos.log  EXTENSAO "acessos" do curso: o log do site da loja (quem
               acessou, o que fez, o que falhou), montado a partir do
               clickstream do momento (universo/eventos.csv) recortado ao
               mes do momento (ate 2026-03-31). As marcacoes INFO/WARN/ERRO
               usam uma semente propria derivada de 42 e do nome do curso
               (nao mexe em nenhuma linha do momento).

Uso:
  gerar_dados.py --src <pasta-do-momento> [--dest <pasta-dados>]

<pasta-do-momento> e a pasta v1-pequena-2026-03/ do momento (a mesma que a
imagem ghcr.io/sudoers-ai/liga-dados:v1-pequena-2026-03 entrega em
/momento/v1-pequena-2026-03/).
"""
import argparse
import csv
import os
import random

CORTE = "2026-03-31"           # o mes do momento (a loja do comeco)
SEMENTE = "jornada_linux_do_zero/acessos/42"   # derivada de 42 e do nome


def ler_csv_sem_cabecalho(caminho):
    with open(caminho, encoding="utf-8", newline="") as f:
        return list(csv.reader(f))


def gerar_vendas(src, dest):
    # universo/pedidos.csv: id,id_pessoa,dt_venda,valor_total,fraude,motivo,
    #   geohash,lat,lon,dispositivo,device_id,uf,telefone  (sem cabecalho)
    linhas = ler_csv_sem_cabecalho(os.path.join(src, "universo", "pedidos.csv"))
    vendas = []
    for c in linhas:
        pid = int(c[0]); data = c[2][:10]; valor = c[3]; uf = c[11]
        vendas.append((data, pid, uf, valor))
    vendas.sort(key=lambda v: (v[0], v[1]))
    caminho = os.path.join(dest, "vendas.csv")
    with open(caminho, "w", encoding="utf-8", newline="") as f:
        w = csv.writer(f)
        w.writerow(["data", "uf", "valor"])
        for data, _pid, uf, valor in vendas:
            w.writerow([data, uf, valor])
    return len(vendas)


ACAO = {
    "page_view": "abriu a loja",
    "busca": "busca no catalogo",
    "ver_produto": "viu o produto {p}",
    "add_carrinho": "adicionou ao carrinho o produto {p}",
    "remove_carrinho": "removeu do carrinho o produto {p}",
    "checkout": "iniciou o checkout",
    "compra": "comprou",
}


def gerar_acessos(src, dest):
    # universo/eventos.csv: id,id_pessoa,ts,dia,id_sessao,tipo_evento,
    #   id_produto,categoria,dispositivo,device_id,geohash,duracao_ms
    linhas = ler_csv_sem_cabecalho(os.path.join(src, "universo", "eventos.csv"))
    eventos = [c for c in linhas if c[3] <= CORTE]
    eventos.sort(key=lambda c: c[2])
    rnd = random.Random(SEMENTE)
    saida = []
    n_erro = 0
    for c in eventos:
        ts = c[2]; sid = c[4]; tipo = c[5]; pid = c[6]; dur = c[11]
        texto = ACAO.get(tipo, tipo).format(p=pid)
        nivel = "INFO"
        extra = ""
        r = rnd.random()
        if r < 0.17:
            nivel = "ERRO"
            if tipo in ("checkout", "compra"):
                texto = "checkout falhou"; extra = ": pagamento recusado"
            else:
                extra = " (erro 500 ao carregar a pagina)"
        elif tipo == "busca" and r < 0.45:
            nivel = "WARN"; extra = " (lenta: %sms)" % dur
        saida.append("%s %s sessao=%s %s%s" % (ts, nivel, sid, texto, extra))
        if nivel == "ERRO":
            n_erro += 1
    caminho = os.path.join(dest, "acessos.log")
    with open(caminho, "w", encoding="utf-8") as f:
        f.write("\n".join(saida) + "\n")
    return len(saida), n_erro


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--src", required=True, help="pasta v1-pequena-2026-03 do momento")
    ap.add_argument("--dest", default=os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "dados"))
    a = ap.parse_args()
    nv = gerar_vendas(a.src, a.dest)
    nl, ne = gerar_acessos(a.src, a.dest)
    print("vendas.csv: %d pedidos" % nv)
    print("acessos.log: %d linhas, %d de ERRO" % (nl, ne))


if __name__ == "__main__":
    main()
