# samk-thesis

A Typst version of SAMK's (Satakunnan ammattikorkeakoulu) Word thesis template (`opinnaytetyo_asettelumalli.docx`).

![Cover](thumbnail.png)

## What it reproduces

| Word template | Typst |
| --- | --- |
| A4. Margins: top 2.5 cm, bottom 2.5 cm, left 4 cm, right 2.5 cm | `thesis` sets these automatically |
| Cover: SAMK background art, top margin 15 cm, name, title (24 pt bold) and subtitle (18 pt), with the degree programme and year at the bottom | Built from `title`, `subtitle`, `authors`, `degree-programme` and `date` |
| Abstract pages (Finnish and English) with the header block and an automatic page count | `abstract`, `keywords`, `abstract-en`, `keywords-en` |
| Preface, table of contents and list of symbols and abbreviations, with no page numbers | `preface`, automatic outline, `abbreviations` |
| Page numbers top right from the first text page; every page is counted, starting from the cover | automatic |
| Body text: Arial 12, 1.5 line spacing, justified, hyphenated, a blank line between paragraphs | automatic |
| Heading levels 1–3, numbered 1 / 1.1 / 1.1.1, with the template's spacing | `=`, `==`, `===` |
| Table, figure (kuvio), picture (kuva) and program captions, each numbered separately: "Taulukko 1. …" above tables, below everything else | `figure(table(..))`, `kuvio(..)`, `figure(image(..))`, `ohjelma(```..```)` |
| Equations numbered on the right, "(1)" | `$ ... $ <label>` |
| Long quotation: 1 cm indent, single spacing | `#quote[...]` |
| References and appendix headings: new page, no number | `#bibliography(..)`, `#show: liitteet` |

In Finnish documents, cross-references come out in lowercase ("taulukko 1", "kuvio 2", "kaava (1)", "liite 1"). For an inflected form, put the word in brackets: `@kaupungit[taulukosta]` gives "taulukosta 1".

## Usage

Install the package locally. Typst finds local packages in `{data-dir}/typst/packages/local/`, which on macOS is `~/Library/Application Support/typst/packages/local/`:

```sh
mkdir -p ~/Library/Application\ Support/typst/packages/local/samk-thesis
ln -s ~/dev/samk-templates ~/Library/Application\ Support/typst/packages/local/samk-thesis/0.1.0
```

Then start a new thesis from the template:

```sh
typst init @local/samk-thesis:0.1.0 my-thesis
cd my-thesis && typst watch main.typ
```

For an accessible PDF (see Theseus's accessibility guidelines), compile with:

```sh
typst compile --pdf-standard ua-1 main.typ
```

### Parameters

```typ
#show: thesis.with(
  title: [..], subtitle: [..],          // subtitle is optional
  title-en: [..], subtitle-en: [..],    // English abstract (optional)
  authors: (first: "Etunimi", last: "Sukunimi"),   // or an array of these
  degree-programme: "..", degree-programme-en: "..",
  thesis-type: auto,                    // "Opinnäytetyö, AMK" / "Opinnäytetyö, ylempi AMK"
  thesis-type-en: "Bachelor’s thesis",
  date: datetime(year: 2026, month: 6, day: 1),
  lang: "fi",                           // "en" → English labels; only `abstract` is used
  abstract: [..], keywords: (..),
  abstract-en: [..], keywords-en: (..),
  preface: none, abbreviations: none,   // optional pages
  outline-depth: 3,
  chapter-pagebreak: false,             // true → every main chapter starts on a new page
)
```

## Notes

- The fonts are Arial and Courier New. If they are not installed, Typst prints a warning and uses a fallback font.
- `assets/cover.svg` is the SAMK cover art and logo taken from the original Word template. It is a SAMK trademark, so check SAMK's permission before publishing this package on Typst Universe.
