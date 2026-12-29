CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5939-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5939 demo
grafico:
	./bin/ara5939 grafico assets/grafico.svg
serve:
	./bin/ara5939 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5939 demo
	./bin/ara5939 grafico /tmp/ara5939-grafico.svg
	diff assets/grafico.svg /tmp/ara5939-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5939-bin
clean:
	rm -f bin/ara5939-bin
