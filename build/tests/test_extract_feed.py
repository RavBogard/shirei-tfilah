import os
import sys
import unittest

sys.path.insert(0, os.path.join(os.path.dirname(__file__), "..", "tools"))

from extract_feed import convert_span, strip_nikud, assemble

class TestConvert(unittest.TestCase):
    def test_plain_string_span(self):
        self.assertEqual(convert_span("abc"), [{"t": "abc"}])
    def test_emph_functree(self):
        node = {"func":"sequence","children":[
            {"func":"text","text":"a"}, {"func":"space"},
            {"func":"emph","body":{"func":"text","text":"b"}}]}
        self.assertEqual(convert_span(node), [{"t":"a"},{"t":" "},{"em":[{"t":"b"}]}])
    def test_styled_recurses_child_drops_style(self):
        node = {"func":"styled","child":{"func":"text","text":"g"},"styles":".."}
        self.assertEqual(convert_span(node), [{"t":"g"}])
    def test_unknown_func_raises(self):
        # NOTE: brief's test used {"func":"linebreak"}, but linebreak is explicitly
        # handled by convert_span per the brief's own implementation and the task
        # context ("linebreak/parbreak/smartquote as expected-and-handled") — using
        # it here would make this test un-passable against the correct implementation.
        # Use a genuinely unmapped func to preserve the test's intent.
        with self.assertRaises(ValueError):
            convert_span({"func":"heading"})
    def test_strip_nikud(self):
        self.assertEqual(strip_nikud("שָׁלוֹם"), "שלום")
    def test_inline_footnote_func_preserved_as_span(self):
        # Real-data finding: seasonal-insertions.typ embeds a raw #footnote([...])
        # call inline inside a #rubric([...]) body, distinct from the house
        # helpers' dedicated footnote: field. Must not raise; must not silently
        # merge into flat prose — preserved as its own nested span.
        node = {"func":"sequence","children":[
            {"func":"text","text":"seal."},
            {"func":"footnote","body":{"func":"text","text":"a teaching note"}}]}
        self.assertEqual(convert_span(node),
                          [{"t":"seal."},{"footnote":[{"t":"a teaching note"}]}])

class TestAssemble(unittest.TestCase):
    def test_original_english_role_is_source_grounded(self):
        marks = [
          {"type":"section-list","sections":["Service"],"opener-count":0},
          {"type":"unit","id":"reading.english@v","name":"English Reading","section":0,"caption":"","folio":1,"phys":1},
          {"type":"english","en":"Words supplied only in English.","folio":1,"phys":1},
          {"type":"unit","id":"prayer.paired@v","name":"Paired Prayer","section":0,"caption":"","folio":2,"phys":2},
          {"type":"stanza","he":"שלום","tr":"Shalom","folio":2,"phys":2},
          {"type":"english","en":"Peace","folio":2,"phys":2},
          {"type":"english","role":"original","label":"Song","en":"A performed response","folio":2,"phys":2},
        ]
        feed = assemble(marks, volume="v", title={"en":"T","he":"ת"},
                        printing={"gitSha":"x","pages":2,"builtAt":"t"},
                        license={"spdx":"CC-BY-NC-SA-4.0","attribution":"a"})
        original, paired = feed["units"]
        self.assertEqual(original["blocks"][0]["role"], "original")
        self.assertNotIn("role", paired["blocks"][1])
        self.assertEqual(paired["blocks"][2]["role"], "original")

    def test_verse_pairing_and_marks_fold(self):
        marks = [
          {"type":"section-list","sections":["Welcoming"],"opener-count":1},
          {"type":"section","idx":0,"en":"Welcoming","he":"קבלת","blurb":"b","cue":None,"epithet":None,"id":"kabbalat@v","folio":1,"phys":7},
          {"type":"unit","id":"kabbalat.lcha-dodi@v","name":"L'cha Dodi","section":0,"caption":"c","folio":12,"phys":18},
          {"type":"ritual","label":"some bow","folio":13,"phys":19},
          {"type":"stanza","tr":"Bo'i","he":"בּוֹאִי","label":"9 · Bo'i","folio":13,"phys":19},
          {"type":"english","label":"9 · Bo'i","en":"Come in peace","footnote":None,"folio":14,"phys":20},
        ]
        feed = assemble(marks, volume="v", title={"en":"T","he":"ת"},
                        printing={"gitSha":"x","pages":72,"builtAt":"t"},
                        license={"spdx":"CC-BY-NC-SA-4.0","attribution":"a"})
        u = feed["units"][0]
        self.assertEqual(u["id"], "kabbalat.lcha-dodi@v")
        stanza = [b for b in u["blocks"] if b["type"]=="stanza"][0]
        self.assertEqual(stanza["verse"], "9 · Bo'i")
        self.assertEqual(stanza["marks"][0]["label"], "some bow")   # ritual folded in
        eng = [b for b in u["blocks"] if b["type"]=="english"][0]
        self.assertEqual(eng["verse"], "9 · Bo'i")                  # paired by label
        self.assertEqual(stanza["bare"], "בואי")                    # nikud stripped
        self.assertEqual(feed["pageIndex"]["13"][0]["unit"], "kabbalat.lcha-dodi@v")

    def test_ritual_label_functree_is_flattened(self):
        # Real-data finding: ritual([...]) is Typst content (bracket syntax), so
        # typst query serializes its label as a func-tree, not a plain string.
        # assemble() must flatten it to text like other content fields, not pass
        # the raw dict through onto the folded mark.
        marks = [
          {"type":"section-list","sections":["S"],"opener-count":0},
          {"type":"unit","id":"u@v","name":"U","section":0,"caption":"c","folio":1,"phys":1},
          {"type":"ritual","label":{"func":"sequence","children":[
              {"func":"text","text":"some bow"}]}, "folio":1,"phys":1},
          {"type":"stanza","tr":"x","he":"x","label":"1","folio":1,"phys":1},
        ]
        feed = assemble(marks, volume="v", title={"en":"T","he":"ת"},
                        printing={"gitSha":"x","pages":1,"builtAt":"t"},
                        license={"spdx":"CC-BY-NC-SA-4.0","attribution":"a"})
        stanza = feed["units"][0]["blocks"][0]
        self.assertEqual(stanza["marks"][0]["label"], "some bow")

class TestTranslates(unittest.TestCase):
    """`translates:` — the declared English/Hebrew correspondence.

    HANDOFF-CODE-CORPUS-TRANSLATION-PAIRS (2026-09-14). The source declares ORDINALS over
    a unit's passages and assemble() resolves them to `unit.blocks` INDICES. Every shape
    below is one the shipped corpus actually sets, plus the three ways a wrong declaration
    must fail loudly rather than bind the wrong English to the wrong Hebrew.
    """

    HEAD = [{"type": "section-list", "sections": ["S"], "opener-count": 0},
            {"type": "unit", "id": "a.b@v", "name": "U", "section": 0,
             "caption": "", "folio": 1, "phys": 1}]

    def build(self, marks):
        return assemble(self.HEAD + marks, volume="v", title={"en": "T", "he": "ת"},
                        printing={"gitSha": "x", "pages": 1, "builtAt": "t"},
                        license={"spdx": "CC-BY-NC-SA-4.0", "attribution": "a"})

    @staticmethod
    def st(i):
        return {"type": "stanza", "tr": "t%d" % i, "he": "h%d" % i, "folio": 1, "phys": 1}

    @staticmethod
    def en(i, t=None):
        b = {"type": "english", "en": "e%d" % i, "folio": 1, "phys": 1}
        if t is not None:
            b["translates"] = t                      # as book.typ normalises it: (first, last)
        return b

    @staticmethod
    def rub():
        return {"type": "rubric", "text": "Each verse is sung three times.",
                "folio": 1, "phys": 1}

    def claims(self, feed):
        return [b.get("translates") for b in feed["units"][0]["blocks"]]

    def test_undeclared_english_carries_no_key_at_all(self):
        # The whole corpus was this case on the day the mechanism landed, and it must stay
        # byte-identical: absent means "not declared", and it is not spelled null.
        feed = self.build([self.st(0), self.en(0)])
        self.assertNotIn("translates", feed["units"][0]["blocks"][1])

    def test_block_of_stanzas_then_block_of_englishes(self):
        # Mah Tovu's shape: five passages, then five englishes, each naming its own.
        feed = self.build([self.st(i) for i in range(5)]
                          + [self.en(i, (i + 1, i + 1)) for i in range(5)])
        self.assertEqual(self.claims(feed), [None] * 5 + [[0], [1], [2], [3], [4]])

    def test_one_english_may_render_a_range_of_passages(self):
        # Awakening Hareini's shape: four passages, one sentence rendering all four.
        feed = self.build([self.st(i) for i in range(4)] + [self.en(0, (1, 4))])
        self.assertEqual(self.claims(feed), [None] * 4 + [[0, 1, 2, 3]])

    def test_english_may_name_a_passage_it_does_not_follow(self):
        # Shalom Aleichem's shape, and the reason ordinals replaced counting forward: four
        # verses, a rubric, the sung one-line refrain, THEN three englishes that render the
        # four verses — not the refrain they happen to follow.
        feed = self.build([self.st(i) for i in range(4)] + [self.rub(), self.st(9)]
                          + [self.en(0, (1, 1)), self.en(1, (2, 3)), self.en(2, (4, 4))])
        self.assertEqual(self.claims(feed)[6:], [[0], [1, 2], [3]])

    def test_ordinals_count_passages_not_blocks(self):
        # A rubric between two passages moves no declaration.
        feed = self.build([self.st(0), self.rub(), self.st(1), self.en(0, (2, 2))])
        self.assertEqual(self.claims(feed)[3], [2])

    def test_ordinal_past_the_last_passage_is_fatal(self):
        with self.assertRaises(SystemExit) as cm:
            self.build([self.st(0), self.en(0, (2, 2))])
        self.assertIn("only 1 passage(s)", str(cm.exception))

    def test_a_rubric_between_two_passages_does_not_block_the_claim(self):
        # The public Mi Shebeirach's shape: two passages with a rubric between them (the
        # first stanza's condnote), and ONE English rendering both. The emitted indices
        # are ascending but not contiguous, and that is the honest answer.
        feed = self.build([self.st(0), self.rub(), self.st(1), self.en(0, (1, 2))])
        self.assertEqual(self.claims(feed)[3], [0, 2])

    def test_a_range_reaching_past_another_english_is_fatal(self):
        # That English is the candidate for the Hebrew beyond it; reaching past it would
        # make two Englishes render the same passage.
        with self.assertRaises(SystemExit) as cm:
            self.build([self.st(0), self.en(0), self.st(1), self.en(1, (1, 2))])
        self.assertIn("set between them", str(cm.exception))

    def test_two_englishes_cannot_claim_the_same_passage(self):
        with self.assertRaises(SystemExit) as cm:
            self.build([self.st(0), self.st(1), self.en(0, (1, 2)), self.en(1, (2, 2))])
        self.assertIn("already claimed", str(cm.exception))

    def test_front_blocks_resolve_against_front_not_against_a_unit(self):
        # Pre-unit blocks (SH-26) are their own space. A claim resolved against a unit's
        # list would be well-formed and point at the wrong words — the one failure this
        # mechanism exists to prevent — so `front` is walked separately.
        marks = [self.HEAD[0],
                 {"type": "stanza", "tr": "t", "he": "h", "folio": 1, "phys": 1},
                 {"type": "english", "en": "e", "translates": (1, 1), "folio": 1, "phys": 1},
                 self.HEAD[1], self.st(9), self.en(9)]
        feed = assemble(marks, volume="v", title={"en": "T", "he": "ת"},
                        printing={"gitSha": "x", "pages": 1, "builtAt": "t"},
                        license={"spdx": "CC-BY-NC-SA-4.0", "attribution": "a"})
        self.assertEqual(feed["front"][1]["translates"], [0])
        self.assertNotIn("_translates", feed["front"][1])
        self.assertNotIn("translates", feed["units"][0]["blocks"][1])


class TestPresentationDeclarations(unittest.TestCase):
    """Wave 3 (R-0919-audit-18): the channel the reader's authored values land in.

    Every guard here is asserted by its FAILING case, because a guard nobody has seen
    fire is a premise. `renderStructure` and `companionRole` reach the feed the same way
    `render` and `companionOf` always have — declared per unit stem, in book.json for an
    imported volume or in the volumes.json entry for a native one.
    """

    HEAD = [{"type": "section-list", "sections": ["S"], "opener-count": 0},
            {"type": "unit", "id": "a.b@v", "name": "U", "section": 0,
             "caption": "", "folio": 1, "phys": 1},
            {"type": "stanza", "tr": "t", "he": "h", "folio": 1, "phys": 1},
            {"type": "unit", "id": "a.c@v", "name": "V", "section": 0,
             "caption": "", "folio": 2, "phys": 2},
            {"type": "stanza", "tr": "t", "he": "h", "folio": 2, "phys": 2}]

    def build(self, manifest):
        return assemble(list(self.HEAD), volume="v", title={"en": "T", "he": "ת"},
                        printing={"gitSha": "x", "pages": 2, "builtAt": "t"},
                        license={"spdx": "CC-BY-NC-SA-4.0", "attribution": "a"},
                        manifest=manifest, manifest_src="book.json")

    def test_render_structure_reaches_the_unit(self):
        feed = self.build({"renderStructure": {"a.b": {"kind": "paired-passages",
                                                       "groups": [2, 2], "tail": 0}}})
        self.assertEqual(feed["units"][0]["renderStructure"],
                         {"kind": "paired-passages", "groups": [2, 2], "tail": 0})
        self.assertNotIn("renderStructure", feed["units"][1])

    def test_unknown_kind_stops_the_run(self):
        with self.assertRaises(SystemExit) as cm:
            self.build({"renderStructure": {"a.b": {"kind": "sonnet"}}})
        self.assertIn("'sonnet'", str(cm.exception))

    def test_unknown_key_stops_the_run(self):
        with self.assertRaises(SystemExit) as cm:
            self.build({"renderStructure": {"a.b": {"kind": "paragraphs", "gropus": [2]}}})
        self.assertIn("gropus", str(cm.exception))

    def test_non_object_structure_stops_the_run(self):
        with self.assertRaises(SystemExit) as cm:
            self.build({"renderStructure": {"a.b": "paragraphs"}})
        self.assertIn("must be an object", str(cm.exception))

    def test_companion_pair_travels_together(self):
        feed = self.build({"companionOf": {"a.b": "a.c"},
                           "companionRole": {"a.b": "preparation"}})
        self.assertEqual(feed["units"][0]["companionOf"], "a.c@v")
        self.assertEqual(feed["units"][0]["companionRole"], "preparation")

    def test_role_without_target_stops_the_run(self):
        # The half-declaration the census caught: 3 of 7 pairs carried only one side.
        with self.assertRaises(SystemExit) as cm:
            self.build({"companionRole": {"a.b": "preparation"}})
        self.assertIn("no companionOf", str(cm.exception))

    def test_target_without_role_is_legal(self):
        # An unlabelled companion is a real shape, so only the one direction is an error.
        feed = self.build({"companionOf": {"a.b": "a.c"}})
        self.assertEqual(feed["units"][0]["companionOf"], "a.c@v")
        self.assertNotIn("companionRole", feed["units"][0])


if __name__ == "__main__":
    unittest.main()
