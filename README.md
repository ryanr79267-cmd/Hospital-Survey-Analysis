# Hospital-Survey-Analysis
Created to investigate and analyze survey feedback regarding healthcare facilities around the U.S in order to defer the lowest rated facilities and what services can be improved. Utilizes tools such as MS SQL Server and Power BI.
## Previews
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
  * Explore OAS_CAHPS_Hospital_Survey table to discover duplicates, inconsistencies, and replace null values.
  * Create a new table as neighborhood_market_tracker_prod with appropriate types and lengths.
  * Insert data while turning empty data into nulls in order to produce accurate results while averaging.
* Stored Procedure Techniques
  * Parameter creation for data filtering.
  * Temporary table for query optimization.
  * Aggregation by date, property type, and state.
  * If statement for a summarized or detailed query depending on need.
  * Pivot table for a clean summarized set.
  * Case when statements to account for null parameters.
## Power BI Dashboard
* Features
  * Interactive map visual that allows state, city, and neighborhood drill-throughs.
  * Median sale price line graphs per state.
  * Median days on market line graph per state.
  * New listings per property type bar chart.
  * Total homes sold card visual.
  * Average median sale price card visual.
  * Median sale price percent growth YOY card visual.
  * Homes sold percent growth YOY card visual.
  * New listings percent growth YOU card visual.
  * Date slicer for filtering between dates.
  * State slicer for filtering states.
  * City slicer for filtering cities.
  * Property type slicer for filtering property types.
* Key Insights
  * California has the highest median sale price.
  * Hawaii has the highest median days on market.
  * All residential has the highest new listings.
## SSRS Report
### Summary Report
* Parameters
  * `period_begin_year`
  * `type_of_property`
  * `report_type`
* Features
  * Map displaying total homes sold throughout the U.S.
  * Parameterized map selection based on year and property type.
  * Tooltip shows detailed property types sold.
  * Map hyperlinks to a detailed report based on state clicked.
### Detailed Report
 * Parameters
   * `period_begin_year`
   * `period_begin_month`
   * `state`
   * `property_type`
   * `report_type`
 * Features
   * Parameterized report with month selection.
   * Highlighted YOY values in red to represent decay.
   * Median sale price per region, property type, and date.
   * The amount of homes sold per region, property type, and date.
   * The amount of homes available per region, property type, and date.
   * The amount of new listings available per region, property type, and date.
## Contact
- **LinkedIn:** [Ryan Rodriguez](https://www.linkedin.com/in/ryan-r-275911360/) 
