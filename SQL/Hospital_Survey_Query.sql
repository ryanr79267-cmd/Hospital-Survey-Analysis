/********************************************************************************************************************************************************************
Author: Ryan Rodriguez

Business Question: Which facilities have the lowest ratings?

---------------------------------------------------------------------------------------------------------------------------------------------------------------------

Step 1: Import data using flat file import into table OAS_CAHPS_Hospital_Survey

********************************************************************************************************************************************************************/
USE [Projects]

GO

DROP TABLE IF EXISTS OAS_CAHPS_Hospital_Survey
CREATE TABLE OAS_CAHPS_Hospital_Survey(
	ID INT IDENTITY(1,1)PRIMARY KEY,
	[Facility_ID] [varchar](50) NOT NULL,
	[Facility_Name] [varchar](80) NOT NULL,
	[Address] [varchar](80) NOT NULL,
	[City_Town] [varchar](50) NOT NULL,
	[State] [varchar](50) NOT NULL,
	[ZIP_Code] [varchar](50) NOT NULL,
	[County_Parish] [varchar](50) NOT NULL,
	[Telephone_Number] [varchar](50) NOT NULL,
	[OAS_CAHPS_Measure_ID] [nvarchar](50) NOT NULL,
	[OAS_CAHPS_Question] [varchar](120) NOT NULL,
	[OAS_CAHPS_Answer_Description] [varchar](100) NOT NULL,
	[OAS_CAHPS_Answer_Percent] [varchar](50) NOT NULL,
	[OAS_CAHPS_Answer_Percent_Footnote] [varchar](50) NULL,
	[OAS_CAHPS_Linear_Mean_Value] [nvarchar](50) NOT NULL,
	[Number_of_Completed_Surveys] [varchar](50) NULL,
	[Number_of_Completed_Surveys_Footnote] [varchar](50) NULL,
	[Survey_Response_Rate_Percent] [varchar](50) NULL,
	[Survey_Response_Rate_Percent_Footnote] [varchar](50) NULL,
	[Start_Date] [date] NOT NULL,
	[End_Date] [date] NOT NULL
) 
GO 

INSERT INTO OAS_CAHPS_Hospital_Survey(Facility_ID,
Facility_Name,
Address,
City_Town,
State,
ZIP_Code,
County_Parish,
Telephone_Number,
OAS_CAHPS_Measure_ID,
OAS_CAHPS_Question,
OAS_CAHPS_Answer_Description,
OAS_CAHPS_Answer_Percent,
OAS_CAHPS_Answer_Percent_Footnote,
OAS_CAHPS_Linear_Mean_Value,
Number_of_Completed_Surveys,
Number_of_Completed_Surveys_Footnote,
Survey_Response_Rate_Percent,
Survey_Response_Rate_Percent_Footnote,
Start_Date,
End_Date)
SELECT *
FROM OQR_OAS_CAHPS_BY_HOSPITAL (nolock)

GO

/********************************************************************************************************************************************************************
Step 2: Explore data
Find duplicate rows
********************************************************************************************************************************************************************/

SELECT *,COUNT(*) AS total_rows
FROM OAS_CAHPS_Hospital_Survey (nolock)
GROUP BY ID,
Facility_ID,
Facility_Name,
Address,
City_Town,
State,
ZIP_Code,
County_Parish,
Telephone_Number,
OAS_CAHPS_Measure_ID,
OAS_CAHPS_Question,
OAS_CAHPS_Answer_Description,
OAS_CAHPS_Answer_Percent,
OAS_CAHPS_Answer_Percent_Footnote,
OAS_CAHPS_Linear_Mean_Value,
Number_of_Completed_Surveys,
Number_of_Completed_Surveys_Footnote,
Survey_Response_Rate_Percent,
Survey_Response_Rate_Percent_Footnote,
Start_Date,
End_Date
having count(*) > 1
/********************************************************************************************************************************************************************
Check columns for inconsistencies
********************************************************************************************************************************************************************/

SELECT * 
FROM OAS_CAHPS_Hospital_Survey (nolock)
WHERE Facility_Name NOT LIKE upper(Facility_Name) COLLATE SQL_Latin1_General_CP1_CS_AS

SELECT column_name, data_type, is_nullable 
FROM information_schema.columns 
where table_name = 'OAS_CAHPS_Hospital_Survey'
/********************************************************************************************************************************************************************
Step 3: Clean the data
Replace footnote nulls with 'No footnote'
********************************************************************************************************************************************************************/

update OAS_CAHPS_Hospital_Survey
set OAS_CAHPS_Answer_Percent_Footnote = CASE WHEN OAS_CAHPS_Answer_Percent_Footnote IS NULL THEN 'No footnote' ELSE OAS_CAHPS_Answer_Percent_Footnote END,
Number_of_Completed_Surveys_Footnote = CASE WHEN Number_of_Completed_Surveys_Footnote IS NULL THEN 'No footnote' ELSE Number_of_Completed_Surveys_Footnote END,
Survey_Response_Rate_Percent_Footnote = CASE WHEN Survey_Response_Rate_Percent_Footnote IS NULL THEN 'No footnote' ELSE Survey_Response_Rate_Percent_Footnote END
where OAS_CAHPS_Answer_Percent_Footnote IS NULL OR Number_of_Completed_Surveys_Footnote IS NULL OR Survey_Response_Rate_Percent_Footnote IS NULL
/********************************************************************************************************************************************************************
Correct inconsistent formatting for Facility_Name column
********************************************************************************************************************************************************************/

update OAS_CAHPS_Hospital_Survey
set Facility_Name = upper(Facility_Name)
WHERE Facility_Name NOT LIKE upper(Facility_Name) COLLATE SQL_Latin1_General_CP1_CS_AS
/********************************************************************************************************************************************************************
Step 4: Create View
Filter out rows without data and create rating column based on the type of received feedback
********************************************************************************************************************************************************************/

GO
DROP VIEW IF EXISTS vw_HospitalSurvey
GO
CREATE VIEW vw_HospitalSurvey
AS
SELECT 
Facility_Name,
Address,
City_Town,
County_Parish,
State,
ZIP_Code,
OAS_CAHPS_Question,
OAS_CAHPS_Answer_Description,
CASE WHEN OAS_CAHPS_Question LIKE '%NO%' COLLATE SQL_Latin1_General_CP1_CS_AS THEN 'Not recommended'
WHEN OAS_CAHPS_Question LIKE '%not%' THEN 'Negative'
WHEN OAS_CAHPS_Question LIKE '%YES%' THEN 'Recommended'
WHEN OAS_CAHPS_Answer_Description LIKE '%low%' THEN 'Low'
WHEN OAS_CAHPS_Answer_Description LIKE '%medium%' THEN 'Medium'
WHEN OAS_CAHPS_Answer_Description LIKE '%high%' THEN 'High'
WHEN OAS_CAHPS_Answer_Description LIKE '%linear mean score%' THEN 'Score'
WHEN OAS_CAHPS_Answer_Description LIKE '%somewhat%' or OAS_CAHPS_Answer_Description LIKE '%probably%' THEN 'Neutral'
ELSE 'Positive' END AS Rating,
OAS_CAHPS_Answer_Percent = CASE WHEN OAS_CAHPS_Answer_Percent LIKE 'Not Applicable' THEN OAS_CAHPS_Linear_Mean_Value ELSE OAS_CAHPS_Answer_Percent END,
Number_of_Completed_Surveys,
Survey_Response_Rate_Percent
FROM OAS_CAHPS_Hospital_Survey (nolock)
WHERE Number_of_Completed_Surveys_Footnote NOT IN ('5','19','1') AND  OAS_CAHPS_Answer_Percent_Footnote NOT IN ('5','19','1')
AND Survey_Response_Rate_Percent_Footnote NOT IN ('5','19','1') 
GO 

SELECT *FROM vw_HospitalSurvey

/********************************************************************************************************************************************************************
Step 5: Create stored procedure
Create stored procedure usp_Hospital_RatingsByFacility_Show with parameters rating, recommendation, hospital, and state
********************************************************************************************************************************************************************/


GO
ALTER PROC usp_Hospital_RatingsByFacility_Show
@rating varchar(10) = NULL,
@recommendation varchar(15) = NULL,
@hospital varchar(74) = NULL,
@state varchar(2) = NULL
AS
SELECT 
Facility_Name,
Address,
City_Town,
County_Parish,
State,
ZIP_Code,
OAS_CAHPS_Question,
OAS_CAHPS_Answer_Description,
Rating,
(CAST(OAS_CAHPS_Answer_Percent AS float) /100) AS OAS_CAHPS_Answer_Percent,
CAST(Number_of_Completed_Surveys AS int) AS Number_of_Completed_Surveys,
(CAST(Survey_Response_Rate_Percent AS float) /100) AS Survey_Response_Rate_Percent
FROM vw_HospitalSurvey (nolock)
WHERE (Rating = CASE WHEN @rating IS NOT NULL then @rating WHEN @recommendation IS NOT NULL then @recommendation ELSE Rating END 
OR Rating =  CASE WHEN @recommendation IS NOT NULL then @recommendation ELSE Rating END )
AND Facility_Name = CASE WHEN @hospital IS NOT NULL then @hospital ELSE Facility_Name END
AND State = CASE WHEN @state IS NOT NULL then @state ELSE State END
GO 

