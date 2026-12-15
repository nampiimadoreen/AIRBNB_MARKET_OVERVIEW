# AIRBNB_MARKET_OVERVIEW
I did this project during my week 1 internship with ANALYST LAB AFRICA 

Airbnb Market Performance and Listing Insights

## Project Overview

This project analyses Airbnb listings and guest review activity across
10 cities. It explores listing distribution, room and property types,
advertised prices, host performance, and review trends.

## Tools Used
- MySQL Workbench -- used to store, check, and analyse the data.
- Power BI -- used to build the interactive dashboard.
  
## Datasets
- Listings.csv -- contains listing and host information.
- Reviews.csv -- contains review records and dates.
  
## Data Preparation and Analysis

The datasets were imported into MySQL and checked for missing values,
duplicate identifiers, and unusual prices. The listings and reviews
tables were connected using listing_id. SQL queries were used to
answer the analysis questions, and the results were presented in Power
BI.

## Dashboard Pages
  Page                                Description
  1. Market Overview              Total listings, number of cities,
room types, and property types.

  2. Pricing and Property           Advertised prices by city, room
Analysis                          type, and guest capacity.

  3. Host Performance             Listings per host, response rates,
acceptance rates, and host
verification.
4. Review Activity and Listing    Review totals, review trends,
Scores                            review volumes by city, and listing
ratings.


## Key Findings
- Paris had the highest number of listings, with 64,690.
- Entire-place listings were the largest room type, with 182,003
  listings (65.07%).
- Entire apartments were the most common property type, with 138,988
  listings.
- Review activity was highest in 2019 and declined in 2020 and
  2021, this is suspected to have been caused due to COVID-19 that came with travel restrictions hence less bookings.
  
## Limitations
- Prices are recorded in local currencies and should be compared
  within the same city.
- Some listing and host details are missing.
- Listings with a zero price were excluded from price comparisons.
- The reviews dataset contains review records and dates, but no
  written review comments.

## DASHBOARD SCREENSHOOTS( Made in PowerBI)
<img width="767" height="441" alt="airbnb1" src="https://github.com/user-attachments/assets/d4967780-8716-4ce0-b029-a66a69b33340" />
<img width="726" height="406" alt="airbnb 2" src="https://github.com/user-attachments/assets/2d85c18c-1664-44e7-bb3c-8f11da65ba3c" />
<img width="692" height="378" alt="airbnb 3" src="https://github.com/user-attachments/assets/bcf48df7-14c4-4f6e-8946-b2a691a8b4cd" />
<img width="745" height="409" alt="airbnb 4" src="https://github.com/user-attachments/assets/f0163fcd-81f0-4390-b689-e8f94681c17b" />




