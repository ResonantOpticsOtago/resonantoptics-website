# Editing the Resonant Optics website

Everything on the site is a text file in the GitHub repository
<https://github.com/ResonantOpticsOtago/resonantoptics-website>. You edit the
files in your browser; you do not need git or Hugo installed.

## How a change goes live

1. You edit on the `draft` branch (the default: the branch selector at the top
   left of the file list shows `draft`). Each commit is checked automatically:
   a green tick or a red cross appears next to it on GitHub. Red means
   something is broken; click *Details* to see what.
2. A few minutes later your change appears on the preview site,
   <https://draft-resonantoptics.netlify.app/>. Each news post there has an
   "Edit this page" link at the bottom that opens the right file on GitHub
   (the published site does not show these links).
3. Harald merges `draft` into `main` and publishes. Nothing is live until
   then, so you cannot break the public site.

| You want to | Edit |
|---|---|
| add or change a news item | `content/post/<folder>/index.md` |
| change your profile | `data/authors/<your-identifier>.yaml` |
| change your photo | `assets/media/authors/<your-identifier>.jpg` |
| add a paper | the Zotero group, not the repository |
| change a project page | `content/projects/<folder>/index.md` |

Please leave everything else alone, in particular `config/`, `layouts/`,
`go.mod`, `go.sum`, `package.json`, `package-lock.json`, `netlify.toml`,
`publications.bib`, `.github/` and `scripts/`.

Ready-made templates to copy are in [`docs/templates/`](templates/).

## Adding a news item

1. Open <https://github.com/ResonantOpticsOtago/resonantoptics-website/tree/draft/content/post>.
2. *Add file → Create new file*. In the file name box type
   `2026_10_Short_Title/index.md`; the slash creates a new folder. Use year,
   month and a few words; no spaces, no special characters.
3. Paste [`docs/templates/news-post.md`](templates/news-post.md), fill it in,
   then *Commit changes…* → *Commit directly to the draft branch*.
4. Pictures: open the new folder, *Add file → Upload files*.
   - A file named `featured.jpg` (or `.png`, `.jpeg`) becomes the picture on
     the news card. Only one file in a folder may start with `featured`.
   - Other pictures go into the same folder and are shown in the text with
     `![short description](name.jpg "Caption under the picture.")`.

```yaml
---
title: 'Short, informative title'
date: 2026-10-15 12:00:00+13:00
draft: true
authors: [harald-g.-l.-schwefel]
tags: [conferences]
categories: []
summary: One or two sentences shown on the news card ...
image:
  caption: ''
  focal_point: ''
  preview_only: true
---
Text in Markdown ...
```

**Drafts.** With `draft: true` a post appears on the preview site (marked
"Draft" on the News page) and is left out of the published site, whatever
branch it is on. Set `draft: false` to publish.

**Authors** are identifiers: the file names in `data/authors/` without
`.yaml`, for example `mallika-irene-suresh` or `james-luxon`. Use `[]` when a
post has no author from the group.

Rules that bite:

- A title containing a colon must be in quotes: `title: 'Result: it works'`.
- Indentation in the block between the `---` lines is significant; copy the
  template instead of retyping it. Two spaces, never tabs.
- A date in the future hides the post until that day.
- File names are case-sensitive (`Featured.JPG` is not `featured.jpg`).
- Keep pictures under about 1 MB and at least 480 pixels wide. The site
  makes its own small versions; print resolution only fills the repository.
- Links to other pages of the site start with a slash and are lower case:
  `[text](/post/2026_07_jpl_visit/)`, `[text](/projects/thzdomain/)`.
- Citing one of our papers in the text:
  `{{< cite page="/publication/lambert-coherent-2025" view="inline" >}}`.

## Tags

Tags are a fixed list (`data/news_tags.yaml`); the build check rejects
anything else. Each news post gets **exactly one type tag** and, where it
clearly applies, one or more **topic tags**. Example: `tags: [funding, thz]`.

| Type tag (one per post) | Use for |
|---|---|
| `funding` | grants and fellowships awarded |
| `publications` | papers, preprints, editor's picks |
| `conferences` | conferences, workshops, seminars, talks |
| `awards` | personal honours and appointments |
| `group` | people, visitors, open positions, field and lab work |
| `outreach` | media and work for a general audience |

| Topic tag (optional) | Appears on project page |
|---|---|
| `frequency-combs` | Optical Frequency Combs |
| `transduction` | Nonlinear and Quantum Optics |
| `nonlinear-optics` | Nonlinear and Quantum Optics |
| `radiometer` | Photonic Radiometers |
| `thz` | THz Domain |
| `magnonics` | Magnons |
| `sensing` | Sensing |
| `wave-chaos` | Wave Chaos |
| `resonator-physics` | no project page (modes, coupling, fabrication, materials) |

The type tag decides under which button the post appears on the News page
(`/post/#funding` links straight to one type). A topic tag adds the post to
"Related news" at the bottom of that project's page. Names of funders and
conferences are not tags: they belong in the title, and the site search finds
them.

## Your profile

Your profile is one file, `data/authors/<your-identifier>.yaml`. Open it on
the `draft` branch and click the pencil icon.

| Field | Meaning |
|---|---|
| `name.display` | your name as shown on the site |
| `name.given`, `name.family` | as on your papers; this links your publications to you and sorts the People page |
| `role` | one line under your name, e.g. `PhD Student` |
| `bio` | your biography; Markdown and several paragraphs are fine. The first three lines are shown under your papers and posts |
| `affiliations` | usually `Department of Physics, University of Otago` |
| `links` | `icon` + `url`. Icons in use: `at-symbol` (with `mailto:…`), `academicons/google-scholar`. URLs must start with `https://` or `mailto:` |
| `interests` | a short list |
| `education` | `degree`, `institution`, `end` (the year is shown), optional `start` |
| `user_groups` | the section of the People page you appear in |

**Photo:** upload a square picture as `assets/media/authors/<your-identifier>.jpg`
(*Add file → Upload files* in that folder); it replaces the old one. 600×600
pixels is plenty. Without a photo the site shows your initial.

**Do not rename the file.** Its name is your identifier; posts and
publications refer to you by it, and it is the address of your page
(`/authors/<your-identifier>/`). Your display name can change freely.

**Sections of the People page** (`user_groups`): `Principal Investigators`,
`Researchers`, `Laboratory Technician`, `PhD Students`, `Students` (MSc,
Honours and summer students), `Visitors`, `Alumni`. A person can be in two.

**When somebody leaves:** change `user_groups` to `- Alumni`, add a sentence
to the `bio` about where they went, and keep the files. Their papers and
posts keep linking to the profile.

## Adding a person

Three files, all named after the new identifier (`firstname-lastname`, lower
case, hyphens; choose it once, it should never change):

1. `data/authors/firstname-lastname.yaml`: copy
   [`docs/templates/person.yaml`](templates/person.yaml) and fill it in.
2. `content/authors/firstname-lastname/_index.md`: copy
   [`docs/templates/person-page.md`](templates/person-page.md) and replace
   `firstname-lastname` and `Firstname Lastname` everywhere. This file only
   sets the layout of the profile page. Its two lists (the person's
   publications and news) are commented out, because they would be empty
   headings at the start; the file says how to switch them on.
3. `assets/media/authors/firstname-lastname.jpg`: the photo (optional).

The build check tells you if the data file has a mistake (wrong `slug`, unknown section, malformed link).
If the profile page is missing, the name on the People page leads nowhere, so check that link on the preview.

## Publications

The publication list is generated from the group's Zotero library
(<https://www.zotero.org/groups/6718035/>). To add a paper, add it to the
Zotero group with complete metadata (authors as on the paper, journal, year,
DOI, abstract). It appears on the site after the next weekly sync, as a pull
request that Harald merges. Corrections to authors, title or journal are
also made in Zotero, never in the repository: the next sync would undo them.

**Topics.** Publications use the same topic tags as news (no type tag). A
topic puts the paper in the "Publications" list of that project's page and
under the topic button on the Publications page (`/publication/#thz` links
straight to one topic). A paper may have several topics, or none. Set them in
either place:

- in **Zotero**: add the tag exactly as written in the table above (for
  example `thz`) to the item, or
- on **GitHub**: add `tags: [thz, radiometer]` to
  `content/publication/<key>/index.md`.

The sync keeps topic tags from both places and drops everything else
(publisher keywords such as "Optical resonators"). To remove a topic, remove
it in both places.

**Three more things are done in the repository**, in the paper's folder
`content/publication/<key>/` (the key looks like `lambert-coherent-2025`):

- show the paper under "Featured Publications" on the home page: add
  `featured: true` to the front matter of `index.md`;
- give it a picture: upload `featured.jpg` (or `.png`) into the folder;
- say something about it: write Markdown below the closing `---`.

These survive future syncs.

## Project pages

A project page is `content/projects/<folder>/index.md`: front matter, then
Markdown. `featured.jpg` or `featured.png` in the folder is the card picture.
At the bottom of each page two lines pull in content automatically:

- `{{< pubs tag="thz" >}}` lists the publications with that topic,
- `{{< news tag="thz" count="6" view="list" >}}` lists the news posts.

The comments next to them in the file name the options (number of entries,
list or cards, order).

## Checking your work

- GitHub: the commit gets a green tick within a few minutes. A red cross
  means the site did not build or a check failed; click *Details*, the
  message names the file and the problem.
- Preview: Netlify rebuilds `draft` after each commit (three to six minutes).
- If you are stuck, do nothing drastic: the public site is unaffected until
  someone publishes. Tell Harald what you changed.

## Markdown in 30 seconds

```
## Heading
A paragraph. Another sentence in the same paragraph.

A new paragraph after a blank line. **bold**, *italic*, `code`.
- a bullet
- another bullet
[link text](https://example.org)
![description](picture.jpg "caption")
```

Maths works in text with `$E = \hbar \omega$`; display equations with `$$ … $$`.
