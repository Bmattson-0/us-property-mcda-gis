# ADR-001: Use Ubuntu Server 26.04 LTS

- **Status:** Accepted
- **Date:** 2026-07-28
- **Decision owners:** Project owner
- **Related phase:** Phase 0

## Context

The dedicated RFID PC needs a stable, well-documented, headless operating system capable of running Docker Engine, Docker Compose, PostgreSQL/PostGIS containers, Martin, Nginx, and cloudflared.

## Decision drivers

- Long-term security maintenance
- Official Docker Engine support
- Strong documentation and community support
- Minimal server installation
- Compatibility with older x86-64 consumer hardware
- Portfolio relevance

## Options considered

### Ubuntu Server 26.04 LTS

Latest Ubuntu Server LTS at project start and officially supported by Docker Engine.

### Ubuntu Server 24.04 LTS

Older LTS with additional field maturity. Retained as the fallback if a hardware-specific issue appears during installation.

### Ubuntu Desktop

Provides a GUI that is unnecessary for a headless container host and increases resource use and maintenance surface.

## Decision

Install Ubuntu Server 26.04 LTS amd64. Fall back to Ubuntu Server 24.04 LTS only if the RFID PC experiences a documented hardware or driver incompatibility.

## Consequences

### Positive

- Current LTS baseline
- Official Docker support
- Long support window
- Strong documentation

### Negative

- Newer release has less field history than 24.04
- Legacy hardware behavior must be validated
