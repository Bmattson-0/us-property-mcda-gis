# Architecture

## Logical architecture

```mermaid
flowchart TD
    U[Web browser] -->|HTTPS| C[Cloudflare DNS / Access]
    C --> T[Cloudflare Tunnel]
    T --> N[Nginx gateway]
    N --> F[Static MapLibre frontend]
    N --> M[Martin vector tile server]
    M --> P[(PostgreSQL + PostGIS)]
    A[Administrative scripts / future API] --> P
```

## Design principles

- The tunnel initiates outbound connections from the home server.
- PostgreSQL and Martin remain on private Docker networks.
- Nginx is the only application gateway.
- Database publication is restricted to a dedicated `tiles` schema.
- Analytical scores are computed dynamically rather than stored as authoritative static values.
- Raw, validated, analytical, and publication concerns are separated by schema.

## Planned database schemas

| Schema | Purpose |
|---|---|
| `raw` | Source-shaped imports and staging |
| `core` | Validated canonical entities |
| `analysis` | MCDA functions, views, and supporting analytics |
| `tiles` | Explicitly approved tables/functions exposed to Martin |

## Deployment boundary

The production-like environment runs on the dedicated RFID PC. Development may occur on another workstation, but committed configuration is the source of truth.
