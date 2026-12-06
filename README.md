# Transit Accessibility Analysis

## Project Structure

```
transit-accessibility-analysis/
├── data/
│   ├── raw/            # Original, unmodified data
│   └── processed/      # Cleaned data ready for analysis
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
├── report/
│   ├── midway_report.pdf
│   └── final_report.pdf
├── requirements.txt
└── README.md
```

## Setup

```bash
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```
