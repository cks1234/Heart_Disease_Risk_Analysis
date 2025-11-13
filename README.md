

## Heart Disease Risk Factor Analysis using Logistic Regression

### Project Overview

This project utilizes logistic regression to identify and quantify the most significant risk factors for heart disease using the **Heart Disease UCI Dataset**. The primary goal is to build a highly interpretable model that aids in early patient triage and efficient allocation of limited medical resources.

### Key Findings & Business Insights

The analysis, performed on 740 cleaned patient records, identified several factors with strong statistical significance ($p < 0.05$). The model achieved an overall **accuracy of 80.95%**.

The most critical insights derived from the Odds Ratios (OR) are:

| Predictor Factor | Estimate (OR) | $p\text{-value}$ | Medical/Policy Insight |
| :--- | :--- | :--- | :--- |
| **Sex: Male** | $\mathbf{3.67}$ | $4.22\text{e-}07$ | **Men** have $3.67$ times the odds of disease compared to women, suggesting a need for gender-specific screening emphasis. |
| **Exercise-Induced Angina (exang: TRUE)** | $\mathbf{2.74}$ | $1.29\text{e-}05$ | Patients with chest pain during exercise should be prioritized for immediate, definitive diagnostic testing. |
| **ST Depression (oldpeak)** | $\mathbf{1.87}$ | $4.20\text{e-}08$ | A 1-unit increase in the severity of ST depression during exercise significantly increases risk. |
| **Atypical Angina (cp: atypical angina)** | $\mathbf{0.16}$ | $6.34\text{e-}10$ | This specific symptom drastically **reduces** the odds of true heart disease, suggesting these patients can be directed toward less invasive, cost-effective initial diagnostic paths. |

### Technical Stack

* **Language:** **R** (Primary analysis and statistical rigor)
* **R Packages:** `tidyverse` (Data manipulation), `broom` (Model tidying), `ggplot2` (Visualization)
* **Statistical Model:** Logistic Regression (`glm(family="binomial")`)

### Analysis Workflow

The project followed a robust data science pipeline:

#### 1. Data Preparation & Cleaning
* Initial data was loaded (920 rows).
* Standarized missing values (`?`) were converted to `NA`.
* The multi-class target variable (`num` 0-4) was engineered into a binary factor (`target`: No Disease / Disease).
* High-cardinality and high-missingness columns (`ca`, `thal`, `slope`) were removed to preserve the sample size and model stability.
* Final cleaned dataset used: **740 rows**.

#### 2. Model Building & Training
* **Model Selection:** We employed Logistic Regression (`glm(family="binomial")`) due to its high interpretability, which is essential for medical domain applications.
* **Training:** The model was trained using the cleaned 740 patient records.

#### 3. Model Evaluation
* **Model Fit:** The model successfully reduced the Null Deviance ($1024.94$) to a Residual Deviance ($621.78$), showing strong explanatory power ($\mathbf{\Delta\text{Deviance} = 403.16}$).
* **Variable Significance:** All key factors were confirmed to be statistically significant ($p < 0.1$).

#### 4. Classification Performance
* **Accuracy:** $80.95\%$
* **Confusion Matrix:**
    * True Positives (Correctly predicted Disease): 312
    * False Negatives (Missed Disease): 71
    * True Negatives (Correctly predicted No Disease): 287
    * False Positives (Unnecessary Testing): 70

#### 5. Results Visualization

The visualization confirms that the 95% confidence intervals for the primary risk factors (Sex: Male, exang: TRUE, oldpeak) do not overlap with the null line (OR=1), validating their robust impact.


### Key Model Insights

1.  **Highest Risk Multiplier: Sex**
    **Male sex ($\text{OR} = 3.67$)** is the most powerful independent predictor. Men have **3.67 times the odds** of heart disease, demanding focused, gender-specific screening campaigns.

2.  **Strong Symptomatic Predictor: Exercise Angina**
    **Exercise-Induced Angina** ($\text{OR} = 2.74$) and $\text{ST}$ Depression ($\text{oldpeak}$, $\text{OR}=1.87$) strongly correlate with disease. These symptoms must trigger **immediate high-priority triage**.

3.  **Safety Signal: Atypical Chest Pain**
    The presence of **Atypical Angina** ($\text{OR} = 0.16$) reduces the odds of disease by **84%**. This supports de-escalating diagnostics for this patient group, leading to **significant cost savings**.
