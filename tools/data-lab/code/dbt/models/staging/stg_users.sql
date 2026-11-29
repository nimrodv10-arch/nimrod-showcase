SELECT
  user_id,
  CAST(signup_date AS DATE) AS signup_date,
  CAST(signup_ts AS TIMESTAMP) AS signup_ts,
  region,
  platform,
  acq_channel,
  converted = 1 AS is_paid,
  plan,
  price_usd,
  SAFE_CAST(cancel_date AS DATE) AS cancel_date
FROM {{ source('secureapp', 'users') }}
