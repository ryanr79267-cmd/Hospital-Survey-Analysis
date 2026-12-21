# Hospital-Survey-Analysis
Built to demonstrate an end to end analytics workflow from raw market data preparation to stakeholder ready reporting this project tracks pricing, inventory, liquidity, and geographic market performance throughout the US using MS SQL Server, Power BI, and SSRS Report Builder.
## Previews
### Power BI dashboard illustrating low rating, recommendation, and location
<img width="2000" height="1146" alt="image" src="https://github.com/user-attachments/assets/44e7c911-363b-46f0-9c89-ea0cca0467f9" />


## Overview
Housing markets change quickly. Buyers, sellers, investors, and business leaders need a reliable way to monitor market conditions and identify changes before they become obvious. This project aims to display housing trends across the United States, ranging from state to city to neighborhood, allowing investors to indicate price changes, market liquidity, and housing performance between the years 2012-2024.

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
  * Import raw data into SQL Server as neighborhood_market_tracker.
  * Explore data to discover type and length.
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
