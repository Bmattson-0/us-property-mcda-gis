# Portfolio Case Study

## Executive summary

Write 150–250 words explaining the business problem, your solution, and the result.

I want to host a server that analyzes the intersection of geospatial data (US States) and the weighted scoring of property values, property acreage, and square footage. This is a personal project to allow me to do a high level comparison of US States and their available properties.

## Problem

- Should my family and I relocate to another part of the country where our money will purchase more land, a larger house, etc.
- Property data is spread across multiple sites such as Zillow, Redfin, etc.
- By using a visual map of the US states, I can clearly set borders and visualize high and low value areas across the country.

## Constraints

- Zero-cost home hosting
- Older dedicated hardware
- No inbound router ports
- Open-source stack
- Dynamic SQL scoring
- US-scale spatial data
- Reproducible deployment

## Responsibilities demonstrated

- GIS engineering
- PostgreSQL/PostGIS administration
- Data modeling
- SQL analytics
- Data quality and lineage
- Container orchestration
- [X] Linux server administration 
- Network/security architecture
- Full-stack web development
- [X] Testing, monitoring, and documentation

## Key design decisions

Link to ADRs and explain the tradeoffs in plain language.

## Data pipeline

Describe source → raw → validation → core → analysis → tiles → browser.

## Analytical method

Document:

- Metric direction
- Min-Max formulas
- Weight handling
- Null handling
- Outlier treatment
- Geographic aggregation
- Reproducibility limitations

## Validation

Show:

- Unit tests for SQL functions
- Known-input scoring examples
- Geometry validity checks
- Query-plan evidence
- Tile response tests
- Security tests
- Backup and restore test

## Outcome

Use measurable results:

- Number of records
- Geographic coverage
- Median query time
- Tile response time
- Deployment time
- Backup size and restore time

## Lessons learned

Describe at least one mistake, one tradeoff, and one future improvement.

## Demonstration

- Public demo: `https://gis.04292341.xyz`
- Source repository:
- Architecture diagram:
- Screenshots:
