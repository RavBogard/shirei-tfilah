#import "../../book.typ": *
// ============================================================================
// READING TRANSLATIONS · PUBLIC — R-0803-194 (2026-08-11), WAVE-SH.
// The committed lane of the reading-translation selector, on the
// mi-shebeirach-verses-public.typ pattern: the generated selector
// reading-translations.typ prefers reading-translations-local.typ (the FULL
// RJPS translations — licensed CC BY-NC, gitignored, NEVER committed) when it
// is present, else this file. What stands here is the machzor's own
// pivotal-verse excerpts, MOVED VERBATIM out of torah-service-rh.typ (nothing
// retyped), plus a one-line note that the full translation prints in the
// licensed edition. See select-reading-translations.sh.
// ============================================================================
// ----------------------------------------------------------------------------
//
#let gen21-en-rows = ()
#let gen22-en-rows = ()
#let sam1-en-rows = ()
#let sam1-song-en-rows = ()
#let jer31-en-rows = ()

#let excerpt-note() = rubric([(excerpted; the full translation prints in the licensed edition)])

// ---------- Day 1 Torah · Genesis 21 ----------
#let gen21-en() = [
// keep-together (G-3): the closing excerpt English + the excerpted-note must
// not part — the note stranded above the next unit's header unwrapped.
#block(breakable: false, {
engn("And God heard the voice of the boy where he was; and the messenger of God called to Hagar from the heavens: \"What troubles you, Hagar? Do not be afraid — God has heard the voice of the boy, there, where he is.\"",
  [Day 1 and Day 2 are two sons, two near-deaths, two rescues: Ishmael sent away and heard by God
  (Genesis 21), Isaac bound and spared (Genesis 22). That God hears Ishmael #emph[where he is] — not
  where he ought to be — is one of the strongest texts in the Torah for a mercy that reaches
  everyone. (The full reading is chanted from the scroll.)])
excerpt-note()
})
]

// ---------- Day 2 Torah · Genesis 22 (the Akedah) ----------
#let gen22-en() = [
#eng("After all this, God tested Abraham. \"Abraham,\" God said. \"Here I am,\" he answered. And God said: \"Take your son — your only one, the one you love, Isaac — and go to the land of Moriah, and offer him up there, on a mountain I will show you.\"")
#eng("Isaac spoke to Abraham his father: \"Father?\" \"Here I am, my son.\" \"Here is the fire and the wood — but where is the lamb for the offering?\" \"God will see to the lamb, my son.\" And the two of them walked on together.")
#eng("They came to the place God had told him of, and Abraham built the altar and laid out the wood, and bound Isaac his son, and laid him on the altar, on the wood. And Abraham reached out his hand and took the knife, to slaughter his son. And a messenger of the Eternal called to him from the heavens: \"Abraham! Abraham!\" \"Here I am.\" \"Do not raise your hand against the boy; do nothing to him. For now I know that you hold God in awe — you did not withhold your son, your only one, from Me.\"")
// keep-together (G-3): the closing excerpt English + the excerpted-note must
// not part — the note stranded above the next unit's header unwrapped.
#block(breakable: false, {
engn("Abraham looked up — and there was a ram, caught in the thicket by its horns. He went and took the ram and offered it up in place of his son. And Abraham named that place Adonai Yireh — \"the Eternal sees\" — as it is still said today: on the mountain, the Eternal is seen.",
  [Three times in this story someone says _hineni_ — "here I am": Abraham to God, Abraham to Isaac,
  Abraham to the angel. It is the same word the prayer leader sang walking in. The story asks what
  it costs to say it — and to whom.])
excerpt-note()
})
]

// ---------- Day 1 Haftarah · I Samuel 1-2 (Hannah) ----------
#let sam1-en() = [
// keep-together (G-3): the closing excerpt English + the excerpted-note must
// not part — the note stranded above the next unit's header unwrapped.
#block(breakable: false, {
engn("Hannah was speaking in her heart; only her lips moved, and her voice was not heard. And in time the Eternal remembered her. \"For this boy I prayed, and the Eternal granted me what I asked.\"",
  [Day 1's haftarah (I Samuel 1) is a woman praying in silence, and being remembered — the day's
  own theme, #emph[zikaron], set in one human life. Hannah's silent prayer became the tradition's
  model for how we pray the Amidah. (The full haftarah is chanted.)])
excerpt-note()
})
]

// ---------- Day 2 Haftarah · Jeremiah 31 (Rachel weeping) ----------
#let jer31-en() = [
#eng("So says the Eternal: a voice is heard in Ramah — bitter weeping. Rachel weeping for her children, refusing to be comforted, because they are gone.")
#eng("So says the Eternal: hold back your voice from weeping, your eyes from tears — there is a reward for your labor; they will come back from the enemy's land. There is hope for your future: your children will return to their own country.")
// keep-together (G-3): the closing excerpt English + the excerpted-note must
// not part — the note stranded above the next unit's header unwrapped.
#block(breakable: false, {
engn("Is Ephraim My dear son, the darling of My delight? — for whenever I speak of him I remember him still; therefore My heart yearns for him, I will surely have mercy on him, says the Eternal.",
  [Jeremiah is the tradition's answer to the Akedah: after the near-loss of the child on the
  mountain, a mother weeps for her children, and God promises they will come home. The Shofar
  Service’s _Zichronot_ quotes this same "is Ephraim my dear son" verse — the day folds its own consolation
  back into its liturgy.])
excerpt-note()
})
]
