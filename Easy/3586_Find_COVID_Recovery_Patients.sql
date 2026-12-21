/* Write your T-SQL query statement below */
/* Write your T-SQL query statement below */
With FirstPositiveTest as (
    Select 
      patient_id,
      min(test_date) as first_postive_date
    From 
      covid_tests
    Where
      result = 'Positive'
    Group by 
      patient_id
),
FirstNegativeTestAfterPositive as (
    Select 
      c.patient_id,
      min(c.test_date) as first_negative_date
    From 
      covid_tests c
    Join 
      FirstPositiveTest fp
      on c.patient_id = fp.patient_id
    Where 
      c.result = 'Negative'
      and c.test_date > fp.first_postive_date
    Group by 
      c.patient_id
)
Select 
  p.patient_id,
  p.patient_name,
  p.age,
  DATEDIFF(day,fp.first_postive_date, fn.first_negative_date) as recovery_time
From 
  patients p
Join 
  FirstPositiveTest fp 
  on p.patient_id = fp.patient_id
Join 
  FirstNegativeTestAfterPositive fn 
  on p.patient_id = fn.patient_id
Order by 
  recovery_time,
  p.patient_name ;