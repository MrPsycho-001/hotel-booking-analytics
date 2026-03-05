**# Hotel Booking Analytics Dashboard**



\## Project Overview



This project analyzes hotel booking data to identify customer behavior, cancellation trends, and booking patterns. The data was stored and processed in Snowflake and visualized using Power BI to build an interactive analytics dashboard.



The goal of the project is to demonstrate how cloud data warehouses and business intelligence tools can be used together to generate insights from large datasets.



---



\## Tools and Technologies



\* Snowflake (Cloud Data Warehouse)

\* SQL (Data Analysis Queries)

\* Power BI (Dashboard and Visualization)

\* GitHub (Project Documentation)



---



\## Dataset Information



The dataset contains hotel booking records including booking details, customer information, and reservation attributes.



Total Records: 119,390

Features: 32 columns



Some important attributes include:



\* Hotel Type

\* Lead Time

\* Arrival Date

\* Market Segment

\* Country

\* Cancellation Status

\* Customer Type



---



\## Data Pipeline



The workflow of the project follows these steps:



1\. Load dataset into Snowflake

2\. Create database and schema

3\. Store booking data in Snowflake table

4\. Query data using SQL

5\. Connect Snowflake with Power BI

6\. Build interactive dashboard for analysis



---



\## SQL Analysis Examples



Total Bookings



SELECT COUNT(\*)

FROM HOTEL\_PROJECT.ANALYTICS.HOTEL\_BOOKINGS;



Top Countries by Bookings



SELECT COUNTRY, COUNT(\*)

FROM HOTEL\_PROJECT.ANALYTICS.HOTEL\_BOOKINGS

GROUP BY COUNTRY

ORDER BY COUNT(\*) DESC;



Monthly Booking Trend



SELECT ARRIVAL\_DATE\_MONTH, COUNT(\*)

FROM HOTEL\_PROJECT.ANALYTICS.HOTEL\_BOOKINGS

GROUP BY ARRIVAL\_DATE\_MONTH;



---



\## Dashboard Insights



The Power BI dashboard highlights several key insights:



• Total Hotel Bookings

• Total Cancellations

• Cancellation Rate

• Country-wise Booking Distribution

• Monthly Booking Trends

• Market Segment Analysis



These insights help understand customer booking behavior and operational trends in the hospitality industry.



---



\## Dashboard Preview



(Add dashboard screenshot here)



---



\## Project Structure



hotel-booking-analytics

│

├── dataset

│   └── hotel\_bookings.csv

│

├── sql

│   └── snowflake\_queries.sql

│

├── dashboard

│   └── hotel\_booking\_dashboard.pbix

│

├── images

│   └── dashboard.png

│

└── README.md



---



\## Key Learning Outcomes



• Loading data into Snowflake cloud warehouse

• Writing SQL queries for analysis

• Connecting Snowflake with Power BI

• Designing business intelligence dashboards

• Structuring an end-to-end data analytics project



---



\## Author



Jai Dahiya

Computer Science Engineering Student

Aspiring Data Analyst



---



\## Future Improvements



• Add predictive modeling for booking cancellations

• Automate data ingestion using Snowflake pipelines

• Deploy dashboard to Power BI Service



