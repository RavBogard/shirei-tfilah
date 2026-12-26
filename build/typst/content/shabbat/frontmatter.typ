#import "../../book.typ": *
// ===================== TITLE PAGE =====================
#{
  set align(center)
  v(1fr)
  text(font:"David Libre", lang:"he", dir:rtl, size:44pt, weight:"bold", fill:GOLD)[שִׁירֵי שַׁבָּת]
  v(12pt)
  text(size:34pt, weight:"bold", fill:TWID)[Shirei Shabbat]
  v(3pt)
  text(size:15pt, style:"italic", fill:MUT)[Songs of Shabbat]
  v(22pt); line(length:28%, stroke:1pt+GOLD); v(20pt)
  text(size:12.5pt, fill:INK)[A Friday Night Siddur]
  v(6pt)
  text(size:12.5pt, fill:INK)[by Rabbi Daniel Bogard]
  v(4pt)
  text(size:10.5pt, fill:MUT)[Central Reform Congregation · St. Louis]
  v(4pt)
  context text(size:8.5pt, style:"italic", fill:MUT)[#ss-edition.get().printing.full]
  v(1fr)
  hb(text(weight:"bold")[מִזְמוֹר שִׁיר לְיוֹם הַשַּׁבָּת], size:14pt)
  v(4pt)
  text(size:10pt, style:"italic", fill:MUT)[A song for the day of Shabbat.]
  v(0.4in)
}
#pagebreak()


// ===================== CONTENTS =====================
#{
v(0.05in)
v(17pt)
text(size:25pt, weight:"bold", fill:TWID)[Contents]
v(8pt); line(length:100%, stroke:1pt+GOLD); v(8pt)
context {
  let ed = ss-edition.get()
  let heads = ("Kabbalat Shabbat", "Sh’ma & Its Blessings", "Amidah", "Concluding Prayers", "Additions")
  let row(name, folio, strong: false) = grid(columns:(1fr, auto), column-gutter: 6pt,
    text(size:9.2pt, fill: if strong {TWID} else {INK}, weight: if strong {"bold"} else {"regular"})[#name],
    text(size:9.2pt, fill:GOLDD, weight:"bold")[#folio])
  let sect(si) = {
    let s = ed.units.at(si)
    block(breakable:false, below: 13pt, {
      let heading = heads.at(si) + if si == 4 { "  ·  guide on " + str(unit-folio(si, -1)) } else { "" }
      text(size:7.4pt, tracking:1.4pt, fill:GOLDD, weight:"bold")[#upper(heading)]
      v(5pt)
      set par(leading:0.5em)
      set block(spacing: 7.3pt)   // 2026-11-12: one more row (Yigdal), still one page
      for (ui, u) in s.units.enumerate() {
        row(u, unit-folio(si, ui))
      }
    })
  }
  grid(columns:(1fr, 1fr), column-gutter: 26pt,
    { sect(0); sect(1)
      v(4pt); line(length: 30%, stroke: 0.6pt + GOLD); v(2pt)
      set text(size: 9.5pt, fill: INK)
      set par(leading: 0.6em, justify: false)
      [You do not have to be Jewish, or certain, to pray from this book. Stand, sit, sing or be silent.]
      v(1pt)
      set text(size: 9pt, fill: MUT)
      [The small circle (°) marks a customary bow. #emph[Ch] is the sound that ends #emph[Bach], and #emph[tz] is the sound that ends #emph[cats].] },
    { sect(2); sect(3); sect(4)
      row([Colophon], folio-of("colophon@shabbat-maariv")) })
}
}
#pagebreak()
#{
  set page(background: none, footer: none)
  set align(center)
  v(1fr)
  text(font:"David Libre", lang:"he", dir:rtl, size:44pt, weight:"bold", fill:GOLD)[קַבָּלַת שַׁבָּת]
  v(12pt)
  text(size:34pt, weight:"bold", fill:TWID)[Kabbalat Shabbat]
  v(22pt); line(length:28%, stroke:1pt+GOLD); v(20pt)
  text(size:12.5pt, style:"italic", fill:MUT)[Welcoming Shabbat]
  v(1fr); v(0.4in)
}
#pagebreak()
