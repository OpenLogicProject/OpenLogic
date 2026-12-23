# Localizing (Translating) the Open Logic Project

Localizations of the OLP live in subfolders of `locale/`. Names of
these folders are the [language
codes](https://en.wikipedia.org/wiki/List_of_ISO_639_language_codes)
of the corresponding localization, e.g., a French localization
would live in `locale/fr/`.

Existing localizations are listed in the
[README](https://github.com/OpenLogicProject/OpenLogic/blob/master/locale/README.md).
`misc/locales get`, run in the main directory, clones those listed in
`locale/repositories.tsv` into `locale/`, or updates them, and
`misc/locales build` compiles them; `make locales` does both. To add one,
put a line in `locale/repositories.tsv` and an entry in the README.

Assuming you're in the main directory of your local `OpenLogic` tree:
To start a new localization, navigate to `locale/` and create a new
subfolder, e.g., for Esperanto:
```
$ cd locale
$ mkdir eo
```
Or, if you want to keep track of versioning from the beginning, create
a new repository on GitHub (or your own favorite Git server), and
clone the (empty) repository into a subfolder of `locale/`. E.g., if
you have created a repository `OpenLogic-eo` on GitHub as `user`, say:
```
$ cd locale
$ git clone git@github.com:user/OpenLogic-eo.git eo
```
(The `eo` at the end is necessary so that the subfolder is called
`eo/` and not `OpenLogic-eo/`.)

Next, copy the contents of the top level folder, `include/`, and
`content/` into that directory:
```
$ cp ../* eo
$ cp -r ../include eo
$ cp -r ../content eo
```

Change the files in `locale/eo/include` and `locale/eo/`
according to the instructions at the top of those files. That is:

- Change what `\olpath` points to (add `/../..` at the end).
- Add lines of the form
  ```
  \newcommand*{\ollangid}{eo}
  \newcommand*{\ollanguage}{esperanto}
  ```
  before `\input{\olpath/open-logic.sty}`
- Translate the English texts in `locale/eo/open-logic-locale.sty`.
- Put in `locale/eo/open-logic-config.sty` any redefinitions of tokens
  and commands, e.g., things like
  ```
  \RenewDocumentCommand \ran { m } {\operatorname{Im}(#1)}
  \settexttoken{language}{langage}{langages}
  \settexttoken{formula}{formule}{formules}
  ```
  (Note that in some languages it may be more appropriate to replace
  tokens with their unique standard translation.  See below if
  articles or other words have to agree with a token.)

Finally, translate the actual OLP texts in `locale/eo/content/` you
want translated. Once a section file is translated, put the language id
as an optional parameter to the `\olfileid` command at the beginning
of the file, e.g.,
```
\olfileid[eo]{sfr}{siz}{int}
```

If you include photos from the [OLP photo
repository](https://github.com/OpenLogicProject/photos), you should
translate the photo credit files in
`assets/photos/<name>/<name>-credit.tex` and put those into a (new)
directory `locale/eo/photocredits`.

If your language needs other fonts than the driver files load, put them
in `locale/eo/open-logic-fonts.sty`. If there is such a file,
`open-logic.sty` reads it before it loads `babel`, and no other file has
to load fonts. For a language in the Latin script, one line may be
enough, so that words with accented letters are hyphenated:
```
\RequirePackage[T1]{fontenc}
```
Languages in other scripts need LuaLaTeX or XeLaTeX. Choose the engine
in `locale/eo/latexmkrc`, which can also add the language id to the
names of the PDFs:
```
$pdf_mode = 4;       # LuaLaTeX (5 is XeLaTeX)
$jobname = '%A-eo';  # e.g., open-logic-complete-eo.pdf
```
`latexmk` finds this file by itself in `locale/eo/`. Further down, name
it, e.g., `latexmk -r ../../latexmkrc` for a textbook. The fonts go in
`open-logic-fonts.sty`, e.g.,
```
\RequirePackage[no-math]{fontspec}
\setmainfont{Noto Serif}
\setsansfont{Noto Sans}
```
For examples, see the localizations for
[Hindi](https://github.com/KokunoYumeto/open-logic-hi),
[Chinese](https://github.com/KokunoYumeto/open-logic-zh-hans-cn), and
[Arabic](https://github.com/KokunoYumeto/OpenLogic-ar), which is
written from right to left.

To prepare translations of one of the
[textbooks](https://github.com/OpenLogicProject/OpenLogic/tree/master/textbooks),
e.g., [_Set
Theory_](https://github.com/OpenLogicProject/OpenLogic/tree/master/textbooks/set-theory),
put the contents of the corresponding repository in
`locale/eo/textbooks/`.

Once you have the English code of the textbook (e.g., in
`locale/eo/textbooks/set-theory/`), make the following changes:

- Make `\documentclass` load `../../../../sty/open-logic-book`.
  If `open-logic-fonts.sty` loads the fonts, define these commands
  before `\documentclass` in the driver files, or the class loads its
  own. Here, only mathematics gets a font, Palatino:
  ```
  \newcommand*{\OLPloadCoverSansFont}{}
  \newcommand*{\OLPloadSansFont}{}
  \newcommand*{\OLPloadMainFont}{}
  \newcommand*{\OLPloadMathFont}{\usepackage{mathpazo}}
  ```
- Change what `\olpath` points to (add `/../..` at the end) in the
  driver files.
- Add lines of the form
  ```
  \newcommand*{\ollangid}{eo}
  \newcommand*{\ollanguage}{esperanto}
  ```
  before `\input{\olpath/open-logic.sty}` in the main driver files.
- Translate English text in the driver files, metadata file, and any
  included files.

If you want to use the Makefiles provided by the OLP, there are
samples to adapt and use in the `locale/` directory:

- a `latexmkrc` file and a `Makefile` for the complete PDFs
- a sample `INDEX.md` file

to be placed in `locale/LANGID/`, and 

- a `Makefile` for textbooks

to be placed in the `locale/LANGID/textbooks/*/` directories. A
`latexmkrc` file in `locale/LANGID/` allows you to use different
settings for your compilations (e.g., a different LaTeX engine or
different configurations for `makeindex`). The `Makefiles` will all
refer to this `latexmkrc`. The localized `latexmkrc` and `Makefile`s
are also set up to produce `file-LANGID.pdf` instead of `file.pdf`, so
different language versions of similarly named PDFs can be more easily
distinguished. The `INDEX.md` file can be used to produce an index web
page for the OLP builds site. You don't need it unless you want your
translation to be included there.
If your language is written from right to left, put the line `dir: rtl`
under `lang: LANGID` at the end of that file, and of the `README.md` of
each textbook.

## Bibliography

The bibliography is made with `biblatex`, which already has words like
"and", "pp.", or "edition" for many languages. If it has a file for your
language, you only have to translate the words of our own notes, in
`locale/eo/open-logic-locale.sty`. All of them are at the end of the main
`open-logic-locale.sty`:
```
\DefineBibliographyStrings{esperanto}{%
  interview = {intervjuo},
  englishtranslationin = {angla traduko en},
  ...}
```
`biblatex` capitalizes them at the beginning of a sentence.

If `biblatex` has no file for your language, it prints the English words
(or only the names of its strings), and the log says `Language
'esperanto' not supported`. In that case, put the first line below before
the others, and translate as many of `biblatex`'s own words as you need,
among them the heading of the bibliography:
```
\DeclareLanguageMapping{esperanto}{british}
\DefineBibliographyStrings{esperanto}{%
  bibliography = {Bibliografio},
  and = {kaj}, andothers = {k. a.}, in = {en}, page = {p.}, pages = {p.},
  volume = {vol.}, jourvol = {vol.}, number = {n-ro}, edition = {eld.},
  editor = {red.}, editors = {red.}, byeditor = {red.}, nodate = {s. d.}}
```
(It has to be `british`: `biblatex` reads each of its files only once, and
`english` belongs to the English text.)

The quotation marks around titles come from the package `csquotes`. If it
has none for your language, the log says `No style for language
'esperanto'`, and you get the English ones. To use those of another
language, for example the German ones, put this in the file:
```
\DeclareQuoteAlias{german}{esperanto}
```

Bibliography entries of your own go in `locale/eo/bib/open-logic-eo.bib`.
If an entry has the same key as one in `bib/open-logic.bib`, it replaces
it. If a work has been translated into your language, you can add the
translation with a key ending in `-eo` and have it printed together with
the original whenever the original is cited. Put this in
`open-logic-locale.sty`, with the keys of the originals:
```
\DeclareSourcemap{\maps[datatype=bibtex]{\map{
  \step[fieldsource=entrykey, match=\regexp{\A(Frege1884|Godel1931)\Z}, final]
  \step[fieldset=related, fieldvalue={$1-eo}]
  \step[fieldset=relatedtype, fieldvalue={translationas}]}}}
```

## Tokens and grammatical agreement

In English, only the indefinite article depends on a token: `!!a{formula}`
prints "a formula", `!!a{element}` "an element". If in your language
other words depend on the noun as well, or if nouns have cases, you can
have LaTeX choose the right form. This is only worth the trouble for
tokens that a textbook changes, or that you expect somebody will want to
change; for all others, simply write out the text.

Give the token a class in parentheses. Classes can have any names;
usually they stand for the gender, and for whether the noun begins with
a vowel if that matters. Then list the forms of the words that agree:
```
\settexttoken{formula}(f){formule}{formules}
\settexttoken{element}(mv){élément}{éléments}[Élément][Éléments]
\setagreement{a}{un, f=une, fv=une, p=des}
\setagreement{le}{le, f=la, mv=l', fv=l', p=les}
\setagreement{de}{de, mv=d', fv=d'}
\setagreement{clos}{clos, f=close, fv=close, fp=closes, fvp=closes}
```
The form without a class is for all classes that are not listed. `p` is
the form for the plural (`fp`, `mvp`, etc., if it depends on the class).
In the text, put the word in parentheses before the token:

| Source | Printed |
| --- | --- |
| `!!a{formula}`, `!!^a{element}` | une formule, Un élément |
| `!!(le){formula}`, `!!(le){element}` | la formule, l'élément |
| `!!(de){element}s`, `!!^(le){formula}s` | d'éléments, Les formules |
| `!!(le){formula} est \agree(clos){formula}` | la formule est close |

If a textbook now says `\settexttoken{element}(m){membre}{membres}`,
`!!(le){element}` prints "le membre".

If your language has no indefinite article, `\setagreement{a}{}` makes
`!!a{formula}` print the same as `!!{formula}`.

If a token has more forms than singular and plural (cases, the feminine
of an adjective, forms of a verb), add them with `\settokenform` and
print them by putting the name of the form in brackets:
```
\settexttoken{denumerable}{infini dénombrable}{infinis dénombrables}
\settokenform{f}{denumerable}{infinie dénombrable}{infinies dénombrables}
```
Then `!![f]{denumerable}s` prints "infinies dénombrables". Whenever a
token is changed using `\settexttoken`, its class and its forms have to
be given again. In headings, use `\printagreement{s}{le}{formula}` for
the word, `\printtoken{s}{formula}` for the token, and
`\printtoken{f p}{denumerable}` for a form (`s`: singular, `p`: plural;
`S`, `P`: capitalized).

Words in front of `\tagrefs` may depend on how many references are
printed: `\iftagplural{prfSC,prfND}{Pelas}{Pela}` prints "Pelas" if
both tags are active, and "Pela" otherwise.
