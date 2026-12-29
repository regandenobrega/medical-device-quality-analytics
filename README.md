# Medical-Device Quality Analytics

A personal Industrial & Systems Engineering project that uses Python and SQL to analyze simulated medical-device inspection data, find where defects come from, and compare the findings with public FDA recall data.

**Status:** in progress (started December 8, 2026). The simulated-data analysis is done. The root-cause report, mock corrective action (CAPA) and FDA recall analysis are still to come.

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

## Methods

**Done**

| Step | Where |
|---|---|
| Data generation with a fixed random seed | [01_data_generation](notebooks/01_data_generation.ipynb) |
| Data validation | [02_data_validation](notebooks/02_data_validation.ipynb) |
| SQL queries in SQLite | [03_sql_analysis](notebooks/03_sql_analysis.ipynb), [analysis_queries.sql](sql/analysis_queries.sql) |
| Exploratory analysis | [04_eda](notebooks/04_eda.ipynb) |
| Pareto charts and cost of poor quality | [05_pareto_cost](notebooks/05_pareto_cost.ipynb) |
| Chi-square tests of association | [06_statistical_tests](notebooks/06_statistical_tests.ipynb) |
| Logistic regression | [07_logistic_regression](notebooks/07_logistic_regression.ipynb) |
| Control charts and process capability (Cp, Cpk) | [08_spc_capability](notebooks/08_spc_capability.ipynb) |

**Planned**

- Root-cause analysis and a mock corrective action (CAPA)
- Separate descriptive analysis of FDA device recall data

## Results so far

All results describe simulated data. They show how the methods work, not facts about a real factory.

- **First-pass yield:** 95.1% (98 of 2,000 screws failed).
- **Machine M03 stands out:** it failed 7.3% of the time, against 3.8% to 4.3% for the other machines. Machine was the only factor with a significant link to failure (chi-square p = 0.034, a small effect). Shift (p = 0.498) and supplier (p = 0.151) were not significant.
- **The regression agrees:** with shift and supplier held equal, M03 had about twice the odds of failure of M01 (odds ratio 1.99, 95% CI 1.12 to 3.55). The model cannot predict which individual screws will fail (ROC-AUC 0.559 on held-out data).
- **The most common defect is not the most expensive:** burrs were most frequent (34), but thread damage cost the most ($810 of $1,935) because every thread-damaged screw is scrapped.
- **The diameter process is not stable:** 12 of 40 daily averages fell outside the control limits, in a repeating pattern that matches tool wear between tool changes.
- **No machine is capable yet:** overall Cpk is 0.75, and M03 is lowest at 0.58, against a common target of 1.33.

![Failure rate by machine: M03 is highest at 7.3%, overall rate is 4.9%](visuals/failure_by_machine.png)

![Pareto charts of defects by count and by cost](visuals/pareto_count_vs_cost.png)

![X-bar chart of daily average thread diameter, rising until each tool change and then dropping](visuals/xbar_daily_diameter.png)

## How to run

    git clone https://github.com/regandenobrega/medical-device-quality-analytics.git
    cd medical-device-quality-analytics
    python -m venv .venv
    .venv\Scripts\Activate.ps1
    python -m pip install -r requirements.txt
    jupyter lab

## Tools

Python, pandas, NumPy, matplotlib, SciPy, scikit-learn, statsmodels, SQLite, Jupyter, Git.