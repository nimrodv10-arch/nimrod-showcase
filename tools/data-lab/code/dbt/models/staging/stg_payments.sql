SELECT user_id, CAST(payment_date AS DATE) AS payment_date, amount_usd
FROM {{ source('secureapp', 'payments') }}
