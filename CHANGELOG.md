# Changelog

## 1.0.0 — 2026-12-13

- Lançamento do ARA 373: teoria das singularidades de curvas
  planas em Singular, no anel local Q{x,y} (ordenação ds).
- Catálogo de 15 curvas: ponto liso, nó, nó complexo, cúspide,
  tacnode, A4, A5, D4, D5, D6, E6, E7, E8, ponto triplo
  ordinário e um exemplo não quase-homogêneo (μ = 12, τ = 11).
- Multiplicidade, cone tangente, número de Milnor μ e número de
  Tjurina τ por bases de Gröbner do ideal jacobiano
  (`vdim(std(jacob(f)))`), conferidos contra `milnor()`/`tjurina()`
  de `sing.lib`; δ por Hamburger-Noether (`hnoether.lib`) e
  número de ramos pela fórmula μ = 2δ − r + 1.
- Classificação ADE de Arnold reconhecida por corank, μ e retas
  do cone tangente; blow-up com transformadas estritas nas duas
  cartas; álgebras de Milnor/Tjurina com bases monomiais
  (`kbase`); gênero aritmético e geométrico.
- CLI com comandos, demo determinística, mapa topográfico em SVG
  (logo e gráfico gerados pelo núcleo), página-mapa e API JSON;
  servidor despachante em Python só em 127.0.0.1:3730.
