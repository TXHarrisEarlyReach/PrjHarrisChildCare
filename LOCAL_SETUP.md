# Local package setup

Team details are maintained in `pkgdown/authors.yml`. After editing it,
run `Rscript pkgdown/sync-authors.R` from the project root and include
the resulting `DESCRIPTION` and `_pkgdown.yml` changes. The script keeps
R package authorship and pkgdown’s author links in sync; use `--check`
to verify them without changing files. Omit an ORCID or homepage when it
is not verified.

To rebuild the website in PowerShell from this directory:

``` powershell
$env:RSTUDIO_PANDOC = 'C:\Program Files\Quarto\bin\tools'
$env:PATH = "$env:RSTUDIO_PANDOC;$env:PATH"
& 'C:\Program Files\R\R-4.4.1\bin\Rscript.exe' pkgdown\sync-authors.R
& 'C:\Program Files\R\R-4.4.1\bin\Rscript.exe' -e "roxygen2::roxygenise('.'); pkgdown::build_site('.', install = TRUE)"
```

Open `docs/index.html` locally. Generated `docs` files are ignored by
Git. After building, run `Rscript pkgdown/test-authors.R` to check the
team page and metadata synchronization.
