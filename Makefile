# Makefile do ARA 373 — Teoria das singularidades em Singular.
# Usa ~/singular-ara373 (extração local) se existir; senão, o
# Singular do PATH (o lançador bin/ara373 faz essa escolha).

export LC_ALL := C.UTF-8

.PHONY: build test demo grafico logo serve clean

build:
	./bin/ara373 --version

test:
	sh tests/testes.sh

demo:
	./bin/ara373 demo

grafico:
	./bin/ara373 grafico > assets/grafico.svg

logo:
	./bin/ara373 logo > assets/logo.svg

serve:
	python3 src/servidor.py 3730

clean:
	rm -rf build __pycache__ src/__pycache__
