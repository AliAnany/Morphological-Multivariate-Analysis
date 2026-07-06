# Morphological Multivariate Analysis in R

A complete, reproducible **R pipeline** for multivariate analysis of plant morphological data. This project provides an end-to-end workflow for evaluating genetic diversity among germplasm collections using **Principal Component Analysis (PCA)**, **Principal Coordinate Analysis (PCoA)**, **Agglomerative Hierarchical Clustering (AHC)**, and **Heatmap visualization**.

The pipeline is designed for researchers working in **plant breeding**, **genetics**, **genetic resources**, **crop science**, and **phenotyping**.

---

## Features

* Import morphological datasets from Excel files
* Automatic data cleaning
* Missing value imputation
* Data standardization
* Correlation analysis
* Principal Component Analysis (PCA)
* Scree plot generation
* PCA biplots
* Principal Coordinate Analysis (PCoA)
* Agglomerative Hierarchical Clustering (Ward's method)
* Cluster assignment
* Heatmap visualization with clustering
* Export publication-ready figures
* Export analysis tables as CSV

---

## Project Structure

```text
Morphological-Multivariate-Analysis/
│
├── data/
│   └── morphological_data.xlsx
│
├── R/
│   ├── 01_import.R
│   ├── 02_preprocessing.R
│   ├── 03_PCA.R
│   ├── 04_PCoA.R
│   ├── 05_AHC.R
│   ├── 06_heatmap.R
│   └── run_all.R
│
├── figures/
│   ├── PCA_Biplot.pdf
│   ├── PCA_Individuals.pdf
│   ├── PCA_Variables.pdf
│   ├── ScreePlot.pdf
│   ├── PCoA.pdf
│   ├── Heatmap.pdf
│   └── Dendrogram.pdf
│
├── results/
│   ├── PCA_Eigenvalues.csv
│   ├── PCA_Scores.csv
│   ├── PCoA_Coordinates.csv
│   ├── Trait_Correlation.csv
│   └── AHC_Clusters.csv
│
├── README.md
├── LICENSE
├── CITATION.cff
├── renv.lock
└── .gitignore
```

---

## Input Data

The pipeline accepts an Excel spreadsheet in the following format.

| Genotypes | PlantHeight | DaysToFlower | SpikeLength | GrainYield | ThousandKernelWeight |
| --------- | ----------: | -----------: | ----------: | ---------: | -------------------: |
| G1        |          92 |           68 |        10.5 |       45.6 |                 42.8 |
| G2        |          88 |           70 |        11.1 |       43.9 |                 40.7 |
| G3        |          95 |           67 |        12.0 |       47.1 |                 44.3 |

* First column: Genotype identifiers
* Remaining columns: Numeric morphological traits

---

## Workflow

```text
Excel Data
      │
      ▼
Import
      │
      ▼
Data Cleaning
      │
      ▼
Missing Value Imputation
      │
      ▼
Standardization
      │
      ▼
Correlation Analysis
      │
      ▼
PCA
      │
      ├────────► Scree Plot
      ├────────► PCA Scores
      └────────► PCA Biplot
      │
      ▼
PCoA
      │
      ▼
Hierarchical Clustering
      │
      ▼
Heatmap
      │
      ▼
Export Results
```

---

## Installation

Clone the repository.

```bash
git clone https://github.com/YOUR_USERNAME/Morphological-Multivariate-Analysis.git
```

Open the project in RStudio and install the required packages.

```r
install.packages(c(
"readxl",
"tidyverse",
"FactoMineR",
"factoextra",
"ape",
"cluster",
"vegan",
"pheatmap",
"RColorBrewer"
))
```

---

## Running the Analysis

Run the complete workflow.

```r
source("R/run_all.R")
```

Or execute individual scripts.

```r
source("R/03_PCA.R")

source("R/04_PCoA.R")

source("R/05_AHC.R")

source("R/06_heatmap.R")
```

---

## Output Files

### Figures

* PCA Biplot
* PCA Individuals
* PCA Variables
* Scree Plot
* PCoA Plot
* Hierarchical Clustering Dendrogram
* Heatmap

### Tables

* PCA Eigenvalues
* PCA Scores
* Trait Contributions
* Cluster Membership
* Correlation Matrix
* PCoA Coordinates

---

## Statistical Methods

The pipeline includes the following analyses.

* Data Standardization (Z-score)
* Pearson Correlation
* Principal Component Analysis (PCA)
* Euclidean Distance
* Principal Coordinate Analysis (PCoA)
* Agglomerative Hierarchical Clustering (Ward.D2)
* Heatmap with Hierarchical Clustering

---

## Applications

This workflow can be used for

* Wheat
* Barley
* Rice
* Maize
* Sorghum
* Millets
* Legumes
* Vegetables
* Fruit Crops
* Forest Trees
* Germplasm Collections
* Plant Genetic Resources

---

## Citation

If you use this repository in your research, please cite it using the information provided in `CITATION.cff`.

---

## Contributing

Contributions are welcome.

Please

1. Fork the repository.
2. Create a new branch.
3. Commit your changes.
4. Submit a Pull Request.

---

## License

This project is distributed under the MIT License.

---

## Author

**Ali H. Anany, PhD**

Assistant Researcher

National Gene Bank (NGB)

Agricultural Research Center (ARC)

Egypt

Research Interests

* Plant Genetics
* Plant Breeding
* Genetic Diversity
* Bioinformatics
* Quantitative Genetics
* GWAS
* Genomic Prediction
* Machine Learning for Plant Science

---

## Acknowledgements

This project was developed to support reproducible multivariate analysis of morphological diversity in crop germplasm and plant breeding research. The workflow is intended for research, teaching, and collaborative projects in plant genetics and crop improvement.
