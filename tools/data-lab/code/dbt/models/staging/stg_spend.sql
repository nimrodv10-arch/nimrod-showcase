SELECT CAST(date AS DATE) AS spend_date, region, channel, spend_usd, impressions, clicks
FROM {{ source('secureapp', 'spend_daily') }}
