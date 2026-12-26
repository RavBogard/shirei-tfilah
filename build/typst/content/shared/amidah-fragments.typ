#import "../../book.typ": *

// ============================================================================
// SHARED AMIDAH FRAGMENTS — single source of truth (RH-DEF-2).
// Blessing text that is INVARIANT across the High Holy Day services
// (Ma'ariv / Shacharit / Musaf / Mincha) lives here ONCE and is called from
// each service's Amidah, so the services can never drift apart. Verified
// against Sefaria (Machzor Rosh Hashanah Ashkenaz — the four Amidot are
// byte-identical in this passage). Divine Name → house יְיָ (FRAGMENTS.md).
// ============================================================================

// K'dushat HaShem — the seal-lead paragraph that stands between "V'timloch
// ata Adonai l'vadecha…" and the "haMelech haKadosh" seal on the High Holy
// Days. Closes on Isaiah 5:16 in its Masoretic pausal form — נִקְדָּשׁ (kamatz),
// as printed in MAM; the machzor de-pausalizes to נִקְדַּשׁ, but we keep the
// "as it is written" (kakatuv) Masoretic text (verified on Sefaria, "Miqra
// according to the Masorah"; ruling RH-DEF-STANDING C1). Emits its Hebrew stanza + house-voice English as an adjacent
// pair, matching how the seal (chatimah + engn) directly below it is laid out.
#let kdushat-hashem-hhd() = {
  stanza("Kadosh ata v'nora sh'mecha, v'ein eloah mibal'adecha. Kakatuv: vayigbah Adonai tz'va'ot bamishpat, v'ha'El hakadosh nikdash bitzdaka.",
    "קָדוֹשׁ אַתָּה וְנוֹרָא שְׁמֶךָ, וְאֵין אֱלוֹהַּ מִבַּלְעָדֶיךָ. כַּכָּתוּב: וַיִּגְבַּהּ יְיָ צְבָאוֹת בַּמִּשְׁפָּט, וְהָאֵל הַקָּדוֹשׁ נִקְדָּשׁ בִּצְדָקָה.")
  eng(translates: 5, "You are holy, and Your Name inspires awe, and there is no god but You — as it is written: “the Source of all being is exalted through justice, and the holy God is hallowed through righteousness.” (Isaiah 5:16)")
}
