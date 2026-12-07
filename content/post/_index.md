---
title: Latest News
type: landing

# News page with filter buttons (Kit block `portfolio`). Each button shows the
# posts carrying that tag; the tags are defined in data/news_tags.yaml and
# every post has exactly one of them (checked by scripts/check_posts.py).
#
# Plain listing without buttons instead: delete `type: landing` and the
# `sections` block and use the lines at the bottom of this file.
sections:
  - block: portfolio
    content:
      title: Latest News
      subtitle: ''
      count: 0                    # per button; 0 = all posts
      filters:
        folders:
          - post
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
      columns: 3                  # 2 | 3 | 4 cards per row
      animations: false           # true: cards fade in while scrolling
      status_badge:
        enable: false

# Plain listing alternative (remove `type: landing` and `sections` above):
# view: article-grid            # article-grid | card-grid | card | date-title-summary
# columns: 3
# fill_image: true
# show_read_time: false
---
