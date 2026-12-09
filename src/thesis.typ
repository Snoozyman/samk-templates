// SAMK – opinnäytetyön asettelumalli (Typst)
// Vastaa SAMKin Word-asettelumallia "opinnaytetyo_asettelumalli.docx".

// ---------------------------------------------------------------------------
// Kielikohtaiset tekstit
// ---------------------------------------------------------------------------

#let _strings = (
  fi: (
    abstract: "Tiivistelmä",
    keywords: "Avainsanat",
    pages: "Sivumäärä",
    preface: "Alkusanat",
    contents: "Sisällys",
    abbreviations: "Symboli- ja lyhenneluettelo",
    references: "Lähteet",
    appendix: "Liite",
    table: "Taulukko",
    kuvio: "Kuvio",
    image: "Kuva",
    code: "Ohjelma",
    equation: "kaava",
    thesis-type: "Opinnäytetyö, AMK",
    months: ("Tammikuu", "Helmikuu", "Maaliskuu", "Huhtikuu", "Toukokuu", "Kesäkuu",
      "Heinäkuu", "Elokuu", "Syyskuu", "Lokakuu", "Marraskuu", "Joulukuu"),
  ),
  en: (
    abstract: "Abstract",
    keywords: "Keywords",
    pages: "Number of pages",
    preface: "Preface",
    contents: "Contents",
    abbreviations: "Symbols and abbreviations",
    references: "References",
    appendix: "Appendix",
    table: "Table",
    kuvio: "Figure",
    image: "Picture",
    code: "Program",
    equation: "Equation",
    thesis-type: "Bachelor’s thesis",
    months: ("January", "February", "March", "April", "May", "June", "July",
      "August", "September", "October", "November", "December"),
  ),
)

// ---------------------------------------------------------------------------
// Mitat (Word-mallin tyylien mukaan)
// ---------------------------------------------------------------------------

// Wordin riviväli 1 ≈ 1,15 em ja 1,5 ≈ 1,725 em (Arial). Typstin `leading` on
// rivien välinen rako (kantaviivasta seuraavan rivin versaalikorkeuteen).
#let _cap = 0.716em
#let _lead-single = 1.15em - _cap
#let _lead-onehalf = 1.725em - _cap
// Kappaleiden välissä on mallissa tyhjä rivi.
#let _par-gap-single = 2 * 1.15em - _cap
#let _par-gap-onehalf = 2 * 1.725em - _cap

#let _font = "Arial"
#let _mono = "Courier New"

#let _appendix-state = state("samk-appendix", false)
#let _lang-state = state("samk-lang", "fi")

// ---------------------------------------------------------------------------
// Apufunktiot
// ---------------------------------------------------------------------------

/// Kuvio (kaavio, diagrammi tms.), numeroidaan omana sarjanaan.
#let kuvio(body, ..args) = figure(body, kind: "kuvio", supplement: context {
  _strings.at(_lang-state.get()).kuvio
}, ..args)

/// Ohjelmakoodi tai algoritmi otsikolla (oma numerosarjansa).
#let ohjelma(body, ..args) = figure(body, kind: raw, ..args)

/// Liitteet: kutsu `#show: liitteet` lähdeluettelon jälkeen. Jokainen
/// 1. tason otsikko on tämän jälkeen "Liite N: Otsikko" ja alkaa omalta sivultaan.
#let liitteet(body) = {
  _appendix-state.update(true)
  counter(heading).update(0)
  set heading(numbering: "1", supplement: context {
    let s = _strings.at(_lang-state.get()).appendix
    if _lang-state.get() == "fi" { lower(s) } else { s }
  })
  body
}
#let appendices = liitteet

// Alkuosan (tiivistelmä, alkusanat, sisällys …) otsikko: ei numeroa, ei sisällysluetteloon.
#let _front-heading(title) = {
  pagebreak(weak: true)
  heading(level: 1, numbering: none, outlined: false, title)
}

// ---------------------------------------------------------------------------
// Pääfunktio
// ---------------------------------------------------------------------------

/// - authors: taulukko sanakirjoja `(first: "Etunimi", last: "Sukunimi")`
///   tai yksi sanakirja.
/// - date: julkaisuaika (`datetime`), josta muodostetaan "Kesäkuu 2026".
#let thesis(
  title: [Opinnäytetyön nimi],
  subtitle: none,
  title-en: none,
  subtitle-en: none,
  authors: (first: "Etunimi", last: "Sukunimi"),
  degree-programme: "XXXN tutkinto-ohjelma",
  degree-programme-en: none,
  thesis-type: auto,
  thesis-type-en: "Bachelor’s thesis",
  date: datetime.today(),
  lang: "fi",
  abstract: none,
  keywords: (),
  abstract-en: none,
  keywords-en: (),
  preface: none,
  abbreviations: none,
  outline-depth: 3,
  chapter-pagebreak: false,
  csl-style: "samk-apa.csl",
  body,
) = {
  assert(lang in _strings, message: "lang must be \"fi\" or \"en\"")
  let t = _strings.at(lang)
  let authors = if type(authors) == dictionary { (authors,) } else { authors }
  let thesis-type = if thesis-type == auto { t.thesis-type } else { thesis-type }
  let plain(c) = if type(c) == str { c } else if c == none { "" } else if c.has("text") { c.text } else if c.has("children") { c.children.map(plain).join() } else if c.has("body") { plain(c.body) } else { " " }

  set document(
    title: plain(title),
    author: authors.map(a => a.first + " " + a.last),
    keywords: keywords + keywords-en,
    date: date,
  )

  // --- Perusteksti: tyyli "Normaali" -------------------------------------
  set text(font: _font, size: 12pt, lang: lang, region: if lang == "fi" { "FI" } else { "GB" }, hyphenate: true)
  set par(justify: true, leading: _lead-onehalf, spacing: _par-gap-onehalf)
  set block(spacing: _par-gap-onehalf)
  set page(
    paper: "a4",
    margin: (top: 2.5cm, bottom: 2.5cm, left: 4cm, right: 2.5cm),
    header-ascent: 1cm,
    header: none,
    footer: none,
  )
  _lang-state.update(lang)

  // --- Otsikot -------------------------------------------------------------
  set heading(numbering: "1.1.1")
  show heading: set text(size: 12pt, weight: "regular")
  show heading: set par(justify: false, leading: _lead-single)
  show heading: it => {
    let level = it.level
    let numbered = it.numbering != none
    if level == 1 and not it.outlined {
      // Alkusanat_Sisällys_Symboliluettelo_otsikot
      set text(size: 14pt)
      block(above: 0pt, below: 18pt + _lead-onehalf, sticky: true, upper(it.body))
    } else if level == 1 {
      let appendix = _appendix-state.get()
      // Otsikko1 / Lähteet_ja_liitteet_otsikot
      if not numbered or appendix or chapter-pagebreak { pagebreak(weak: true) }
      set text(size: 14pt)
      let content = if appendix and numbered {
        [#t.appendix #counter(heading).display("1"): #it.body]
      } else if numbered {
        grid(columns: (auto, 1fr), column-gutter: 0.6em, counter(heading).display(it.numbering), it.body)
      } else { it.body }
      block(above: 60pt, below: 36pt, sticky: true, upper(content))
    } else {
      // Otsikko2 / Otsikko3
      let content = if numbered {
        grid(columns: (auto, 1fr), column-gutter: 0.8em, counter(heading).display(it.numbering), it.body)
      } else { it.body }
      block(above: 30pt, below: 24pt, sticky: true, content)
    }
  }

  // --- Kuviot, taulukot, kuvat, ohjelmat -----------------------------------
  // Taulukko_ja_kuvio_otsikot: 12 pt, riviväli 1, vasen tasaus, "Taulukko 1. Nimi"
  show figure: set align(left)
  show figure: set block(breakable: false)
  set figure(gap: 0.5em)
  set figure.caption(separator: ". ")
  show figure.caption: set par(justify: false, leading: _lead-single)
  show figure.caption: set align(left)
  show figure.where(kind: table): set figure.caption(position: top)
  show figure.where(kind: table): set figure(supplement: t.table)
  show figure.where(kind: image): set figure(supplement: t.image)
  show figure.where(kind: raw): set figure(supplement: t.code)

  // Taulukot: 10 pt, ohuet viivat, harmaa otsikkorivi
  set table(stroke: 0.5pt, inset: (x: 0.19cm, y: 0.12em + 2pt), fill: (_, y) => if y == 0 { rgb("#d9d9d9") })
  show table: set text(size: 10pt)
  show table: set par(justify: false, leading: _lead-single)

  // Koodi: Courier New, riviväli 1, vasen tasaus
  show raw: set text(font: _mono, size: 1em)
  show raw.where(block: true): set par(justify: false, leading: _lead-single)
  show raw.where(block: true): set text(hyphenate: false)

  // Kaavat: keskitetty, numero oikeassa reunassa "(1)"
  set math.equation(numbering: "(1)", supplement: t.equation)

  // Pitkä lainaus: 1 cm sisennys, riviväli 1
  set quote(block: true)
  show quote.where(block: true): it => {
    set par(leading: _lead-single, spacing: _par-gap-single)
    pad(left: 1cm, it.body + if it.attribution != none [ #it.attribution])
  }

  // Luettelot
  set list(indent: 0.6cm, body-indent: 0.5em)
  set enum(indent: 0.6cm, body-indent: 0.5em)

  // Lähdeluettelo: riviväli 1, vasen tasaus, väli 12 pt. Tyyli on SAMKin
  // viittausohjeen mukainen (samk-apa.csl); merkkijono on paketin tiedosto
  // tai Typstin sisäänrakennettu tyyli, oma tyyli annetaan tavuina:
  // `csl-style: read("oma.csl", encoding: none)`.
  set bibliography(style: csl-style, title: t.references)
  show bibliography: set par(justify: false, leading: _lead-single, spacing: 12pt)
  show bibliography: set block(spacing: 12pt)
  // Typstin CSL-moottori ei yhdistä välimerkkejä: "väärin?. " → "väärin? ".
  // Vain välilyönnin tai merkinnän lopun edellä, jotta URLit säilyvät.
  show bibliography: it => {
    show regex("[?!]\.(\s|$)") : m => m.text.first() + m.text.slice(2)
    it
  }

  // Suomenkielisessä tekstissä viittaukset pienellä: "taulukko 1", "kuvio 2"
  show ref: it => {
    let el = it.element
    if el == none { return it }
    // Kaavat: "kaava (1)", myös taivutetulla sanalla: @kaava[kaavasta] → "kaavasta (1)"
    if el.func() == math.equation {
      let sup = if it.supplement == auto { t.equation } else { it.supplement }
      return link(el.location(), [#sup~#numbering(el.numbering, ..counter(math.equation).at(el.location()))])
    }
    if lang != "fi" or it.supplement != auto or el.func() != figure { return it }
    let sup = if el.kind == table { t.table } else if el.kind == image { t.image } else if el.kind == raw { t.code } else if el.kind == "kuvio" { t.kuvio } else { return it }
    link(el.location(), [#lower(sup)~#numbering(el.numbering, ..el.counter.at(el.location()))])
  }

  // Sisällysluettelo
  show outline.entry: set block(spacing: 5pt + _lead-single)
  show outline.entry: set par(leading: _lead-single, justify: false)
  show outline.entry: it => {
    let el = it.element
    if el.func() == heading and el.level == 1 and el.numbering != none and _appendix-state.at(el.location()) {
      link(el.location(), it.indented(none, [#t.appendix #it.prefix(): #it.body()] + h(0.3em) + box(width: 1fr, it.fill) + h(0.3em) + it.page()))
    } else { it }
  }

  // =========================================================================
  // Osa 1: kansi
  // =========================================================================
  page(
    margin: (top: 15cm, bottom: 1.5cm, left: 4cm, right: 2.5cm),
    background: place(top + left, dx: -1.066cm, dy: -1.091cm,
      image("cover.svg", width: 22.88cm)),
  )[
    #set align(center)
    #set par(justify: false, leading: _lead-single, spacing: _lead-single)
    #let caps14(body) = text(size: 14pt, tracking: 1pt, upper(body))
    #for a in authors [#caps14(a.first + " " + a.last) \ ]
    #v(42pt, weak: true)
    #block(below: 12pt, text(size: 24pt, weight: "bold", hyphenate: false, title))
    #if subtitle != none { text(size: 18pt, tracking: 1pt, hyphenate: false, subtitle) }
    #v(1fr)
    #caps14(degree-programme) \
    #caps14(str(date.year()))
  ]

  // =========================================================================
  // Osa 2: tiivistelmät, alkusanat, sisällys, symboliluettelo (ei sivunumeroa)
  // =========================================================================
  let month-year(t) = t.months.at(date.month() - 1) + " " + str(date.year())
  let page-count = context counter(page).final().first()
  let abstract-page(t, title, subtitle, thesis-type, programme, abstract, keywords) = {
    pagebreak(weak: true)
    set par(leading: _lead-single, spacing: _par-gap-single)
    upper(t.abstract)
    parbreak()
    block(spacing: _par-gap-single, {
      set par(justify: false, spacing: _lead-single)
      authors.map(a => a.last + ", " + a.first).join("; ")
      [: #title#if subtitle != none [: #subtitle]]
      linebreak()
      thesis-type
      linebreak()
      programme
      linebreak()
      month-year(t)
      linebreak()
      [#t.pages: #page-count]
    })
    abstract
    parbreak()
    [#t.keywords: #keywords.join(", ")]
  }

  if abstract != none {
    abstract-page(t, title, subtitle, thesis-type, degree-programme, abstract, keywords)
  }
  if lang == "fi" and abstract-en != none {
    let en = _strings.en
    abstract-page(en, if title-en == none { title } else { title-en }, if title-en == none { subtitle } else { subtitle-en }, thesis-type-en, if degree-programme-en == none { degree-programme } else { degree-programme-en }, abstract-en, keywords-en)
  }
  if preface != none {
    _front-heading(t.preface)
    preface
  }
  _front-heading(t.contents)
  outline(title: none, depth: outline-depth, indent: auto)
  if abbreviations != none {
    _front-heading(t.abbreviations)
    abbreviations
  }

  // =========================================================================
  // Osa 3: tekstisivut, lähteet ja liitteet (sivunumero oikealla ylhäällä)
  // =========================================================================
  set page(header: context {
    set par(justify: false)
    align(right, counter(page).display())
  })
  body
}
