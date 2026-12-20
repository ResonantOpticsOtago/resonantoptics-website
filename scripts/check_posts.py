#!/usr/bin/env python3
"""Validate the tags of the news posts in content/post/.

The vocabulary lives in data/news_tags.yaml: `types` (what kind of news; the
filter buttons on the News page) and `topics` (what it is about; "Related
news" on the project pages). Rules:

  - every post has exactly one type tag,
  - any other tag must be a topic tag,
  - the buttons in content/post/_index.md are exactly the type tags,
  - publications (content/publication/) carry topic tags only (or none).

Run from the repository root (needs PyYAML):  python3 scripts/check_posts.py
Exit status 1 = at least one error. Messages use the GitHub Actions
annotation format so they show up inline on a pull request.
"""

from __future__ import annotations

import os
import sys
from pathlib import Path

try:
    import yaml
except ImportError:  # pragma: no cover
    sys.exit("PyYAML is required: pip install pyyaml")

ROOT = Path(__file__).resolve().parent.parent
POSTS = ROOT / "content" / "post"
PUBS = ROOT / "content" / "publication"
VOCAB = ROOT / "data" / "news_tags.yaml"
errors = 0


def report(path: Path, msg: str) -> None:
    global errors
    errors += 1
    rel = path.relative_to(ROOT)
    print(f"::error file={rel}::{msg}" if os.environ.get("GITHUB_ACTIONS") else f"ERROR   {rel}: {msg}")


def front_matter(path: Path) -> dict | None:
    text = path.read_text(encoding="utf-8")
    if not text.startswith("---"):
        report(path, "file does not start with a '---' front matter block")
        return None
    try:
        data = yaml.safe_load(text.split("\n---", 2)[0][3:]) or {}
    except yaml.YAMLError as exc:
        report(path, f"front matter is not valid YAML: {exc}".replace("\n", " "))
        return None
    return data if isinstance(data, dict) else {}


def main() -> int:
    vocab = yaml.safe_load(VOCAB.read_text(encoding="utf-8")) or {}
    types = list((vocab.get("types") or {}).keys())
    topics = list((vocab.get("topics") or {}).keys())
    posts = sorted(POSTS.glob("*/index.md"))
    for f in posts:
        fm = front_matter(f)
        if fm is None:
            continue
        tags = fm.get("tags") or []
        if isinstance(tags, str):
            tags = [tags]
        tags = [str(t) for t in tags]
        found = [t for t in tags if t in types]
        if len(found) != 1:
            report(f, f"needs exactly one type tag ({', '.join(types)}); it has {found or 'none'}")
        unknown = [t for t in tags if t not in types and t not in topics]
        if unknown:
            report(f, f"unknown tag(s) {unknown}; allowed besides the type: {', '.join(topics)} (see data/news_tags.yaml)")

    # The News page buttons must offer exactly the type tags.
    listing = POSTS / "_index.md"
    fm = front_matter(listing) or {}
    for section in fm.get("sections") or []:
        if section.get("block") in ("news-list", "portfolio"):
            buttons = [str(b.get("tag")) for b in (section.get("content") or {}).get("buttons") or [] if b.get("tag") != "*"]
            if sorted(buttons) != sorted(types):
                report(listing, f"filter buttons {buttons} do not match the type tags {types} in data/news_tags.yaml")

    # Publications: topic tags only. (The weekly Zotero sync already drops
    # everything else; this catches hand edits.)
    pubs = sorted(PUBS.glob("*/index.md"))
    for f in pubs:
        fm = front_matter(f)
        if fm is None:
            continue
        tags = fm.get("tags") or []
        if isinstance(tags, str):
            tags = [tags]
        unknown = [str(t) for t in tags if str(t) not in topics]
        if unknown:
            report(f, f"unknown tag(s) {unknown}; publications take topic tags only: {', '.join(topics)} (see data/news_tags.yaml)")

    print(f"\nchecked {len(posts)} posts and {len(pubs)} publications: {errors} error(s)")
    return 1 if errors else 0


if __name__ == "__main__":
    sys.exit(main())
