#import "../../book.typ": *
// ============================================================================
// BACK MATTER · Seasonal — the morning subset (R-0803-25 · R-0803-112).
// IN: Ya'aleh V'yavo, Al HaNisim (Chanukah), Al HaNisim (Purim), the Ten Days
// lines, Shehecheyanu. OUT: Counting the Omer (a nighttime ritual) and the
// evening Festival Kiddush. Units are REFERENCES into
// shared/seasonal-insertions.typ (parameterized this wave, Wave-A pattern);
// the evening book's own include prints the full set at defaults, unchanged.
// ids carry @shabbat-shacharit per R-0803-69's wrong-volume-id rule; the two
// Amidah pointers in content/shacharit/amidah.typ re-anchor to them (the
// re-anchoring R-0803-25 anticipated), and the ten-days-leila xref-anchor
// arrives inside remember-us-for-life. Retires all three entries of
// build/tests/xref-allowlist.json's shabbat-shacharit block.
// ============================================================================
#import "../shared/seasonal-insertions.typ": rise-and-come, for-the-miracles, in-the-days-of-mordechai, remember-us-for-life, shehecheyanu

#pagebreak(weak: true)
#v(0.2in)
#feed-mark((type:"section-head", en:"Seasonal Insertions"))
#text(size:22pt, weight:"bold", fill:TWID)[Seasonal Insertions]
#v(6pt); #line(length:100%, stroke:1pt+GOLD); #v(10pt)
[The words we add when the calendar calls for them. Each is marked in the service with this star: #seasonstar()]
#v(8pt)
#rise-and-come(sec: "Seasonal", id: "seasonal.rise-and-come@shabbat-shacharit")
#for-the-miracles(sec: "Seasonal", id: "seasonal.for-the-miracles@shabbat-shacharit")
#in-the-days-of-mordechai(sec: "Seasonal", id: "seasonal.in-the-days-of-mordechai@shabbat-shacharit")
#remember-us-for-life(sec: "Seasonal", id: "seasonal.remember-us-for-life@shabbat-shacharit")
#shehecheyanu(sec: "Seasonal", id: "seasonal.shehecheyanu@shabbat-shacharit")
