.PHONY: FORCE_MAKE

all: bd-screen.pdf bd-print.pdf bd-print-cover.pdf index.html

print: bd-print.pdf

%.pdf: %.tex FORCE_MAKE
	latexmk -r ../../latexmkrc $<

index.html: README.md ../../misc/index-template.html bd-screen.pdf
	convert bd-screen.pdf[0] bd.png
	pandoc --template ../../misc/index-template.html -f markdown -t html -o index.html README.md

clean:
	latexmk -c bd-screen.tex bd-print.tex bd-print-cover.tex