# Localizing (Translating) the Open Logic Project

Localizations of the OLP live in subfolders of `locale/`. Names of
these folders are the [language
codes](https://en.wikipedia.org/wiki/List_of_ISO_639_language_codes)
of the corresponding localization, e.g., a French localization
would live in `locale/fr/`.

Existing localizations are listed in the
[README](https://github.com/OpenLogicProject/OpenLogic/blob/master/locale/README.md).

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
  These include the words printed in the bibliography, so that a
  translation can use `bib/open-logic.bib` and `bib/natbib-oup.bst` as
  they are. If your language needs a bibliography style of its own, set
  `\olbibstyle` in the same file.
- Put in `locale/eo/open-logic-config.sty` any redefinitions of tokens
  and commands, e.g., things like
  ```
  \RenewDocumentCommand \ran { m } {\operatorname{Im}(#1)}
  \settexttoken{language}{langage}{langages}
  \settexttoken{formula}{formule}{formules}
  ```
  (Note that in some languages it may be more appropriate to replace
  tokens with their unique standard translation.)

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

To prepare translations of one of the
[textbooks](https://github.com/OpenLogicProject/OpenLogic/tree/master/textbooks),
e.g., [_Set
Theory_](https://github.com/OpenLogicProject/OpenLogic/tree/master/textbooks/set-theory),
put the contents of the corresponding repository in
`locale/eo/textbooks/`.

Once you have the English code of the textbook (e.g., in
`locale/eo/textbooks/set-theory/`), make the following changes:

- Make `\documentclass` load `../../../../sty/open-logic-book`.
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