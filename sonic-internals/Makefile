INDEX_FILE = index-sonic-internals_en

ADOC_EN  = $(INDEX_FILE).adoc
PDF_EN   = $(INDEX_FILE).pdf

# asciidoctor-diagram generates PlantUML images at build time.
# Install: gem install asciidoctor-diagram asciidoctor-diagram-plantuml
# Requires Java: brew install openjdk plantuml
export JAVA_HOME ?= /opt/homebrew/opt/openjdk
DIAGRAM_OPTS = -r asciidoctor-diagram -a imagesoutdir=images -a imagesdir=images

.PHONY: all en clean

all: en

en: $(PDF_EN)

$(PDF_EN): $(ADOC_EN) $(wildcard chapters/*.adoc)
	asciidoctor-pdf $(DIAGRAM_OPTS) -a pdf-theme=../theme.yml -D . $<

clean:
	rm -f $(PDF_EN)
	rm -f images/*.png images/*.svg
