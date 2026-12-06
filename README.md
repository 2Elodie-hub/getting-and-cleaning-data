# Getting and Cleaning Data — Course Project

## Overview

This repository contains the R script and documentation for the course project of **Getting and Cleaning Data**.

The project uses the Human Activity Recognition Using Smartphones dataset from the UCI Machine Learning Repository.

The objective is to transform the original dataset into a tidy dataset containing the average of selected measurements for each subject and activity.

## Repository contents

- `run_analysis.R`: R script performing the data cleaning and transformation.
- `CodeBook.md`: Description of the dataset, variables, and transformations.
- `tidy_data.txt`: Final tidy dataset containing the average measurements.
- `UCI HAR Dataset/`: Original dataset directory required to run the script.

## Requirements

R and the `dplyr` package are required.

Install `dplyr` if it is not already installed:

```r
install.packages("dplyr")
```

## How to run the analysis

1. Download the original dataset from the [UCI Machine Learning Repository](https://archive.ics.uci.edu/dataset/240/human+activity+recognition+using+smartphones).
2. Extract the dataset into the project directory.
3. Make sure the folder is named `UCI HAR Dataset`.
4. Open the project in RStudio.
5. Run the `run_analysis.R` script.

The script generates the final file `tidy_data.txt`.

## Output

The final tidy dataset contains:

- 180 observations
- 68 variables
- 30 subjects
- 6 activities
- 66 averaged measurement variables

For further details, see [CodeBook.md](CodeBook.md).