# US Property MCDA GIS

A self-hosted, web-based geospatial decision-support platform for comparing United States real-estate markets using dynamic multi-criteria decision analysis (MCDA).

**Planned public endpoint:** `https://gis.04292341.xyz`  
**Hosting model:** Home server → Docker Compose → Cloudflare Tunnel  
**Primary stack:** PostgreSQL/PostGIS, Martin, MapLibre GL JS, Nginx

## Project goals

- Ingest and validate real-estate and US boundary datasets.
- Calculate location scores dynamically in SQL.
- Normalize price, square footage, and acreage using Min-Max scaling.
- Penalize higher prices while rewarding higher square footage and acreage.
- Publish vector tiles and interactive ranking tools without exposing the database.
- Document design decisions, security controls, tests, and operational procedures.

## Current status

| Phase | Description | Status |
|---|---|---|
| 0 | Hardware audit and Ubuntu Server installation | In progress |
| 1 | Docker, network, Cloudflare Tunnel | Not started |
| 2 | PostGIS schema and role design | Not started |
| 3 | Geography ingestion | Not started |
| 4 | Property-data ingestion | Not started |
| 5 | Dynamic MCDA scoring | Not started |
| 6 | Tile/API layer | Not started |
| 7 | Frontend map | Not started |
| 8 | Operations and monitoring | Not started |

## Documentation

- [Project charter](docs/00-project-charter.md)
- [Architecture](docs/01-architecture.md)
- [Hardware inventory](docs/02-hardware-inventory.md)
- [Installation log](docs/03-installation-log.md)
- [Security and secrets](docs/04-security-and-secrets.md)
- [Testing and validation](docs/05-testing-and-validation.md)
- [Portfolio case study](docs/06-portfolio-case-study.md)
- [Architecture Decision Records](docs/decisions/)

## Repository principles

1. Explain **why**, not only what was typed.
2. Keep repeatable commands in scripts.
3. Record validation evidence after every phase.
4. Never commit passwords, tokens, private keys, public IP addresses, precise home-network details, or unredacted screenshots.
5. Prefer reproducible configuration over undocumented manual changes.
