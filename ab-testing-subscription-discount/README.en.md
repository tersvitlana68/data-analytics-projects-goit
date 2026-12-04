# A/B Testing: Impact of a Subscription Discount on Conversion

## Project Overview

This project covers two key stages of A/B testing: experiment planning and analysis of experimental results.

The goal is to evaluate how changing the presentation of a subscription offer in a mobile application affects user conversion.

## Project Objectives

Formulate hypotheses for an A/B test.

Define the target audience and key performance metrics.

Calculate the required sample size and experiment duration.

Analyze experimental data using Python.

Evaluate statistical significance.

Draw data-driven conclusions.

## Part 1. A/B Test Planning

The first part focuses on planning an experiment for a mobile application that offers users a weekly subscription for $4.99.

The proposed change is to present the same subscription offer as a 50% discount.

The experiment plan includes:

Formulating the null and alternative hypotheses.

Defining the target audience and test groups.

Selecting primary and supporting metrics.

Calculating the required sample size and experiment duration.

Defining success criteria and alternative testing ideas.

### Materials

Original assignment and completed work (Google Sheets, Ukrainian)

A/B Test Plan (Markdown)
- [A/B Test Plan (Markdown, English)](lesson_1_ab_test_plan.md)

## Part 2. A/B Test Results Analysis

The second part focuses on analyzing experimental data to determine whether the tested change has a statistically significant effect on conversion.

### Dataset

The dataset contains 19,998 records with the following fields:

user_id — unique user identifier.

timestamp — event date and time.

test_group — experiment group (A or B).

conversion — conversion indicator (0 or 1).

### Analysis Steps

Data loading and preprocessing.

Exploratory Data Analysis (EDA).

Calculation of conversion rates for groups A and B.

Visualization of conversion rates with 95% confidence intervals.

Analysis of daily conversion dynamics.

Statistical significance testing using the Chi-square test.

### Key Results

| Metric | Group A | Group B |
|---|---|---|
| Number of users | 10 013 | 9 985 |
| Number of conversions | 611 | 889 |
| Conversion Rate | 6,10% | 8,90% |

#### Statistical test results:

Chi-square statistic: 56.14

p-value: 6.74 × 10⁻¹⁴

Significance level: 0.05

The p-value is below the significance level of 0.05, indicating a statistically significant difference between the two groups.

Group B demonstrated a higher conversion rate than Group A.

## Project Files

lesson_1_ab_test_plan.md — A/B test planning: hypotheses, metrics, sample size, and success criteria.

A_B_test.ipynb — Jupyter Notebook containing the analysis, calculations, and visualizations.

AB_Test_Subscription_Discount_Report.pdf — Final analytical report.

ab_test_data.csv — Dataset used for the analysis.

## Tools and Technologies

Python

Pandas

Matplotlib

SciPy

Jupyter Notebook

Statistical hypothesis testing

GitHub

## Conclusion

The analysis showed that Group B achieved a higher conversion rate than Group A.

The Chi-square test confirmed that the observed difference was statistically significant.

The results provide evidence of a positive association between the tested change and the increase in conversion.
