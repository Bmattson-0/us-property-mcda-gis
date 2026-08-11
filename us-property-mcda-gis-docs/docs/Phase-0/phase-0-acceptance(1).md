# Phase 0 — Hardware and Base System Validation

## Storage Validation

### Device

- Model: Hitachi HDS721010CLA332
- Capacity: 1 TB
- Interface: SATA
- Role: Initial Ubuntu Server system disk

### Pre-installation checks

The existing Windows installation entered repeated Startup Repair
failure. Windows CHKDSK subsequently reported no filesystem errors
and 0 KB in bad sectors.

The SATA data connection was reseated/moved before Ubuntu Server
installation.

### Ubuntu SMART validation

SMART testing was performed after installation using smartmontools.

Results:

| Test | Result |
|---|---|
| SMART overall assessment | PASSED |
| Short self-test | PASSED |
| Extended self-test #1 | FAILED - read failure |
| Extended self-test #2 | FAILED - read failure |
| Reallocated Sector Count | 73 |
| Current Pending Sectors | 218 |
| Offline Uncorrectable | 0 |
| UDMA CRC Errors | 0 |

Both extended tests failed at LBA 636460786.

### Assessment

FAIL

Although the drive's SMART overall-health threshold reports PASSED,
the repeated extended-test read failure, existing reallocated sectors,
and 218 pending sectors indicate that the disk is not suitable for use
as the production system/database drive.

The zero UDMA CRC error count provides no evidence that the observed
failure is being caused by the SATA data link.

### Disposition

The Hitachi HDD will be replaced before PostgreSQL/PostGIS or
production GIS datasets are deployed.

See:

- `/docs/decisions/ADR-001-operating-system.md`
- `/docs/decisions/ADR-002-hdd-troubleshooting.md`
- `/artifacts/public/phase-0/smart-initial.txt`
- `/artifacts/public/phase-0/smart-short-test.txt`
- `/artifacts/public/phase-0/smart-long-test.txt`
- `/artifacts/public/phase-0/smart-final.txt`
- `/artifacts/public/phase-0/system-baseline.txt`
