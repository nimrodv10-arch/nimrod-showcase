SELECT
  user_id,
  CAST(touch_ts AS TIMESTAMP) AS touch_ts,
  LOWER(REPLACE(TRIM(channel), ' ', '_')) AS channel
FROM {{ source('secureapp', 'touchpoints') }}
