# Hotel Booking Analysis with Python

## Overview
Academic data analytics project using Python and pandas to explore 119,390 hotel booking records across 36 columns.

## Objectives
Examine missing data, summarize booking patterns, calculate stay lengths and estimated booking values, and organize arrivals by year and month.

## Tools
Python, pandas, and Jupyter Notebook.

## Analysis Performed
- Identified missing values and created a version without the company column.
- Ranked the most common guest country codes.
- Calculated average daily rate and booked stay length.
- Calculated estimated booking value using daily rate multiplied by booked nights.
- Measured the proportion of repeat-guest bookings.
- Filtered reservations by guest counts and special requests.
- Created a pivot table of arrival counts by year and month.

## Selected Results

| Measure | Result |
|---|---:|
| Booking records | 119,390 |
| Original columns | 36 |
| Average daily rate | 101.83 |
| Average booked stay | 3.43 nights |
| Average estimated booking value | 357.85 |
| Repeat-guest bookings | 3.19% |
| Missing company values | 112,593 |

## Limitations
- Canceled reservations are included. Estimated booking values do not represent realized revenue.
- Missing values require consideration when interpreting results.
- The assignment describes names and contact/payment details as synthetic.
- These are descriptive findings, not evidence of cause and effect.

## Data Source
Course-provided dataset based on *Hotel Booking Demand Datasets* by Nuno Antonio, Ana Almeida, and Luis Nunes, published in Data in Brief (2019).

## Notebook
[View the analysis notebook](pandas-Assignment-TeshedraTownsend.ipynb)

## Running the Analysis
1. Install pandas and Jupyter Notebook.
2. Place hotel_booking_data.csv in the same folder as the notebook.
3. Open the notebook and run its cells from top to bottom.
