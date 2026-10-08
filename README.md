# Reproducible topic-modelling tutorial

This folder contains the materials for the Japanese topic-modelling tutorial accompanying *Mapping Psychological Knowledge Beyond English: Methodological Innovation for Literature Review*. The tutorial demonstrates the paper's computational workflow with structural topic modelling (STM).

The J-STAGE records analysed in the paper are not included, because permission to redistribute their titles and abstracts has not been established. The supplied records are entirely synthetic, so the results are illustrations rather than a numerical replication of the paper.

**Just want to read the tutorial?** Open `topic_modelling_tutorial.html` in a web browser. No R is needed.

## Quick start: run the tutorial yourself

**You need:** R 4.6.1 (the version used to record the package versions). You can use [Positron](https://positron.posit.co/) to run the tutorial. MeCab is optional: if the Japanese tokeniser is not installed, the tutorial uses the saved tokens in `data/`. Rendering also requires Pandoc; the `rmarkdown` package must be able to find it.

1. **Get the whole folder.** Keep the folder structure unchanged, including hidden files such as `.Rprofile`, which activates the package environment when R starts in this folder.
2. **Open the folder in Positron.** Choose **File → Open Folder** and select `Tutorial` itself—the folder containing `renv.lock` and `topic_modelling_tutorial.Rmd`. Start a new R session using R 4.6.1. If an R session is already running, restart it after opening the folder. Positron uses the folder as the project; you do not need to open `Tutorial.Rproj`.
3. **Check the working folder.** Run these commands in the R console:

   ```r
   getwd()
   file.exists("renv.lock")
   ```

   The first command should show the path to `Tutorial`, and the second should return `TRUE`. If it returns `FALSE`, reopen the correct folder and restart R. If you use R without Positron, set `Tutorial` as the working directory before starting the workflow.
4. **Install the packages, once.** In the same R console, run:

   ```r
   renv::restore()
   ```

   If R reports that `renv` is not installed, run `install.packages("renv")` first. `renv` lists the packages it will install (more than 100, including their dependencies) and asks `Do you want to proceed? [Y/n]`. Type `Y`.

   If you see `This project does not contain a lockfile`, repeat step 3. The supplied folder already contains `renv.lock`; you do not need to create a new one with `renv::snapshot()`.

5. **Render the tutorial.** Run this in the R console:

   ```r
   rmarkdown::render("topic_modelling_tutorial.Rmd")
   ```

6. **Check the result.** The first table in the rendered file shows which tokeniser was used. Either result is fine: "RcppMeCab (live)" or "saved tokens". Your outputs appear in `outputs/`, and the rendered HTML appears next to the Rmd file. On a recent laptop, rendering took under a minute in our validation run.

That is all that is required. Everything below is for optional extras.


## Optional extras

### Settings

You can change three settings by setting an environment variable in the same R session before rendering, for example:

```r
Sys.setenv(RUN_STABILITY_CHECK = "false")
rmarkdown::render("topic_modelling_tutorial.Rmd")
```

| Variable | Default | Effect |
|---|---|---|
| `USE_SAVED_TOKENS` | `false` | Use the supplied tokens even when RcppMeCab is available. |
| `RUN_STABILITY_CHECK` | `true` | Set to `false` to skip the additional checks across ten held-out splits. |
| `RUN_GOOGLE_TRANSLATE` | `false` | Set to `true` to rerun machine translation; this requires internet access. |


### Tokenising your own Japanese text

The supplied saved tokens work only with the supplied synthetic data. To tokenize different Japanese text, install MeCab with a Japanese dictionary and then install RcppMeCab with its Japanese profile:

```r
Sys.setenv(MECAB_LANG = "ja")
renv::install("RcppMeCab@0.0.1.7", type = "source", rebuild = TRUE)
```

Restart R after installation. The tutorial checks the installation by confirming that `研究参加調査` is split into the complete words `研究`, `参加`, and `調査`.

### Using other data

The input CSV must contain these columns in this order: `Title`, `DOI`, `Additional_Info`, `Abstract`, `Authors`, `Year`, and `Source_File`. The tutorial explains the remaining checks and preprocessing decisions.

## Reference

### Contents

| File | Purpose |
|---|---|
| `Tutorial.Rproj` | Optional project settings file; not needed when opening the folder in Positron. |
| `topic_modelling_tutorial.Rmd` | Executable tutorial with explanations and annotated R code. |
| `topic_modelling_tutorial.html` | Pre-rendered tutorial for readers who do not want to run the code. |
| `data/sample_data.csv` | Synthetic Japanese titles and abstracts in the same seven-column structure as the research data. |
| `data/sample_translations.csv` | Saved English translations of the topic summaries. |
| `data/sample_tokens.rds` | Saved Japanese tokens that allow the synthetic tutorial to run without MeCab. |
| `outputs/` | Diagnostic plots and the bilingual topic-summary table generated by the tutorial. |
| `renv.lock`, `renv/`, `.Rprofile` | Files used to restore the recorded R-package environment. `.Rprofile` is hidden. |

### Generated outputs

Rendering the complete tutorial regenerates:

- `outputs/k_diagnostics_single_run.png`: diagnostics from one held-out split;
- `outputs/k_diagnostics.png`: mean diagnostics across ten held-out splits; and
- `outputs/topic_summary.html`: bilingual interpretation aids and topic prevalence.
