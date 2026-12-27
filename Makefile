CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4719-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4719 demo
grafico:
	./bin/ara4719 grafico assets/grafico.svg
serve:
	./bin/ara4719 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4719 demo
	./bin/ara4719 grafico /tmp/ara4719-grafico.svg
	diff assets/grafico.svg /tmp/ara4719-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4719-bin
clean:
	rm -f bin/ara4719-bin
