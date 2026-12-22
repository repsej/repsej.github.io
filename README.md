# Portfolio

Source for Jesper Rasmussen's portfolio, built with Jekyll and hand-written CSS. All page copy is in Markdown.

## Preview locally

Requires Ruby 3.4. On macOS, install it with `brew install ruby@3.4`, then:

```sh
export PATH="/opt/homebrew/opt/ruby@3.4/bin:$PATH"
bundle install
bundle exec jekyll serve --livereload
```

The site runs at <http://localhost:4000>.

## CV

The CV PDF is generated, never edited by hand. `/cv/` is a plain page built from the site's own content (see the comment at the top of `_layouts/cv.html` for which file feeds which section). After every build, including `jekyll serve` rebuilds, `_plugins/pdfs.rb` prints it to `assets/jesper-rasmussen-cv.pdf` with headless Chrome (`scripts/build-pdfs.sh`). To add something to the CV, add it to the site.

The FFCAI article (`/ffcai/`) is unlisted: it is not in the nav, the sitemap or search engines (`noindex: true` in its front matter), and is only linked from the FFCAI project page. It is printed the same way, to `assets/ffcai.pdf`. It is printed twice: `scripts/pdf-pages.py` reads which page each section landed on, and the second print puts those page numbers in the contents list. Printed pages are A4 with a running header (page title and name, set in `_includes/head.html`) and page numbers. Its print styles are in the print section of `assets/css/main.css`: video clips print as their poster image, and lines marked `.screen-only` are left out.

## Edit content

| To change | Edit |
|---|---|
| Homepage (hero text and buttons, credits, testimonials) and CV highlights (`proof`) | front matter in `index.md`; section text below it |
| About, Expertise, Contact | `about.md`, `expertise.md`, `contact.md` |
| Intro text on Experience or Projects | `experience.md`, `projects.md` |
| Employers | `_experience/*.md` |
| Projects | `_projects/*.md` |
| Site name, job title, search description | `_config.yml` |

Values in front matter can use inline Markdown, so a link can be written as `value: "[My profile](https://example.com)"`.

## Add a project

Add a Markdown file to `_projects/`. The filename becomes the URL, so `my-game.md` is published at `/projects/my-game/`.

```yaml
---
title: My Game
description: One sentence on the project and your contribution.
order: 1
featured: true
role: Your role
studio: Studio name
year: 2026
platforms: PC, PS5
technology: C++, Vulkan
screenshots:
  - file: /assets/images/projects/my-game/screenshot.jpg
    alt: Describe what the screenshot shows
  - file: /assets/images/projects/my-game/clip.gif
    thumb: /assets/images/projects/my-game/clip-still.jpg
    alt: Describe what the clip shows
---
```

The page shows the first entry in `screenshots` as a small thumbnail. Clicking it opens a viewer where you can browse them all. They can be images or GIFs. `thumb` is optional: use a still image for large GIFs, so the GIF only loads when it's opened and the thumbnail gets a play icon. When a link is shared, every page uses the same card, `assets/images/about/share.jpg` (set in `_config.yml`).

A link to an image file in any page's text also opens in the viewer, one image at a time: `[Camping](/assets/images/about/meCamping.jpg)`.

Short looping MP4 clips go in `assets/clips/` and are listed under `clips:` in a project page's front matter, each with `file`, `caption` and optional `poster`. YouTube videos use `{% include video.html id="..." title="..." %}`, which loads the player only on click.

A web game in the site (like `jotun-sword/`, a plain folder Jekyll copies unchanged) can play in its project page: set `game:` in the front matter with `title`, `url`, `poster` and optional `actions` (button links), and put `{% include game.html game=page.game %}` in the text. The game loads only on click; on touch screens the poster links to the game's own page instead.

`order` sets the position in project lists, lowest first; the main list is sorted newest first by starting year. `side_project: true` moves a project to the separate "Side Quests" list at the bottom of `/projects/`. `featured: true` also shows the project on the homepage. Fields you leave out are hidden, except that lists expect `studio` and `year`. Write the case study below the front matter.

## Add an employer

Add a Markdown file to `_experience/` with `employer`, `order`, `period` and `job_title` in the front matter, and describe the work below it. `order` sets the position, lowest first. Use it to list employers newest first once dates are in.

## Save the experience page as a PDF

Open `/experience/` in a browser and print it to PDF. Print styles remove the navigation and switch to black on white. In Chrome, turn off "Headers and footers" in the print dialog.

## Deploy

Pushing to `main` builds and deploys the site through GitHub Actions (`.github/workflows/pages.yml`). This requires the repository's Pages source to be set to "GitHub Actions".
