quarto-python := `pwd` + "/.venv/bin/python"

# Build documentation
docs:
    cd docs && QUARTO_PYTHON={{quarto-python}} RETICULATE_PYTHON={{quarto-python}} quarto render

# Preview documentation with live reload
docs-preview:
    cd docs && QUARTO_PYTHON={{quarto-python}} RETICULATE_PYTHON={{quarto-python}} quarto preview

# Install R dependencies (one-time setup)
setup-r:
    Rscript -e 'install.packages(c("rmarkdown", "knitr", "reticulate", "tidyverse", "remotes", "downlit", "xml2"), repos="https://cloud.r-project.org")'
    Rscript -e 'remotes::install_github("openvolley/datavolley")'

# Install all dependencies
setup: setup-r
    uv sync --group dev
