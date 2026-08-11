# Project Charter

## Problem statement

Real-estate comparisons are often fragmented across listing sites, spreadsheets, and isolated regional statistics. This project will create a reproducible GIS platform that evaluates locations using transparent, user-adjustable criteria. Personally I also wanted a comprehensive country wide data analysis of property values, property sizes, and home square footage to get a holistic view of the United States and determine the averages of these values across various states. 

## Primary objective

Build a self-hosted web application that ranks US geographies and properties using a dynamic SQL-based MCDA model.

## Initial scope

- Geography: US states
- Metrics: price, square footage, acreage
- Normalization: Min-Max
- Positive criteria: square footage and acreage
- Negative criterion: price
- Delivery: interactive web map and ranked table

## Out of scope for the first release

- Automated property purchasing recommendations
- Production-grade multi-tenant accounts
- Paid proprietary datasets
- Mobile native applications
- Predictive pricing models
- County and ZIP analysis until state-level validation is complete

## Success criteria

- The application is reachable through `gis.04292341.xyz`.
- No router ports are opened.
- PostgreSQL is not publicly reachable.
- Scores change dynamically when weights or filters change.
- Data lineage is documented from source to presentation.
- Every phase includes repeatable validation steps.
- The repository can be understood by a technical reviewer without verbal explanation.

## Stakeholders

- Owner/developer
- Portfolio reviewers
- Potential employers in GIS, data engineering, analytics, database administration, and full-stack development

## Key risks

| Risk | Impact | Mitigation |
|---|---|---|
| Unreliable source data | Misleading rankings | Data validation, lineage, freshness fields |
| Min-Max sensitivity to outliers | Distorted scores | Document clipping/winsorization strategy |
| Home-server outage | Demo unavailable | Health checks, backups, uptime disclosure |
| Secret leakage | Security exposure | `.gitignore`, redaction checklist, secret scanning |
| Query performance | Slow map and scoring | Spatial indexes, query plans, zoom-aware tiles |
