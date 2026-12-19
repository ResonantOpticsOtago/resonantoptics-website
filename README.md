# Resonant Optics group website

Source of <https://resonantoptics.physics.otago.ac.nz>, the website of the
Resonant Optics research group, Department of Physics, University of Otago.

- **Want to add a news item or edit your profile?** Read
  [docs/EDITING.md](docs/EDITING.md). You only need a browser.
- **Maintaining the machinery (builds, publishing, upgrades)?** Read
  [docs/MAINTAINERS.md](docs/MAINTAINERS.md).

How it works in one paragraph: the site is generated with
[Hugo](https://gohugo.io) and the HugoBlox Kit theme (Tailwind CSS). Edits go
to the `draft` branch and show up on a Netlify preview; a maintainer merges
`draft` into the protected `main` branch by pull request, builds with
`scripts/publish.sh --build-only` and copies `public/` to the university web
server. Every commit is built and checked automatically by GitHub Actions.
Publications come from the group's Zotero library. The versions used
everywhere are pinned in `.hugo-version`, `.node-version`, `go.mod` and
`package-lock.json`.

Quick local build (optional; editors do not need this):

```
# Hugo extended (version as in .hugo-version) and Node.js 22 must be installed
npm ci                            # once
hugo server --buildDrafts         # http://localhost:1313, rebuilds on every save
python3 scripts/check_posts.py && python3 scripts/check_people.py   # needs: pip install pyyaml
```

Theme: [HugoBlox Kit](https://hugoblox.com) (MIT licence, see LICENSE.md). Fonts: Lora,
Source Serif 4 and Source Code Pro (SIL Open Font License, see docs/font-licences/).
Content © Resonant Optics group, licensed CC BY-NC-ND 4.0 as stated in the
site footer.
