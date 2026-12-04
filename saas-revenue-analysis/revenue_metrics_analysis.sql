SELECT *
FROM information_schema.tables
WHERE table_name = 'games_paid_users';
SELECT *
FROM project.games_payments;
----------------------------------------

--- Скільки кожен user платить щомісяця

WITH monthly_revenue AS (
SELECT 
    DATE(DATE_TRUNC('month', payment_date)) AS payment_month,
    user_id,
    SUM(revenue_amount_usd) AS total_revenue
FROM project.games_payments
GROUP BY payment_month, user_id
),

--- Порівняння з попереднім/наступним місяцем

settlement_months AS (
    SELECT
        user_id,
        payment_month,
        total_revenue,

        DATE(payment_month - INTERVAL '1 month') AS previous_calendar_month,
        DATE(payment_month + INTERVAL '1 month') AS next_calendar_month,

        LAG(total_revenue) OVER (
            PARTITION BY user_id 
            ORDER BY payment_month
        ) AS previous_paid_month_revenue,

        LAG(payment_month) OVER (
            PARTITION BY user_id 
            ORDER BY payment_month
        ) AS previous_paid_month,

        LEAD(payment_month) OVER (
            PARTITION BY user_id 
            ORDER BY payment_month
        ) AS next_paid_month

    FROM monthly_revenue
),

--- Прапорці для фінансових метрик

financial_metrics AS (
SELECT
    payment_month,
    user_id,
    total_revenue,

    previous_paid_month,
    next_paid_month,
    previous_paid_month_revenue,

     -- new paid user
    CASE 
        WHEN previous_paid_month IS NULL
             OR previous_paid_month <> previous_calendar_month
        THEN 1 
        ELSE 0 
    END AS is_new_paid_user,

    -- churned user
    CASE 
        WHEN next_paid_month IS NULL
             OR next_paid_month <> next_calendar_month
        THEN 1 
        ELSE 0 
    END AS is_churned_user,

    -- expansion / contraction
    total_revenue - COALESCE(previous_paid_month_revenue, 0) AS revenue_delta

FROM settlement_months
)

--SELECT *
--FROM monthly_revenue mr
--JOIN settlement_months sm
   -- ON mr.payment_month = sm.payment_month
  -- AND mr.user_id = sm.user_id
--SELECT *
--FROM financial_metrics

--- Підсумкова таблиця

SELECT
    fm.payment_month,
    fm.user_id,

    gpu.game_name,
    gpu.language,
    gpu.age,
    gpu.has_older_device_model,

    fm.total_revenue,
    fm.previous_paid_month,
    fm.next_paid_month,
    fm.previous_paid_month_revenue,

    fm.is_new_paid_user,
    fm.is_churned_user,
    fm.revenue_delta

FROM financial_metrics fm
LEFT JOIN project.games_paid_users gpu
    ON fm.user_id = gpu.user_id
order by payment_month