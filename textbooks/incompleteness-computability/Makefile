.PHONY: FORCE_MAKE

all: ic-screen.pdf ic-print.pdf ic-print-cover.pdf index.html

print: ic-print.pdf

%.pdf: %.tex FORCE_MAKE
	latexmk -r ../../latexmkrc $<

index.html: README.md ../../misc/index-template.html ic-screen.pdf
	convert ic-screen.pdf[0] ic.png
	pandoc --template ../../misc/index-template.html -f markdown -t html -o index.html README.md

clean:
	latexmk -c ic-screen.tex ic-print.tex ic-print-cover.tex

