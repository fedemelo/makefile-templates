# Single-document LaTeX project Makefile template
#
# Usage: copy into your repo as `Makefile`, then adjust:
#   - DOC: the .tex file name (without extension)
#   - PACKAGES_DIR: point at any personal package directory, or delete the
#     TEXINPUTS block if you don't use custom packages

DOC := main
PACKAGES_DIR := $(abspath packages/personal-packages)
TEXINPUTS := $(PACKAGES_DIR):$(TEXINPUTS)
export TEXINPUTS

LATEXMK := latexmk -pdf -pdflatex="pdflatex -shell-escape %O %S"

.PHONY: all clean clean-all

all:
	$(LATEXMK) $(DOC).tex

clean:  # Remove all temporary files
	find . \
	\( \
		-name "*.aux" -o \
		-name "*.log" -o \
		-name "*.out" -o \
		-name "*.toc" -o \
		-name "*.pyg" -o \
		-name "*.bak0" -o \
		-name "*.bbl" -o \
		-name "*.blg" -o \
		-name "*.glg" -o \
		-name "*.glo" -o \
		-name "*.gls" -o \
		-name "*.ist" -o \
		-name "*.fdb_latexmk" -o \
		-name "*.fls" -o \
		-name "*.gz" -o \
		-name "*.lof" -o \
		-name "*.lot" -o \
		-name "*.run.xml" -o \
		-name "*.listing" \
	\) \
	-exec rm {} +

clean-all: clean
	find . -name "*.pdf" -exec rm {} +
