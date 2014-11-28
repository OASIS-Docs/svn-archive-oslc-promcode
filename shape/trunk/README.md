
README(Resource Shape Documents)
===============

These resource shape documents are draft version of [OASIS
OSLC-PROMCODE](https://www.oasis-open.org/committees/tc_home.php?wg_abbrev=oslc-promcode).
All documents are written in Literate Programming style with Markdown
format(`*.ttl.lit.md` files).

## Setup

These documents require dotlit to generate RDF+Turtle files and Pandoc
to generate HTML documents.

1. Install [nvm](https://github.com/creationix/nvm) to manage node.js environment version. Follow instructions on github project `README.md`.
1. Install [npm](https://www.npmjs.org/) to obtain packages for node.js environment. This can be done by `apt-get`.
1. Install [dotlit](https://www.npmjs.org/package/dotlit) to generate Turtle source code from `*.ttl.lit.md`. Using npm, just hit `npm install -g dotlit`.
1. Install [Pandoc](http://johnmacfarlane.net/pandoc/) to generate HTML from Markdown documents.

## Usage
* run `./litall.sh` to generate RDF/Turtle files(`*.ttl`)
* run `./pandocall.sh` to generate HTML files(`*.html`)

## Why dotlit?

 It accepts Markdown notation. It is good for offline editing (rather
than editing wiki), and much better than writing HTML on specific
editor. Editing on HTML file, especially editing on tables requires
patience.

## Note

* Turtle and HTML files are automatically generated. Instead of edit
  them, You need to edit Markdown files. Therefore, markdown files are
  strongly recommended to get version controled, while Turtle and HTML
  files are just for reference convenience.

* Be careful to make Turtle block and tables consistent. They are not
  automatically checked for.
