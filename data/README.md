# Week 04 JASP Datasets

This folder contains datasets extracted from the Kellstedt & Whitten textbook for use with JASP in Week 04 demonstrations and hands-on activities.

## Files

### 1. gss2014_religion.csv
**Source:** General Social Survey 2014 (Chapter 7 example)
**Sample size:** n = 2,521
**Purpose:** Demonstrating descriptive statistics for categorical variables

**Variables:**
- `RELIG`: Numeric code for religious affiliation (1-13)
- `Religion_Label`: Text label for religious affiliation (Protestant, Catholic, Jewish, None, etc.)

**Example uses in JASP:**
- Frequency tables
- Bar charts
- Pie charts
- Mode calculation

---

### 2. african_american_homeownership.csv
**Source:** US Census/HUD data, 1985-2014 (Chapter 7 example)
**Sample size:** n = 19 (annual observations)
**Purpose:** Demonstrating descriptive statistics for continuous variables

**Variables:**
- `Year`: Year of observation (1985-2014, some years missing)
- `Pct_Own_Home`: Percentage of African American households that own their homes

**Example uses in JASP:**
- Mean, median, mode
- Standard deviation, variance
- Range, quartiles, IQR
- Histograms
- Box plots
- Density plots
- Confidence intervals

**Summary statistics:**
- Mean: ~43.5%
- SD: ~4.8%
- Range: ~35% to 49%

---

### 3. gss2014_education_race.csv
**Source:** General Social Survey 2014 (Chapter 9 examples)
**Sample size:** n = 602
**Purpose:** Demonstrating bivariate hypothesis tests (t-test, chi-square)

**Variables:**
- `EDUC`: Highest year of school completed (0-20)
- `RACEETH`: Numeric code for race/ethnicity (1 = White, 2 = Black)
- `Race`: Text label for race ("White", "Black")
- `PARTY`: Numeric code for party affiliation (1 = Democrat, 2 = Republican)
- `Party_Label`: Text label for party affiliation
- `UNION`: Numeric code for union membership (1 = Member, 2 = Not Member)
- `Union_Label`: Text label for union membership

**Example uses in JASP:**

**t-test example:**
- Research question: Do White and Black respondents differ in education levels?
- DV: EDUC
- IV: Race
- Expected result: Significant difference

**Chi-square example:**
- Research question: Is party affiliation related to union membership?
- Variables: Party_Label × Union_Label
- Expected result: Democrats more likely to be union members

---

### 4. govt_assistance.csv
**Source:** State-level aggregated data (Chapters 9-10 examples)
**Sample size:** n = 21 (US states)
**Purpose:** Demonstrating correlation and simple linear regression

**Variables:**
- `GovtAsst`: Percentage of respondents supporting government assistance to the poor (state-level average)
- `Unempl`: State unemployment rate (percentage)

**Example uses in JASP:**

**Correlation example (Chapter 9):**
- Research question: Is unemployment rate correlated with support for government assistance?
- Expected correlation: r ≈ 0.73 (strong positive)
- Interpretation: Higher unemployment → higher support for assistance

**Regression example (Chapter 10):**
- Research question: Does unemployment rate predict support for government assistance?
- DV: GovtAsst
- IV: Unempl
- Expected results:
  - Intercept ≈ 35.6
  - Slope ≈ 1.04 (for each 1% increase in unemployment, support increases by 1.04%)
  - R² ≈ 0.54 (unemployment explains 54% of variance)

---

## How These Datasets Were Created

These CSV files were extracted from the original `.RData` files provided with the Kellstedt & Whitten textbook using the R script `extract_data_to_csv.R` in the project root directory.

The extraction process:
1. Loaded original RData files from `MyFSRrFiles/` folder
2. Selected relevant variables for each example
3. Applied value labels where appropriate (e.g., converting numeric codes to meaningful text)
4. Removed missing values
5. Exported to CSV format for JASP compatibility

---

## Using These Datasets in JASP

1. **Opening files:** File → Open → Navigate to `data/` folder → Select CSV file
2. **Data preview:** JASP will show a preview of your data before loading
3. **Variable types:** JASP usually auto-detects variable types correctly
   - Categorical variables: Set as "Nominal" or "Ordinal"
   - Continuous variables: Set as "Scale"
4. **Analyzing:** Use the menus on the left to select appropriate analyses

---

## Textbook References

These datasets correspond to examples in:
- **Chapter 7:** Getting to Know Your Data (descriptive statistics)
- **Chapter 9:** Bivariate Hypothesis Testing (t-test, chi-square, correlation)
- **Chapter 10:** Two-Variable Regression Models

Kellstedt, P. M., & Whitten, G. D. (2022). *The Fundamentals of Political Science Research* (4th ed.). Cambridge University Press.

---

## Questions or Issues?

If you encounter any problems loading or analyzing these datasets in JASP, please contact your instructor or teaching assistant.
