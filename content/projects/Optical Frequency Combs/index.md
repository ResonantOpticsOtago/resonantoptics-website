---
date: 2023-02-22 23:31:12+13:00
draft: false
external_link: ''
image:
  caption: more than 160 comb lines in the telecom c-band
  focal_point: Right
  preview_only: true
slides: ''
summary: High quality resonators can enhance Lasers and generate optical Frequency
  Combs
tags: []
title: Optical Frequency combs
url_code: ''
url_dataset: ''
url_pdf: ''
url_poster: ''
url_slides: ''
url_video: ''
---
## Electro-optic dual frequency combs
{{< figure src="xCutComb.png" >}}
In a dual frequency comb, two frequency combs with slightly different spacing are used. If the combs originate from the same resonator, their relative stability can be extremely good in the sub mHz regime. We have realised this in our [**Communication Physics** (2023)](../../publication/lambert-microresonator-based-2023) publication. The basic idea stems from our prior work on Electro-optic frequency combs.



## Electro-optic frequency combs
{{< figure src="spectrum.png" >}}
Whereas a laser is a source of exactly one precise defined frequency, a frequency comb has hundreds of such well defined frequencies with a precise spacing between the individual lines. Commonly such combs are generated through the use of a third order (Kerr) nonlinearity. Second order nonlinearities can be much stronger and we are studying the comb generation in a second order nonlinear crystal, such as Lithium Niobate. The trick is that we send both an optical as well as a microwave signal into the crystal and if everything is perfectly resonant a comb will be formed. We published this in [**Nature** (2019)](../../publication/rueda-resonant-2019) and some [News](../../post/nature2019/).


## Narrow linewidth lasers
High quality resonators can be used to reduce the linewidth of fibre lasers. We have shown that by just placing a WGM resonator within the loop of a fibre laser, the linewidth can be reduced to sub kHz.
{{< figure src="fibreLaser.jpg" >}}
Standard fiber ring lasers are cheap, but suffer from unstable lasing behavior and a relative large linewidth. Utilizing a millimeter sized diamond turned CaF2 WGM resonator as a passive filtering element in an erbium-doped fiber ring laser we achieve single mode lasing. This system sustains single mode lasing without the usage of active stabilization techniques which we characterized with a three-cornered-hat measurement to have a linewidth below 13kHz, [Optics Letters (2010)](../../publication/sprenger-caf-2-2010). These measurements were limited by the reference lasers used. Currently we have build an identical WGM system and together with a commercial system have measures the relative frequency stability to be below a 700Hz and [Optics Express (2014)](../../publication/collodo-sub-khz-2014). 

<!-- Publications tagged "frequency-combs" (topic tags: data/news_tags.yaml; set per paper in
     content/publication/<key>/index.md or as a tag in Zotero). Options:
     count="10" (0 = all, default) | view="citation" (default), "card" or "date-title-summary" |
     sort="newest" or "oldest" | featured="first" or "only" | title="Publications" (title="" for none).
     To show the publications below the news, move this shortcode under the news one. -->
{{< pubs tag="frequency-combs" >}}

<!-- News posts tagged "frequency-combs" (tags: data/news_tags.yaml). Options:
     count="6" (0 = all) | view="list" or "cards" | columns="2" | title="Related news" (title="" for none).
     Nothing is shown while no post carries the tag. -->
{{< news tag="frequency-combs" count="6" view="list" >}}
