# Check the current working directory
getwd()

# List the files in the dataset directory
list.files("UCI HAR Dataset")
# Getting and Cleaning Data - Course Project
#
# This script prepares and transforms the
# Human Activity Recognition Using Smartphones dataset.
#
# The analysis follows the five steps required
# by the project instructions.

# 1. Understanding the dataset structure
# List the files in the main dataset directory
list.files("UCI HAR Dataset")
# List the files in the training dataset
list.files("UCI HAR Dataset/train")
# List the files in the test dataset
list.files("UCI HAR Dataset/test")

# 2. Exploring the features
# Load the list of the 561 features
features <- read.table(
  "UCI HAR Dataset/features.txt",
  header = FALSE
)
# Check the dimensions of the features table
dim(features)
# Display the first 10 features
head(features, 10)
# Count features containing mean()
sum(grepl("mean()", features$V2, fixed = TRUE))

# Count features containing std()
sum(grepl("std()", features$V2, fixed = TRUE))

# Display all features containing mean()
features[grepl("mean()", features$V2, fixed = TRUE), ]

# Display all features containing std()
features[grepl("std()", features$V2, fixed = TRUE), ]

# 3. Loading the training and test datasets
# Load training measurements
X_train <- read.table(
  "UCI HAR Dataset/train/X_train.txt",
  header = FALSE
)
# Load test measurements
X_test <- read.table(
  "UCI HAR Dataset/test/X_test.txt",
  header = FALSE
)
# Check dimensions
dim(X_train)
dim(X_test)
# Load activity labels for training and test datasets
y_train <- read.table(
  "UCI HAR Dataset/train/y_train.txt",
  header = FALSE
)
y_test <- read.table(
  "UCI HAR Dataset/test/y_test.txt",
  header = FALSE
)
# Load subject identifiers for training and test datasets
subject_train <- read.table(
  "UCI HAR Dataset/train/subject_train.txt",
  header = FALSE
)
subject_test <- read.table(
  "UCI HAR Dataset/test/subject_test.txt",
  header = FALSE
)
# Check dimensions
dim(y_train)
dim(y_test)
dim(subject_train)
dim(subject_test)
# Load activity labels
activity_labels <- read.table(
  "UCI HAR Dataset/activity_labels.txt",
  header = FALSE
)
# Display activity labels
activity_labels
# Extract feature names
feature_names <- features$V2
# Check the number of feature names
length(feature_names)
# Display the first 10 feature names
head(feature_names, 10)
# Assign descriptive column names to training and test datasets
names(X_train) <- feature_names
names(X_test) <- feature_names
# Check column names
head(names(X_train), 10)
head(feature_names, 10)

# Identify mean() and std() features
selected_features <- grepl("mean()", feature_names, fixed = TRUE) |
  grepl("std()", feature_names, fixed = TRUE)
# Count selected features
sum(selected_features)
# Extract only mean() and std() measurements
X_train_selected <- X_train[, selected_features]
X_test_selected <- X_test[, selected_features]
# Check the dimensions of the selected datasets
dim(X_train_selected)
dim(X_test_selected)
# Add subject and activity identifiers to the selected datasets
X_train_selected$subject <- subject_train$V1
X_train_selected$activity <- y_train$V1
X_test_selected$subject <- subject_test$V1
X_test_selected$activity <- y_test$V1
# Check the dimensions
dim(X_train_selected)
dim(X_test_selected)
# Inspect the first rows
head(X_train_selected[, c("subject", "activity")])

# 4. Merging and cleaning the datasets
merged_data <- rbind(X_train_selected, X_test_selected)
dim(merged_data)
# Replace activity codes with descriptive activity names
merged_data$activity <- activity_labels$V2[
  match(merged_data$activity, activity_labels$V1)
]
# Check the activity names
table(merged_data$activity)
# Inspect the selected variable names
names(merged_data)
# Make variable names more readable
variable_names <- names(merged_data)
variable_names <- gsub("^t", "time_", variable_names)
variable_names <- gsub("^f", "frequency_", variable_names)
variable_names <- gsub("-", "_", variable_names)
variable_names <- gsub("\\(\\)", "", variable_names)
# Assign the new variable names
names(merged_data) <- variable_names
# Inspect the new variable names
names(merged_data)
# Install dplyr once if it is not already installed:
# install.packages("dplyr")

# Load dplyr
library(dplyr)
length(unique(merged_data$subject))
length(unique(merged_data$activity))
# Create a tidy dataset with the average of each variable
# for each subject and each activity

# 5. Creating the final tidy dataset
tidy_data <- merged_data %>%
  group_by(subject, activity) %>%
  summarise(
    across(where(is.numeric), mean),
    .groups = "drop"
  )
# Check the dimensions of the final dataset
dim(tidy_data)
nrow(distinct(tidy_data, subject, activity))
summary(tidy_data)
sum(is.na(tidy_data))
# Inspect the first rows of the final dataset
head(tidy_data)
# Save the final tidy dataset
write.table(
  tidy_data,
  "tidy_data.txt",
  row.names = FALSE
)
file.exists("tidy_data.txt")
file.info("tidy_data.txt")$size
# Read the saved tidy dataset
saved_data <- read.table(
  "tidy_data.txt",
  header = TRUE
)
# Check its dimensions
dim(saved_data)
# Display the first rows
head(saved_data)

