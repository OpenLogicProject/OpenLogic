.PHONY: FORCE_MAKE

all: il-screen.pdf il-print.pdf il-print-cover.pdf index.html

print: il-print.pdf

%.pdf: %.tex FORCE_MAKE
	latexmk -r ../../latexmkrckrc $<

index.html: README.md ../../misc/index-template.html il-screen.pdf
	convert il-screen.pdf[0] il.png
	pandoc --template ../../misc/index-template.html -f markdown -t html -o index.html README.md

clean:
	latexmk -c il-screen.tex il-print.tex il-print-cover.tex


