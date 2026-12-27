# =============================================================================
# STAT 330 Final Project - Group 4: Rotten Tomatoes vs. Metacritic Ratings
# for Pixar Films (course submission version)
#
# This file contains the R code chunks of pixar_ratings_analysis.qmd,
# verbatim and in the same order. The written explanations are in the .qmd
# and the rendered pixar_ratings_analysis.html.
#
# How to run in RStudio: use "Source with Echo" (Cmd/Ctrl + Shift + Enter)
# or run it line by line. Plain "Source" runs the code but does not print
# the results or draw the plots.
#
# The data are read directly from the TidyTuesday URL, so an internet
# connection is needed.
# =============================================================================

library(dplyr)
library(ggplot2)
library(readr)

pixar_raw <- read_csv("https://raw.githubusercontent.com/rfordatascience/tidytuesday/main/data/2025/2025-03-11/public_response.csv")

glimpse(pixar_raw)

pixar_raw |>
  summarise(
    n_films = n(),
    n_distinct_films = n_distinct(film),
    missing_rotten_tomatoes = sum(is.na(rotten_tomatoes)),
    missing_metacritic = sum(is.na(metacritic))
  )

pixar_clean <- pixar_raw |>
  filter(!is.na(rotten_tomatoes), !is.na(metacritic)) |>
  mutate(diff = rotten_tomatoes - metacritic)

nrow(pixar_clean)

summary(pixar_clean |> select(rotten_tomatoes, metacritic, diff))

summary_table <- data.frame(
  score = c("Rotten Tomatoes", "Metacritic", "Difference (RT - MC)"),
  mean = c(mean(pixar_clean$rotten_tomatoes), mean(pixar_clean$metacritic), mean(pixar_clean$diff)),
  median = c(median(pixar_clean$rotten_tomatoes), median(pixar_clean$metacritic), median(pixar_clean$diff)),
  sd = c(sd(pixar_clean$rotten_tomatoes), sd(pixar_clean$metacritic), sd(pixar_clean$diff)),
  variance = c(var(pixar_clean$rotten_tomatoes), var(pixar_clean$metacritic), var(pixar_clean$diff))
)

summary_table

pixar_clean |>
  mutate(
    comparison = case_when(
      diff > 0 ~ "RT higher",
      diff == 0 ~ "Same score",
      diff < 0 ~ "MC higher"
    )
  ) |>
  count(comparison)

pixar_clean |>
  filter(diff == min(diff) | diff == max(diff)) |>
  select(film, rotten_tomatoes, metacritic, diff)

ggplot(pixar_clean, aes(x = diff)) +
  geom_histogram(binwidth = 5) +
  labs(
    title = "Histogram of Score Differences",
    x = "Rotten Tomatoes minus Metacritic (points)",
    y = "Number of films"
  )

ggplot(pixar_clean, aes(sample = diff)) +
  stat_qq() +
  stat_qq_line() +
  labs(
    title = "Normal Q-Q Plot of Score Differences",
    x = "Theoretical quantiles",
    y = "Sample quantiles"
  )

t.test(
  pixar_clean$rotten_tomatoes,
  pixar_clean$metacritic,
  paired = TRUE,
  alternative = "two.sided",
  conf.level = 0.95
)
