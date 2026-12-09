---
title: Latest News
type: landing

# News page: picture cards with the date on each card and filter buttons by
# type (site block `news-list`, documented at the top of
# layouts/_partials/hbx/blocks/news-list/block.html). The button tags are the
# type tags of data/news_tags.yaml; every post has exactly one of them
# (scripts/check_posts.py checks both). A button can be linked to directly,
# e.g. /post/#funding.
#
# Alternatives:
#  - the Kit's `portfolio` block (smaller cards, no date): change
#    `block: news-list` to `block: portfolio`, `count`/`buttons` stay, and use
#    `design: {columns: 3}` only;
#  - a plain listing without buttons: delete `type: landing` and the
#    `sections` block and use the lines at the bottom of this file.
sections:
  - block: news-list
    content:
      title: Latest News
      text: ''
      folders:
        - post
      count: 0                    # 0 = all posts
      default_button_index: 0     # which button is active on arrival (0 = All)
      buttons:
        - name: All
          tag: '*'
        - name: Funding
          tag: funding
        - name: Publications
          tag: publications
        - name: Conferences
          tag: conferences
        - name: Awards
          tag: awards
        - name: Group
          tag: group
        - name: Outreach
          tag: outreach
    design:
      columns: 3                  # 1 | 2 | 3 | 4 cards per row
      date_position: badge        # badge (label on the picture) | footer (next to the author; hidden on phones) | both | none
      show_counts: true           # number of posts on each button
      fill_image: true            # false: whole picture, letterboxed
      show_read_time: false
      show_read_more: false
      spacing:
        padding: ['1rem', 0, '3rem', 0]   # space above/below the section: top, right, bottom, left

# Plain listing alternative (remove `type: landing` and `sections` above):
# view: article-grid            # article-grid | card-grid | card | date-title-summary
# columns: 3
# fill_image: true
# show_date: true
# show_read_time: false
---
