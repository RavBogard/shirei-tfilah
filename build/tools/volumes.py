#!/usr/bin/env python3
"""The volume registry (volumes.json), read through one module. Import with cwd = build/."""

import json
import os

REGISTRY = "volumes.json"


def _read(path):
    with open(path, encoding="utf-8") as fh:
        return json.load(fh)


def declared(path=REGISTRY):
    """Every volume in the registry, in file order, present or not."""
    return _read(path)


def _content_present(v, root):
    """Is this volume's content on disk? A volume with no contentDir always is."""
    d = v.get("contentDir")
    if not d:
        return True
    return os.path.isdir(os.path.join(root, d))


def load(path=REGISTRY):
    """The volumes this clone can build. THIS IS THE ONE EVERY FAN-OUT SHOULD CALL."""
    root = os.path.dirname(os.path.abspath(path)) or "."
    vols = [v for v in _read(path) if _content_present(v, root)]
    only = os.environ.get("CHECK_ONLY_VOLUME", "")
    if only:
        vols = [v for v in vols if v["slug"] == only]
        if not vols:
            raise SystemExit("CHECK_ONLY_VOLUME=%r is not a buildable slug in %s" % (only, path))
    return vols


def absent(path=REGISTRY):
    """[(slug, contentDir, contentLane)] for every volume load() dropped."""
    root = os.path.dirname(os.path.abspath(path)) or "."
    return [(v["slug"], v.get("contentDir"), v.get("contentLane", "unspecified"))
            for v in _read(path) if not _content_present(v, root)]


SURFACES = ("public", "app")


def _surfaces_of(v):
    """The surfaces one entry declares, validated loudly. Never guesses."""
    slug = v.get("slug", "<no slug>")
    if "distribute" in v:
        raise ValueError(
            "volumes.json: %s still carries the retired `distribute` key. It was replaced "
            "by `surfaces` (R-0831-fable-3); an entry carrying both is an entry nobody "
            "re-read. Declare surfaces: %r." % (slug, list(SURFACES)))
    s = v.get("surfaces")
    if s is None:
        raise ValueError(
            "volumes.json: %s declares no `surfaces`. There is no default -- public would "
            "put a licensed book on the mirror and empty would drop it off the app in "
            "silence. Declare a subset of %r." % (slug, list(SURFACES)))
    if not isinstance(s, list) or not s:
        raise ValueError(
            "volumes.json: %s has `surfaces` = %r; expected a non-empty list drawn from %r."
            % (slug, s, list(SURFACES)))
    bad = [x for x in s if x not in SURFACES]
    if bad:
        raise ValueError(
            "volumes.json: %s declares unknown surface(s) %r. Known surfaces are %r. A name "
            "that matches nothing removes the book from every surface without failing "
            "anything, so it fails here instead." % (slug, bad, list(SURFACES)))
    return s


def for_surface(surface, path=REGISTRY):
    """The buildable volumes declared for one named surface. THE ONLY WAY TO PUBLISH."""
    if surface not in SURFACES:
        raise ValueError("unknown surface %r; known surfaces are %r"
                         % (surface, list(SURFACES)))
    return [v for v in load(path) if surface in _surfaces_of(v)]


def held_from(surface, path=REGISTRY):
    """[(slug, why)] for buildable volumes NOT on that surface, so a caller can SAY so."""
    if surface not in SURFACES:
        raise ValueError("unknown surface %r; known surfaces are %r"
                         % (surface, list(SURFACES)))
    return [(v["slug"], v.get("surfacesWhy", "no reason recorded"))
            for v in load(path) if surface not in _surfaces_of(v)]


def distributed(path=REGISTRY):
    """The buildable volumes that may be PUBLISHED TO dist/ -- the PUBLIC surface."""
    return for_surface("public", path)


def not_distributed(path=REGISTRY):
    """[(slug, why)] for buildable volumes held back from dist/, so callers can say so."""
    return held_from("public", path)


def two_lane(path=REGISTRY):
    """The buildable volumes that HAVE a public lane, for tools/lane_coverage.sh."""
    return [v for v in load(path) if v.get("contentLane") != "licensed"]


def single_lane(path=REGISTRY):
    """[(slug, contentLane)] for buildable volumes with no public lane to compare."""
    return [(v["slug"], v.get("contentLane"))
            for v in load(path) if v.get("contentLane") == "licensed"]


def licensed_lanes(path=REGISTRY):
    """[(slug, contentDir)] for volumes whose content is declared licensed-local."""
    return [(v["slug"], v["contentDir"]) for v in _read(path)
            if v.get("contentLane") == "licensed" and v.get("contentDir")]
