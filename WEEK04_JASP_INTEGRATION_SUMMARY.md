# Week 04 JASP Integration - Summary

## Completed Tasks

### 1. Data Extraction ✅
Successfully extracted 4 datasets from RData files to CSV format for JASP compatibility:

1. **gss2014_religion.csv** (n=2,521)
   - Religious affiliation data from GSS 2014
   - For categorical descriptive statistics

2. **african_american_homeownership.csv** (n=19)
   - Homeownership percentages 1985-2014
   - For continuous descriptive statistics and confidence intervals

3. **gss2014_education_race.csv** (n=602)
   - Education, race, party affiliation, union membership
   - For t-tests and chi-square tests

4. **govt_assistance.csv** (n=21)
   - State-level support for assistance vs. unemployment rate
   - For correlation and regression

**Location:** `data/` folder

### 2. Slide Deck Modifications ✅

#### Added Sections:
1. **"Today's Datasets" slide** (after Recap)
   - Overview of all 4 datasets with sample sizes

2. **"Dataset Details" slide** (after Today's Datasets)
   - Detailed information about sources, variables, and uses

#### Updated JASP Demo Sections:

**Descriptive Statistics Section:**
- **Demo 1 - Categorical Variable** (slide/week-04.qmd:228)
  - Dataset: gss2014_religion.csv
  - Focus: Frequency tables, bar plots, mode
  - Time: 8 minutes

- **Demo 2 - Continuous Variable** (slide/week-04.qmd:246)
  - Dataset: african_american_homeownership.csv
  - Focus: Mean, SD, histograms, box plots, outliers
  - Expected values: Mean ≈ 43.5%, SD ≈ 4.8%
  - Time: 10 minutes

**Confidence Intervals Section:**
- **Updated Demo** (slide/week-04.qmd:386)
  - Dataset: african_american_homeownership.csv
  - Focus: 95% CI calculation and interpretation
  - Expected CI: [41.2%, 45.8%]
  - Time: 10 minutes

**Hypothesis Testing Section:**
- **Demo 1 - Independent Samples t-test** (slide/week-04.qmd:554)
  - Dataset: gss2014_education_race.csv
  - Research question: Do White and Black respondents differ in education?
  - Variables: EDUC (DV), Race (IV)
  - Expected: White ≈ 14.0 years, Black ≈ 13.0 years
  - Time: 8 minutes

- **Demo 2 - Chi-Square Test** (slide/week-04.qmd:578)
  - Dataset: gss2014_education_race.csv
  - Research question: Is party affiliation related to union membership?
  - Variables: Party_Label × Union_Label
  - Expected: Democrats more likely to be union members
  - Time: 8 minutes

- **Demo 3 - Correlation** (slide/week-04.qmd:602)
  - Dataset: govt_assistance.csv
  - Research question: Is unemployment correlated with support for assistance?
  - Variables: GovtAsst, Unempl
  - Expected: r ≈ 0.73 (strong positive)
  - Time: 8 minutes

**Regression Section:**
- **Demo - Simple Linear Regression** (slide/week-04.qmd:768)
  - Dataset: govt_assistance.csv
  - Research question: Does unemployment predict support for assistance?
  - Expected results:
    - Intercept ≈ 35.6
    - Slope ≈ 1.04
    - R² ≈ 0.54
  - Time: 15 minutes

### 3. Documentation ✅
Created comprehensive README in `data/README.md` with:
- Detailed description of each dataset
- Variable definitions
- Expected results for each analysis
- Usage instructions for JASP
- Textbook chapter references

### 4. Quality Assurance ✅
- Slides successfully compiled to HTML
- All references to datasets are specific and accurate
- Time allocations adjusted (total demo time ≈ 67 minutes)
- Hands-on activities remain unchanged for student practice

---

## What Changed in the Slides

### Before:
- Generic placeholders like "Does [categorical var] affect [continuous var]?"
- No specific datasets mentioned
- Students couldn't reproduce examples

### After:
- Specific research questions tied to real data
- Named datasets with exact variable names
- Expected results provided (e.g., "r ≈ 0.73")
- Step-by-step JASP instructions
- Interpretations included

---

## How to Use in Class

### Before Class:
1. Ensure `data/` folder is accessible to students (Canvas upload or shared drive)
2. Test each demonstration in JASP yourself using the CSV files
3. Note: Expected values are approximate and may vary slightly

### During Class:
1. Reference the dataset details slide when starting each section
2. Follow the step-by-step instructions in each demo slide
3. Students can follow along on their own computers
4. Hands-on activities allow students to practice independently

### For Students:
1. Download all 4 CSV files from the `data/` folder
2. Read `data/README.md` for variable descriptions
3. Follow along with in-class demonstrations
4. Complete hands-on activities using the same or different variables

---

## Alignment with Textbook

All examples are taken directly from the Kellstedt & Whitten textbook:

- **Chapter 7:** Categorical example (Religion), Continuous example (Homeownership)
- **Chapter 9:** t-test (Education by Race), Chi-square (Party by Union), Correlation (Assistance vs. Unemployment)
- **Chapter 10:** Regression (Assistance predicted by Unemployment)

Students can refer to these chapters for theoretical background and R code examples.

---

## Files Created/Modified

### Created:
- `extract_data_to_csv.R` - R script for data extraction
- `data/gss2014_religion.csv`
- `data/african_american_homeownership.csv`
- `data/gss2014_education_race.csv`
- `data/govt_assistance.csv`
- `data/README.md` - Dataset documentation
- `WEEK04_JASP_INTEGRATION_SUMMARY.md` - This file

### Modified:
- `slide/week-04.qmd` - Updated with specific JASP demonstrations

---

## Next Steps (Optional)

1. **Create student worksheets** matching each hands-on activity with:
   - Research question template
   - Space for JASP output
   - Interpretation questions

2. **Prepare JASP .jasp files** with pre-loaded data and pre-configured analyses for reference

3. **Create video tutorials** for each demonstration for students who need to review

4. **Add assessment rubric** for evaluating student hands-on activity submissions

5. **Consider additional datasets** for student independent practice (same variables, different context)

---

## Troubleshooting

### If CSV files don't load in JASP:
- Check that files are in UTF-8 encoding
- Ensure no special characters in variable names
- Verify no missing headers

### If results differ from expected:
- Some variation is normal due to rounding
- Check that correct variables are selected
- Verify no filters are applied to data

### If students get different numbers:
- Confirm they're using the correct CSV file
- Check for data filtering in JASP
- Verify they haven't modified the CSV files

---

## Contact

For questions about this integration, refer to:
- Textbook: Kellstedt & Whitten (2022), Chapters 7-10
- R code examples: `MyFSRrFiles/` folder
- Dataset documentation: `data/README.md`
