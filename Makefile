LATEXMK ?= latexmk
LATEX_OPTS ?= -xelatex -interaction=nonstopmode -halt-on-error
MAIN_TEX := monopoly-bid-booklet.tex
OUTPUT_PDF := monopoly-bid-booklet.pdf

.PHONY: all clean distclean watch

all: $(OUTPUT_PDF)

$(OUTPUT_PDF): $(MAIN_TEX)
	$(LATEXMK) $(LATEX_OPTS) $(MAIN_TEX)

watch:
	$(LATEXMK) $(LATEX_OPTS) -pvc $(MAIN_TEX)

clean:
	$(LATEXMK) -c $(MAIN_TEX)

distclean:
	$(LATEXMK) -C $(MAIN_TEX)
	$(RM) $(OUTPUT_PDF)

