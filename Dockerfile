FROM rocker/r-ubuntu

RUN apt-get update && apt-get install -y pandoc make curl \
    libuv1-dev libnode-dev libxml2-dev \
    libcurl4-openssl-dev libssl-dev \
    libfontconfig1-dev libfreetype6-dev \
    libharfbuzz-dev libfribidi-dev \
    libpng-dev libjpeg-dev libtiff-dev
    
RUN mkdir /project
WORKDIR /project

RUN mkdir code
RUN mkdir data
RUN mkdir output

COPY code code
COPY data data
COPY Makefile .
COPY Endometriosis_Analysis.Rmd .
COPY render_report.R .

COPY .Rprofile .
COPY renv.lock .
RUN mkdir renv
COPY renv/activate.R renv/
COPY renv/settings.json renv/

RUN Rscript -e "renv::restore(prompt=FALSE)"

RUN mkdir report

CMD make && mv Endometriosis_Analysis.html report/