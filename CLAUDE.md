# Guide for Claude sessions

Personal academic website of Hieu Nguyen, a macroeconomic research analyst in Ho Chi Minh City. Quarto website, published to GitHub Pages at https://hieunguyen-econ.github.io.

**Research focus:** the Vietnamese macroeconomy (monetary policy, exchange rates, interest rates, government bond markets), and how US and Chinese policy and geopolitical shifts affect Vietnam and other ASEAN emerging markets. Keep the bio and interests in `index.qmd`, the summary in `cv.qmd`, and the site description in both `index.qmd` and `_quarto.yml`, in line with this.

## Rules

- **Never name the owner's employer** anywhere: pages, metadata, commit messages, PDFs.
- **Never invent** data, papers, results, degrees, jobs or contact details. Use clearly marked placeholders, or ask.
- Keep the footer disclaimer in `_quarto.yml` word for word.
- The owner edits only in the GitHub web editor and installs nothing. Keep content in simple text or YAML files, and add no R, Python or npm build step.
- If you change how something is edited, update `README.md` (simple English) in the same change.

## Structure

| Path | Purpose |
|---|---|
| `_quarto.yml` | Site settings, menu, footer, theme, SEO, list of rendered files |
| `_links.yml` | Contact links. Empty value = grey "coming soon" icon |
| `index.qmd` | Home. Lists the 3 newest reports |
| `research.qmd`, `research.yml`, `_research.ejs` | Research page, its data, its template |
| `reports/index.qmd` | Report list: categories, sort, filter, RSS (`reports/index.xml`) |
| `reports/_metadata.yml` | Settings shared by all reports |
| `reports/_template/index.qmd` | Template to copy for a new report (not rendered) |
| `reports/<YYYY-MM-topic>/index.qmd` | One folder per report, with its images and PDF |
| `cv.qmd`, `contact.qmd`, `404.qmd` | Other pages |
| `_lua/profile-links.lua` | `{{< profile-links >}}` and `{{< email-address >}}` shortcodes |
| `_lua/email.js` | Rebuilds the hidden email address in the browser |
| `_lua/report.lua` | Adds the Download PDF button and tags to reports |
| `assets/base.scss`, `light.scss`, `dark.scss` | Design rules; colors for each mode |
| `assets/fonts.css`, `assets/fonts/` | Self-hosted fonts |
| `images/og-default.png` | Link preview image, 1200 x 630 |
| `.github/workflows/publish.yml` | Build on pull requests; build and deploy on push to `main` |

## Conventions and pitfalls

- **Reports:** start from the template. Main categories: Vietnam, China, ASEAN, Global Macro, FX & Rates. Key takeaways: 3 to 5 bullets. Always keep a Data sources section and a source note under each figure and table.
- **"How to cite"** is Quarto's citation appendix, renamed in `reports/_metadata.yml`. Do not write it by hand.
- **Report tags** use the custom key `report-tags` (one string). Quarto's own `tags` must be a list, which the report list prints without spaces.
- **Papers** use `date-shown`, not `date`. Quarto parses `date` and shows "Invalid Date" for free text.
- The `KEEP` entry in `research.yml` is hidden. Without it, an empty file breaks the build.
- **Links** are under `contact-links`. The key `profile` is reserved by Quarto.
- **Email** is hidden from spam bots. Write it with `[at]` in `_links.yml`, and never put the plain address in any file, commit message or pull request.
- **`description`** feeds search results, link previews and the report list. CSS hides it on the page itself.
- `author` is set in each report, not globally, or every page would show an author line.
- A report's first figure becomes its link preview image. Set `image:` in its header to override this.
- The sample report and the example paper are placeholders. The sample report is `noindex`. Do not copy that setting to real reports.
- Design: serif headings, one navy accent (`$navy`), no other decorative colors. Check light, dark and 375px mobile.

## Check your work

Use the Quarto version pinned in `publish.yml`:

```bash
quarto render
```

It must finish without errors or warnings. Then look at the changed pages in `_site/`, which is not committed.
