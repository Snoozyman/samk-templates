# SAMK Templates for Typst

Typst templates matching the official Satakunta University of Applied Sciences (SAMK) Word templates:

- **`thesis`**: matches the official `opinnaytetyo_asettelumalli.docx`

![Cover](thumbnail.png)

## Features

- Matches the formatting of the official `opinnaytetyo_asettelumalli.docx`
- Cover page with the SAMK background art (name, title, subtitle, degree programme, year)
- Finnish and English abstract pages, with the page count filled in automatically
- Optional preface (alkusanat) and list of symbols and abbreviations
- Headings 1–3, numbered 1 / 1.1 / 1.1.1
- Page numbers top right from the first text page; every page is counted, starting from the cover
- Separately numbered tables (taulukko), figures (kuvio), pictures (kuva) and programs (ohjelma), with captions in the template's style
- Numbered equations "(1)", 1 cm indented block quotations
- References in SAMK's own APA 7 style ([viittausohje](https://samk.finna.fi/themes/custom/files/samklahdeviittausohje.pdf), [reference guide](https://samk.finna.fi/themes/custom/files/samkreferenceguide.pdf)), in Finnish or English by `lang`; references and appendix headings start on a new page without numbers
- Finnish cross-references in lowercase ("taulukko 1", "kaava (1)", "liite 1")
- Finnish (`lang: "fi"`) and English (`lang: "en"`) labels

## Repository Structure

```
src/
├── lib.typ          # Entry point: re-exports the templates
├── thesis.typ       # Thesis template
├── samk-apa.csl     # Citation style following SAMK's reference guide
└── cover.svg        # SAMK cover background
scripts/
└── install.sh       # Install as a local Typst package (Linux & macOS)
template/            # Template project (main.typ, refs.bib, kuva.svg)
```

## Quick Start

### Install locally (Linux & macOS)

You don't need to publish anything. Install the package locally with the bundled script:

```bash
git clone https://github.com/Snoozyman/samk-templates.git
cd samk-templates
bash scripts/install.sh
```

This copies the package into Typst's local packages directory:

- macOS: `~/Library/Application Support/typst/packages/local/samk-templates/<version>`
- Linux: `~/.local/share/typst/packages/local/samk-templates/<version>`

The script also takes these options:

- Re-run it after pulling updates.
- `--uninstall` removes the package.
- `--where` prints the install path.

Then scaffold a new project:

```bash
typst init @local/samk-templates:0.2.0 my-thesis
cd my-thesis
typst compile main.typ
```

For a live preview while editing, use `typst watch main.typ`.

For an accessible PDF (see the [Theseus accessibility guidelines](https://submissions.theseus.fi/saavutettavuusohjeet.htm)), compile with:

```bash
typst compile --pdf-standard ua-1 main.typ
```

## Usage

```typ
#import "@local/samk-templates:0.2.0": *

#show: thesis.with(
  title: [Opinnäytetyön nimi],
  subtitle: [Mahdollinen alaotsikko],
  authors: (first: "Maija", last: "Meikäläinen"),
  degree-programme: "Tietojenkäsittelyn tutkinto-ohjelma",
  date: datetime(year: 2026, month: 6, day: 1),
  abstract: [Tiivistelmäteksti.],
  keywords: ("avainsana", "toinen avainsana"),
  abstract-en: [Abstract text.],
  keywords-en: ("keyword", "another keyword"),
)

= Johdanto
...

#bibliography("refs.bib")

#show: liitteet
= Haastattelurunko
...
```

### Figures and cross-references

```typ
#figure(table(..), caption: [..]) <t>     // Taulukko 1. (caption above)
#kuvio(.., caption: [..]) <k>             // Kuvio 1.
#figure(image("x.png"), caption: [..])    // Kuva 1.
#ohjelma(```py ...```, caption: [..])     // Ohjelma 1.
$ F = m a $ <f>                           // (1)

@t → "taulukko 1", @t[taulukosta] → "taulukosta 1", @f → "kaava (1)"
```

## Parameters

### `thesis`

| Parameter | Type | Default | Description |
|-----------|------|---------|-------------|
| `title` | content | `[Opinnäytetyön nimi]` | Thesis title |
| `subtitle` | content\|none | `none` | Optional subtitle |
| `title-en`, `subtitle-en` | content\|none | `none` | Title and subtitle for the English abstract (defaults to `title`/`subtitle`) |
| `authors` | dict\|array | `(first: "Etunimi", last: "Sukunimi")` | Author, or an array of authors |
| `degree-programme` | str | `"XXXN tutkinto-ohjelma"` | Degree programme |
| `degree-programme-en` | str\|none | `none` | Degree programme on the English abstract |
| `thesis-type` | str\|auto | `auto` | `"Opinnäytetyö, AMK"` or `"Opinnäytetyö, ylempi AMK"` |
| `thesis-type-en` | str | `"Bachelor’s thesis"` | Or `"Master’s thesis"` |
| `date` | datetime | today | Publication date; shown as "Kesäkuu 2026" |
| `lang` | str | `"fi"` | `"fi"` or `"en"`. An English thesis uses only `abstract` |
| `abstract`, `keywords` | content, array | `none`, `()` | Abstract and keywords |
| `abstract-en`, `keywords-en` | content, array | `none`, `()` | English abstract and keywords (Finnish theses) |
| `preface` | content\|none | `none` | Preface (alkusanat) page |
| `abbreviations` | content\|none | `none` | List of symbols and abbreviations |
| `outline-depth` | int | `3` | Table of contents depth |
| `chapter-pagebreak` | bool | `false` | Start every main chapter on a new page |
| `csl-style` | str\|bytes | `"samk-apa.csl"` | Citation style: a built-in Typst style such as `"apa"`, or your own as `read("my.csl", encoding: none)` |

### References

Cite with `@key`, and give a page or section as written: `@chen2019[s. 40]`. When filling in `refs.bib`:

- **Thesis type and school, `[video]`, `[tilasto]`:** put the text in square brackets after the title in `type`, e.g. `type = {AMK-opinnäytetyö, Satakunnan ammattikorkeakoulu}`.
- **Repository, platform or site name** (Theseus, YouTube, Kyberturvallisuuskeskus): put it in `publisher`. Leave the publisher out when it is the same as the author.
- **Standards and cards:** use the number as the author, e.g. `author = {{ISO 45001:2018}}`.
- **Laws and decisions:** give the name and number as `title = {Kirjanpitolaki 1336/1997}`, with no author or date. They are cited without a year.
- **"Haettu … osoitteesta":** this is printed whenever `urldate` is set and there is no DOI. Set it only when the guide asks for it, which is when there is no publication date or the content changes at the same address.

Known gaps from Typst's citation engine:
- Authors with the same surname get `2020a`/`2020b` where the guide uses initials.
- English dated sources show `(2021, March 1a)`.
- Bare-domain URLs gain a trailing slash.

## Formatting Reference

- **Font:** Arial 12pt; code in Courier New
- **Line spacing:** 1.5 for body text, 1 for abstract, captions, tables, code, quotes and references
- **Body margins:** L 4cm, R 2.5cm, T 2.5cm, B 2.5cm
- **Cover margins:** T 15cm, B 1.5cm
- **Heading 1:** 14pt uppercase, 60pt above, 36pt below
- **Heading 2–3:** 12pt, 30pt above, 24pt below
- **Tables:** 10pt, grey header row

## Releasing

Push a tag that matches the version in `typst.toml` (e.g. `v0.2.0`). The release workflow then attaches a package zip to a GitHub release.

## License

The package is MIT licensed, see [LICENSE](LICENSE). The starter files in `template/` are MIT-0: copy them into your own documents without keeping a notice.

The SAMK logo and cover art in `src/cover.svg` come from SAMK's official Word template. They are SAMK's trademarks and are not covered by the license.
