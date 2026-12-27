# Pixar Film Ratings: Rotten Tomatoes vs. Metacritic

Do Rotten Tomatoes and Metacritic score the same Pixar film differently? This project compares both scores for 23 films with a paired t-test.

**Tools:** R, dplyr, ggplot2, readr, Quarto

## Key findings

- Rotten Tomatoes scores averaged **9.2 points higher** than Metacritic scores (95% CI: 5.5 to 12.9; t = 5.20, df = 22, p < 0.001).
- Rotten Tomatoes was higher for 20 of 23 films. Two films tied, and only *Cars 2* scored higher on Metacritic.
- The sites measure different things: Rotten Tomatoes reports the share of positive reviews, while Metacritic reports a weighted average of critic scores.

![Histogram of score differences](figures/histogram_differences.png)

## Limitations

- The data cover Pixar films from 1995 to 2020, not a random sample, so the results do not extend to other studios.
- Some films are sequels, so treating them as independent is an approximation.
- The sample is small (n = 23), with two outliers: *Cars 2* (-17) and *Onward* (+27).

## Run it

Run `pixar_ratings_analysis.R`, or render `pixar_ratings_analysis.qmd` with Quarto. Both read the data from the TidyTuesday repository, so an internet connection is needed.

## Data source

Pixar Films dataset, [TidyTuesday 2025, Week 10](https://github.com/rfordatascience/tidytuesday/tree/main/data/2025/2025-03-11), from the [pixarfilms](https://github.com/erictleung/pixarfilms) R package.

## About

Final project by a team of four for Statistical Inference (STAT 330) at Cal State East Bay, Fall 2026. I led the R analysis, including the condition checks, paired t-test, and figures. Data cleaning was done together with a teammate. AI tools, including Claude, were used to help write the R code and build the figures.
