# SSPS4403 Seminar Slide Decks

This folder contains Quarto Revealjs presentation slide decks for the SSPS4403 Research Methods seminars.

## Files

- **week-03.qmd**: Week 03 seminar covering Chapters 3-6 (Causality, Research Design, Survey Methods, Measurement)
- **week-04.qmd**: Week 04 seminar covering Chapters 7-10 (Descriptive Statistics, Probability, Hypothesis Testing, Regression)
- **references.bib**: Bibliography file with the textbook citation
- **_extensions/**: Sydney Quarto template extension
- **assets/**: University of Sydney branding assets
- **_quarto.yml**: Quarto configuration

## Rendering the Slides

### Prerequisites

1. Install [Quarto](https://quarto.org/docs/get-started/)
2. Ensure you have the Sydney Quarto template extension (already included in `_extensions/` folder)

### Render to HTML Slides

From the `slide/` directory, run:

```bash
# Render Week 03 slides
quarto render week-03.qmd

# Render Week 04 slides
quarto render week-04.qmd

# Render both
quarto render
```

This will create:
- `week-03.html` - Interactive Revealjs presentation
- `week-04.html` - Interactive Revealjs presentation

### Viewing the Slides

Open the `.html` files in a web browser.

**Navigation:**
- Arrow keys or space bar to advance
- 'f' for fullscreen
- 's' for speaker notes (if added)
- 'o' for overview mode
- '?' for help

## Customization

### References and Citations

The slides use proper academic citations via BibTeX:

- References are stored in `references.bib`
- Cite using `@kellstedt_Fundamentals_2022`
- A References slide appears at the end of each presentation
- To add more references, edit `references.bib` and cite with `@citation_key`

### Changing Colors

The template uses University of Sydney brand colors:
- **Ochre** (#e64626) - Section headers
- **Charcoal** (#424242) - Body text
- **Navy** (#1a355e) - Links
- **Eucalypt** (#71a499) - Accents

To use custom colors for section dividers:
```markdown
# Section Title {background-color="#e64626"}
```

### Adding Your Information

Edit the YAML header in each `.qmd` file:

```yaml
---
title: "Your Title"
subtitle: "Your Subtitle"
author:
  - name: Your Name
    affiliations: The University of Sydney
---
```

### Logo

To add/remove the University logo, edit `_quarto.yml`:

```yaml
format:
  sydney-revealjs:
    logo: assets/usyd-logo-horizontal.svg  # Comment out to remove
```

## Slide Structure

Both presentations follow this structure:

1. **Welcome & Objectives** - Overview and learning goals
2. **Conceptual Content** - Mini-lectures with key concepts
3. **Interactive Activities** - Marked with blue backgrounds
4. **JASP Demonstrations** - Live coding sections
5. **Hands-On Practice** - Student activities
6. **Wrap-Up** - Summary and next steps

### Activity Slides

Slides with `{background-color="#1a355e"}` (navy) indicate interactive activities or hands-on components.

### Time Indicators

Activity and demonstration slides include static time indicators to help manage time:

- Timers appear in the **top-right corner** of activity slides
- Displayed in **ochre** (#e64626) to match USyd branding
- Show allocated time for each activity (non-interactive)
- Use your own timer/clock to track actual elapsed time

**Activity durations:**
- **Week 03:** 20 min (Causal Claims), 20 min (Design Matching), 35 min (Variable Exploration)
- **Week 04:** 15 min (Descriptive Stats), 10 min (CIs), 15 min (Hypothesis Test), 20 min (Regression), plus demo times

## Tips for Presenting

1. **Live Demos**: Plan to switch between slides and JASP during demonstration sections
2. **Incremental Reveals**: Use `:::  {.incremental}` blocks to reveal content step-by-step
3. **Checkpoints**: Built-in pauses after activities for questions
4. **Timing**: Each deck designed for ~180 minutes with breaks

## Exporting to PDF

To create PDF versions for distribution:

```bash
quarto render week-03.qmd --to pdf
quarto render week-04.qmd --to pdf
```

Note: Some interactive features won't work in PDF format.

## Troubleshooting

**Problem:** Template not found
- **Solution:** Ensure `_extensions/sydney/` folder exists in the `slide/` directory

**Problem:** Assets/images not loading
- **Solution:** Check that `assets/` folder is in the `slide/` directory

**Problem:** Rendering fails
- **Solution:** Run `quarto check` to verify Quarto installation

## Additional Resources

- [Quarto Revealjs Documentation](https://quarto.org/docs/presentations/revealjs/)
- [Sydney Template Repository](https://github.com/fraba/sydney-quarto-template)
- [JASP Documentation](https://jasp-stats.org/)

## Notes for Instructors

### Week 03 Slides
- **Duration:** 180 minutes
- **Activities:** 3 interactive exercises (pairs and small groups)
- **JASP Components:** Introduction, interface tour, descriptive exploration
- **Materials Needed:** Causal claims handout, design scenarios handout, variable exploration worksheet

### Week 04 Slides
- **Duration:** 180 minutes
- **Activities:** 3 hands-on JASP exercises (pairs)
- **JASP Components:** Descriptive statistics, t-tests, chi-square, correlation, regression
- **Materials Needed:** Descriptive statistics worksheet, hypothesis testing worksheet, regression analysis worksheet

### Adapting for Your Context

Feel free to:
- Add/remove slides based on time
- Insert your own examples and datasets
- Adjust activity timings
- Add speaker notes using:
  ```markdown
  ::: {.notes}
  These are speaker notes only visible in presenter mode
  :::
  ```

## Contact

For questions about the slide content or SSPS4403 course:
- Unit coordinator: [Add contact info]
- Template issues: See [sydney-quarto-template repo](https://github.com/fraba/sydney-quarto-template)
