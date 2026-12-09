// SPDX-License-Identifier: MIT-0
// SAMK thesis starter; this file is yours to change.
#import "@local/samk-templates:0.1.1": *

#show: thesis.with(
  title: [Opinnäytetyön nimi],
  subtitle: [Mahdollinen alaotsikko],
  title-en: [Thesis title], // englanninkielistä tiivistelmää varten
  subtitle-en: [A possible subtitle],
  authors: (first: "Etunimi", last: "Sukunimi"),
  // Useampi tekijä: authors: ((first: "A", last: "B"), (first: "C", last: "D")),
  degree-programme: "XXXN tutkinto-ohjelma",
  degree-programme-en: "Degree programme in XXXN",
  thesis-type: "Opinnäytetyö, AMK", // tai "Opinnäytetyö, ylempi AMK"
  thesis-type-en: "Bachelor’s thesis", // tai "Master’s thesis"
  date: datetime(year: 2026, month: 6, day: 1), // julkaisuaika → "Kesäkuu 2026"
  lang: "fi", // englanninkielisessä työssä "en" (tiivistelmä vain englanniksi)
  // Pääluvut alkavat aina uudelta sivulta:
  chapter-pagebreak: false,

  abstract: [
    Tiivistelmäteksti alkaa tästä. Tiivistelmän fonttikoko on 12, riviväli 1 ja
    molemmissa reunoissa tasaus. Tiivistelmän tulee mahtua yhdelle sivulle.

    Tiivistelmässä esitetään työn keskeisin sisältö eli mitä tehtiin (tausta,
    tehtävä ja tavoitteet) ja miten toteutettiin (menetelmä, tulokset ja
    johtopäätökset). Tiivistelmä ei sisällä kuvia, kaavioita, taulukoita,
    kaavoja, lainauksia eikä viittauksia. Tekstissä ei käytetä korostuksia, kuten
    alleviivausta, kursiivia ja lihavointia.

    Tiivistelmää kirjoittaessa käytetään passiivin imperfektiä (esim. tutkittiin,
    todettiin) paitsi silloin, kun selostetaan yleispäteviä tuloksia, jolloin
    voidaan käyttää preesensiä. Suomenkielisessä opinnäytetyössä tiivistelmä
    laaditaan sekä suomen että englannin kielellä. Englanninkielisessä
    opinnäytetyössä tiivistelmä laaditaan vain englanniksi.

    Avainsanat-kohtaan tiivistelmän alle kirjoitetaan opinnäytetyön sisältöä
    kuvaavat tärkeimmät avainsanat. Avainsanojen valinnassa käytetään apuna
    #link("https://finto.fi/fi/yso")[YSO-sanastoa] (YSO = yleinen suomalainen
    ontologia). Jos sanaa ei löydy YSOsta, käytetään omalla alalla vakiintunutta
    muotoa. Myös yritysten ja paikkojen nimiä voidaan käyttää avainsanoina.
    Lisätietoa löytyy
    #link("https://www.samk.fi/kirjasto/avainsanat-ja-asiasanat/")[kirjaston sivuilta].
  ],
  keywords: ("avainsana", "toinen avainsana", "kolmas avainsana"),

  abstract-en: [
    Start the text of your abstract here.

    In the abstract, you answer the questions: What was the objective of your
    work? What did you do (steps and methods)? What results did you get? What are
    the conclusions?

    The abstract describes the central content of the thesis. Do not include any
    figures, charts, tables, equations, formulas, quotations, or references in the
    abstract. Furthermore, do not highlight any part of the text by underlining,
    italics, bold letters, etc. The length of the abstract is one page.

    Use the past tense and passive when writing the abstract (e.g. “the study was
    conducted as a…”), except when you explain universally applicable results, in
    which case the present tense can be used.
  ],
  keywords-en: ("keyword", "another keyword"),

  // Valinnainen. Poista (tai aseta none), jos alkusanoja ei ole.
  preface: [
    Opinnäytetyöhön voidaan sisällysluetteloa edeltävälle sivulle liittää
    alkusanat. Alkusanat-osa on lyhyt, tyyliltään ja sävyltään asiallinen ja
    myönteinen. Siinä on mahdollisuus osoittaa kiitossanat esimerkiksi
    opinnäytetyön rahoittajalle tai toimeksiantajalle.
  ],

  // Valinnainen (ei pakollinen).
  abbreviations: [
    Työssä toistuvat ja tekstin ymmärtämisen kannalta keskeiset käsitteet, termit
    tai symbolit voidaan esittää erillisessä symboli- ja termiluettelossa. Usein
    riittää sekin, että terminologia avataan tekstissä, kun se siinä ensimmäisen
    kerran esiintyy.

    #grid(
      columns: (auto, 1fr),
      column-gutter: 1.5em,
      row-gutter: 0.8em,
      [AMK], [ammattikorkeakoulu],
      [SAMK], [Satakunnan ammattikorkeakoulu],
      [YSO], [yleinen suomalainen ontologia],
    )
  ],
)

= Ensimmäinen luku/ johdanto

Tämä on mallipohja, jota käytetään apuna SAMKin opinnäytetöissä. Mallipohja
vastaa opinnäytetyön perusmuotoilusta annettuja ohjeita ja SAMKin
Word-asettelumallia.

Tavallinen teksti kirjoitetaan sellaisenaan: fonttina on Arial (tai sitä
läheisesti muistuttava fontti), koko 12, riviväli 1,5, molempien reunojen tasaus
ja tavutus. Kappaleet erotetaan toisistaan tyhjällä rivillä. Pääotsikko
kirjoitetaan `= Otsikko`, väliotsikko `== Otsikko` ja alaotsikko `=== Otsikko`.
Enintään kolmea otsikkotasoa saa käyttää. Uusi pääotsikko voi alkaa samalta
sivulta edellisen luvun päättyessä, tai vaihtoehtoisesti pääotsikko voi aloittaa
uuden sivun. Jälkimmäinen tapa otetaan käyttöön asetuksella
`chapter-pagebreak: true` (@kuva-asetus).

#figure(
  ```typ
  #show: thesis.with(
    chapter-pagebreak: true,
  )
  ```,
  kind: image,
  caption: [Asetuksella voidaan määrätä pääotsikot alkamaan uudelta sivulta.],
) <kuva-asetus>

Sisällysluettelo, otsikoiden numerointi sekä otsikoiden ylä- ja alapuolella oleva
tyhjä tila muodostuvat automaattisesti. Älä lisää itse tyhjää tilaa otsikoiden
ylä- tai alapuolelle.

Sivunumerointi on valmiiksi asetettu mallipohjaan. Sivujen numeroinnissa otetaan
huomioon kaikki sivut kannesta alkaen, mutta sivunumero näkyy vasta ensimmäisellä
tekstisivulla.

= Opinnäytetyöraportin osat

Asettelumalli koostuu kolmesta osasta, joilla on erilaiset sivuasetukset. Osat
muodostetaan automaattisesti `thesis`-funktion parametreista.

== Kansi (Osa 1)

Kansisivu muodostetaan parametreista `title`, `subtitle`, `authors`,
`degree-programme` ja `date`. Kannessa on muusta tekstistä poikkeava taustakuva
ja sivun yläreuna. Tutkinto-ohjelma ja vuosi sijoittuvat aina sivun alareunaan.

Tässä mallipohjassa joudutaan ”ohjemaisuutensa” vuoksi käyttämään toisinaan
alalukuja, joissa on vain yksi kappale. Oman opinnäytetyön alaluvuissa pitää
kuitenkin olla vähintään kaksi kappaletta.

== Tiivistelmä, alkusanat, sisällys, symboli- ja lyhenneluettelo (Osa 2)

Tiivistelmäsivut, alkusanat, sisällysluettelosivu sekä symboli- ja
lyhenneluettelo muodostetaan parametreista `abstract`, `abstract-en`, `preface`
ja `abbreviations`. Niissä ei näytetä sivunumeroa. Tiivistelmän sivumäärä
lasketaan automaattisesti.

== Varsinaiset tekstisivut, lähdeluettelo ja mahdolliset liitteet (Osa 3)

Varsinaisilla tekstisivuilla sekä lähdeluettelossa ja mahdollisissa liitteissä
sivunumerot näkyvät ylätunnisteessa oikealla.

== Tämän mallipohjan käyttäminen muissa kirjallisissa töissä

Voit käyttää opinnäytetyön mallipohjaa myös muissa tehtävissä. Jätä tässä
tapauksessa parametrit `abstract`, `abstract-en`, `preface` ja `abbreviations`
pois, jolloin vastaavat sivut eivät tulostu.

= Muita asettelussa huomioitavia seikkoja

== Tekstiosan rakenne

Opinnäytetyön tekstiosan järjestys voi olla monenlainen. Keskustele ohjaajasi
kanssa omasta ratkaisustasi.

== Tekstin visualisointi ja havainnollistaminen

=== Taulukot, kuviot ja kuvat

Opinnäytetyössä voidaan käyttää taulukoita, kuvioita ja kuvia, ja ne numeroidaan
kukin omana sarjanaan (taulukko 1, taulukko 2 jne.; kuvio 1, kuvio 2 jne.; kuva
1, kuva 2 jne.). Taulukkoon, kuvioon tai kuvaan viitataan aina sitä edeltävässä
tekstissä sen numeron mukaisesti jommallakummalla seuraavista tavoista:

- virkkeessä: taulukko 1, kuviossa 3, kuvasta 4 jne.
- virkkeen lopussa: (taulukko 1), (kuvio 3) jne.

Viittaus kirjoitetaan muodossa `@nimi`, jolloin tulos on esim. @kaupungit.
Taivutetun muodon saa antamalla sanan hakasulkeissa: `@kaupungit[taulukosta]`
tuottaa @kaupungit[taulukosta].

Tee kaikki taulukot ja kuviot ulkoasultaan yhtenäisiksi. Esimerkki: Suomen
suurimpien kaupunkien asukasmäärissä on isoja eroja, kuten
@kaupungit[taulukosta] havaitaan.

#figure(
  table(
    columns: (3.1cm, 3.1cm),
    table.header[Kaupunki][Asukasmäärä],
    [Helsinki], [588 549],
    [Espoo], [247 970],
    [Tampere], [213 217],
    [Vantaa], [200 055],
    [Turku], [177 326],
  ),
  caption: [Suomen suurimmat kaupungit 31.12.2010 (Tilastokeskus, 2011)],
) <kaupungit>

Taulukon otsikko kirjoitetaan taulukon yläpuolelle ja nimetään Taulukko 1.
Taulukon nimi, Taulukko 2. Taulukon nimi jne. Kuvion/kuvan otsikko kirjoitetaan
kuvion/kuvan alapuolelle ja nimetään Kuvio 1. Kuvion nimi, Kuva 1. Kuvan nimi
jne. Malli sijoittaa otsikot automaattisesti oikeaan paikkaan. Esimerkki:
Korkosijoitukset olivat vuonna 2011 selkeästi yleisin sijoitusmuoto (@sijoitukset).
Jos otsikkotekstinä on kokonainen lause, sen lopussa käytetään pistettä. Vajaiden
lauseiden kanssa pistettä voi käyttää tai olla käyttämättä, kunhan toimii
johdonmukaisesti samoin koko työn ajan.

#kuvio(
  {
    let data = (("Korkosijoitukset", 80), ("Osakkeet", 10), ("Pääomasijoitukset", 7), ("Kiinteistöt", 3))
    set text(size: 10pt)
    grid(
      columns: (auto, 8cm),
      column-gutter: 0.5em,
      row-gutter: 0.4em,
      align: (right + horizon, left + horizon),
      ..data
        .map(((label, value)) => (
          label,
          stack(dir: ltr, spacing: 0.4em, rect(width: value * 1% * 6.5cm, height: 0.9em, fill: rgb("#00ade0")), [#value %]),
        ))
        .flatten(),
    )
  },
  caption: [Yritys Oy:n sijoitusten jakauma omaisuuslajeittain vuonna 2011],
) <sijoitukset>

Kuvat lisätään `image`-funktiolla ja kuviot tämän mallin `kuvio`-funktiolla,
jolloin ne numeroituvat omina sarjoinaan automaattisesti. Numerointia ei tarvitse
päivittää käsin.

#figure(
  image("kuva.svg", width: 6cm),
  caption: [Kuvat numeroidaan omana sarjanaan taulukoista ja kuvioista erillään.],
) <esimerkkikuva>

=== Ohjelmakoodit ja algoritmit

Erilliset ohjelmakoodit ja algoritmit kirjoitetaan koodilohkoon (Courier New,
riviväli 1). Jos koodiin tai algoritmiin viitataan muualla työssä, sille annetaan
omana sarjanaan numeroitu otsikko alapuolelle (ohjelma 1, ohjelma 2 jne.)
`ohjelma`-funktiolla. Näin on tehty alla ohjelmassa 1 (@html). Viittaus tekstissä
tehdään vastaavasti kuin edellä kuvien ja kuvioiden tapauksessa.

#ohjelma(
  ```html
  <h1 id="thisParticularHeader">Main heading</h1>
  <p class="introductionParagraph">First paragraph…</p>
  ```,
  caption: [Html-elementeille voidaan antaa attribuutteja.],
) <html>

Jos olet lisännyt koodin tai algoritmin ruutukaappauksena, sitä käsitellään kuvan
tapaan (@esimerkkikuva).

=== Matemaattiset kaavat

Kaavat keskitetään ja numeroidaan juoksevasti oikean marginaalin läheisyyteen.
Esimerkiksi dynamiikan peruslaki voidaan ilmaista kaavalla

$ F = m a, $ <newton>

jossa $F$ on voima, $m$ on massa ja $a$ on kiihtyvyys.

Kaavoissa käytetään yleisiä matemaattisia merkintätapoja eli

- symbolit ja muuttujat kursivoidaan
- vektorit lihavoidaan
- numeroita, yksiköitä, operaattoreita (esim. +, <) ja alkeis-/erikoisfunktioita
  (esim. lim, sin) ei muotoilla.

Kaavoihin viitataan tarvittaessa sen numeron mukaisesti: @newton, @newton[kaavasta]
jne. Numerointi pysyy juoksevana automaattisesti (@toisen-asteen).

$ x = (-b plus.minus sqrt(b^2 - 4 a c)) / (2 a) $ <toisen-asteen>

=== Pitkät suorat lainaukset ja haastateltavien sitaatit

Pitkät lainaukset merkitään lohkolainauksina `quote`-funktiolla seuraavasti:

#quote[
  Pitkät suorat lainaukset, joiden pituus on vähintään 40 sanaa, merkitään 1 cm
  sisennettyinä lohkolainauksina ilman lainausmerkkejä. Samoin merkitään
  tutkimusaineistona olevien haastateltavien sitaatit ja muut
  tutkimusaineistoesimerkit, vaikka ne olisivat alle 40 sanaa pitkiä. Lähde
  merkitään lohkolainauksen perään normaaliin tapaan. Tutkimusaineistona olevien
  haastateltavien sitaateista ei tehdä lähdemerkintää. (Meikäläinen, 2020, s. 10.)
]

== Saavutettavuus

Tee työstäsi saavutettava Theseuksen ohjeiden mukaisesti:
#link("https://submissions.theseus.fi/saavutettavuusohjeet.htm"). Anna kuville
vaihtoehtoinen teksti (`image(..., alt: "...")`) ja käännä työ tarvittaessa
saavutettavaksi PDF:ksi komennolla `typst compile --pdf-standard ua-1 main.typ`.

Lähdeviittaukset tehdään SAMKin
#link("https://samk.finna.fi/themes/custom/files/samklahdeviittausohje.pdf")[viittausohjeen]
mukaisesti, esim. @kananen2015 tai @chen2019[s. 40]. Lähdeluettelo muodostuu
automaattisesti tiedostosta `refs.bib` @allgeier2018 @almatalent @kuoppamaki2020
@rantala2019.

#bibliography("refs.bib")

#show: liitteet

= Asettelumallissa käytettävät tyylit <tyylit>

#table(
  columns: (5cm, 1fr),
  table.header[Word-mallin tyyli][Typst-vastine ja asetukset],
  [Nimi\_tutkinto-ohjelma\_vuosi], [`authors`, `degree-programme`, `date`: kannessa fonttikoko 14, Arial, suuraakkosin, keskitetty],
  [Työn nimi], [`title`: fonttikoko 24, lihavoitu, keskitetty, välistys ennen 42, jälkeen 12],
  [Työn alaotsikko], [`subtitle`: fonttikoko 18, keskitetty],
  [Normaali], [leipäteksti: Arial 12, riviväli 1,5, molempien reunojen tasaus, tavutus],
  [Otsikko1], [`= Otsikko`: fonttikoko 14, suuraakkoset, riviväli 1, välistys ennen 60, jälkeen 36],
  [Otsikko2], [`== Otsikko`: fonttikoko 12, riviväli 1, välistys ennen 30, jälkeen 24],
  [Otsikko3], [`=== Otsikko`: fonttikoko 12, riviväli 1, välistys ennen 30, jälkeen 24],
  [Tiivistelmä], [`abstract`, `abstract-en`: fonttikoko 12, riviväli 1, tasaus, tavutus],
  [Alkusanat\_Sisällys\_ Symboliluettelo\_otsikot], [automaattinen: fonttikoko 14, suuraakkoset, sivunvaihto ennen],
  [Taulukko\_ja\_kuvio\_otsikot], [`figure(caption: ...)`: taulukossa yläpuolella, muuten alapuolella; fonttikoko 12, riviväli 1, vasen tasaus],
  [Koodi], [koodilohko ```` ``` ````: Courier New, riviväli 1, vasen tasaus],
  [Lähdeluettelo], [`#bibliography(...)`: fonttikoko 12, riviväli 1, vasen tasaus],
  [Pitkä lainaus], [`#quote[...]`: sisennys vasemmalta 1 cm, riviväli 1],
  [Lähteet\_ja\_liitteet\_otsikot], [lähdeluettelo ja `#show: liitteet` -osan otsikot: kuten Otsikko1, ilman otsikkonumeroa, alkavat omilta sivuiltaan],
)

Numeroi liitteet, ja viittaa niihin tekstissä samalla tavalla kuin taulukoihin ja
kuvioihin, esimerkiksi (@tyylit) tai @tyylit[liitteessä].

Perehdy opinnäytetyön ohjeeseen SAMKin www-sivulla. Opinnäytetyön ohjaajasi
neuvoo työn sisällön ja rakenteen suunnittelussa. Kirjastosta saat apua
lähdemateriaalin etsintään. Opinnäytetyön asetteluun liittyvistä asioista voit
kysyä opinnäytetyön ohjaajalta tai tutkimusviestinnän tai -menetelmien
opettajalta. Menestystä opinnäytetyöhön!

Poista tämän ja muiden sivujen ohjetekstit omasta opinnäytetyöstäsi.
