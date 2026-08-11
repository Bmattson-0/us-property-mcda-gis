# Phase 0 — Title

## Objective

The PC will exist as a headless server with a functioning version of Ubuntu Server.
The PC will have a testing and working SSH connection, there will be a complete list of hardware in the system, and the git hub repository will exist as the truth set of information and documentation for everything.  

## Why this phase matters

This phase is crucial for the project to even begin. Without a functioning and verified base ubuntu server system, there is little hope that a complex hosted GIS web project will succeed. The primary goal of this first phase is to repurpose and verify that the PC chosen for this project works with ubuntu server OS, and the disk drive isn't compromised in any way.

## Inputs

- Required hardware: CPU, MB, PSU, MEMORY
- Required software: Ubuntu Server OS 
- Required credentials: Server Admin
- Required source data: None for this phase

## Planned changes

| Change | Reason | Risk |
|---|---|---|
| host_name changed from "property-gis" to "gis-server" | non-critical information | low risk: pre-made scripts might look for the wrong host name if at all|

| admin username changed from "gis-admin" to "benjamin" during install | didn't think about it while installing OS | low risk: username in any pre-made scripts will be incorrect if used at all |

## Procedure

Record repeatable commands and configuration paths.

## Validation

| Test | Expected | Actual | Pass |
|---|---|---|---|
| | | | |

## Problems and resolutions

| Symptom | Root cause | Resolution | Evidence |
|---|---|---|---|
| | | | |

## Security review

- [ ] No secrets committed
- [ ] No unnecessary ports exposed
- [ ] Least-privilege access checked
- [ ] Screenshots redacted

## Rollback

How can the prior state be restored?

## Completion criteria

- [ ] Functional acceptance tests pass
- [ ] Documentation updated
- [ ] Changelog updated
- [ ] ADR created for significant decisions
- [ ] Git tag created
