WITH yearly_members AS (
  SELECT
    year,
    education_level,
    member_organizations,

    LAG(member_organizations) OVER (
      PARTITION BY education_level
      ORDER BY year
    ) AS previous_members,

    LAG(year) OVER (
      PARTITION BY education_level
      ORDER BY year
    ) AS previous_year

  FROM
    `music-2-514508.AJBARQ1.RQ1_Corrected` 
  WHERE
    year BETWEEN 2015 AND 2025
)

SELECT
  year,
  education_level,
  member_organizations,

  CASE
    WHEN year - previous_year = 1
    THEN ROUND(
      (member_organizations - previous_members)
      / NULLIF(previous_members, 0) * 100,
      2
    )
    ELSE NULL
  END AS annual_change_percent

FROM
  yearly_members

ORDER BY
  education_level,
  year;
