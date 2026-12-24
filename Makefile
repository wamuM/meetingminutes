DOC ?= example
TEX = $(DOC).tex
PDF = $(DOC).pdf

LATEXMK = latexmk
FLAGS = -lualatex -interaction=nonstopmode -halt-on-error -file-line-error
WATCH_FLAGS = -pvc -view=pdf -e '$$pdf_previewer = "zathura %O %S";'

.PHONY: all watch clean distclean check

all: $(PDF)

$(PDF): $(TEX)
	$(LATEXMK) $(FLAGS) $(TEX)

watch:
	$(LATEXMK) $(WATCH_FLAGS) $(FLAGS) $(TEX)

clean:
	$(LATEXMK) -c $(DOC)

distclean:
	$(LATEXMK) -C $(DOC)

check:
	@! grep -nE '\[DIA\]|TODO|FIXME' $(TEX)
