SELECT
  year,
  education_level,
  ROUND(participating_organizations / member_organizations * 100,2) AS participation_rate
FROM 
    `music-2-514508.AJBARQ2.Competition Participation` 
WHERE
  contest_type = 'Wind Band Competition'
ORDER BY 
  year,education_level
