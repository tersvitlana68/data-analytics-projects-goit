## Lesson 1. Planning an A/B Test

### Task description

A mobile application offers users a weekly subscription for $4.99 after onboarding.

The current conversion rate among users who reach the subscription screen is 17%.

The team proposes a new paywall design that presents the same $4.99 subscription as a 50% discount.

The application receives approximately 2,000 installs per day. About 34% of users reach the subscription screen.

Users are randomly assigned to test groups at the app-install level. Therefore, the experiment evaluates the impact of the new design on the entire user funnel.

### 1. Hypothesis

Alternative hypothesis (H1):

Presenting the subscription price as a 50% discount will increase the conversion rate to subscription compared with the current design.

Null hypothesis (H0):

The new design will not significantly change the subscription conversion rate.

### 2. Target audience

All new users who install the mobile application during the experiment.

Users are randomly assigned to one of two groups at the app-install level:

Control group (A): current subscription screen.

Test group (B): new subscription screen with a 50% discount message.

Approximately 34% of all users reach the subscription screen.

### 3. Metrics

Primary metric:

Conversion Rate (CR) — the proportion of users who purchase a subscription.

Supporting metrics:

ARPU — average revenue per user.

ARPPU — average revenue per paying user.

Revenue per user.

### 4. Sample size and experiment duration

Experiment assumptions:

Parameter

Value

Baseline conversion rate

17%

Expected relative improvement

20%

Significance level (α)

0.05

Statistical power

80%

Daily installs

2,000

Number of test groups

2

Based on these assumptions:

Required sample size: 2,765 users per group.

Total sample size: 5,530 users.

Estimated experiment duration: approximately 3 days.

### 5. Success criteria and action plan

Successful experiment:

If the test group demonstrates a statistically significant increase in conversion, from 17% to approximately 20.4%, the new design can be considered effective.

The expected improvement corresponds to approximately 94 additional purchases during the experiment.

Unsuccessful experiment:

If the difference is not statistically significant or the expected improvement is not achieved, retain the current design and investigate alternative approaches.

### 6. Alternative ideas

If the experiment does not produce the expected result, consider testing:

Offering a free trial subscription for three visits.

Changing the value proposition by highlighting key benefits and adding social proof.

This document presents the planning stage of the A/B testing project. The second part of the project covers the analysis of A/B test results using Python and statistical methods.
