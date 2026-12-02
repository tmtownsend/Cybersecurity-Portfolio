# Chicago Food Inspection Analysis with R

## Overview
Academic Business Intelligence project analyzing a 50,000-record extract of Chicago food inspection data. The project explores data quality, inspection failure rates, monthly activity, and a hypothetical inspection staffing problem.

## Tools
R, RStudio, tidyverse, lubridate, and lpSolve.

## Analysis
- Examined missing values and facility categories.
- Compared failure rates among facility types with at least 100 inspections.
- Visualized monthly inspection counts and checked date coverage.
- Used integer linear programming to minimize travel costs.
- Tested how reduced staffing capacity affects feasibility.

## Selected Findings
- Mobile Food Preparer had the highest failure rate among qualifying facility types in this extract: approximately 22.9% across 393 inspections.
- The extract covered February 27, 2024 through November 13, 2026. Both endpoint months were incomplete.
- The hypothetical staffing model met all 85 required inspections at a minimum travel cost of $370.
- Reducing total capacity to 75 inspections made the model infeasible. The solver returned status 2; its zero outputs were not a valid allocation.

## Optimal Inspection Allocation

| Office | Lakeview | Pilsen | Englewood | Total |
|---|---:|---:|---:|---:|
| North | 30 | 15 | 0 | 45 |
| South | 0 | 20 | 20 | 40 |

## Limitations
- Results describe a limited extract, not the complete historical dataset.
- The live data source can change between runs.
- Partial months should not be compared directly with full months.
- Grouping by business name can combine multiple locations.
- The staffing model uses assignment-provided costs and requirements; it is a hypothetical scenario.

## Skills Demonstrated
Data-quality assessment, data aggregation, visualization, interpretation, optimization, and validation of solver results.

## Code and Results

[View R script](Quiz5_TeshedraTownsend.R)

### Failure Rates by Facility Type
![Failure rates by facility type](failure-rate-by-facility.png)

### Monthly Inspection Activity
![Monthly inspection counts](monthly-inspections.png)

### Optimal Allocation
![Optimal allocation and solver status](inspection-allocation-results.png)

### Reduced-Capacity Scenario
![Infeasible scenario and solver status](insufficient-capacity-results.png)
