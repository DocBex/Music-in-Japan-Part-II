SELECT
  education_level,
  MAX(IF(year = 2015, member_organizations, NULL)) AS members_2015,
  MAX(IF(year = 2025, member_organizations, NULL)) AS members_2025,

  ROUND(
    (
      MAX(IF(year = 2025, member_organizations, NULL))
      - MAX(IF(year = 2015, member_organizations, NULL))
    )
    / NULLIF(MAX(IF(year = 2015, member_organizations, NULL)), 0) * 100,
    2
  ) AS percentage_change

FROM
  `music-2-514508.AJBARQ1.RQ1_Corrected` 

WHERE
  year IN (2015, 2025)

GROUP BY
  education_level

ORDER BY
  percentage_change ASC;
