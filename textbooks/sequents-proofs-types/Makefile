.PHONY: FORCE_MAKE

all: spt-screen.pdf index.html # spt-print.pdf spt-print-cover.pdf 

print: spt-print.pdf

%.pdf: %.tex FORCE_MAKE
	latexmk -r ../../latexmkrc $<

index.html: README.md ../../misc/index-template.html spt-screen.pdf
	convert spt-screen.pdf[0] spt.png
	pandoc --template ../../misc/index-template.html -f markdown -t html -o index.html README.md

clean:
	latexmk -c spt-screen.tex spt-print.tex spt-print-cover.tex