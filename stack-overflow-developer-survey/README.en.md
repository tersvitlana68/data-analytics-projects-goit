# 2025 Stack Overflow Developer Survey: Data Analysis with Python

Analysis of the 2025 Stack Overflow Developer Survey results using Python and the Pandas library.

**Project completion date:** March 22, 2026.

## Project Objectives

To explore responses from Stack Overflow survey participants and analyze developers' professional experience, programming language usage, learning methods, compensation levels, and remote work patterns.

## Tools & Technologies

- **Python**
- **Pandas**
- **Jupyter Notebook**

## Data Source

The analysis is based on the results of the **Stack Overflow Developer Survey 2025**.

**Official source:**

[Stack Overflow Developer Survey 2025](https://survey.stackoverflow.co/2025/)

**Data files used in the GoIT educational project:**

- `survey_results_public.csv` — main survey response dataset.
- `survey_results_schema.csv` — survey data schema and field descriptions.

The main response file is not included in this repository due to its large size (134 MB).

To run the notebook, download both CSV files and place them in the same folder as the notebook.

**Download the data files:**

- [Survey results (CSV)](https://drive.google.com/file/d/1o09iP2xhEpXNPc5aZ9NzIjhdabY3Hu2V/view?usp=sharing)
- [Survey schema (CSV)](https://drive.google.com/file/d/1bz31nhg0lqkQ1jnAKaKIqCSpT_aEJplb/view?usp=sharing)

## Tasks Performed

1. Determined the total number of survey respondents.
2. Checked the completeness of participants' responses.
3. Calculated the mean, median, and mode of professional experience.
4. Identified the number of developers working remotely.
5. Analyzed the percentage of respondents who use Python.
6. Examined the number of developers who learned programming through online courses.
7. Analyzed the mean and median annual compensation of Python developers by country.
8. Examined the educational background of respondents with the highest annual compensation.
9. Investigated Python usage across different age groups.
10. Analyzed the industries of remote workers whose compensation was in the upper quartile.

## Additional Analysis

An additional analysis examined the distribution of high annual compensation values, including compensation after excluding the top 5% of observations.

## Key Results

- **Total number of survey respondents:** 49,191.
- **Percentage of respondents who use Python:** 37.5%.
- **Number of remote workers:** 10,931.
- **Number of respondents who learned programming through online courses:** 10,973.
- The largest number of remote workers with compensation in the upper quartile are employed in **Software Development**.

## Project Structure

| File | Description |
|:---|:---|
| **README.md** | Project description (Ukrainian) |
| **stack_overflow_survey_analysis.ipynb** | Jupyter Notebook containing code, results, and analysis |
| **survey_results_schema.csv** | Survey schema and field descriptions |

## Conclusion

This project analyzes the 2025 Stack Overflow Developer Survey using Python and Pandas. It explores developers' professional experience, Python usage, learning methods, compensation levels, and remote work patterns.

The analysis involved data cleaning, filtering, grouping, and statistical analysis techniques.
