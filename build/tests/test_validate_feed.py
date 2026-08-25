import copy
import os
import sys
import unittest

sys.path.insert(0, os.path.join(os.path.dirname(__file__), "..", "tools"))

from validate_feed import validate

def _minimal_feed():
    """A hand-built minimal-but-shape-faithful feed.json, mirroring the real
    extractor's output (see extract_feed.py assemble()): a section, two units,
    a spread of block types, nested em/strong/footnote spans, and a pageIndex."""
    return {
        "schemaVersion": 1,
        "volume": "shabbat-maariv",
        "title": "Shirei Shabbat",
        "printing": {"gitSha": "abc123", "pages": 72, "builtAt": "2026-07-10"},
        "license": {"spdx": "CC-BY-NC-SA-4.0", "attribution": ""},
        "sections": [
            {"idx": 0, "en": "Welcoming Shabbat", "he": "קַבָּלַת שַׁבָּת",
             "blurb": "b", "cue": None, "epithet": None, "folio": 1},
        ],
        "units": [
            {
                "id": "kabbalat.yedid-nefesh@shabbat-maariv",
                "name": "Yedid Nefesh",
                "section": 0,
                "caption": "A love song.",
                "folios": [2, 3],
                "blocks": [
                    {"type": "stanza", "he": "יָדִיד", "bare": "ידיד", "tr": "Yedid",
                     "folio": 2, "phys": 8},
                    {"type": "english", "en": "Beloved", "folio": 2, "phys": 8},
                    {"type": "rubric", "text": [
                        {"t": "We kindle the lights, "},
                        {"em": [{"t": "then"}]},
                        {"strong": [{"t": " bless"}]},
                        {"footnote": [{"t": "a teaching note"}]},
                    ], "folio": 3, "phys": 9},
                ],
            },
            {
                "id": "kabbalat.opener@shabbat-maariv",
                "name": "Section Opener",
                "section": 0,
                "caption": "c",
                "folios": [1],
                "blocks": [
                    {"type": "section-head", "en": "Welcoming Shabbat", "folio": 1, "phys": 1},
                    {"type": "display", "he": "שְׁמַע", "bare": "שמע",
                     "en": [{"t": "Listen"}], "tr": "Sh'ma", "folio": 1, "phys": 1},
                    {"type": "chatimah", "he": "אֵל", "bare": "אל", "tr": "El",
                     "gold": True, "folio": 1, "phys": 1},
                ],
            },
        ],
        "pageIndex": {
            "1": [{"unit": "kabbalat.opener@shabbat-maariv", "block": 0}],
            "2": [{"unit": "kabbalat.yedid-nefesh@shabbat-maariv", "block": 0}],
        },
    }


class TestValidateFeedValid(unittest.TestCase):
    def test_minimal_valid_feed_passes(self):
        self.assertEqual(validate(_minimal_feed()), [])


class TestValidateFeedInvalid(unittest.TestCase):
    def test_missing_unit_id_fails_naming_path(self):
        feed = copy.deepcopy(_minimal_feed())
        del feed["units"][0]["id"]
        errors = validate(feed)
        self.assertTrue(errors)
        self.assertTrue(any("units[0]" in e and "id" in e for e in errors), errors)

    def test_unknown_block_type_fails_naming_path(self):
        feed = copy.deepcopy(_minimal_feed())
        feed["units"][1]["blocks"][1]["type"] = "bogus-type"
        errors = validate(feed)
        self.assertTrue(errors)
        self.assertTrue(
            any("units[1]" in e and "blocks[1]" in e and "bogus-type" in e for e in errors),
            errors,
        )

    def test_malformed_unit_id_fails_naming_path(self):
        feed = copy.deepcopy(_minimal_feed())
        feed["units"][0]["id"] = "not a valid id"
        errors = validate(feed)
        self.assertTrue(errors)
        self.assertTrue(any("units[0]" in e and "id" in e for e in errors), errors)

    def test_missing_top_level_key_fails(self):
        feed = copy.deepcopy(_minimal_feed())
        del feed["pageIndex"]
        errors = validate(feed)
        self.assertTrue(any("pageIndex" in e for e in errors), errors)

    def test_span_with_two_keys_fails(self):
        feed = copy.deepcopy(_minimal_feed())
        feed["units"][0]["blocks"][1]["en"] = [{"t": "a", "em": [{"t": "b"}]}]
        errors = validate(feed)
        self.assertTrue(errors)
        self.assertTrue(
            any("units[0]" in e and "blocks[1]" in e for e in errors), errors
        )

    def test_span_with_zero_keys_fails(self):
        feed = copy.deepcopy(_minimal_feed())
        feed["units"][0]["blocks"][1]["en"] = [{"bogus": "x"}]
        errors = validate(feed)
        self.assertTrue(errors)

    def test_printing_missing_gitsha_fails_naming_path(self):
        feed = copy.deepcopy(_minimal_feed())
        feed["printing"] = {}
        errors = validate(feed)
        self.assertTrue(errors)
        self.assertTrue(
            any("printing" in e and "gitSha" in e for e in errors), errors
        )

    def test_section_missing_idx_fails_naming_path(self):
        feed = copy.deepcopy(_minimal_feed())
        del feed["sections"][0]["idx"]
        errors = validate(feed)
        self.assertTrue(errors)
        self.assertTrue(
            any("sections[0]" in e and "idx" in e for e in errors), errors
        )

    def test_license_missing_spdx_fails_naming_path(self):
        feed = copy.deepcopy(_minimal_feed())
        del feed["license"]["spdx"]
        errors = validate(feed)
        self.assertTrue(errors)
        self.assertTrue(
            any("license" in e and "spdx" in e for e in errors), errors
        )

    def test_page_index_entry_missing_block_fails_naming_path(self):
        feed = copy.deepcopy(_minimal_feed())
        del feed["pageIndex"]["1"][0]["block"]
        errors = validate(feed)
        self.assertTrue(errors)
        self.assertTrue(
            any("pageIndex" in e and "'1'" in e and "block" in e for e in errors),
            errors,
        )

    def test_block_missing_type_reports_missing_key_not_unknown_type(self):
        feed = copy.deepcopy(_minimal_feed())
        del feed["units"][1]["blocks"][1]["type"]
        errors = validate(feed)
        self.assertTrue(errors)
        self.assertTrue(
            any(
                "units[1]" in e and "blocks[1]" in e
                and "missing required key 'type'" in e
                for e in errors
            ),
            errors,
        )
        self.assertFalse(any("unknown type None" in e for e in errors), errors)


if __name__ == "__main__":
    unittest.main()
