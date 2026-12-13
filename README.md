# ARA 373 — Teoria das singularidades em Singular

![logo](assets/logo.svg)

**Onde a trilha se cruza**

![demo](assets/demo.gif)

Um agente de teoria das singularidades de curvas planas escrito em
**Singular** — o sistema de álgebra computacional feito exatamente
para isto — trabalhando no anel local **Q{x,y}** (ordenação local
`ds`, em torno da origem). Ele mede o quanto uma curva é singular
num ponto: multiplicidade, cone tangente, número de Milnor μ,
número de Tjurina τ, invariante δ, número de ramos, classificação
ADE de Arnold, blow-up e gênero. Nada é tabela decorada: μ e τ são
dimensões de álgebras locais calculadas por **bases de Gröbner do
ideal jacobiano** (`vdim(std(jacob(f)))`), conferidas contra
`milnor()`/`tjurina()` de `sing.lib`, e δ vem da expansão de
Hamburger-Noether de `hnoether.lib`.

A identidade visual é a de um **mapa topográfico de parque
nacional**: papel creme, curvas de nível marrons e verdes, trilha
tracejada vermelha, rio azul, legenda, escala e rosa dos ventos.
As singularidades são os pontos do mapa onde a trilha se cruza
(nó), chega e volta (cúspide) ou beija outra trilha (tacnode).

![print](assets/print.png)

## O que ele calcula

| Pergunta | Resposta do ARA 373 |
|---|---|
| O que é um nó? | `y² − x² − x³`: multiplicidade 2, cone tangente `y² − x² = (y−x)(y+x)`, μ = 1, τ = 1, δ = 1, 2 ramos. Sobre ℂ, `x² + y²` também é nó (μ = 1); sobre ℝ é um ponto isolado. |
| E uma cúspide? | `y² − x³`: cone `y²` (tangente dupla), μ = 2, τ = 2, δ = 1, 1 ramo só. |
| Tacnode? | `y² − x⁴`: dois ramos lisos com a mesma tangente; μ = 3, τ = 3, δ = 2, 2 ramos. |
| Quais são as singularidades simples? | As de Arnold: A_n `y² − x^(n+1)`, D_n `x²y + y^(n−1)`, E6 `x³ + y⁴`, E7 `x³ + xy³`, E8 `x³ + y⁵` (μ = 8, δ = 4). O programa reconhece o tipo por corank, μ e retas do cone. |
| O que o blow-up faz com o nó? | Na carta `y = xu`, a transformada estrita é `u² − x − 1 = 0`: corta o divisor excepcional `x = 0` em `u = 1` e `u = −1` — os dois ramos separados. Na cúspide sobra `u² − x = 0`, lisa mas tangente ao divisor; no tacnode, um nó sobre o divisor. |
| Quanto custa uma singularidade ao gênero? | `g = p_a − Σδ`, com `p_a = (d−1)(d−2)/2`. Cúbica nodal: g = 1 − 1 = 0; cúbica lisa (elíptica): g = 1; quártica de Fermat lisa: g = 3; quártica com 3 nós: g = 0. |
| τ é sempre igual a μ? | Não: `x⁴ + y⁵ + x²y³` tem μ = 12 e τ = 11. Por Saito, τ = μ se, e somente se, a singularidade é quase-homogênea. |

![gráfico](assets/grafico.svg)

## Como rodar

Pré-requisito: Singular 4.3.2 (no Ubuntu 24.04:
`sudo apt install singular`). O lançador também aceita uma extração
local dos pacotes em `~/singular-ara373` (sem instalar nada no
sistema) ou o caminho em `$SINGULAR`.

```sh
chmod +x bin/ara373
./bin/ara373 demo        # apresentação determinística
make test                # 98 verificações
make serve               # página-mapa em http://127.0.0.1:3730/
```

## Comandos

```text
$ ./bin/ara373 --version
ARA 373 1.0.0
```

```text
$ ./bin/ara373 demo
ARA 373 — Teoria das singularidades em Singular
Onde a trilha se cruza

[1] Nó (A1): f = y² − x² − x³  ·  cone tangente y² − x² = (y − x)(y + x)
    multiplicidade 2 · μ = 1 · τ = 1 · δ = 1 · ramos = 2 — a trilha se cruza

[2] Cúspide (A2): f = y² − x³  ·  cone tangente y² (tangente dupla)
    multiplicidade 2 · μ = 2 · τ = 2 · δ = 1 · ramos = 1 — chega, para e volta

[3] Tacnode (A3): f = y² − x⁴  ·  dois ramos lisos com a mesma tangente
    μ = 3 · τ = 3 · δ = 2 · ramos = 2 — um beijo de trilhas

[4] Classificação ADE (Arnold): as singularidades simples
    A_n: y² − x^(n+1) · D_n: x²y + y^(n−1) · E6: x³ + y⁴
    E7: x³ + xy³ · E8: x³ + y⁵ com μ = 8, δ = 4, ramos = 1

[5] Álgebra de Milnor do E8: Q{x,y}/(f_x, f_y) tem dimensão 8
    base monomial: 1, x, y, xy, y², xy², y³, xy³

[6] Blow-up do nó (carta y = xu): transformada estrita u² − x − 1 = 0
    sobre o divisor excepcional x = 0 ficam u = 1 e u = −1:
    os dois ramos, separados. Na cúspide sobra u² − x = 0, tangente ao divisor.

[7] Gênero: cúbica nodal p_a = 1, δ = 1 → g = 0; cúbica lisa (elíptica) g = 1
    quártica de Fermat x⁴ + y⁴ = z⁴, lisa: g = p_a = 3

[8] Fora do quase-homogêneo: f = x⁴ + y⁵ + x²y³
    μ = 12 mas τ = 11 — τ < μ denuncia que não é quase-homogênea

Tudo calculado no Singular: bases de Gröbner do ideal
jacobiano (std/vdim) e δ por Hamburger-Noether.
```

Outros comandos: `curvas`, `invariantes`, `ade`, `blowup`,
`milnor`, `genero`, `grafico` (SVG no stdout), `logo` (SVG no
stdout), `pagina` (HTML no stdout), `api <rota> [parâmetro]`
(JSON) e `ajuda`.

```text
$ ./bin/ara373 invariantes
Invariantes do catálogo (tudo calculado no Singular)

tipo  chave        mult    μ    τ      δ  ramos  cone tangente
liso  liso             1    0    0      0      1  y
A1    no               2    1    1      1      2  y² − x²
A1    no-complexo      2    1    1      1      2  y² + x²
A2    cuspide          2    2    2      1      1  y²
A3    tacnode          2    3    3      2      2  y²
A4    a4               2    4    4      2      1  y²
A5    a5               2    5    5      3      2  y²
D4    d4               3    4    4      3      3  y³ + x²y
D5    d5               3    5    5      3      2  x²y
D6    d6               3    6    6      4      3  x²y
E6    e6               3    6    6      3      1  x³
E7    e7               3    7    7      4      2  x³
E8    e8               3    8    8      4      1  x³
D4    triplo           3    4    4      3      3  y³ + x³
outra nao-qh           4   12   11      6      1  x⁴
```

```text
$ ./bin/ara373 blowup
Blow-up: explodir a origem e separar os ramos

nó (A1): f = y² − x² − x³, multiplicidade 2
  carta y = xu:  u² − x − 1 = 0   (excepcional: x = 0)
  carta x = vy:  −v³y − v² + 1 = 0   (excepcional: y = 0)

cúspide (A2): f = y² − x³, multiplicidade 2
  carta y = xu:  u² − x = 0   (excepcional: x = 0)
  carta x = vy:  −v³y + 1 = 0   (excepcional: y = 0)
```

## Como as contas são feitas

Tudo no anel local `ring r = 0, (x,y), ds;` do Singular:

- **μ** = `vdim(std(jacob(f)))` — dimensão de Q{x,y}/(f_x, f_y)
  pela base de Gröbner (ordenação local) do ideal jacobiano;
- **τ** = `vdim(std(ideal(f, f_x, f_y)))`;
- os dois são conferidos, a cada cálculo, contra `milnor(f)` e
  `tjurina(f)` de `sing.lib` — se divergirem, o programa avisa;
- **δ** = `delta(f)` de `hnoether.lib` (expansão de
  Hamburger-Noether: δ = dim da normalização sobre o anel local);
- **ramos** pela fórmula de Milnor `μ = 2δ − r + 1`;
- **multiplicidade e cone tangente**: menor grau e forma inicial
  (`jet`);
- **corank**: 2 menos o posto da hessiana em 0; **retas do cone**:
  grau de `cone / mdc(cone, cone_x, cone_y)`;
- **tipo ADE**: corank 0 → A1; corank 1 → A_μ; corank 2 com cone
  de 2+ retas → D_μ; corank 2, cone triplo e μ ∈ {6,7,8} → E_μ;
- **blow-up**: `subst(f, y, x*u) / x^mult` e `subst(f, x, v*y) /
  y^mult` — as transformadas estritas nas duas cartas;
- **base da álgebra de Milnor**: `kbase(std(jacob(f)))`.

## Web e API

`make serve` sobe um despachante mínimo em Python (só stdlib,
`src/servidor.py`) escutando **só em 127.0.0.1:3730**. Toda a
conta, a página HTML e o JSON são gerados pelo núcleo Singular; o
Python só recebe a requisição e chama `bin/ara373 pagina|api ...`.

| Rota | Resposta |
|---|---|
| `GET /` | página-mapa (HTML gerado pelo núcleo) |
| `GET /api/resumo` | projeto, tema, linguagem, slogan, porta |
| `GET /api/curva?nome=cuspide` | invariantes da curva do catálogo |
| `GET /api/ade` | as curvas simples do catálogo, com invariantes |
| `GET /api/genero?grau=4` | gênero aritmético do grau (1 a 12) |

Parâmetro inválido → **400**; rota desconhecida → **404**; método
diferente de GET → **405**.

```text
$ curl -s 'http://127.0.0.1:3730/api/curva?nome=cuspide'
{"chave":"cuspide","nome":"cúspide","formula":"y² − x³","tipo":"A2","multiplicidade":2,"coneTangente":"y²","milnor":2,"tjurina":2,"delta":1,"ramos":1,"corank":1}
```

As chaves do catálogo: `liso`, `no`, `no-complexo`, `cuspide`,
`tacnode`, `a4`, `a5`, `d4`, `d5`, `d6`, `e6`, `e7`, `e8`,
`triplo`, `nao-qh`.

## Testes

```sh
make test
# 98/98 testes passaram
```

São 98 verificações em `tests/testes.sh` sobre a saída real do
núcleo: âncoras clássicas (μ = 1 no nó, μ = 2 na cúspide, μ = 3 no
tacnode, μ = 8 no E8, μ = 12/τ = 11 no exemplo não
quase-homogêneo), determinismo da demo, `grafico.svg` e `logo.svg`
byte a byte iguais aos gerados pelo núcleo, JSON da API e códigos
de saída de erro.

## Estrutura

```text
ara373/
├── bin/ara373              lançador (acha o Singular e despacha)
├── src/
│   ├── nucleo.sing         invariantes, catálogo, ADE, blow-up
│   ├── main.sing           CLI, demo, mapa SVG, página e API
│   └── servidor.py         despachante HTTP mínimo (só 127.0.0.1)
├── tests/testes.sh         98 verificações
├── tools/make_gifs.py      demo.gif/print.png a partir da demo real
├── assets/                 logo.svg, grafico.svg, demo.gif, print.png
├── Makefile                build / test / demo / grafico / logo / serve / clean
└── .github/workflows/ci.yml
```

Linguagem principal: Singular.

## Ressalvas honestas

- **Catálogo fixo**: as contas são de verdade (Gröbner,
  Hamburger-Noether), mas sobre as 15 curvas do catálogo — não há
  um parser de polinômios arbitrários na CLI. O reconhecimento ADE
  usa a regra (corank, μ, retas do cone), suficiente para separar
  as famílias simples neste catálogo; não é o `classify` completo
  de `classify.lib` para germes arbitrários.
- **Sobre ℚ**: o anel é Q{x,y}; os invariantes μ, τ, δ são os
  mesmos sobre ℂ para estas curvas. O nó `x² + y²` só é nó sobre
  ℂ — sobre ℝ é ponto isolado, e o programa diz isso.
- **Gênero**: a fórmula `g = p_a − Σδ` vale para curvas projetivas
  planas irredutíveis com singularidades ordinárias ou não (δ
  geral); os exemplos de 3 nós são a conta, não uma equação
  exibida.
- **Blow-up**: um passo só, nas duas cartas. Resolver de verdade
  é repetir até cruzamento normal — o texto do comando `blowup`
  explica o que sobra em cada caso.
- **Código de saída**: o Singular sai sempre com 0; o núcleo emite
  um marcador final que o lançador converte no exit code (1
  comando desconhecido, 2 parâmetro inválido, 3 rota
  desconhecida). Cada invocação sobe o Singular do zero (~0,2 s).
- O servidor é um despachante de demonstração para localhost, sem
  autenticação nem TLS — não exponha a porta.

## Licença

MIT. Projeto de [allyxzs](https://github.com/allyxzs), da família ARA
de agentes matemáticos.
