
# Endometriosis Data Analysis

## Project Description

This project analyzes a synthetic endometriosis dataset from Kaggle containing 10,000 simulated observations.

The analysis includes:
- A descriptive table comparing characteristics by endometriosis diagnosis
- A boxplot showing chronic pain levels by diagnosis and menstrual irregularity
- A logistic regression examining factors associated with endometriosis diagnosis

## Project Organization

- `data/` - Contains the original dataset
- `code/01_load_data.R` - Loads the dataset
- `code/02_create_table.R` - Creates the descriptive table
- `code/03_create_figure.R` - Creates the boxplot
- `code/04_create_regression.R` - Creates the logistic regression table
- `output/` - Contains the generated tables and figure
- `Endometriosis_Analysis.Rmd` - R Markdown report
- `render_report.R` - Renders the report
- `Makefile` - Automates the analysis and report generation

## How to Generate the Report

Open the project in RStudio. In the Terminal tab, run:

    make

This runs the analysis scripts and generates `Endometriosis_Analysis.html`.

## Data Source

[Synthetic Endometriosis Dataset](https://www.kaggle.com/datasets/michaelanietie/endometriosis-dataset)

## Package Environment

This project uses `renv` to keep track of the R packages and their versions.

To install the packages needed for this project, run the following command in the terminal from the project directory:

```bash
make install
```

This will install the same package versions used to create the report.

## Running the Report Using Docker

### Building the Docker Image

To build the Docker image locally, run the following command from the main project directory:

```bash
docker build -t aditinayak2/endometriosis_analysis .
```

The Docker image includes R, the required system dependencies, and the R packages specified in `renv.lock`.

### DockerHub Image

The Docker image is publicly available at:

https://hub.docker.com/r/aditinayak2/endometriosis_analysis

To download the image, run:

```bash
docker pull aditinayak2/endometriosis_analysis
```

### Generating the Report Using Docker

Make sure Docker is running before executing the following commands.

For Mac/Linux:

```bash
make docker-run
```

For Windows (using Git Bash):

```bash
make docker-run-windows
```

These commands create a local `report` directory if it does not already exist, run the Docker container, and mount the directory to retrieve the generated report.

The completed report will be saved as `report/Endometriosis_Analysis.html`.