FROM registry.cloud.college.ucsb.edu/ucsb/rstudio-base:latest

LABEL maintainer="LSIT Systems <lsitops@ucsb.edu>"

USER root

RUN apt-get update && \
    apt-get install -y \
        libgdal-dev \
        libgeos-dev \
        libmagick++-dev \
        libproj-dev \
        libudunits2-dev \
        && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

RUN Rscript -e 'install.packages(c("directlabels", "DT", "effectsize", "ggeffects", "gghighlight", "ggimage", "gitcreds", "gt", "gtsummary", "ggthemes", "GGally", "here", "Hmisc","flextable", "janitor", "lterdatasampler", "modelsummary", "MuMIn", "NatParksPalettes", "paletteer", "plotly", "remotes", "rstatix", "scales", "tidyverse", "usethis"), repos = "https://cloud.r-project.org/", Ncpus = parallel::detectCores()); remotes::install_github("gadenbuie/ggpomological", upgrade = "never")'

RUN mamba install -y -c conda-forge \
    r-sf \
    r-gganimate \
    &&\
    conda clean -afy &&\
    /usr/local/bin/fix-permissions "${CONDA_DIR}" || true

USER $NB_USER
