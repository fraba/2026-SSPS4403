# Script to extract data from RData files to CSV for JASP
# Created for Week 04 JASP demonstrations

library(tidyverse)
library(labelled)

# Create data directory if it doesn't exist
if (!dir.exists("data")) {
  dir.create("data")
}

# 1. Extract GSS2014 Religion data (Chapter 7 categorical example)
cat("Extracting GSS2014 religion data...\n")
load("MyFSRrFiles/GSS2014_Chap7.RData")

# Extract labels for RELIG variable
labels_RELIG = as.data.frame(val_labels(GSS2014_Chap7$RELIG))
labels_RELIG$label = rownames(labels_RELIG)
colnames(labels_RELIG)[1] = "RELIG"

# Join labels to data
gss_religion <- GSS2014_Chap7 %>%
  left_join(labels_RELIG, by = "RELIG") %>%
  select(RELIG, Religion_Label = label) %>%
  drop_na()

write.csv(gss_religion, "data/gss2014_religion.csv", row.names = FALSE)
cat("  Saved: data/gss2014_religion.csv\n")
cat("  Variables: RELIG (numeric), Religion_Label (text)\n")
cat("  N =", nrow(gss_religion), "\n\n")

# 2. Extract African American Homeownership data (Chapter 7 continuous example)
cat("Extracting African American homeownership data...\n")
load("MyFSRrFiles/African American Home Ownership 1985-2014.RData")

# The dataset is named 'dataset' - rename for clarity
homeownership <- dataset %>%
  select(Year, Pct_Own_Home) %>%
  drop_na()

write.csv(homeownership, "data/african_american_homeownership.csv", row.names = FALSE)
cat("  Saved: data/african_american_homeownership.csv\n")
cat("  Variables: Year, Pct_Own_Home\n")
cat("  N =", nrow(homeownership), "\n\n")

# 3. Extract GSS2014 Sample for Chapter 9 examples (t-test, chi-square)
cat("Extracting GSS2014 education/race data...\n")
load("MyFSRrFiles/GSS2014_Sample_Chap9_v5.RData")

gss_analysis <- GSS2014_Sample_Chap9_v5 %>%
  select(EDUC, RACEETH, PARTY, UNION) %>%
  mutate(
    Race = case_when(
      RACEETH == 1 ~ "White",
      RACEETH == 2 ~ "Black",
      TRUE ~ as.character(RACEETH)
    ),
    Party_Label = case_when(
      PARTY == 1 ~ "Democrat",
      PARTY == 2 ~ "Republican",
      TRUE ~ as.character(PARTY)
    ),
    Union_Label = case_when(
      UNION == 1 ~ "Member",
      UNION == 2 ~ "Not Member",
      TRUE ~ as.character(UNION)
    )
  ) %>%
  drop_na()

write.csv(gss_analysis, "data/gss2014_education_race.csv", row.names = FALSE)
cat("  Saved: data/gss2014_education_race.csv\n")
cat("  Variables: EDUC, RACEETH, PARTY, UNION, Race, Party_Label, Union_Label\n")
cat("  N =", nrow(gss_analysis), "\n\n")

# 4. Extract Government Assistance data (Chapter 9 correlation & Chapter 10 regression)
cat("Extracting government assistance data...\n")
load("MyFSRrFiles/GovtAsst.RData")

govt_assist <- GovtAsst %>%
  select(GovtAsst, Unempl) %>%
  drop_na()

write.csv(govt_assist, "data/govt_assistance.csv", row.names = FALSE)
cat("  Saved: data/govt_assistance.csv\n")
cat("  Variables: GovtAsst (% support), Unempl (unemployment rate)\n")
cat("  N =", nrow(govt_assist), "\n\n")

cat("All data extracted successfully!\n")
cat("\nData files ready for JASP:\n")
cat("1. data/gss2014_religion.csv\n")
cat("2. data/african_american_homeownership.csv\n")
cat("3. data/gss2014_education_race.csv\n")
cat("4. data/govt_assistance.csv\n")
