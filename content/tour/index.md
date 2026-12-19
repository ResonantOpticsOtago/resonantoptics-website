---
title: Tour
date: 2022-10-24
type: landing

# A visual tour through the group's projects.
sections:
  - block: hero
    content:
      eyebrow: Resonant Optics
      title: 👋 Welcome to the group
      text: Take a look at what we're working on…
      media:
        src: Group2025.jpg
        alt: The Resonant Optics group in June 2026
      primary_action:
        text: Join us
        url: /contact/
        icon: hero/academic-cap
      secondary_action:
        text: Our projects
        url: /projects/
    design:
      alignment: center
      size: large
  - block: gallery
    content:
      title: Our projects
      items:
        - src: CubeSat.png
          title: Photonic Radiometers
          caption: Quantum-technology-inspired photonic radiometers for climate gas monitoring
          link: /projects/photonic-radiometers/
        - src: OpticalFrequencyCombs.png
          title: Optical Frequency Combs
          caption: Exploring electro-optic and Kerr-nonlinearity based optical frequency combs
          link: /projects/optical-frequency-combs/
        - src: Exceptional.png
          title: Non-Hermitian physics and magnons
          caption: Exceptional points in coupled magnon–photon systems
          link: /projects/magnon-polaritons/
        - src: PhotoMontage.png
          title: Nonlinear Quantum Optics
          caption: Resonantly enhanced nonlinear and quantum optics
          link: /projects/nonlinear-and-quantum-optics/
        - src: THzPhotonicMolecules.jpg
          title: THz resonators
          caption: Resonators for the terahertz domain
          link: /projects/thzdomain/
    design:
      layout: masonry
      columns: 3
      lightbox: true
      caption_position: overlay
  # Group photos, newest first. The files are in assets/media/ and named
  # "<year> - <month> - ...". To add one: copy the photo there and add three
  # lines here. Layout alternatives: `layout: masonry | grid | carousel`,
  # `columns: 1 | 2 | 3`, `lightbox: true | false`,
  # `caption_position: overlay | below`.
  - block: gallery
    content:
      title: Group photos
      items:
        - src: "2026 - Sept Group Photo.jpeg"
          title: The group in September 2026
          caption: Resonant Optics group, September 2026
        - src: "2026 - June Group Photo.jpg"
          title: The group in June 2026
          caption: Resonant Optics group, June 2026
        - src: "2024 - Aug Group.jpeg"
          title: The group in August 2024
          caption: Resonant Optics group, August 2024
        - src: "2023 - Jun - Group Photo.jpg"
          title: The group in June 2023
          caption: Resonant Optics group, June 2023
        - src: "2021 - Nov - Group Photo.jpeg"
          title: The group in November 2021
          caption: Resonant Optics group, November 2021
        - src: "2020 - Nov - Group2020.jpg"
          title: The group in November 2020
          caption: Resonant Optics group, November 2020
        - src: "2018 - Aug - Group Photo.JPG"
          title: The group in August 2018
          caption: Resonant Optics group, August 2018
        - src: "2016 - Oct - Group DSCF9386.JPG"
          title: The group in October 2016
          caption: Resonant Optics group, October 2016
        - src: "2014 - June - Group DSC_7752.JPG"
          title: The group in June 2014
          caption: Resonant Optics group, Max Planck Institute for the Science of Light, Erlangen, Germany, June 2014
        # Near-duplicates of photos above, left out; uncomment to show them:
        # - src: "2014 - Group - DSC_7724.JPG"
        #   title: The group in 2014
        #   caption: Resonant Optics group, 2014
        # - src: "2016 - Oct - Group DSCF9389.JPG"
        #   title: The group in October 2016
        #   caption: Resonant Optics group, October 2016
        # - src: "2018 - Aug - Group2018-Aug.JPG"
        #   title: The group in August 2018
        #   caption: Resonant Optics group, August 2018
    design:
      layout: carousel
      columns: 2
      lightbox: true
      caption_position: below
---
