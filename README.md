<p align="center">
  <img src="public/images/hero-cutout.png" alt="Liberty Madison" width="320">
</p>

<h1 align="center">Liberty Madison</h1>

<p align="center">
  <strong>Tech · Press · PropTech</strong><br>
  The official website of Liberty Madison (<a href="https://instagram.com/libertymadison">@libertymadison</a>)
</p>

<p align="center">
  <a href="https://instagram.com/libertymadison">Instagram</a> &nbsp;&middot;&nbsp;
  <a href="https://x.com/libertymadison">X / Twitter</a> &nbsp;&middot;&nbsp;
  <a href="https://youtube.com/LibertyMadison">YouTube</a> &nbsp;&middot;&nbsp;
  <a href="https://linkedin.com/in/libertymadison">LinkedIn</a> &nbsp;&middot;&nbsp;
  <a href="https://tiktok.com/@libertymadison">TikTok</a> &nbsp;&middot;&nbsp;
  <a href="https://libertymadison.com/">Website</a>
</p>

---

## About

Liberty Madison is #ThatTechGirl — dubbed the Oprah of Silicon Valley by tech legend Tim Draper. As a tech journalist, host, and founder, she brings technology to life for millennials and beyond. Founder of the Podcast Press Association and The Proptech House (the first PropTech event at SXSW), Liberty is redefining what tech leadership looks like — one authentic moment at a time.

This is her official website — a premium, single-page experience featuring her projects, speaking engagements, social links, and an immersive soundtrack.

## Features

- Dark luxury aesthetic with electric blue and gold accents and smooth scroll-reveal animations
- Looping background music with mute toggle (plays after the branded loading screen)
- Responsive design optimized for mobile, tablet, and desktop
- Curated project hub for Podcast Press Association, The Proptech House, Culture House, and more
- Custom cursor effects on desktop
- Lightweight — zero frameworks, pure HTML/CSS/JS served by Express

## Getting Started

### Prerequisites

- [Node.js](https://nodejs.org/) v16 or newer

### Install & Run

```bash
npm install
npm start
```

The site will be live at **http://localhost:31004**. Set the `PORT` environment variable to change it.

## Project Structure

```
.
├── server.js              # Express server (serves public/)
├── package.json
├── public/
│   ├── index.html         # Main page — all text and links live here
│   ├── styles.css         # All styling
│   ├── script.js          # Animations, music control, interactions
│   ├── favicon.svg        # Microphone favicon
│   ├── audio/             # Background music (.mp3)
│   └── images/            # Hero cutout, about photo, OG image
```

## How to Update Content

All visible text and links are in **`public/index.html`**. Open that single file to change anything.

### Updating Links

Every external link is a standard `<a href="...">` tag. Search for the current URL and replace it:

| What | Search for | Section |
|---|---|---|
| Instagram | `instagram.com/libertymadison` | Connect, Mobile Menu, Footer |
| X / Twitter | `x.com/libertymadison` | Connect, Mobile Menu, Footer |
| YouTube | `youtube.com/LibertyMadison` | Connect, Mobile Menu, Footer |
| LinkedIn | `linkedin.com/in/libertymadison` | Connect, Mobile Menu, Footer |
| TikTok | `tiktok.com/@libertymadison` | Connect, Mobile Menu, Footer |
| Podcast Press Association | `podcastpress.org` | Explore |
| The Proptech House | `libertymadison.com/proptech-house` | Explore |
| Culture House | `libertymadison.com/culture-house` | Explore |
| Book Liberty | `libertymadison.com/speaking` | Explore, About |
| Line Dancing | `libertymadison.com/line-dancing` | Explore |
| Contact | `libertymadison.com/contact` | Explore |

### Updating Text

Key text locations in `index.html`:

| Content | Where to look |
|---|---|
| Page title & SEO | `<title>` and `<meta>` tags in `<head>` |
| Hero headline | `<span class="hero__line">` elements |
| Hero tagline | `<p class="hero__tagline">` |
| Stats (15K, 6+) | `data-count` attributes on `.hero__stat-number` |
| About bio | `<div class="about__bio">` paragraphs |
| Section titles | `<h2 class="section__title">` elements |
| Link card titles & descriptions | `.link-card__title` and `.link-card__desc` |
| Footer tagline | `.footer__copy` |
| Quote-break text | `.quote-break__content p` |

### Swapping Images

Replace files in `public/images/` with new ones **using the same filenames**. Recommended sizes:

| Image | Recommended |
|---|---|
| `hero-cutout.png` | 900px wide, transparent PNG |
| `libertymadison-9.jpg` (about) | 800x1000+ (portrait) |
| `og-image.png` | 1280x720 |

### Changing the Music

Replace `public/audio/tech-and-twang.mp3` with a new `.mp3` file. If the filename changes, update the `<source src="...">` in `index.html`.

## Ready-Made Prompts

Copy-paste these into Cursor or any AI assistant to quickly update the site:

---

**Update the About section bio:**
> Open `public/index.html`. In the About section (look for `<div class="about__bio">`), rewrite the paragraphs to say: [YOUR NEW BIO HERE]. Keep the same HTML structure — `<p class="reveal">` tags with the last one being a short punchy tagline. Keep key brand names in italics with the `<em>` tag.

---

**Add a new link card to the Explore section:**
> Open `public/index.html`. In the Explore section (look for `<div class="explore__grid">`), add a new link card after the last one. Use this as the template: URL is [URL], title is [TITLE], description is [DESCRIPTION]. Use the Font Awesome icon class `[ICON CLASS]`. Match the existing `link-card` structure exactly.

---

**Update an existing link URL:**
> Open `public/index.html`. Find every instance of `[OLD URL]` and replace it with `[NEW URL]`. This link appears in multiple sections so make sure to replace all occurrences.

---

**Change the hero stats:**
> Open `public/index.html`. In the hero section, find the `.hero__stat-number` spans. Change `data-count="15000"` to `data-count="[NUMBER]"` and update the suffix/label if needed. Do the same for the other stats.

---

**Swap out the background music:**
> Replace the file at `public/audio/tech-and-twang.mp3` with the new `.mp3` file. If the filename is different, open `public/index.html` and update the `<source src="audio/...">` inside the `<audio id="theme-song">` element.

---

**Add a new social platform to Connect:**
> Open `public/index.html`. In the Connect section (look for `<div class="connect__grid">`), add a new connect card. Also add the same link to the mobile menu socials (`<div class="mobile-menu__socials">`) and the footer socials (`<div class="footer__socials">`). Use the Font Awesome icon for the platform.

---

**Change the page title and SEO metadata:**
> Open `public/index.html`. Update the `<title>` tag and the `<meta name="description">`, `<meta property="og:title">`, `<meta property="og:description">`, and `<meta property="og:image">` tags in the `<head>` section.

---

**Update the signature quote:**
> Open `public/index.html`. Find the quote-break section (look for `<section class="quote-break">`). Update the `<p>` tag inside `.quote-break__content` with the new quote.

---

## License

All rights reserved. This site and its contents are the property of Liberty Madison.
