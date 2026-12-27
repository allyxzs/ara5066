CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5066-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5066 demo
grafico:
	./bin/ara5066 grafico assets/grafico.svg
serve:
	./bin/ara5066 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5066 demo
	./bin/ara5066 grafico /tmp/ara5066-grafico.svg
	diff assets/grafico.svg /tmp/ara5066-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5066-bin
clean:
	rm -f bin/ara5066-bin
