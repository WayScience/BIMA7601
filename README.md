# BIMA7601: Computational Foundations — Algorithms, Systems, & Reproducible Science

Course materials for **BIMA7601** (Spring 2027), University of Colorado Anschutz Medical Campus.

- **Term:** January 26 – May 13, 2027 (No class March 16 & 18 — Spring Break)
- **Schedule:** Tuesdays & Thursdays, 9:30 – 11:00 AM
- **Location:** Research 1 North (P18) – P18-1004
- **Course Director:** Gregory Way, PhD

## Quarto Design & Repository Structure

All lecture decks are authored as [Quarto](https://quarto.org/) RevealJS presentations configured globally via `_quarto.yml` and styled with `styles/bima7601.scss`:

- `lectures/lecture-##-<slug>.qmd` — Source Quarto slide decks (numbered `01`–`29` to match the Spring 2027 schedule)
- `assets/lectures/s##-<slug>/` — Figures and media for each lecture (1-to-1 with `lecture-##`)
- `_quarto.yml` — Project-wide RevealJS settings (`theme: [simple, styles/bima7601.scss]`, `slide-number: true`, `transition: fade`, `code-overflow: wrap`, `fig-align: center`, and course footer)
- `styles/bima7601.scss` — Custom SCSS styling overrides for the RevealJS theme

## Rendering & Previewing Slides

Run commands from the `BIMA7601` repository root:

```bash
# Live-reload preview in your browser while editing
quarto preview lectures/lecture-01-course-framing.qmd --to revealjs

# Render a single lecture to HTML (RevealJS) or PowerPoint
quarto render lectures/lecture-01-course-framing.qmd --to revealjs
quarto render lectures/lecture-01-course-framing.qmd --to pptx

# Render all lectures configured in _quarto.yml
quarto render
```

## How to Edit Slides & Figures

1. **Edit slide content:** Open the target `lectures/lecture-##-<slug>.qmd` file. Each `## Heading` starts a new slide.
2. **Add figures:** Save images inside the matching `assets/lectures/s##-<slug>/` folder and reference them with relative paths and `fig-alt` text:
   ```markdown
   ![](../assets/lectures/s02-version-control/git-icon.png){fig-alt="Git logo" fig-align="center" width="60%"}
   ```
3. **Use two-column layouts for text + figures:** Wrap side-by-side content in Quarto column divs:
   ```markdown
   :::: {.columns}
   ::: {.column width="58%"}
   - Bullet point 1
   - Bullet point 2
   :::

   ::: {.column width="42%"}
   ![](../assets/lectures/s02-version-control/example.png){fig-alt="Description" fig-align="center" width="100%"}
   :::
   ::::
   ```
4. **Update global styling:** Edit `styles/bima7601.scss` for colors/typography or `_quarto.yml` for project-wide RevealJS options.

## What Not to Do

- **Do not edit rendered outputs directly:** Never hand-edit `lectures/*.html` or `lectures/*_files/`—always edit the `.qmd` source and re-render.
- **Do not use absolute local paths:** Always use `../assets/lectures/s##-<slug>/...` so slides render identically on any machine and on GitHub.
- **Do not hardcode conflicting theme overrides:** Avoid overriding `theme:` inside individual `.qmd` files unless intentionally diverging from `styles/bima7601.scss`.
