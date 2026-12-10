FROM rocker/tidyverse:4.6.1

WORKDIR /home/rstudio/project

RUN apt-get update && apt-get install -y \
    curl \
    libcurl4-openssl-dev \
    libssl-dev \
    libxml2-dev \
    libicu-dev \
    libnode109 \
    pandoc \
    && rm -rf /var/lib/apt/lists/*

COPY renv.lock renv.lock
COPY .Rprofile .Rprofile
COPY renv/activate.R renv/activate.R
COPY renv/settings.json renv/settings.json

RUN Rscript -e "renv::restore(prompt = FALSE)"

COPY CHD.Rmd CHD.Rmd
COPY Data/ Data/

RUN mkdir -p report

CMD ["Rscript", "-e", "rmarkdown::render('CHD.Rmd', output_format = 'html_document', output_dir = 'report')"]