# Week 04 JASP Student Guide
## Descriptive Statistics, Hypothesis Testing, and Regression

---

## Before Class

### Required Software
- **JASP** (free): Download from https://jasp-stats.org/
  - Version 0.16 or later recommended
  - Available for Windows, Mac, and Linux

### Required Data Files
Download the V-Dem dataset from the course repository:
- **File:** `data/V-Dem-v16-12variables.csv`
- **Codebook:** `data/V-Dem-v16-12variables-codebook.pdf`

**Important:** Refer to the codebook to understand variable definitions and measurement scales.

**About the V-Dem Dataset:**
- Varieties of Democracy (V-Dem) project data
- Contains democracy indicators for countries over time
- 12 key variables measuring political institutions, rights, and development

---

## Quick JASP Tutorial

### Opening Data
1. Open JASP
2. Click **File → Open**
3. Navigate to your data folder
4. Select CSV file
5. Click **Open**

### Understanding the Interface
- **Left sidebar:** Analysis menus (Descriptives, T-Tests, Regression, etc.)
- **Center panel:** Your data (like a spreadsheet)
- **Right panel:** Results appear here
- **Top:** Variable list you can drag to analysis boxes

### Variable Types
Click the icon next to a variable name to change its type:
- ![scale icon] **Scale:** Continuous numbers (EDUC, Pct_Own_Home)
- ![ordinal icon] **Ordinal:** Ordered categories (rarely used)
- ![nominal icon] **Nominal:** Categorical labels (Race, Religion_Label)

---

## Today's Dataset: V-Dem v16

**File:** `V-Dem-v16-12variables.csv`

### Key Variables (see codebook for full details)

**Democracy & Political Institutions:**
- `v2x_polyarchy`: Electoral democracy index (0-1)
- `v2x_libdem`: Liberal democracy index (0-1)
- `v2x_gender`: Women's political empowerment index (0-1)
- `v2exhoshog`: Head of state selection (1=Presidential, 0=Parliamentary)

**Media & Expression:**
- `v2x_freexp`: Freedom of expression index (0-1)
- `v2mecenefi`: Internet censorship effort (0-4)

**Economic & Regional:**
- `e_gdp`: GDP per capita (constant 2011 international dollars)
- `e_regionpol_6C`: World region (categorical: 1-6)
  - 1 = Eastern Europe/Central Asia
  - 2 = Latin America
  - 3 = Middle East/North Africa
  - 4 = Sub-Saharan Africa
  - 5 = Western Europe/North America
  - 6 = Asia/Pacific

**Other Variables:**
- `country_name`: Country name
- `year`: Year of observation
- `e_pop`: Population size

### Variable Types in JASP
Make sure variables are set to the correct type:
- **Scale:** v2x_polyarchy, v2x_libdem, v2x_gender, v2x_freexp, e_gdp, v2mecenefi, e_pop
- **Nominal:** country_name, v2exhoshog, e_regionpol_6C, year

---

## In-Class Demonstrations

Follow along with these steps during class. Don't worry if you fall behind - you can practice later!

### Demo 1: Categorical Descriptives

**Dataset:** gss2014_religion.csv

**Steps:**
1. Open file in JASP
2. **Frequencies → Frequency Tables**
3. Drag `Religion_Label` to Variables
4. Check: **☑ Display frequency tables**
5. **Plots → ☑ Bar plots**

**What to look for:**
- Which religion is most common?
- What percentage of each religion?
- How does the bar chart help visualize this?

---

### Demo 2: Continuous Descriptives

**Dataset:** african_american_homeownership.csv

**Steps:**
1. Open file in JASP
2. **Descriptive Statistics → Descriptive Statistics**
3. Drag `Pct_Own_Home` to Variables
4. Check these statistics:
   - ☑ Mean
   - ☑ Median
   - ☑ Std. deviation
   - ☑ Variance
   - ☑ Range
   - ☑ Minimum
   - ☑ Maximum
5. Check these plots:
   - ☑ Distribution plots
   - ☑ Box plots

**What to look for:**
- What's the typical homeownership rate? (mean)
- How much does it vary? (SD)
- Are there any outliers? (box plot)
- Is the distribution symmetric? (histogram)

---

### Demo 3: Confidence Intervals

**Dataset:** african_american_homeownership.csv (keep open)

**Steps:**
1. **Descriptive Statistics → Descriptive Statistics**
2. Variable: `Pct_Own_Home`
3. Statistics:
   - ☑ Mean
   - ☑ 95% Confidence interval

**What to look for:**
- What's the lower bound? Upper bound?
- Interpretation: "We're 95% confident the true mean falls between ___ and ___"

---

### Demo 4: Independent Samples t-test

**Research Question:** Do White and Black respondents differ in education levels?

**Dataset:** gss2014_education_race.csv

**Steps:**
1. **T-Tests → Independent Samples T-Test**
2. Drag `EDUC` to **Dependent Variables**
3. Drag `Race` to **Grouping Variable**
4. Additional Statistics:
   - ☑ Descriptives
   - ☑ Effect size
5. Plots:
   - ☑ Descriptives plots

**What to look for:**
- Mean education for each group?
- Is the difference significant? (p-value < 0.05?)
- How large is the effect? (Cohen's d)
- What does the box plot show?

---

### Demo 5: Chi-Square Test

**Research Question:** Is party affiliation related to union membership?

**Dataset:** gss2014_education_race.csv

**Steps:**
1. **Frequencies → Contingency Tables**
2. Drag `Party_Label` to **Rows**
3. Drag `Union_Label` to **Columns**
4. Statistics:
   - ☑ χ²
5. Cells:
   - ☑ Observed counts
   - ☑ Expected counts
   - ☑ Row percentages

**What to look for:**
- Cross-tabulation: What percentage of Democrats are union members? Republicans?
- χ² statistic and p-value: Is the relationship significant?
- Observed vs. expected: Where are the big differences?

---

### Demo 6: Correlation

**Research Question:** Is unemployment rate correlated with support for government assistance?

**Dataset:** govt_assistance.csv

**Steps:**
1. **Regression → Correlation Matrix**
2. Drag `GovtAsst` and `Unempl` to **Variables**
3. Correlation Coefficients:
   - ☑ Pearson
   - ☑ Display pairwise
4. Plots:
   - ☑ Correlation plots

**What to look for:**
- Correlation coefficient (r): How strong? Direction?
- p-value: Is it significant?
- Scatter plot: Do you see the relationship?
- Interpretation: What does r ≈ 0.73 mean?

---

### Demo 7: Simple Linear Regression

**Research Question:** Does unemployment rate predict support for government assistance?

**Dataset:** govt_assistance.csv

**Steps:**
1. **Regression → Classical → Linear Regression**
2. Drag `GovtAsst` to **Dependent Variable**
3. Drag `Unempl` to **Covariates**
4. Statistics:
   - ☑ Coefficient estimates
   - ☑ Model fit
5. Plots:
   - ☑ Residuals vs. predicted
   - ☑ Q-Q plot

**What to look for:**
- **Intercept:** Predicted support when unemployment = 0%
- **Slope (Unempl):** For each 1% increase in unemployment, how much does support change?
- **p-value:** Is the slope significant?
- **R²:** What percentage of variance is explained?
- **Residual plots:** Do assumptions look reasonable?

---

## Hands-On Activities

**All activities use:** V-Dem-v16-12variables.csv (refer to codebook)

### Recommended Exercise Summary

| Method | Variables | Research Question | Goal |
|--------|-----------|-------------------|------|
| **Independent T-Test** | DV: v2x_polyarchy<br>Grouping: v2exhoshog | Do presidential vs. parliamentary systems differ in democracy levels? | Compare democracy levels across political systems |
| **Linear Regression** | DV: v2x_polyarchy<br>IV: e_gdp | Does economic development predict democratic quality? | Test the impact of GDP on democracy |
| **Correlation** | v2mecenefi & v2x_freexp | Is digital censorship correlated with freedom of expression? | Explore relationship between censorship and media freedom |
| **ANOVA** | DV: v2x_gender<br>Factor: e_regionpol_6C | Does women's empowerment vary by world region? | Determine if gender empowerment varies significantly across regions |

---

### Activity 1: Describing Your Data (15 min)

**Dataset:** V-Dem-v16-12variables.csv

**Your turn to practice!**

1. Pick **3-4 variables** from the V-Dem dataset (refer to codebook for meanings)
2. For **continuous variables** (e.g., v2x_polyarchy, v2x_gender, e_gdp):
   - Generate descriptive statistics (mean, median, SD, range)
   - Create distribution plots and box plots
3. For **categorical variables** (e.g., e_regionpol_6C, v2exhoshog):
   - Generate frequency tables
   - Create bar plots
4. Write **2-3 sentences** describing what you found for each variable

**Suggested Variables to Explore:**
- v2x_polyarchy (Electoral democracy index)
- v2x_gender (Women's political empowerment)
- e_gdp (GDP per capita)
- e_regionpol_6C (World region)

**Reflection Questions:**
- What's typical for each variable?
- How much variation is there?
- Any outliers or unusual patterns?
- What do the visualizations reveal about global democracy and development?

---

### Activity 2: Your Hypothesis Test (15 min)

**Dataset:** V-Dem-v16-12variables.csv (refer to codebook)

**Choose ONE of these exercises:**

#### Option A: Independent T-Test
**Research Question:** Do presidential and parliamentary systems differ in electoral democracy levels?
- **IV (Grouping):** v2exhoshog (0=Parliamentary, 1=Presidential) - set as Nominal
- **DV:** v2x_polyarchy (Electoral democracy index)
- **Steps:** T-Tests → Independent Samples T-Test
- **Interpret:** Compare means, check p-value, report Cohen's d

#### Option B: Correlation
**Research Question:** Is Internet censorship correlated with freedom of expression?
- **Variables:** v2mecenefi (censorship effort) & v2x_freexp (freedom of expression)
- **Steps:** Regression → Correlation Matrix
- **Interpret:** Report r, check p-value, examine scatter plot

#### Option C: ANOVA
**Research Question:** Does women's political empowerment vary by world region?
- **DV:** v2x_gender (Women's empowerment)
- **Factor:** e_regionpol_6C (World region) - set as Nominal
- **Steps:** ANOVA → ANOVA, include Tukey post-hoc tests
- **Interpret:** Check F-test, examine which regions differ

**Reflection Questions:**
- Is the relationship statistically significant? (p-value?)
- What's the effect size?
- What does this mean in plain language?
- Could there be other explanations (confounders)?

---

### Activity 3: Your Regression Analysis (20 min)

**Dataset:** V-Dem-v16-12variables.csv (refer to codebook)

**Research Question:** Does economic development predict democratic quality?

**Variables:**
- **DV (Dependent):** v2x_polyarchy (Electoral democracy index, 0-1)
- **IV (Independent):** e_gdp (GDP per capita, constant 2011 international $)

**Steps:**
1. **Regression → Classical → Linear Regression**
2. Drag `v2x_polyarchy` to Dependent Variable
3. Drag `e_gdp` to Covariates
4. Check: Coefficient estimates, Model fit, Descriptives
5. Plots: Residuals vs. predicted, Q-Q plot

**Answer these questions:**
- **Slope interpretation:** For each $1,000 increase in GDP per capita, how does electoral democracy change?
- Is the slope statistically significant? (p-value?)
- What's the R²? How much variance in democracy is explained by GDP?
- What does this mean practically?

**Critical reflection:**
- **Mechanism (Hurdle 1):** How might economic development lead to democracy?
- **Reverse causation (Hurdle 2):** Could democracy lead to economic development instead?
- **Confounders (Hurdle 4):** What other variables might explain both GDP and democracy?
  - Examples: education levels, historical institutions, natural resources?
- **Can you claim causation?** Why or why not?

**Advanced (Optional):** Try the regression with a different variable pair from the recommended exercises table!

---

## Key Concepts Review

### Descriptive Statistics
- **Mean:** Average value
- **Median:** Middle value when sorted
- **Mode:** Most frequent value
- **SD:** Average distance from mean (roughly)
- **Variance:** SD squared
- **Range:** Max - Min
- **IQR:** Range of middle 50%

### Inference
- **Population:** All cases we care about
- **Sample:** Subset we actually observe
- **Parameter:** Population value (μ, σ) - unknown
- **Statistic:** Sample value (ȳ, s) - known
- **Standard Error:** Uncertainty in our estimate
- **Confidence Interval:** Range likely to contain true parameter

### Hypothesis Testing
- **Null Hypothesis (H₀):** No relationship
- **Alternative (H₁):** There is a relationship
- **p-value:** Probability of data if H₀ is true
- **p < 0.05:** "Statistically significant" (reject H₀)
- **Effect size:** How strong/meaningful the relationship is

### Regression
- **Y = a + bX + ε**
- **a (intercept):** Predicted Y when X = 0
- **b (slope):** Change in Y for 1-unit increase in X
- **R²:** Proportion of variance explained
- **Residuals:** Actual - Predicted

---

## Interpretation Cheat Sheet

### P-Values
- **p < 0.001:** Very strong evidence against H₀
- **p < 0.01:** Strong evidence against H₀
- **p < 0.05:** Moderate evidence against H₀ (conventional threshold)
- **p > 0.05:** Insufficient evidence against H₀

### Cohen's d (Effect Size for t-tests)
- **d ≈ 0.2:** Small effect
- **d ≈ 0.5:** Medium effect
- **d ≈ 0.8:** Large effect

### Correlation (r)
- **|r| < 0.3:** Weak
- **|r| ≈ 0.3-0.5:** Moderate
- **|r| > 0.5:** Strong
- **r > 0:** Positive (both increase together)
- **r < 0:** Negative (one increases, other decreases)

### R² (Regression)
- **R² = 0.10:** 10% of variance explained (weak)
- **R² = 0.30:** 30% of variance explained (moderate)
- **R² = 0.50+:** 50%+ of variance explained (strong)

---

## Common Mistakes to Avoid

❌ **Don't confuse significance with importance**
- Small p-value ≠ large effect
- Always report effect size!

❌ **Don't claim causation from correlation**
- Regression shows covariation, not causation
- Still need: mechanism, rule out reverse causation, control confounders

❌ **Don't ignore assumptions**
- Check residual plots
- Look for outliers
- Consider whether tests are appropriate

❌ **Don't over-interpret R²**
- Low R² doesn't mean no relationship
- High R² doesn't prove causation

---

## Troubleshooting

**Problem:** My numbers look different from the instructor's
**Solution:** Small differences due to rounding are OK. If very different, check you're using the right file and variables.

**Problem:** Can't load CSV file
**Solution:** Make sure file isn't open in Excel. Check file isn't corrupted. Try re-downloading.

**Problem:** Variable shows as wrong type
**Solution:** Click the icon next to variable name → Change to correct type (Scale, Ordinal, or Nominal)

**Problem:** Don't see results
**Solution:** Scroll down in results panel. Make sure analysis is checked/enabled. Check that variables are in correct boxes.

**Problem:** JASP crashes
**Solution:** Save work frequently! Close and reopen JASP. Make sure you have latest version.

---

## After Class

### To Practice:
1. Re-run all demonstrations on your own
2. Try different variable combinations
3. Compare results with classmates
4. Read textbook chapters for context

### To Study:
- **Textbook:** Kellstedt & Whitten (2022), Chapters 7-10
- **JASP Tutorials:** https://jasp-stats.org/jasp-materials/
- Review lecture slides

### To Prepare:
- Download datasets for next week
- Review feedback on hands-on activities
- Formulate research questions for your own project

---

## Questions?

- **During class:** Ask instructor or TA
- **Office hours:** Check Canvas for times
- **Discussion forum:** Post questions on Canvas
- **JASP help:** https://jasp-stats.org/contact/

---

## Summary: The Big Picture

**Statistics are tools for answering research questions**

1. Always **describe** before **testing**
2. **Visualize** your data
3. **p-values** tell you if a relationship exists
4. **Effect sizes** tell you how strong it is
5. **Correlation ≠ causation** (need all four causal hurdles!)

**The Four Causal Hurdles:**
1. ✓ Credible mechanism
2. ✓ Rule out reverse causation
3. **✓ Covariation** ← *Today's focus!*
4. ✓ Control confounders

---

*Good luck and have fun exploring the data!*
