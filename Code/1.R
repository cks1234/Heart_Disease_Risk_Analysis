# 1. SETUP: Load Required Packages
install.packages("tidyverse")
install.packages("broom")
library(tidyverse)
library(broom)

# 2. DATA LOADING
file_path <- "C:/Users/cks12/AppDev/Heart_Disease_Risk_Analysis/Data/heart_disease_uci.csv"
df <- readr::read_csv(file_path)

# 3. DATA PRE-PROCESSING & CLEANING
df <- df %>%
  mutate(across(where(is.character), ~na_if(., "?")))

df <- df %>%
  mutate(
    target = ifelse(num > 0, 1, 0),
    target = factor(target, levels = c(0, 1), labels = c("No Disease", "Disease"))
  ) %>%
  select(-num, -id, -dataset)

df <- df %>%
  mutate(
    across(c(sex, cp, restecg, fbs, exang), factor)
  )

# 4. MISSING VALUE HANDLING & FINAL DATA PREP
df_model <- df %>%
  select(-ca, -thal, -slope)

df_clean <- na.omit(df_model)

# 5. LOGISTIC REGRESSION MODELING
model_logistic <- glm(target ~ ., 
                      data = df_clean, 
                      family = "binomial")

print(summary(model_logistic))

# 6. CALCULATE ODDS RATIOS & VISUALIZE

odds_ratio_data <- tidy(model_logistic, conf.int = TRUE, exponentiate = TRUE)

odds_ratio_plot_data <- odds_ratio_data %>%
  filter(term != "(Intercept)", p.value < 0.1) %>%
  mutate(term = forcats::fct_reorder(term, estimate)) 

print(odds_ratio_plot_data %>% select(term, estimate, conf.low, conf.high, p.value))

p_odds_ratio <- odds_ratio_plot_data %>%
  ggplot(aes(x = estimate, y = term)) +
  geom_point(color = "darkblue", size = 3) + 
  geom_errorbarh(aes(xmin = conf.low, xmax = conf.high), height = 0.2, color = "darkblue") + 
  geom_vline(xintercept = 1, linetype = "dashed", color = "red", linewidth = 1) + 
  labs(title = "Statistically Significant Odds Ratios for Heart Disease",
       subtitle = "Based on Logistic Regression Model (p < 0.1)",
       x = "Odds Ratio (Exp(Estimate))",
       y = "Predictor Variable") +
  theme_minimal() +
  theme(plot.title = element_text(face = "bold"))

print(p_odds_ratio)

