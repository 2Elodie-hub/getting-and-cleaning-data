# CodeBook

## Project description

This project uses the Human Activity Recognition Using Smartphones dataset.

The original dataset contains measurements collected from 30 volunteers performing six different activities while wearing a Samsung Galaxy S II smartphone.

The purpose of this project is to clean and transform the original data to create a tidy dataset containing the average of each selected measurement for each subject and activity.

## Source data

The dataset is available from the UCI Machine Learning Repository:

https://archive.ics.uci.edu/dataset/240/human+activity+recognition+using+smartphones

## Data transformation

The analysis performs the following operations:

1. Merges the training and test datasets.
2. Extracts only measurements corresponding to the mean and standard deviation.
3. Replaces activity codes with descriptive activity names.
4. Renames variables using more descriptive names.
5. Calculates the average of each selected measurement for each subject and activity.

## Variables in the final dataset

The final tidy dataset contains 180 observations and 68 variables.

### Identification variables

- `subject`: Identifier of the participant (1 to 30).
- `activity`: Descriptive name of the activity performed.

### Measurement variables

The dataset contains 66 measurement variables corresponding to the mean and standard deviation of selected signals.

Variable names have been made more readable:
- `time_` indicates measurements in the time domain (original prefix `t`).
- `frequency_` indicates measurements in the frequency domain (original prefix `f`).
- `mean` represents the mean value of a measurement.
- `std` represents the standard deviation.
- `X`, `Y`, and `Z` indicate the three axes of the smartphone's coordinate system.

The original measurement names have otherwise been retained to preserve their meaning.

## Activities

The six activities are:

1. WALKING
2. WALKING_UPSTAIRS
3. WALKING_DOWNSTAIRS
4. SITTING
5. STANDING
6. LAYING

## Final output

The final dataset is saved as `tidy_data.txt`.

Each row represents one subject performing one activity. Measurement values are the averages calculated across all observations belonging to that subject and activity.