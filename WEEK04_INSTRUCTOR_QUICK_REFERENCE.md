# Week 04 JASP Demonstrations - Instructor Quick Reference

## Pre-Class Checklist
- [ ] Upload V-Dem dataset CSV and codebook from `data/` folder to Canvas
  - V-Dem-v16-12variables.csv
  - V-Dem-v16-12variables-codebook.pdf
- [ ] Test each demonstration in JASP with V-Dem data
- [ ] Have JASP open and ready
- [ ] Load dataset: V-Dem-v16-12variables.csv
- [ ] Remind students to refer to codebook for variable definitions

---

## Demo 1: Categorical Descriptives (8 min)
**Slide:** "Example 1: Categorical Variable - Religion"

**Dataset:** `gss2014_religion.csv`

**JASP Steps:**
1. File → Open → gss2014_religion.csv
2. Frequencies → Frequency Tables
3. Drag `Religion_Label` to Variables box
4. Check ☑ Display frequency tables
5. Plots → Check ☑ Bar plots

**What to Show:**
- Frequency table: Protestant is most common (~44%)
- Bar chart visualization
- Mode = Protestant

**Teaching Points:**
- Mode is best measure for categorical data
- Frequencies vs. proportions
- Visual inspection helps understand distribution

---

## Demo 2: Continuous Descriptives (10 min)
**Slide:** "Example 2: Continuous Variable - Homeownership"

**Dataset:** `african_american_homeownership.csv`

**JASP Steps:**
1. File → Open → african_american_homeownership.csv
2. Descriptive Statistics → Descriptive Statistics
3. Drag `Pct_Own_Home` to Variables box
4. Statistics:
   - ☑ Mean
   - ☑ Median
   - ☑ Std. deviation
   - ☑ Variance
   - ☑ Range
   - ☑ Minimum
   - ☑ Maximum
5. Plots:
   - ☑ Distribution plots
   - ☑ Box plots

**Expected Results:**
- Mean ≈ 43.47%
- SD ≈ 4.77%
- Range: 35.2% to 49.0%

**What to Show:**
- Histogram shape (roughly normal)
- Box plot (no extreme outliers)
- SD interpretation: most years within ~4.8% of mean

**Teaching Points:**
- Mean vs. median (similar → symmetric distribution)
- SD as measure of variability
- Visual + numeric summaries together

---

## Demo 3: Confidence Intervals (10 min)
**Slide:** "Computing Confidence Intervals"

**Dataset:** `african_american_homeownership.csv` (keep loaded)

**JASP Steps:**
1. Descriptive Statistics → Descriptive Statistics (already open)
2. Variables: `Pct_Own_Home` (already selected)
3. Statistics:
   - ☑ Mean
   - ☑ 95% Confidence interval (under Mean)

**Expected Results:**
- Mean ≈ 43.47%
- 95% CI ≈ [41.19%, 45.75%]

**What to Show:**
- Lower and upper bounds
- Width of interval

**Teaching Points:**
- Interpretation: "We're 95% confident true mean falls in this range"
- NOT "95% probability the mean is in this range"
- Smaller n → wider CI (but this has low variability)

---

## Demo 4: Independent Samples t-test (8 min)
**Slide:** "Example 1: Independent Samples t-test"

**Dataset:** `gss2014_education_race.csv`

**JASP Steps:**
1. File → Open → gss2014_education_race.csv
2. T-Tests → Independent Samples T-Test
3. Variables:
   - Drag `EDUC` to Dependent Variables
   - Drag `Race` to Grouping Variable
4. Tests: ☑ Student (default)
5. Additional Statistics:
   - ☑ Descriptives
   - ☑ Effect size (Cohen's d)
6. Plots:
   - ☑ Descriptives plots

**Expected Results:**
- White mean ≈ 14.03 years
- Black mean ≈ 13.00 years
- t ≈ 4.05, p < 0.001 (significant)
- Cohen's d ≈ 0.38 (small to medium effect)

**What to Show:**
- Group means comparison
- t-statistic and p-value table
- Box plots showing difference
- Effect size interpretation

**Teaching Points:**
- Significant difference (p < 0.05)
- But effect size is modest
- Statistical vs. practical significance

---

## Demo 5: Chi-Square Test (8 min)
**Slide:** "Example 2: Chi-Square Test"

**Dataset:** `gss2014_education_race.csv` (keep loaded)

**JASP Steps:**
1. Frequencies → Contingency Tables
2. Rows: `Party_Label`
3. Columns: `Union_Label`
4. Statistics:
   - ☑ χ²
5. Cells:
   - ☑ Observed counts
   - ☑ Expected counts
   - ☑ Row percentages

**Expected Results:**
- χ² ≈ 6.67, df = 1, p ≈ 0.010 (significant)
- Democrats: ~29% union members
- Republicans: ~18% union members

**What to Show:**
- Cross-tabulation table
- Observed vs. expected counts
- Row percentages
- χ² statistic and p-value

**Teaching Points:**
- Association between variables
- Democrats more likely to be union members
- Observed differs from expected under independence

---

## Demo 6: Correlation (8 min)
**Slide:** "Example 3: Correlation"

**Dataset:** `govt_assistance.csv`

**JASP Steps:**
1. File → Open → govt_assistance.csv
2. Regression → Correlation Matrix
3. Variables:
   - Drag `GovtAsst` and `Unempl` to Variables box
4. Correlation Coefficients:
   - ☑ Pearson (default)
   - ☑ Display pairwise (to show p-values)
5. Plots:
   - ☑ Correlation plots (scatter plots)

**Expected Results:**
- r ≈ 0.73
- p < 0.001 (highly significant)
- Positive direction

**What to Show:**
- Correlation matrix
- Scatter plot (clear positive trend)
- r interpretation (strong positive)
- p-value (highly significant)

**Teaching Points:**
- r = 0.73 is strong correlation
- Positive: as unemployment ↑, support ↑
- Correlation ≠ causation (still need hurdles 1, 2, 4)

---

## Demo 7: Simple Linear Regression (15 min)
**Slide:** "Example: Simple Linear Regression"

**Dataset:** `govt_assistance.csv` (keep loaded)

**JASP Steps:**
1. Regression → Classical → Linear Regression
2. Dependent Variable: `GovtAsst`
3. Covariates: `Unempl`
4. Statistics:
   - ☑ Coefficient estimates (default)
   - ☑ Model fit
   - ☑ Descriptives
5. Plots:
   - ☑ Residuals vs. predicted
   - ☑ Q-Q plot of residuals
6. Additional (optional):
   - Create scatter plot with regression line manually

**Expected Results:**
- Intercept ≈ 35.63 (SE ≈ 3.63)
- Slope ≈ 1.04 (SE ≈ 0.19)
- t ≈ 5.56, p < 0.001 (slope significantly ≠ 0)
- R² ≈ 0.535 (53.5% variance explained)

**What to Show:**
- Coefficients table
- Model summary (R²)
- Residual plots (check assumptions)
- Create scatter with line if time permits

**Teaching Points:**

**Intercept:**
- 35.63 = predicted support when unemployment = 0%
- Often not substantively meaningful

**Slope:**
- 1.04 = for each 1% increase in unemployment, support increases by 1.04%
- This is the KEY coefficient
- Statistically significant (p < 0.001)

**R²:**
- 53.5% of variance in support explained by unemployment
- Substantial, but not complete

**Assumptions:**
- Check residuals vs. predicted (should be randomly scattered)
- Check Q-Q plot (should be roughly linear)

**Causality:**
- This shows covariation (Hurdle 3) ✓
- Still need: mechanism (1), reverse causation (2), confounders (4)
- Cannot claim causation yet!

---

## Time Management

| Demo | Time | Cumulative |
|------|------|------------|
| Categorical Descriptives | 8 min | 8 min |
| Continuous Descriptives | 10 min | 18 min |
| Confidence Intervals | 10 min | 28 min |
| t-test | 8 min | 36 min |
| Chi-square | 8 min | 44 min |
| Correlation | 8 min | 52 min |
| Regression | 15 min | 67 min |

**Total demonstration time:** ~67 minutes
**Hands-on activities:** ~50 minutes (as per original slides)
**Total active learning:** ~117 minutes

---

## Common Student Questions

**Q: Why do my numbers look slightly different?**
A: Small rounding differences are normal. As long as you're in the same ballpark (e.g., r = 0.72 vs. 0.73), you're fine.

**Q: The CSV file won't load in JASP**
A: Make sure you downloaded all files. Check that the file isn't open in Excel. Try closing and reopening JASP.

**Q: I don't see the same menu options**
A: Make sure you're using a recent version of JASP (0.16+). Menu locations may vary slightly by version.

**Q: What if I want to practice with other variables?**
A: Great! Use the gss2014_education_race.csv dataset and try different combinations of variables.

**Q: How do I save my JASP analysis?**
A: File → Save As → Choose location. This saves a .jasp file with your data and all analyses.

---

## Troubleshooting

**Issue:** Variable appears as wrong type (e.g., Race appears as Scale instead of Nominal)
**Fix:** Click the icon next to variable name in data view → Change to correct type

**Issue:** Missing values affecting analysis
**Fix:** Already removed in these datasets, but in general: Options → Exclude cases listwise/pairwise

**Issue:** Can't see plots
**Fix:** Scroll down in results panel. Plots appear after tables.

**Issue:** Results panel is blank
**Fix:** Make sure variables are dragged to correct boxes. Check that analysis is checked/enabled.

---

## Post-Demo Hands-On Activities

**All activities use:** V-Dem-v16-12variables.csv (students should refer to codebook)

### Recommended Exercise Summary for Students:

| Method | Variables | Research Question | Goal |
|--------|-----------|-------------------|------|
| **Independent T-Test** | DV: v2x_polyarchy<br>Grouping: v2exhoshog | Do presidential vs. parliamentary systems differ in democracy levels? | Compare democracy levels across political systems |
| **Linear Regression** | DV: v2x_polyarchy<br>IV: e_gdp | Does economic development predict democratic quality? | Test the impact of GDP on democracy |
| **Correlation** | v2mecenefi & v2x_freexp | Is digital censorship correlated with freedom of expression? | Explore relationship between censorship and media freedom |
| **ANOVA** | DV: v2x_gender<br>Factor: e_regionpol_6C | Does women's empowerment vary by world region? | Determine if gender empowerment varies significantly across regions |

---

After demonstration sections, students work in groups on:

1. **Activity 1: Descriptive Statistics (15 min)**
   - Pick 3-4 variables from V-Dem dataset
   - For continuous vars (v2x_polyarchy, v2x_gender, e_gdp): descriptives, distribution plots, box plots
   - For categorical vars (e_regionpol_6C, v2exhoshog): frequency tables, bar plots
   - Write 2-3 sentences describing findings

2. **Activity 2: Hypothesis Testing (15 min)**
   Students choose ONE:
   - **Option A - T-Test:** Presidential vs. parliamentary systems on democracy (v2x_polyarchy ~ v2exhoshog)
   - **Option B - Correlation:** Internet censorship & freedom of expression (v2mecenefi & v2x_freexp)
   - **Option C - ANOVA:** Women's empowerment by region (v2x_gender ~ e_regionpol_6C)
   - Interpret: p-value, effect size, substantive meaning

3. **Activity 3: Regression Analysis (20 min)**
   - **Research Question:** Does economic development predict democracy?
   - **DV:** v2x_polyarchy | **IV:** e_gdp
   - Run regression, create scatter plot
   - Interpret: slope (GDP effect), R², significance
   - **Critical reflection on causal hurdles:**
     - Mechanism? Reverse causation? Confounders?

---

## Quick Formulas Reference

**Confidence Interval:**
$$\bar{y} \pm 1.96 \times SE$$

**Standard Error:**
$$SE = \frac{SD}{\sqrt{n}}$$

**Cohen's d:**
$$d = \frac{\bar{y}_1 - \bar{y}_2}{SD_{pooled}}$$

**Regression Equation:**
$$Y = a + bX + \epsilon$$

**R² (bivariate):**
$$R^2 = r^2$$

---

## Contact for Technical Issues

- JASP documentation: https://jasp-stats.org/
- JASP support: https://jasp-stats.org/contact/
- Dataset issues: Check `data/README.md`
