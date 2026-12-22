# Hospital-Survey-Analysis
Created to investigate and analyze survey feedback regarding healthcare facilities around the U.S in order to defer the lowest rated facilities and what services can be improved. Utilizes tools such as MS SQL Server and Power BI.
## Preview
### Power BI dashboard illustrating low rating, recommendation, and location
<img width="2000" height="1146" alt="image" src="https://github.com/user-attachments/assets/44e7c911-363b-46f0-9c89-ea0cca0467f9" />


## Overview


## Technology Details

| **Aspect** | **Details** |
|-------------|-------------|
| **Tools Used** | MS SQL Server, Power BI |
| **Visual Types** | Map Visual, Clustered Column Chart, Card Visuals, Pie Chart |
| **Data Source** | [Outpatient and Ambulatory Surgery Consumer Assessment of Healthcare Providers and Systems (OAS CAHPS) dataset](https://catalog.data.gov/dataset/outpatient-and-ambulatory-surgery-consumer-assessment-of-healthcare-providers-and-systems--0097d?from_hint=eyJzb3J0IjoibGFzdF9oYXJ2ZXN0ZWRfZGF0ZSIsInEiOiJoZWFsdGhjYXJlIiwic3BhdGlhbF9maWx0ZXIiOiIiLCJvcmdfc2x1ZyI6ImhocyJ9) |
| **Purpose** | To analyze hospital survey results to improve facilities and provide better service |

## Data Understanding

- `Facility_Name` : The name of the facility.
- `Address` : The address for the facility.
- `City_Town` : The city or town in which the facility is located.
- `County_Parish` : The county in which the facility is located.
- `State` : The state in which the facility is located.
- `ZIP_Code` : The zip code in which the facility is located in.
- `OAS_CAHPS_Question` : The survey question asked to patients regarding a facility.
- `OAS_CAHPS_Answer_Description` : The answer description of a patients response to a survey question.
- `OAS_CAHPS_Answer_Percent` : The percentage of patients that inclined towards a certain answer.
- `Number_of_Completed_Surveys` : The total number of completed surveys from a facility.
- `Survey_Response_Rate_Percent` : The response rate for surveys from a facility.

## SQL Query
* Data preparation
  * Import raw data into SQL Server as OQR_OAS_CAHPS_BY_HOSPITAL table.
  * Create OAS_CAHPS_Hospital_Survey table as a copy of OQR_OAS_CAHPS_BY_HOSPITAL table by inserting its data into OAS_CAHPS_Hospital_Survey table.
  * Explore OAS_CAHPS_Hospital_Survey table to discover duplicates, correct inconsistencies, and replace null values.
* View Techniques
  * Create view vw_HospitalSurvey
  * Create new view column 'Rating' based on the OAS_CAHPS_Question column and the OAS_CAHPS_Answer_Description column
  * Replace 'Not Applicable' in OAS_CAHPS_Answer_Percent with OAS_CAHPS_Linear_Mean_Value column to remove text values from the column.
  * Filter out rows without data based on footnote columns specifying lack of data.
* Stored Procedure Techniques
  * Create stored procedure usp_Hospital_RatingsByFacility_Show
  * Parameter creation for rating, recommendation, hospital, and state for data filtering.
  * Type casting for correct data type assignment.
  * Case when statements in where statement for filtering based on parameters to account for null parameters.

## Power BI Dashboard
* Features
  * Interactive map visual that allows state, county, and facility drill-down.
  * Number of surveys and survey response rate displayed in map tooltip
  * Recommendation pie chart.
  * Lowest rated hospitals bar chart
  * Survey response rate card.
  * Number of surveys card.
  * Zip code slicer for filtering.
  * City slicer for filtering.
  * Facility name slicer for filtering.
  * Drill-through Lowest rated hospital visual for a detailed cross report for a facility.
  * Detailed facility cross report page.
  * Detailed survey answer percentages by description bar chart.
  * Detailed survey answer percentages by rating pie chart.
  * Detailed facility survey table.
* Key Insights
  * Deaconess Henderson Hospital is the lowest rated hospital.
  * Deaconess Henderson Hospital is the least likely to be recommended.
  * California has the highest number of completed surveys.
  * Florida has the highest survey response rate.

## Contact
- **LinkedIn:** [Ryan Rodriguez](https://www.linkedin.com/in/ryan-r-275911360/) 
