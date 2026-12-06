# Render the copied Rmd directly with rmarkdown/knitr. No original-folder inputs.
render_tutorial <- function(project_dir = ".") {
  project_dir <- normalizePath(project_dir, mustWork = TRUE)
  input <- file.path(project_dir, "topic_modelling_tutorial.Rmd")
  stopifnot(file.exists(input))
  if (!requireNamespace("rmarkdown", quietly = TRUE))
    stop("Install rmarkdown before rendering this project.")
  dir.create(file.path(project_dir, ".build"), showWarnings = FALSE)
  before <- paste0(
    '<div id="top" class="website-shell opening"><div id="purpose-intro" class="intro-box"><h1>Tutorial</h1>',
    '<div class="intro-materials"><p>To run the tutorial locally, download the code and sample data from GitHub.</p>',
    '<a class="button secondary" href="https://github.com/thamamura/method_paper_tutorial">Materials on GitHub</a></div></div></div>'
  )
  before_file <- file.path(project_dir, ".build", "before.html")
  writeLines(paste0(before, '<main class="main-container" id="tutorial">'), before_file, useBytes = TRUE)
  format <- rmarkdown::html_document(
    toc = TRUE, toc_depth = 2, toc_float = FALSE,
    number_sections = TRUE, section_divs = TRUE,
    code_folding = "none", self_contained = TRUE,
    theme = NULL, highlight = "tango", mathjax = NULL,
    css = file.path(project_dir, "styles", "tutorial.css"),
    includes = rmarkdown::includes(
      before_body = before_file,
      after_body = file.path(project_dir, "includes", "after.html")
    ),
    pandoc_args = c("--wrap=none", "--from=markdown-smart+autolink_bare_uris+tex_math_single_backslash", "--metadata=pagetitle:Tutorial")
  )
  output <- rmarkdown::render(
    input, output_format = format,
    output_file = "topic_modelling_tutorial.html", output_dir = project_dir,
    intermediates_dir = file.path(project_dir, ".build"),
    knit_root_dir = project_dir,
    envir = new.env(parent = globalenv()), clean = TRUE
  )
  writeLines('<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Tutorial</title><meta http-equiv="refresh" content="0; url=topic_modelling_tutorial.html"></head><body><a href="topic_modelling_tutorial.html">Tutorial</a></body></html>',
             file.path(project_dir, "index.html"), useBytes = TRUE)
  file.create(file.path(project_dir, ".nojekyll"))
  unlink(file.path(project_dir, ".build"), recursive = TRUE)
  invisible(output)
}

# Rscript render.R works from any working directory; source() only defines the function.
if (sys.nframe() == 0L) {
  file_arg <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  project <- if (length(file_arg)) dirname(normalizePath(gsub("~+~", " ", sub("^--file=", "", file_arg[[1L]]), fixed = TRUE))) else "."
  render_tutorial(project)
}
