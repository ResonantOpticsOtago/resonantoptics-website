---
date: 2004-05-01 12:00:00+12:00
draft: false
external_link: ''
image:
  caption: ''
  focal_point: Right
  preview_only: true
slides: ''
summary: Ray chaos in deformed microcavities decides where the light comes out.
tags: []
title: Wave Chaos
url_code: ''
url_dataset: ''
url_pdf: ''
url_poster: ''
url_slides: ''
url_video: ''
---
{{< figure src="featured.png" title="Rays in a quadrupole-deformed disc (left) and their surface of section (right). Islands are stable motion, the scattered dots are a single chaotic ray." >}}

<!-- NOTE: this page is a first draft written from the abstracts of the papers below. -->

## Light in a deformed disc

A perfectly round dielectric disc traps light by total internal reflection in whispering gallery modes: a ray circles along the rim and hits the boundary always under the same angle. Such a resonator has a very high quality factor, but it emits its light equally in all directions and only very weakly.

Deform the disc a little, and the angle of incidence is no longer conserved. The ray motion becomes *partially chaotic*: some rays still move regularly, others wander through large parts of the resonator until they hit the boundary below the critical angle and refract out. The resonator is then an open **billiard**, and its optical modes are the wave counterpart of a classically chaotic system, the subject of wave chaos (or quantum chaos). These *asymmetric resonant cavities* were the topic of Harald's PhD with A. Douglas Stone at Yale University.

## Reading the surface of section

The tool to sort this out is the **surface of section**. Instead of following a ray through the resonator, one records every reflection as one dot: where on the boundary it happens (φ) and under which angle (sin χ). Regular motion shows up as closed curves and *islands* around stable periodic orbits, chaotic motion as a *sea* of scattered dots, and for a generic shape both coexist (a mixed phase space). The critical angle for total internal reflection is a horizontal line in this picture: a ray that drops below it leaves the resonator.

{{< app file="apps/billiard-surface-of-section.html" text="Try it: interactive billiard and surface of section" >}}
<!-- The button above appears once the file static/apps/billiard-surface-of-section.html exists.
     Options: mode="button" (default) | mode="link" (plain link) | mode="embed" height="720" (app shown inside this page). -->

## What the ray picture explains

* **Where the light comes out.** Polymer microlasers of nearly the same shape (ellipse, quadrupole, hexadecapole) emit in dramatically different directions. The differences follow from the ray dynamics of each shape: the geometry of the *unstable manifolds* of short periodic orbits decides the far-field pattern, and strongly chaotic ray motion turns out to be compatible with highly directional emission {{< cite page="/publication/schwefel-dramatic-2004" view="inline" >}}.
* **Scarred modes and Fresnel filtering.** In GaN microlasers the lasing modes are concentrated on unstable three-bounce periodic orbits (they are *scarred*), yet they emit in directions that Snell's law does not predict for these orbits. The reason is that a beam of finite angular spread hitting the boundary at the critical angle is filtered by the Fresnel coefficients {{< cite page="/publication/rex-fresnel-2002" view="inline" >}}.
* **Modes on stable orbits.** Modes localised on stable periodic ray orbits can be constructed in the short-wavelength limit by a Gaussian-optical approach; they coexist with the irregularly spaced chaotic modes {{< cite page="/publication/tureci-gaussian-optical-2002" view="inline" >}}.
* **Out of the plane.** A dielectric rod also supports spiral resonances that travel along its axis; for these the polarisation states no longer separate into TM and TE {{< cite page="/publication/schwefel-polarization-2005" view="inline" >}}.

Reviews of the field: {{< cite page="/publication/tureci-chapter-2005" view="inline" >}} and {{< cite page="/publication/schwefel-progress-2005" view="inline" >}}.

## Numerical methods

Chaotic resonators have no analytic solutions, so much of the work is numerical: an efficient Fredholm formulation of the billiard problem that finds a range of eigenvalues with two diagonalisations {{< cite page="/publication/tureci-efficient-2007" view="inline" >}}, a multipole method for the resonances of many dielectric discs {{< cite page="/publication/schwefel-improved-2009" view="inline" >}}, and a fast root search for the boundary element method {{< cite page="/publication/zou-quick-2011" view="inline" >}}.

## Where it shows up today

We do not work on wave chaos directly at the moment, but its ideas keep coming back in our resonators. A small scatterer near the rim of a THz disc makes it emit directionally without destroying its quality factor {{< cite page="/publication/preu-directional-2013" view="inline" >}}, chaotic cavity lasers give light with low spatial coherence for speckle-free imaging {{< cite page="/publication/schwefel-chaotic-2015" view="inline" >}}, and the field distribution inside a microdisc can now be made visible directly {{< cite page="/publication/lambert-visualising-2021" view="inline" >}}.

<!-- Publications tagged "wave-chaos" (topic tags: data/news_tags.yaml; set per paper in
     content/publication/<key>/index.md or as a tag in Zotero). Options:
     count="10" (0 = all, default) | view="citation" (default), "card" or "date-title-summary" |
     sort="newest" or "oldest" | featured="first" or "only" | title="Publications" (title="" for none). -->
{{< pubs tag="wave-chaos" >}}

<!-- News posts tagged "wave-chaos" (tags: data/news_tags.yaml). Options:
     count="6" (0 = all) | view="list" or "cards" | columns="2" | title="Related news" (title="" for none).
     Nothing is shown while no post carries the tag. -->
{{< news tag="wave-chaos" count="6" view="list" >}}
