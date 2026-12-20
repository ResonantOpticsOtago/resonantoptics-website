# Going live with the new site (one-time checklist)

State on 19 December 2026: the new site is on branch `kit`. `draft` and
`main` still hold the old site. `draft` is an ancestor of `kit`, and `main`
an ancestor of `draft`, so both merges are fast-forwards without conflicts.

## Before

- [ ] Change set 17 applied to `kit`, committed and pushed.
- [ ] The Netlify preview of `kit` looks right:
      <https://kit--draft-resonantoptics.netlify.app>. In the browser's
      developer tools (Network tab) no request goes to `fonts.googleapis.com`
      or `fonts.gstatic.com`.
- [ ] Zotero dry run reports no changes (in your Python environment):
      `python3 scripts/sync_publications.py --dry-run`
- [ ] Delete the stale sync branch (it holds a sync from before the new
      theme; the weekly job recreates it):
      `git push origin --delete auto/publications`
      If a pull request "auto/publications" is open on GitHub, close it first.

## 1. `kit` into `draft`

On GitHub: *Pull requests → New pull request*, base `draft`, compare `kit`.
Wait for the green **build** check, then *Merge pull request* (a normal merge
commit; do not squash, so that the history of `kit` stays readable).

- [ ] <https://draft-resonantoptics.netlify.app/> shows the new site (allow
      six minutes).

## 2. `draft` into `main`

*New pull request*, base `main`, compare `draft`. Green check, merge.

## 3. Build and copy

```
git switch main && git pull
scripts/publish.sh --build-only
```

- [ ] Keep a copy of the old site: rename or copy the current folder on the
      web server before overwriting it.
- [ ] Copy the **contents** of `public/` into the server folder:
      `rsync -a --delete --itemize-changes public/ /Volumes/<mounted folder>/`
      (add `--dry-run` first to see what would change; leave `--delete` out if
      the folder holds anything that is not the site).

## 4. Check the live site

- [ ] <https://resonantoptics.physics.otago.ac.nz/build-info.txt> shows the
      commit you built.
- [ ] Home, News (buttons, a post with pictures), People (a profile),
      Projects (Wave Chaos, the billiard button), Publications (search and a
      topic button), Contact, Tour.
- [ ] The search (magnifier, top right) finds "radiometer".
- [ ] An old address redirects: `/author/harald-g.-l.-schwefel/` leads to the
      profile.
- [ ] Dark and light theme (switch, top right), and one page on a phone.

## Afterwards

- [ ] Tell the group: edits go to `draft`, guide is `docs/EDITING.md`.
- [ ] Delete the branch `kit` on GitHub once `main` has it, and switch off
      its branch deploy on Netlify.
- [ ] If something is badly wrong: put the saved copy of the old site back
      on the server. Nothing on GitHub needs undoing for that.
