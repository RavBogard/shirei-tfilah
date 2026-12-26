#import "../../book.typ": *

// Talit blessing. Shacharit sets it as a quiet front-block before Modeh Ani (SH-26);
// Shirei Tshuvah sets it as the first unit of the morning. Promoted to shared/ 2026-07-16
// (Wave 0) so both volumes share one source and cannot drift.
// Hebrew from source 1-00-talit.md (Metsudah pointed copy per the source's own instruction; Name house יְיָ).
#stanza(ritual: [some wrap in the tallit — its words said softly], "Baruch ata Adonai Eloheinu melech ha’olam, asher kid’shanu b’mitzvotav v’tzivanu l’hit’atef batzitzit.",
  "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, אֲשֶׁר קִדְּשָׁנוּ בְּמִצְוֹתָיו וְצִוָּנוּ לְהִתְעַטֵּף בַּצִּיצִית.")
#context eng(translates: if ss-edition.get() != none and ss-edition.get().at("wordmark", default: "") == "SHIREI TSHUVAH" { 3 } else { 1 }, "Blessed are You, Eternal our God, Source of the universe, who calls us toward holiness as we wrap ourselves in the fringed tallit.")
