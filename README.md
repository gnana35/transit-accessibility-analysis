# Public Transportation Accessibility Analysis

## Project Overview
This project investigates public transportation accessibility gaps for older adults and individuals with disabilities across census tracts in Middlesex County, New Jersey.

The objective is to determine whether public transportation availability aligns with the potential transportation needs of different communities.

## Course
CS 210 — Data Management in Data Science  
Rutgers University — Fall 2026

## Data Sources

- NJ TRANSIT Bus GTFS
- NJ TRANSIT Rail GTFS
- U.S. Census ACS 2020–2024 Five-Year Estimates
- Census TIGER/Line Shapefiles (2024)
- Census Population-Weighted Centroids (2020)
- NJ TRANSIT Station Accessibility Information (planned)
- EPA Smart Location Database (2021, planned benchmark)

## Tools and Technologies

- Python, Pandas, NumPy
- PostgreSQL, PostGIS
- SQLAlchemy, GeoAlchemy2
- GeoPandas
- Matplotlib, Seaborn
- Scikit-learn
- Jupyter Notebook
- Git and GitHub

## Current Progress

### Completed
- [x] Project environment and database setup
- [x] Essential dataset collection
- [x] PostgreSQL integration of eight database tables
- [x] SQL and spatial indexing
- [x] Initial data quality assessment
- [x] Demographic and geographic data integration
- [x] Exploratory data analysis
- [x] Demographic and transportation visualizations
- [x] Low-population tract sensitivity analysis

### Remaining
- [ ] Comprehensive data cleaning
- [ ] Transit stop proximity calculations
- [ ] Scheduled service frequency analysis
- [ ] Transportation need and access scores
- [ ] Accessibility gap analysis
- [ ] Feature scaling and K-means clustering
- [ ] Model evaluation and cluster interpretation
- [ ] EPA benchmark comparison
- [ ] Database performance evaluation
- [ ] Final report

## Preliminary Findings

- Successfully integrated approximately 2.5 million records into PostgreSQL
- Collected demographic information for 192 census tracts
- Identified no missing demographic values or duplicate GEOIDs in the integrated demographic dataset
- Identified two low-population census tracts with 16 and 35 residents
- Neither downloaded GTFS feed contains the wheelchair boarding accessibility field
- The correlation between older adult share and disability share decreased from 0.735 to 0.602 after excluding the two low-population tracts
- Preliminary maps suggest potential geographic differences between transportation needs and transit stop availability

These findings are exploratory and require further analysis

## Data Availability

Raw datasets are excluded from this repository due to file size considerations. Census API credentials are not included for security reasons.

## Project Status

In progress — Midway project milestone, December 6, 2026 
