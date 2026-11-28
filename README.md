Student Depression Analysis

Tableau | SQL Server | Student Wellbeing Analytics

A Tableau dashboard and analyst report on a survey of 502 students, showing how students are distributed across academic pressure, financial stress, study satisfaction, sleep duration and study hours. The data was cleaned and prepared in SQL Server before visualisation.

Author: Tanmay Debnath

Table of Contents
Project Overview
Dataset
SQL Data Preparation
Dashboard Views
Key Findings
Recommendations
Limitations
Tools & Skills
Repository Contents
How to Use
Future Work
Project Overview
Item	Detail
Subject	Distribution of students across five wellbeing and study factors
Sample	502 students
Metric	Student Count (SC): distinct count of Index Column, one per student
Tools	SQL Server (data preparation), Tableau (visualisation)

Each dashboard view shows student count against one factor. Every view covers all 502 students, because the Study Satisfaction and Financial Stress action filters keep all five levels.

Dataset

Raw file: Student_Depression_Analysis_RAW_Data.csv (11 columns, no missing values or duplicates)

Column	Description
Gender	Male (267) / Female (235)
Age	18 to 34
Academic Pressure	Rating 1 to 5
Study Satisfaction	Rating 1 to 5
Sleep Duration	Less than 5 hours, 5-6 hours, 7-8 hours, More than 8 hours
Dietary Habits	Healthy, Moderate, Unhealthy
Study Hours	0 to 12 hours
Financial Stress	Rating 1 to 5
Family History of Mental Illness	Yes / No
Have you ever had suicidal thoughts ?	Yes / No
Depression	Yes / No

The five dashboard views use Academic Pressure, Financial Stress, Study Satisfaction, Sleep Duration and Study Hours. The remaining columns are available for deeper analysis (see Future Work). The scale direction for the 1 to 5 ratings is assumed to run from low to high.

SQL Data Preparation

Student_Depression_Analysis_SQL.sql prepares the table Depression Student Dataset in a database named Tableau Project 1:

Checks gender and age distributions with GROUP BY counts
Recodes Gender from Male / Female to M / F
Adds an Age_Group column: A1 (18 to 24), A2 (25 to 30), A3 (31 and above)
Adds an auto-increment Index_Column (identity) so each student has a unique ID for distinct counts
Converts Depression from 0 / 1 to No / Yes (column changed to varchar)
Dashboard Views
Worksheet	Chart type	Shows
AP & SC	Square marks	Student count by Academic Pressure (AP-1 to AP-5)
FS & SC	Circle marks	Student count by Financial Stress (FS-1 to FS-5)
SS & SC	Bar chart	Student count by Study Satisfaction (SS-1 to SS-5)
SD & SC	Circle marks	Student count by Sleep Duration (four bands)
SH & SC	Area chart	Student count by Study Hours (0 to 12)

The five worksheets are combined into one dashboard with linked filter actions (Academic Pressure, Financial Stress, Study Satisfaction).

Key Findings
Factor	Largest group	Smallest group	Observation
Academic pressure	AP-3 (125)	AP-2 (88)	Moderate pressure is most common
Financial stress	FS-1 (110)	FS-4 (94)	Even spread, slight tilt to lower stress
Study satisfaction	SS-4 (116)	SS-1 (86)	Most students lean satisfied
Sleep duration	7-8 and over 8 hours (128 each)	Under 5 and 5-6 hours (123 each)	Nearly half sleep six hours or less
Study hours	10 hours (53)	1 hour (29)	Clusters at 0-4 and 9-12 hours

Headline numbers (n = 502):

High academic pressure (AP-4/5): 190 students (37.8%)
High financial stress (FS-4/5): 190 students (37.8%)
Dissatisfied with studies (SS-1/2): 186 students (37.1%); satisfied (SS-4/5): 213 (42.4%)
Sleep six hours or less: 246 students (49.0%)
Study 10 to 12 hours: 140 students (27.9%)

No single level dominates any factor, but nearly four in ten students sit in the higher-pressure and higher-stress groups, and half sleep six hours or less.

Recommendations
Area	Recommended decision	Basis
Academic load	Review deadlines and workload; add early check-ins for high-pressure students	190 students at AP-4/5
Sleep health	Run sleep-awareness sessions and avoid late-night deadlines	246 students sleep six hours or less
Financial support	Publicise aid and scholarships; set up a financial help desk	190 students at FS-4/5
Study satisfaction	Offer mentoring and study-skills workshops	186 students at SS-1/2
Study habits	Promote balanced study schedules and breaks	140 students study 10-12 hours
Limitations
Each view shows a single variable, so relationships between factors are not tested
Counts show association, not cause
The 1 to 5 scale direction is assumed, and a sample of 502 students may not generalise
The analysis does not use the Depression column, so it describes student pressure and habits rather than depression outcomes
In the Sleep Duration view, Tableau sorts the bands alphabetically (5-6, 7-8, Less than 5, More than 8) rather than from shortest to longest
Tools & Skills
SQL Server: data profiling, recoding, derived columns, identity keys
Tableau: worksheets, dashboard design, filter actions, distinct count metrics
Business reporting: Word report and PowerPoint deck with recommendations
Repository Contents
Student-Depression-Analysis/
├── README.md
├── Student_Depression_Analysis_RAW_Data.csv              # Raw survey data (502 rows)
├── Student_Depression_Analysis_SQL.sql                   # SQL Server cleaning script
├── Student_Depression_Analysis_Tableau.twb               # Tableau workbook
├── Student_Depression_Analysis_All_Visualizations.pdf    # Dashboard views exported to PDF
├── Student_Depression_Analysis_Presentation.pptx         # Presentation deck (13 slides)
└── Student_Depression_Analysis_Report.docx               # Full analyst report
How to Use
Clone or download this repository.
Optional: run the SQL script in SQL Server to rebuild the cleaned table from the raw CSV.
Open the .twb file in Tableau. The workbook was built on a local SQL Server Express connection, so you may need to re-point the data source to your own copy of the table or to the CSV.
Read the Word report for the full analysis and recommendations.
Future Work
Cross-tabulate pressure, stress, sleep and satisfaction
Segment by gender, age group (A1, A2, A3) and dietary habits
Compare factors against the Depression column
Test relationships with correlation and chi-square tests
Build an interactive Tableau dashboard with filters and re-survey each term to track trends
