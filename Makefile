# Makefile für Pandoc mit Markdown-Linting und dynamischen Zielen
SHELL := /bin/bash -euo pipefail

# Standardwerte (können per make VAR=wert überschrieben werden)
DOCKER_IMAGE ?= pandoc-with-noto-font
DOCKER_VOLUME ?= "$(CURDIR):/data"
DOCKER_WORKDIR ?= /data
TEMPLATE ?= eisvogel
HIGHLIGHT_STYLE ?= tango
SELINUX_OPT ?=


# PDF aus Markdown erzeugen (z. B. make 03_was.pdf)
%.pdf: %.md
	@if [ ! -f "$<" ]; then \
		echo "❌ Fehler: Quelldatei '$<' nicht gefunden."; \
		exit 1; \
	fi
	docker run --rm $(SELINUX_OPT) -v $(DOCKER_VOLUME) -w $(DOCKER_WORKDIR) -u $$(id -u):$$(id -g) $(DOCKER_IMAGE) $< -o $@ \
		--metadata-file=$(DOCKER_WORKDIR)/files/metadata.yaml \
		--template=$(TEMPLATE) \
		--from markdown \
		--pdf-engine=lualatex \
		-V mainfont="Noto Sans" -V emojifont="Noto Color Emoji" \
		-V sansfont="Noto Sans" -V monofont="Noto Sans Mono" \
		--syntax-highlighting=$(HIGHLIGHT_STYLE) || \
		{ echo "❌ Fehler: PDF-Erstellung fehlgeschlagen."; exit 1; }
	@echo "✅ Generiert: $@"

# Markdown-Syntax prüfen (z. B. make lint-03_was)
lint-%:
	@if [ ! -f "$*.md" ]; then \
		echo "❌ Fehler: Datei '$*.md' nicht gefunden."; \
		exit 1; \
	fi
	npx markdownlint-cli "$*.md" --fix
	@echo "✅ Linting abgeschlossen für: $*.md"

# PDF löschen (z. B. make clean-03_was)
clean-%:
	@if [ ! -f "$*.pdf" ]; then \
		echo "ℹ️  Keine PDF-Datei '$*.pdf' zum Löschen gefunden."; \
	else \
		rm -f "$*.pdf"; \
		echo "🗑️  Gelöscht: $*.pdf"; \
	fi

# Hilfetext
help:
	@echo "📖 Makefile-Hilfe:"
	@echo "  make NAME.pdf               # PDF aus NAME.md erzeugen"
	@echo "  make DOCKER_IMAGE=xy NAME.pdf # Mit anderem Docker-Image"
	@echo "  make lint-NAME              # Markdown-Syntax prüfen (NAME.md)"
	@echo "  make clean-NAME             # NAME.pdf löschen"
	@echo "  make help                   # Diese Hilfe anzeigen"
	@echo "  make TEMPLATE=xy NAME.pdf   # Benutzerdefiniertes Template nutzen"
	@echo "  make HIGHLIGHT_STYLE=xy NAME.pdf # Syntax-Highlighting-Stil ändern"
	@echo "  make SELINUX_OPT=--privileged NAME.pdf # Für SELinux-Systeme"

.PHONY: lint-% clean-% help
