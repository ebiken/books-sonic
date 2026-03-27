BASE_NAME = sonic-internals
ADOC_NAME = index-$(BASE_NAME)

ADOC_EN  = $(ADOC_NAME)_en.adoc
PDF_EN   = $(BASE_NAME)_en.pdf
ADOC_JA  = $(ADOC_NAME)_ja.adoc
PDF_JA   = $(BASE_NAME)_ja.pdf

# asciidoctor-diagram generates PlantUML images at build time.
# Install: gem install asciidoctor-diagram asciidoctor-diagram-plantuml
# Requires Java: brew install openjdk plantuml
export JAVA_HOME ?= /opt/homebrew/opt/openjdk
DIAGRAM_OPTS = -r asciidoctor-diagram -a imagesoutdir=images -a imagesdir=images

.PHONY: all en clean

all: en

en: $(PDF_EN)

$(PDF_EN): $(ADOC_EN) $(wildcard chapters/*.adoc)
	asciidoctor-pdf $(DIAGRAM_OPTS) -a pdf-theme=../theme.yml -D . -o $(PDF_EN) $<

clean:
	rm -f $(PDF_EN)
	rm -f images/*.png images/*.svg
