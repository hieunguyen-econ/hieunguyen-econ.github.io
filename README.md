# Hieu Nguyen | Macroeconomics

This repository holds my personal website: <https://hieunguyen-econ.github.io>

You do not need to install anything. You edit files on github.com, and GitHub builds the website for you. The site is made with [Quarto](https://quarto.org), a free tool that turns text files into web pages.

## First-time setup (do this once)

1. On GitHub, open this repository and click **Settings**, then **Pages** in the left menu.
2. Under **Build and deployment**, set **Source** to **GitHub Actions**.
3. Merge the pull request that adds the website. If you merged it before step 2, open the **Actions** tab, click the latest failed run, and click **Re-run all jobs**.
4. Wait a few minutes, then open <https://hieunguyen-econ.github.io>.

Then replace the placeholders:

- [ ] Your links, in `_links.yml`
- [ ] Your headshot, `images/headshot.jpg`
- [ ] Your CV, `files/cv.pdf`
- [ ] The example paper, in `research.yml`
- [ ] The sample report, in `reports/sample-report/`

## How to edit a page on github.com

1. Click the file you want to change (see the table below).
2. Click the **pencil icon** at the top right of the file.
3. Change the text.
4. Click **Commit changes...**, write a few words about the change, and confirm. Keep "Commit directly to the `main` branch" selected.
5. Wait a few minutes and refresh the website.

| To change | Edit this file |
|---|---|
| Home page (bio, interests) | `index.qmd` |
| Email, LinkedIn, ORCID, SSRN, Google Scholar, GitHub | `_links.yml` |
| Papers | `research.yml` |
| Reports | a folder inside `reports/` |
| CV page text | `cv.qmd` |
| Contact page text | `contact.qmd` |
| Menu and footer | `_quarto.yml` |

Some files start with a block between two `---` lines. This is the page header. Keep the `---` lines, the quotation marks, and the spaces at the start of lines.

## How to add your links

Open `_links.yml` and put each link between the quotation marks:

```yaml
  linkedin: "https://www.linkedin.com/in/your-name"
```

A link left empty shows as a grey icon. Your email will be public, so choose an address you are happy to share. Write it with `[at]` instead of `@`, like this: `name [at] example.com`. Visitors see the normal address, but simple spam bots cannot read it.

## How to add a new report

1. Open `reports/_template/index.qmd`. Click the **copy icon** to copy all the text.
2. Go back to the main page of the repository. Click **Add file**, then **Create new file**.
3. In the name box, type a folder name and `index.qmd`, for example:
   `reports/2027-02-china-outlook/index.qmd`
   (Typing `/` creates the folder. Use small letters, numbers and hyphens only.)
4. Paste the template and replace the text.
5. In the template, `![Title of the figure](figure-1.png)` shows an image called `figure-1.png`. You will upload it in step 7. If you have no figure, delete that line, its source line, and the words `@fig-one` in the text.
6. Click **Commit changes...** and confirm.
7. Open your new folder. Click **Add file**, then **Upload files**. Upload the PDF, named `report.pdf`, and your chart images. Commit.

The report now appears on the Reports page, in the RSS feed, and on the Home page if it is one of the 3 newest.

Good to know:

- **Download button:** it appears only when the file named after `pdf:` is in the same folder. If the button is missing, check the file name.
- **How to cite:** this box is written for you from the title, author and date.
- **Categories:** use `Vietnam`, `China`, `ASEAN`, `Global Macro` or `FX & Rates`. You can use more than one: `[Vietnam, FX & Rates]`. Spell them the same way each time.
- **Tags:** write them on the `report-tags` line, with commas between them.
- **More figures and tables:** give each its own label, such as `#fig-two` or `#tbl-two`. Labels must start with `fig-` or `tbl-`. Numbers are added for you.
- **Footnotes:** write `[^2]` in the text and `[^2]: Your note.` on its own line.
- **Math:** write `$x_t$` inside a sentence, or `$$ ... $$` on separate lines.

To remove the sample report, open `reports/sample-report/`, click the **...** menu at the top right, and choose **Delete directory**.

## How to add a paper

1. Open `research.yml` and click the pencil icon.
2. Copy this block to the end of the file and fill it in:

```yaml
- section: "Working Papers"
  title: "Title of the Paper"
  date-shown: "March 2027"
  coauthors: ["First Co-author", "Second Co-author"]
  venue: "Under review"
  abstract: |
    Write the abstract here. Each line starts with four spaces.
  pdf: "files/my-paper.pdf"
  ssrn: "https://papers.ssrn.com/..."
  slides: "files/my-slides.pdf"
```

3. `section` must be `Working Papers`, `Publications` or `Work in Progress`.
4. Delete any line you do not need. For example, with no `slides` line there is no Slides button.
5. Upload PDFs to the `files` folder with **Add file**, then **Upload files**.

Papers appear in the same order as in the file. To remove the example paper, delete its block, from `- section: "Working Papers"` to `example: true`. Keep the line `- section: "KEEP"` above it: the site needs it when there are no papers.

## How to replace the CV and the headshot

The new file must have **exactly the same name** as the old one.

- **CV:** name your file `cv.pdf`. Open the `files` folder, click **Add file**, then **Upload files**, choose it, and commit.
- **Headshot:** name your photo `headshot.jpg`. A square photo of about 800 x 800 pixels works best. Upload it to the `images` folder in the same way.

If you still see the old file, refresh the page with Ctrl+Shift+R (Cmd+Shift+R on a Mac).

## If something goes wrong

Open the **Actions** tab. A green tick means the site was published. A red cross means there was a mistake in a file. Your old website stays online, so nothing is broken for visitors.

Click the red run, then **build**, to read the error. It usually names the file and line. Common causes are a missing quotation mark or wrong spaces at the start of a line.

To undo a change, open the file, click **History**, open the last good version, and copy its text back.

## Credits

Fonts: Source Serif 4 and Source Sans 3 (SIL Open Font License, in `assets/fonts/`). Icons: Bootstrap Icons (MIT) and Simple Icons (CC0).
