.PHONY: FORCE_MAKE

all: wi-screen.pdf index.html # wi-print.pdf wi-print-cover.pdf 

print: wi-print.pdf

%.pdf: %.tex FORCE_MAKE
	latexmk -dvi- -ps- -pdf $<

index.html: README.md ../../misc/index-template.html wi-screen.pdf
	convert wi-screen.pdf[0] wi.png
	pandoc --template ../../misc/index-template.html -f markdown -t html -o index.html README.md

