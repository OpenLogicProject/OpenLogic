# Open Logic Project
# Makefile

# YOU DO NOT HAVE TO USE THIS MAKEFILE
# Just run pdflatex on whichever tex file you want to compile
# The job of this makefile is to compile *everything*
 
# Requires latexmk https://www.ctan.org/pkg/latexmk/
# The PDF of the open-logic-config documentation also requires
# pandoc http://pandoc.org/

.PHONY : FORCE_MAKE

ALLTEXFILES = open-logic-debug.tex open-logic-complete.tex \
	$(shell grep 'INPUT content/.*/.*\.tex' open-logic-debug.fls | uniq | sed 's/INPUT //g' )

ALLPDFFILES = $(ALLTEXFILES:.tex=.pdf)

all: open-logic-debug.pdf open-logic-complete.pdf

content/open-logic.pdf:

everything: $(ALLPDFFILES) open-logic-config.pdf index.html

courses: FORCE_MAKE
	for course in courses/* ; do \
		make -C $$course ;\
	done

textbooks: FORCE_MAKE
	for text in textbooks/* ; do \
		make -C $$text all index.html;\
	done

# get and build the translations listed in locale/repositories.tsv
locales: FORCE_MAKE
	misc/locales get
	misc/locales build
	misc/locales readme

open-logic-config.pdf: open-logic-config.sty
	grep -e "^%" -e "^$$" open-logic-config.sty | cut --bytes=3-|pandoc -f markdown -M date="`git log --format=format:"%ad %h" --date=short -1 open-logic-config.sty`" -o open-logic-config.pdf

%.pdf : %.tex FORCE_MAKE
	latexmk -r latexmkrc $<

clean:
	latexmk -c $(ALLTEXFILES)

clean-all:
	latexmk -C $(ALLTEXFILES)

index.html: FORCE_MAKE
	git checkout master
	cp INDEX.md index.md
	echo "<h2>Parts, Chapters, Sections</h2>" >> index.md
	misc/htmltoc content content | sed "1d" >> index.md
	echo "<p>Generated from Git revision <code>" >> index.md
	grep shash .git/gitHeadInfo.gin |sed 's/[^{]*{\([^}]*\)},/\1/' >>index.md
	grep authsdate .git/gitHeadInfo.gin |sed 's/[^{]*{\([^}]*\)},/(\1)/' >> index.md
	echo "</code></p>" >> index.md
	pandoc index.md --template misc/index-template.html -o index.html
	pandoc locale/README.md --template misc/index-template.html -o locale/index.html
