SELECT  
  year,
  education_level,
  MAX(IF(contest_type = 'Ensemble Contest', participating_organizations, NULL)) AS ensemble_participants,
  MAX(IF(contest_type = 'Marching Contest', participating_organizations, NULL)) AS marching_partcipants
FROM `music-2-514508.AJBABQ.Ensamble - Marching`
GROUP BY
  year,
  education_level
ORDER BY
  education_level ASC;
