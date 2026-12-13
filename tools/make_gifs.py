#!/usr/bin/env python3
"""Gera assets/demo.gif e assets/print.png (820x460) a partir da
saída REAL de `./bin/ara373 demo`, desenhada como mapa topográfico
de parque nacional: papel creme, curvas de nível, trilha tracejada
vermelha se cruzando no nó, rio azul, legenda, escala e rosa dos
ventos. Só PIL + fontes DejaVu do sistema.
"""
import math
import os
import subprocess

from PIL import Image, ImageDraw, ImageFont

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
LARGURA, ALTURA = 820, 460
PAPEL = (243, 234, 211)
BORDA = (90, 70, 50)
NIVEL = (138, 109, 75)
NIVEL_VERDE = (109, 127, 78)
TINTA = (61, 47, 30)
TRILHA = (176, 58, 46)
RIO = (74, 127, 165)
CINZA = (90, 70, 50)

FONTE_MONO = "/usr/share/fonts/truetype/dejavu/DejaVuSansMono.ttf"
FONTE_SERIF = "/usr/share/fonts/truetype/dejavu/DejaVuSerif-Bold.ttf"
FONTE_SERIF_IT = "/usr/share/fonts/truetype/dejavu/DejaVuSerif-Italic.ttf"


def carimbo():
    """Carimbo do parque, inclinado, com transparência."""
    img = Image.new("RGBA", (300, 84), (0, 0, 0, 0))
    d = ImageDraw.Draw(img)
    d.rectangle([4, 4, 295, 79], outline=TRILHA + (255,), width=4)
    d.rectangle([11, 11, 288, 72], outline=TRILHA + (255,), width=2)
    fonte = ImageFont.truetype(FONTE_MONO, 21)
    texto = "PARQUE NACIONAL"
    caixa = d.textbbox((0, 0), texto, font=fonte)
    d.text(((300 - (caixa[2] - caixa[0])) / 2 - caixa[0],
            16 - caixa[1]), texto, font=fonte, fill=TRILHA + (255,))
    fonte2 = ImageFont.truetype(FONTE_MONO, 17)
    texto2 = "ARA 373 · μ = 1 no nó"
    caixa2 = d.textbbox((0, 0), texto2, font=fonte2)
    d.text(((300 - (caixa2[2] - caixa2[0])) / 2 - caixa2[0],
            46 - caixa2[1]), texto2, font=fonte2, fill=TRILHA + (255,))
    return img.rotate(8, expand=True, resample=Image.BICUBIC)


CARIMBO = carimbo()


def trilha_tracejada(d, pontos, cor=TRILHA, largura=3, traco=9, vao=6):
    """Desenha uma polilinha tracejada (a trilha do mapa)."""
    resto = 0.0
    desenhando = True
    for (x1, y1), (x2, y2) in zip(pontos, pontos[1:]):
        dist = math.hypot(x2 - x1, y2 - y1)
        if dist == 0:
            continue
        ux, uy = (x2 - x1) / dist, (y2 - y1) / dist
        pos = 0.0
        while pos < dist:
            passo = traco if desenhando else vao
            if resto > 0:
                passo = resto
                resto = 0.0
            fim = min(dist, pos + passo)
            if desenhando:
                d.line([(x1 + ux * pos, y1 + uy * pos),
                        (x1 + ux * fim, y1 + uy * fim)],
                       fill=cor, width=largura)
            if pos + passo > dist:
                resto = pos + passo - dist
            pos = fim
            desenhando = not desenhando


def mapa():
    img = Image.new("RGB", (LARGURA, ALTURA), PAPEL)
    d = ImageDraw.Draw(img)
    d.rectangle([8, 8, LARGURA - 9, ALTURA - 9], outline=BORDA, width=2)
    d.rectangle([14, 14, LARGURA - 15, ALTURA - 15], outline=BORDA,
                width=1)
    # curvas de nível no canto inferior direito
    cx, cy = 705, 345
    for i in range(7, 0, -1):
        rx, ry = 112 * i // 7, 82 * i // 7
        cor = NIVEL if i > 3 else NIVEL_VERDE
        d.ellipse([cx - rx, cy - ry, cx + rx, cy + ry], outline=cor,
                  width=2 if i == 7 else 1)
    # rio azul embaixo
    rio = [(20, 438), (180, 424), (340, 442), (520, 428), (700, 444),
           (800, 432)]
    d.line(rio, fill=RIO, width=3)
    # trilhas se cruzando no nó (690, 360)
    trilha_tracejada(d, [(600, 440), (655, 395), (705, 345),
                         (760, 300), (805, 272)])
    trilha_tracejada(d, [(605, 262), (658, 305), (705, 345),
                         (762, 390), (805, 420)])
    d.ellipse([699, 339, 711, 351], fill=TRILHA)
    fonte = ImageFont.truetype(FONTE_SERIF_IT, 13)
    d.text((638, 345), "nó · μ = 1", font=fonte, fill=TINTA,
           anchor="mm")
    # rosa dos ventos
    nx, ny = 762, 62
    d.ellipse([nx - 24, ny - 24, nx + 24, ny + 24], outline=BORDA)
    d.polygon([(nx, ny - 22), (nx + 6, ny), (nx, ny + 22),
               (nx - 6, ny)], fill=BORDA)
    fonte_n = ImageFont.truetype(FONTE_SERIF, 15)
    d.text((nx, ny - 36), "N", font=fonte_n, fill=BORDA, anchor="mm")
    # escala
    x0, y0 = 300, 424
    for i in range(3):
        fill = BORDA if i % 2 == 0 else PAPEL
        d.rectangle([x0 + 40 * i, y0, x0 + 40 * (i + 1), y0 + 7],
                    fill=fill, outline=BORDA)
    fonte_e = ImageFont.truetype(FONTE_MONO, 10)
    for i in range(4):
        d.text((x0 + 40 * i, y0 + 16), str(i), font=fonte_e,
               fill=CINZA, anchor="mm")
    d.text((x0 + 128, y0 + 16), "km", font=fonte_e, fill=CINZA)
    return img


def cabecalho(d):
    fonte = ImageFont.truetype(FONTE_SERIF, 20)
    d.text((30, 22), "PARQUE NACIONAL ARA 373 — mapa das "
           "singularidades", font=fonte, fill=TINTA)
    fonte2 = ImageFont.truetype(FONTE_MONO, 12)
    d.text((30, 50), "$ ./bin/ara373 demo", font=fonte2, fill=CINZA)


def desenha_linhas(img, linhas, y0=76, passo=12, tamanho=12):
    d = ImageDraw.Draw(img)
    fonte = ImageFont.truetype(FONTE_MONO, tamanho)
    for i, linha in enumerate(linhas):
        d.text((30, y0 + i * passo), linha, font=fonte, fill=TINTA)


def main():
    demo = subprocess.run([os.path.join(RAIZ, "bin", "ara373"), "demo"],
                          capture_output=True, text=True,
                          encoding="utf-8", check=True).stdout
    linhas = demo.rstrip("\n").split("\n")

    # print.png: a demo inteira no mapa, com carimbo
    img = mapa()
    cabecalho(ImageDraw.Draw(img))
    desenha_linhas(img, linhas, y0=72, passo=11, tamanho=11)
    img.paste(CARIMBO, (498, 316), CARIMBO)
    img.save(os.path.join(RAIZ, "assets", "print.png"))

    # demo.gif: as linhas vão sendo escritas no mapa (janela de 24
    # linhas) e o carimbo entra no fim; ~15 s no total.
    visiveis = 24
    quadros = []
    reveladas = list(range(2, len(linhas) + 1, 2))
    if reveladas[-1] != len(linhas):
        reveladas.append(len(linhas))
    for n in reveladas:
        img = mapa()
        cabecalho(ImageDraw.Draw(img))
        janela = linhas[max(0, n - visiveis):n]
        desenha_linhas(img, janela, y0=78, passo=13, tamanho=12)
        quadros.append(img)
    for _ in range(4):
        img = mapa()
        cabecalho(ImageDraw.Draw(img))
        desenha_linhas(img, linhas[-visiveis:], y0=78, passo=13,
                       tamanho=12)
        img.paste(CARIMBO, (498, 316), CARIMBO)
        quadros.append(img)
    duracao = round(15000 / len(quadros))
    quadros[0].save(os.path.join(RAIZ, "assets", "demo.gif"),
                    save_all=True, append_images=quadros[1:],
                    duration=duracao, loop=0)
    print("demo.gif: %d quadros de %d ms (%.1f s); print.png ok"
          % (len(quadros), duracao, len(quadros) * duracao / 1000))


if __name__ == "__main__":
    main()
