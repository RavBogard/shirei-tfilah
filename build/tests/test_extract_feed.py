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
    def test_verse_pairing_and_marks_fold(self):
        marks = [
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

if __name__ == "__main__":
    unittest.main()
