#!/bin/sh
# testes.sh — harness do ARA 373 (sh puro, sem framework).
# Cada verificação roda o núcleo Singular e confere um trecho exato
# da saída (âncoras clássicas da teoria das singularidades:
# mu(x²+y³)=2 na cúspide, mu=1 no nó, E8 com mu=8 etc.).
# Sai com 0 se tudo passar, 1 se algo falhar.
set -u
DIR=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
cd "$DIR" || exit 1
BIN=./bin/ara373
TOTAL=0
FALHAS=0

confere() {
  nome=$1; trecho=$2; shift 2
  TOTAL=$((TOTAL + 1))
  saida=$("$@" 2>/dev/null)
  codigo=$?
  if [ "$codigo" -ne 0 ]; then
    echo "FALHOU: $nome (código $codigo)"
    FALHAS=$((FALHAS + 1))
    return
  fi
  case "$saida" in
    *"$trecho"*) ;;
    *)
      echo "FALHOU: $nome (não achei: $trecho)"
      FALHAS=$((FALHAS + 1))
      ;;
  esac
}

confere_codigo() {
  nome=$1; esperado=$2; shift 2
  TOTAL=$((TOTAL + 1))
  "$@" >/dev/null 2>&1
  codigo=$?
  if [ "$codigo" -ne "$esperado" ]; then
    echo "FALHOU: $nome (código $codigo, esperado $esperado)"
    FALHAS=$((FALHAS + 1))
  fi
}

# versão e demo
confere "versão" "ARA 373 1.0.0" $BIN --version
TOTAL=$((TOTAL + 1))
if [ "$($BIN demo)" != "$($BIN demo)" ]; then
  echo "FALHOU: demo determinística"
  FALHAS=$((FALHAS + 1))
fi
confere "demo título" "Teoria das singularidades em Singular" $BIN demo
confere "demo slogan" "Onde a trilha se cruza" $BIN demo
confere "demo nó" "Nó (A1): f = y² − x² − x³" $BIN demo
confere "demo nó invariantes" "μ = 1 · τ = 1 · δ = 1 · ramos = 2" $BIN demo
confere "demo cúspide" "Cúspide (A2): f = y² − x³" $BIN demo
confere "demo cúspide invariantes" "μ = 2 · τ = 2 · δ = 1 · ramos = 1" $BIN demo
confere "demo tacnode" "μ = 3 · τ = 3 · δ = 2 · ramos = 2" $BIN demo
confere "demo e8" "E8: x³ + y⁵ com μ = 8, δ = 4, ramos = 1" $BIN demo
confere "demo base e8" "base monomial: 1, x, y, xy, y², xy², y³, xy³" $BIN demo
confere "demo blowup nó" "transformada estrita u² − x − 1 = 0" $BIN demo
confere "demo blowup cúspide" "Na cúspide sobra u² − x = 0" $BIN demo
confere "demo gênero nodal" "cúbica nodal p_a = 1, δ = 1 → g = 0" $BIN demo
confere "demo gênero fermat" "quártica de Fermat x⁴ + y⁴ = z⁴, lisa: g = p_a = 3" $BIN demo
confere "demo tau menor mu" "μ = 12 mas τ = 11" $BIN demo

# curvas
confere "curvas liso" "ponto liso (liso): f = y − x²" $BIN curvas
confere "curvas liso mu" "multiplicidade 1 · cone tangente y · μ = 0" $BIN curvas
confere "curvas nó cone" "cone tangente y² − x² · μ = 1" $BIN curvas
confere "curvas nó complexo" "nó complexo (A1): f = y² + x²" $BIN curvas
confere "curvas cúspide cone" "cone tangente y² · μ = 2" $BIN curvas
confere "curvas tacnode ramos" "μ = 3 · τ = 3 · δ = 2 · ramos = 2 · corank = 1" $BIN curvas

# invariantes (tabela completa)
confere "invariantes cabeçalho" "tipo  chave        mult    μ    τ      δ  ramos  cone tangente" $BIN invariantes
confere "invariantes nó" "A1    no               2    1    1      1      2  y² − x²" $BIN invariantes
confere "invariantes cúspide" "A2    cuspide          2    2    2      1      1  y²" $BIN invariantes
confere "invariantes tacnode" "A3    tacnode          2    3    3      2      2  y²" $BIN invariantes
confere "invariantes a5" "A5    a5               2    5    5      3      2  y²" $BIN invariantes
confere "invariantes d4" "D4    d4               3    4    4      3      3" $BIN invariantes
confere "invariantes d5" "D5    d5               3    5    5      3      2  x²y" $BIN invariantes
confere "invariantes d6" "D6    d6               3    6    6      4      3  x²y" $BIN invariantes
confere "invariantes e6" "E6    e6               3    6    6      3      1  x³" $BIN invariantes
confere "invariantes e7" "E7    e7               3    7    7      4      2  x³" $BIN invariantes
confere "invariantes e8" "E8    e8               3    8    8      4      1  x³" $BIN invariantes
confere "invariantes triplo" "D4    triplo           3    4    4      3      3" $BIN invariantes
confere "invariantes nao-qh" "outra nao-qh           4   12   11      6      1  x⁴" $BIN invariantes
confere "invariantes fórmula" "μ = 2δ − r + 1" $BIN invariantes

# ADE
confere "ade família A" "A_n (n ≥ 1):  y² − x^(n+1)" $BIN ade
confere "ade família D" "D_n (n ≥ 4):  x²y + y^(n−1)" $BIN ade
confere "ade e6" "E6:           x³ + y⁴" $BIN ade
confere "ade reconhece nó" "corank 0 · μ =  1 · retas do cone 2  →  A1" $BIN ade
confere "ade reconhece cúspide" "corank 1 · μ =  2 · retas do cone 1  →  A2" $BIN ade
confere "ade reconhece d5" "corank 2 · μ =  5 · retas do cone 2  →  D5" $BIN ade
confere "ade reconhece e8" "corank 2 · μ =  8 · retas do cone 1  →  E8" $BIN ade
confere "ade reconhece triplo" "triplo  y³ + x³" $BIN ade
confere "ade fora da lista" "fora da lista simples" $BIN ade

# blow-up
confere "blowup nó carta y" "carta y = xu:  u² − x − 1 = 0" $BIN blowup
confere "blowup cúspide carta y" "carta y = xu:  u² − x = 0" $BIN blowup
confere "blowup tacnode carta y" "carta y = xu:  u² − x² = 0" $BIN blowup
confere "blowup e8 carta x" "carta x = vy:  v³ + y² = 0" $BIN blowup
confere "blowup leitura nó" "corta o" $BIN blowup
confere "blowup leitura tacnode" "u² − x² = (u − x)(u + x)" $BIN blowup

# Milnor / Tjurina
confere "milnor base nó" "μ = 1 (dimensão da base) · τ = 1" $BIN milnor
confere "milnor base cúspide" "    1, x" $BIN milnor
confere "milnor base tacnode" "    1, x, x²" $BIN milnor
confere "milnor base e8" "    1, x, y, xy, y², xy², y³, xy³" $BIN milnor
confere "milnor nao-qh" "μ = 12 (dimensão da base) · τ = 11" $BIN milnor
confere "milnor saito" "τ = μ se, e" $BIN milnor

# gênero
confere "gênero grau 3" "grau 3: p_a = 1" $BIN genero
confere "gênero grau 4" "grau 4: p_a = 3" $BIN genero
confere "gênero grau 6" "grau 6: p_a = 10" $BIN genero
confere "gênero nodal" "cúbica nodal y² = x³ + x²:    g = 1 − 1 = 0" $BIN genero
confere "gênero cuspidal" "cúbica cuspidal y² = x³:      g = 1 − 1 = 0" $BIN genero
confere "gênero elíptica" "cúbica lisa y² = x³ − x:      g = 1" $BIN genero
confere "gênero 3 nós" "quártica com 3 nós:           g = 3 − 3·1 = 0" $BIN genero

# gráfico, logo e página (byte a byte com os assets)
TOTAL=$((TOTAL + 1))
if [ "$($BIN grafico)" != "$(cat assets/grafico.svg)" ]; then
  echo "FALHOU: grafico byte a byte com assets/grafico.svg"
  FALHAS=$((FALHAS + 1))
fi
TOTAL=$((TOTAL + 1))
if [ "$($BIN logo)" != "$(cat assets/logo.svg)" ]; then
  echo "FALHOU: logo byte a byte com assets/logo.svg"
  FALHAS=$((FALHAS + 1))
fi
confere "grafico svg" "<svg xmlns=" $BIN grafico
confere "grafico título" "Mapa das singularidades" $BIN grafico
confere "grafico legenda" "Legenda" $BIN grafico
confere "grafico nó" "nó A1 · μ = 1 · δ = 1" $BIN grafico
confere "grafico e8" "pico E8 · μ = 8 · δ = 4" $BIN grafico
confere "logo título" "ARA 373" $BIN logo
confere "logo slogan" "Onde a trilha se cruza" $BIN logo
confere "página mapa" "Mapa topográfico das singularidades" $BIN pagina
confere "página tabela e8" "<td>E8</td><td>E8</td><td>x³ + y⁵</td><td>3</td><td>8</td>" $BIN pagina
confere "página formulário curva" "action=\"/api/curva\"" $BIN pagina
confere "página formulário gênero" "action=\"/api/genero\"" $BIN pagina
confere "página legenda" "Legenda" $BIN pagina

# API JSON
confere "api resumo" "\"projeto\":\"ARA 373\"" $BIN api resumo
confere "api resumo porta" "\"porta\":3730" $BIN api resumo
confere "api resumo linguagem" "\"linguagem\":\"Singular\"" $BIN api resumo
confere "api curva nó" "\"chave\":\"no\",\"nome\":\"nó\"" $BIN api curva no
confere "api curva nó mu" "\"milnor\":1,\"tjurina\":1,\"delta\":1,\"ramos\":2" $BIN api curva no
confere "api curva cúspide" "\"formula\":\"y² − x³\",\"tipo\":\"A2\"" $BIN api curva cuspide
confere "api curva cúspide mu" "\"milnor\":2,\"tjurina\":2,\"delta\":1,\"ramos\":1" $BIN api curva cuspide
confere "api curva tacnode" "\"milnor\":3,\"tjurina\":3,\"delta\":2,\"ramos\":2" $BIN api curva tacnode
confere "api curva e8" "\"milnor\":8,\"tjurina\":8,\"delta\":4,\"ramos\":1,\"corank\":2" $BIN api curva e8
confere "api curva nao-qh" "\"milnor\":12,\"tjurina\":11" $BIN api curva nao-qh
confere "api ade tem e8" "\"tipo\":\"E8\"" $BIN api ade
confere "api gênero 4" "{\"grau\":4,\"generoAritmetico\":3}" $BIN api genero 4
confere "api gênero 6" "{\"grau\":6,\"generoAritmetico\":10}" $BIN api genero 6
confere_codigo "api curva inválida sai 2" 2 $BIN api curva errado
confere_codigo "api grau inválido sai 2" 2 $BIN api genero 99
confere_codigo "api grau texto sai 2" 2 $BIN api genero abc
confere_codigo "api sem rota sai 2" 2 $BIN api
confere_codigo "api rota desconhecida sai 3" 3 $BIN api nada
confere_codigo "comando desconhecido sai 1" 1 $BIN voar
confere "ajuda" "Uso: ara373 <comando>" $BIN ajuda

echo "$((TOTAL - FALHAS))/$TOTAL testes passaram"
[ "$FALHAS" -eq 0 ]
