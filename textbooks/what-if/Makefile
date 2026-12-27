.PHONY: FORCE_MAKE

all: wi-screen.pdf index.html # wi-print.pdf wi-print-cover.pdf 

print: wi-print.pdf

%.pdf: %.tex FORCE_MAKE
	latexmk -r ../../latexmkrc $<

index.html: README.md ../../misc/index-template.html wi-screen.pdf
	convert wi-screen.pdf[0] wi.png
	pandoc --template ../../misc/index-template.html -f markdown -t html -o index.html README.md

clean:
	latexmk -c wi-screen.tex wi-print.tex wi-print-cover.tex