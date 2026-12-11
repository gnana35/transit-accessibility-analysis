# Identifying Public Transportation Accessibility Gaps for Older Adults and Individuals with Disabilities in Middlesex County, New Jersey
## Project Overview

This project investigates public transportation accessibility gaps
for older adults and individuals with disabilities in Middlesex
County, New Jersey.

The analysis combines demographic information, geographic boundaries,
population weighted census tract centers, and NJ Transit bus and rail
data to identify areas where transportation availability may not
adequately meet community needs.

PostgreSQL and PostGIS are used for data storage, integration, and
spatial analysis. Python is used for data cleaning, visualization,
statistical analysis, and machine learning.

This project was developed as an individual final project for
CS 210: Data Management at Rutgers University.

## Research Questions Focused on

1. How are older adults and individuals with disabilities distributed
   across Middlesex County?

2. How does public transportation availability vary across census
   tracts?

3. Which census tracts have high transportation needs but limited
   transportation availability?

4. Can machine learning identify groups of census tracts with similar
   demographic and transportation characteristics?


## Data Sources

| Dataset | Source | Purpose | Download Link |
|---|---|---|---|
| Bus GTFS | NJ Transit | Bus stops, routes, trips, and schedules | [https://mobilitydatabase.org]
| Rail GTFS | NJ Transit | Train stops, routes, trips, and schedules | [https://mobilitydatabase.org]
| ACS 2020–2024 (5-year) | U.S. Census Bureau | Age, disability, population, and household vehicle availability | [ACS 2024 Data API](https://www.census.gov/data/developers/data-sets/acs-5year/2024.html) |
| TIGER/Line 2024 | U.S. Census Bureau | Census tract boundaries | [Download NJ Census Tracts](https://www2.census.gov/geo/tiger/TIGER2024/TRACT/tl_2024_34_tract.zip) |
| Population Centers 2020 | U.S. Census Bureau | Population-weighted census tract centers | [Download NJ Population Centers](https://www2.census.gov/geo/docs/reference/cenpop2020/tract/CenPop2020_Mean_TR34.txt) |

### Dataset Access

All original datasets used in this project are available
through the Google Drive folder in the codebench submission document labeled "Dataset Access Information".

Official data source links are also provided for reference.

### Downloading and Preparing the Datasets

#### 1. NJ Transit Bus and Rail GTFS

The GTFS feeds used in this project were downloaded in December 2026
from the Mobility Database, which mirrors NJ TRANSIT's official feeds.

- Go to https://mobilitydatabase.org and search for "NJ Transit"
- Open the **Bus** feed (mdb-508) and click **Download Latest**
- Open the **Rail** feed (mdb-509) and click **Download Latest**

The same feeds are also available from the NJ TRANSIT Developer Portal
after registration.

**Note:** "Download Latest" returns the current feed, which may differ
from the December 2026 version used here. To reproduce the exact
results, use the copies provided in the Google Drive folder.

#### 2. ACS Demographic Data [The ACS demographic data is already included in the provided ZIP file. However, a free Census API key is required when running Notebook 01 to retrieve demographic data through the Census API.]

The demographic data is retrieved automatically through
the Census API in Notebook 01.

A free Census API key is required.

API key registration:
https://api.census.gov/data/key_signup.html

Enter the API key when prompted during notebook execution.
The collected data is saved in `data/acs/acs_middlesex.csv`

#### 3. TIGER/Line Census Tract Boundaries

- Download `tl_2024_34_tract.zip`
- Extract all files into `data/tracts/`
- Keep all shapefile components together

#### 4. Population-Weighted Census Tract Centers

- Download `CenPop2020_Mean_TR34.txt`
- Save the file in `data/centroids/`

### Dataset Reproducibility Note

The analysis uses the 2020–2024 ACS estimates,
2024 TIGER/Line census tract boundaries, and 2020
population centers.

NJ Transit GTFS schedules are periodically updated.
The scheduled service analysis uses December 9, 2026.
Downloading newer GTFS feeds may produce different results
or require selecting a different service date.

### Data Collection

The study focuses on 192 census tracts in Middlesex County,
New Jersey (county FIPS code 023, state FIPS code 34).

The transit datasets contain 16,793 stop records across the bus
and rail networks.

Raw datasets are stored locally in the data directory.
They must be obtained separately if they are not included in
the repository.

The scheduled service analysis uses Wednesday, December 9, 2026,
as the selected weekday.


## Technologies Used

- Python
- PostgreSQL
- PostGIS
- Pandas and NumPy
- GeoPandas
- SQLAlchemy and GeoAlchemy2
- Matplotlib and Seaborn
- Scikit-learn
- Jupyter Notebook
- Visual Studio Code
- Git and GitHub

## Project Structure

```
transit-accessibility-analysis/
├── data/
│   ├── acs/
│   ├── centroids/
│   ├── gtfs_bus/
│   ├── gtfs_rail/
│   └── tracts/
├── notebooks/
│   ├── 01_data_collection.ipynb
│   ├── 02_data_cleaning.ipynb
│   ├── 03_exploratory_analysis.ipynb
│   ├── 04_accessibility_analysis.ipynb
│   └── 05_machine_learning.ipynb
├── sql/
│   ├── schema.sql
│   └── queries.sql
├── outputs/
│   ├── figures/
│   └── results/
├── .gitignore
├── requirements.txt
└── README.md
```

## Database Design

The project uses a PostgreSQL database with the PostGIS extension
to integrate demographic, geographic, and transportation datasets.

### Database Tables

| Table | Records |
|---|---:|
| stops | 16,793 |
| routes | 280 |
| trips | 50,476 |
| stop_times | 2,476,080 |
| calendar_dates | 2,540 |
| tracts | 192 |
| tract_centroids | 192 |
| demographics | 192 |
| accessibility_features | 192 |
| cluster_results | 190 |

The database includes six indexes to support spatial operations
and relational joins.

Logical relationships between the GTFS tables use identifiers
together with the feed type to distinguish bus and rail records.
Census tract datasets are integrated using GEOID.

Uniqueness and relational integrity were checked during data
cleaning rather than enforced through explicit primary and
foreign key constraints.

The schema.sql file documents the database structure, while
queries.sql contains ten representative SQL queries used for
validation, spatial analysis, scheduled service calculations,
and result summaries.

## Installation and Setup

### 1. Clone the repository

```bash
git clone https://github.com/gnana35/transit-accessibility-analysis.git
cd transit-accessibility-analysis
```

### 2. Create a Python virtual environment

```bash
python3 -m venv .venv
source .venv/bin/activate
```

### 3. Install Python dependencies

```bash
python -m pip install -r requirements.txt
```

The project was developed using Python 3.9.6, PostgreSQL 19.0,
and PostGIS 3.7.

### 4. Create the PostgreSQL database

Install PostgreSQL and PostGIS before proceeding.

Make sure the PostgreSQL server is running on localhost,
port 5432.

```bash
createdb -h localhost transit
psql -h localhost -d transit -c "CREATE EXTENSION IF NOT EXISTS postgis;"
```

The notebooks use the following database connection:

```python
postgresql://localhost:5432/transit
```

Update the connection settings if your local PostgreSQL
configuration is different.

### 5. Prepare the datasets

Create the local data directories:

```bash
mkdir -p data/acs data/centroids data/gtfs_bus data/gtfs_rail data/tracts
```

Place the extracted bus GTFS files in data/gtfs_bus/ and
the extracted rail GTFS files in data/gtfs_rail/.

The Census tract boundary files should be placed in data/tracts/.
Keep all shapefile components together.

Place CenPop2020_Mean_TR34.txt in data/centroids/.

The demographic data is collected through the Census API
in Notebook 01. A Census API key is required.


### 6. Run the notebooks

Open Jupyter Notebook:

```bash
jupyter notebook
```

Select the project's Python environment and execute the
notebooks in numerical order.

Start with an empty transit database with PostGIS enabled.
Notebook 01 handles the initial data imports and table creation.

Do not import schema.sql before running Notebook 01, because
the data collection notebook creates database tables.

Avoid repeatedly running the initial import notebook against
an already populated database.

## Notebook Workflow

| Notebook | Description |
|---|---|
| 01 - Data Collection | Collect and import transportation, demographic, and geographic datasets. |
| 02 - Data Cleaning | Validate records, missing values, duplicates, geographic information, and relationships between tables. |
| 03 - Exploratory Analysis | Examine demographic distributions, correlations, and geographic patterns. |
| 04 - Accessibility Analysis | Calculate transit proximity, nearby stops, service frequency, and transportation gap scores. |
| 05 - Machine Learning | Apply K-means clustering, evaluate model performance, and examine clustering stability. |

## Methodology

### Data Cleaning

The datasets were checked for duplicate records, missing values,
invalid geographic coordinates, and unmatched identifiers.

Two census tracts with populations below 500 were excluded
from the primary analysis because small population sizes
can result in unstable demographic proportions.

All 192 census tracts were retained in the database, while
190 were used for the primary analysis and clustering.

### Transportation Need

Transportation need was estimated using:

- Percentage of residents aged 65 and older
- Percentage of residents with disabilities
- Percentage of households without a vehicle

### Transportation Availability

Transportation availability was estimated using:

- Distance to the nearest transit stop
- Number of transit stops within 400 meters
- Scheduled peak-hour service frequency
- Scheduled midday service frequency

An additional 800-meter analysis was conducted to examine
the sensitivity of the results to distance thresholds.

### Transportation Gap Score

The demographic and transportation indicators were standardized
using z-scores.

The transportation gap score was calculated as:

Gap Score = Transportation Need Score - Transportation Availability Score

Higher scores indicate areas where transportation needs are
relatively high compared with available public transportation.

The indicators were equally weighted as an exploratory
methodological decision.

### Machine Learning

K-means clustering was applied to seven standardized demographic
and transportation features.

Models with 2 to 10 clusters were evaluated using inertia
and silhouette scores.

The selected three-cluster model was further evaluated through
random-seed stability testing and feature sensitivity analysis.

## Key Findings

- Only 37.5% of the 192 census tracts had a transit stop
  within 400 meters of their population-weighted center.

- Approximately 69.8% had a transit stop within 800 meters.

- Four census tracts consistently appeared among the areas
  with the highest transportation gap scores.

- These four tracts were also grouped together by K-means
  clustering.

- The three-cluster model achieved the highest silhouette
  score of 0.4064 among the evaluated configurations.

- Across 20 random seeds, the mean Adjusted Rand Index
  was approximately 0.9957, indicating high stability
  across model initializations.

### Cluster Summary

| Cluster | Census Tracts | Mean Nearest Transit Distance |
|---|---:|---:|
| Relatively well served | 47 | 178 m |
| High need, very limited availability | 4 | 7,326 m |
| Lower need, limited availability | 139 | 1,395 m |

## Results and Visualizations

The outputs directory contains 12 visualizations and seven
CSV files generated during the analysis.

Important results include:

- accessibility_features.csv
- accessibility_primary.csv
- top10_transportation_gaps.csv
- cluster_results.csv
- cluster_profiles.csv
- cluster_stability.csv
- kmeans_evaluation.csv

Visualizations include demographic distributions, correlation
plots, transit stop maps, transportation gap maps, and
machine learning cluster maps.

## Database Verification

The database schema was successfully restored in a separate
PostgreSQL test database.

The restoration recreated all ten project tables and six
indexes with the PostGIS extension enabled.

All ten representative SQL queries were successfully executed
against the populated project database.

To test the database structure independently:

```bash
createdb -h localhost transit_test
psql -h localhost -d transit_test -v ON_ERROR_STOP=1 -f sql/schema.sql
```

To execute the representative queries against the populated database:

```bash
psql -h localhost -d transit -v ON_ERROR_STOP=1 -f sql/queries.sql
```
## Limitations
- Neither GTFS feed includes the `wheelchair_boarding` field, so physical
  accessibility of bus stops could not be measured.
- Distances are straight-line from population-weighted tract centers,
  not walking network distances.
- Private shuttles (e.g., those run by retirement communities) are not
  included in NJ TRANSIT GTFS.
- Service frequency reflects one sample weekday.
- ACS estimates have margins of error, especially for small tracts.
