# Medical-Device Quality Analytics

A personal Industrial & Systems Engineering project that uses Python and SQL to analyze simulated medical-device inspection data, find where defects come from, and compare the findings with public FDA recall data.

**Status:** in progress (started December 8, 2026). Sections marked "planned" are not complete yet.

## Important note about the data

- The inspection records in this project are **simulated**. Azalea Orthopedic Components is a fictional company, and the specification limits and costs are fictional values chosen for this exercise.
- The FDA recall data is real and public. It is analyzed separately for industry context and is never joined to the simulated records.

## Scenario

Azalea Orthopedic Components is a fictional manufacturer of 4.5 mm titanium bone screws. Screws are cut on four CNC lathes across three shifts, using titanium bar stock from three suppliers. Every screw is inspected for thread diameter, surface roughness and visual defects.

## Problem statement

Azalea inspects every unit but has not studied where its inspection failures come from. This project analyzes eight weeks of simulated inspection records to measure first-pass yield, identify which machines, shifts, suppliers and defect types are associated with failures, and estimate what those failures cost in scrap and rework.

## Project questions

1. What is the first-pass yield, and which defect types account for most of the failures and most of the cost?
2. Do failure rates differ by machine, shift or supplier?
3. Is the diameter process stable over time, and is it capable of meeting the specification?
4. Based on the evidence, what should the quality team investigate first?

## Dataset design

About 2,000 inspection records: 8 weeks, Monday to Friday, about 50 screws per day.

| Field | Meaning | Values |
|---|---|---|
| record_id | Unique inspection record | Integer |
| product_id | Batch identifier | Text |
| machine_id | CNC lathe | M01 to M04 |
| shift | Production shift | Day, Evening, Night |
| supplier | Titanium bar-stock supplier | S01 to S03 |
| inspection_date | Date inspected | Date |
| diameter_mm | Thread outer diameter | Millimeters |
| roughness_um | Surface roughness (Ra) | Micrometers |
| defect_type | Reason for failure | None, Dimensional, Surface finish, Burr, Thread damage |
| result | Inspection outcome | Pass, Fail |

## Specification limits

| Measurement | Target | Lower limit | Upper limit |
|---|---|---|---|
| Thread diameter (mm) | 4.50 | 4.45 | 4.55 |
| Surface roughness (µm) | about 0.40 | none | 0.80 |

A measurement exactly on a limit passes. A unit fails if any check fails.

## Defect outcomes and cost assumptions

| Defect | Outcome | Cost per unit |
|---|---|---|
| Dimensional, below 4.45 mm | Scrap | $45 |
| Dimensional, above 4.55 mm | Rework | $12 |
| Surface finish | Rework | $12 |
| Burr | Rework | $12 |
| Thread damage | Scrap | $45 |

## Methods (planned)

- Data generation with a fixed random seed, then cleaning and validation
- SQL queries in SQLite
- Exploratory analysis and Pareto charts, by count and by cost
- Chi-square tests of association
- Logistic regression
- Statistical process control charts and process capability (Cp, Cpk)
- Root-cause analysis and a mock corrective action (CAPA)
- Separate descriptive analysis of FDA device recall data

## Results (planned)

To be added once the analysis is complete.

## How to run

    git clone https://github.com/regandenobrega/medical-device-quality-analytics.git
    cd medical-device-quality-analytics
    python -m venv .venv
    .venv\Scripts\Activate.ps1
    python -m pip install -r requirements.txt
    jupyter lab

## Tools

Python, pandas, NumPy, matplotlib, SciPy, scikit-learn, statsmodels, SQLite, Jupyter, Git.