---
authors:
- mallika-irene-suresh
- harald-g.-l.-schwefel
date: 2025-09-04 11:00:16+13:00
draft: false
external_link: ''
image:
  caption: ''
  focal_point: ''
  preview_only: true
slides: ''
summary: Photonic Radiometers for Ozone detection from Space
tags: []
title: Photonic Radiometers
url_code: ''
url_dataset: ''
url_pdf: ''
url_poster: ''
url_slides: ''
url_video: ''
---
{{< figure src="OzoneHole2.png" title="Ozone Hole on 20th September 2022">}}

## Update September 2025
We are excited that our proposal *Building critical capability for space-based climate monitoring with next generation photonics* has been awarded $10,525,544 through the [MBIE Endeavour Program](https://www.mbie.govt.nz/science-and-technology/science-and-innovation/funding-information-and-opportunities/investment-funds/endeavour-fund/research-programmes-successful-proposals) -- see more [here](../../post/2025_09_MBIE_Program)


## Background
The Antarctic ozone hole is close to New Zealand and has been remarkably large in six of the last nine years. It has significant impact on the environment through global weather patterns and our ability to forecast weather and future climates. 


## Current measurements
The current method of measuring the global ozone distribution uses a radiometer on a NASA satellite, the [MLS on Aura](https://mls.jpl.nasa.gov/eos-aura-mls/). It detects the very faint (thermal) “glow” of climate gases in the microwave domain, uniquely allowing data acquisition at night-time and in the Antarctic polar winter when the annual Ozone hole forms. 
This satellite burns up in 2026 and no follow-up has been funded due to the prohibitive costs of replacement missions.
{{< figure src="Limb.png" title="Current detection scheme for Climate Gases" caption="A satellite, the [MLS instrument on the NASA's AURA](https://mls.jpl.nasa.gov/eos-aura-mls/) flies around the earth and has a sensitive detector pointed that picks up microwave radiation around 100-700 GHz. From the spectrum one can infer the distribution of various climate gasses, including ozone." >}}

A new article accepted (March 2025) for the American Met Society Bulletin titled *“The Imminent Data Desert: The Future of Stratospheric Monitoring in a Rapidly Changing World”* (https://journals.ametsoc.org/view/journals/bams/aop/BAMS-D-23-0281.1/BAMS-D-23-0281.1.pdf) raises alarm on loss of MLS and the need for a new mission. 

We were funded (2021-2024) through the **MBIE Endeavour** *Space-ready radiometers for climate monitoring: using light to detect thermal radiation* to work on this project together with [Atmospheric Physicist A/Prof Annika Seppälä](https://blogs.otago.ac.nz/atmosphere/) with an exciting group of further collaborators. With future funding we plan to get our results space borne!



## Photonic Radiometer approach
We will develop and build a new class of radiometers that converts low-energy microwave radiation into the optical regime where detection is easier. Being cheaper, compact, energy-efficient, and less sensitive to noise, they will be able to be deployed on a low-cost CubeSat. 

This is based on our previous idea of nonlinear frequency conversion. Whispering gallery mode resonators allow the tight confinement of both THz and optical radiation. With high quality confinement, the electro-magnetic field strength can get large enough that within a nonlinear material both wavelength can interact. We have proposed to use such a triple resonant system for sensitive detection of microwave and THz radiation [Phys. Rev. A. (2009)]({{< ref "../publication/strekalov-microwave-2009" >}}). We have furthermore shown theoretically and experimentally that the sensitivity can be so high that such systems could be used to detect the cosmic microwave background or be used for studying the temperature in the upper atmosphere [Optica (2018)]({{< ref "../publication/santamaria-botello-sensitivity-2018" >}}).

We have recently demonstrated the nonlinear optical upconversion of multiple THz channels at frequencies of interest for atmospheric gas monitoring. [Optics Express (2025)](../../publication/suresh-multichannel-2025)

<!-- Publications tagged "radiometer" (topic tags: data/news_tags.yaml; set per paper in
     content/publication/<key>/index.md or as a tag in Zotero). Options:
     count="10" (0 = all, default) | view="citation" (default), "card" or "date-title-summary" |
     sort="newest" or "oldest" | featured="first" or "only" | title="Publications" (title="" for none).
     To show the publications below the news, move this shortcode under the news one. -->
{{< pubs tag="radiometer" >}}

<!-- News posts tagged "radiometer" (tags: data/news_tags.yaml). Options:
     count="6" (0 = all) | view="list" or "cards" | columns="2" | title="Related news" (title="" for none).
     Nothing is shown while no post carries the tag. -->
{{< news tag="radiometer" count="6" view="list" >}}
