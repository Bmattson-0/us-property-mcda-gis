# Testing and Validation

## Evidence model

Every phase should include four types of evidence:

1. **Configuration evidence** — committed files.
2. **Execution evidence** — commands and logs.
3. **Functional evidence** — expected behavior observed.
4. **Security evidence** — prohibited access remains blocked.

## Phase 0 acceptance tests

| Test | Command or method | Expected result | Actual result | Pass |
|---|---|---|---|---|
| Correct OS | `cat /etc/os-release` | Ubuntu Server 26.04 LTS | | |
| Correct hostname | `hostnamectl --static` | `property-gis` | | |
| Wired network active | `ip -br address` | Ethernet interface has LAN address | | |
| SSH running | `systemctl is-active ssh` | `active` | | |
| Reboot persistence | Reboot and reconnect | SSH reconnect succeeds | | |
| Storage recognized | `lsblk` | Intended OS disk and partitions shown | | |
| Memory recognized | `free -h` | Expected RAM available | | |
| No obvious disk failure | SMART test | Healthy/no critical attributes | | |
| RFID safe pulse | Timed relay test | Momentary press only | | |

## Phase closeout

A phase is not complete until:

- All acceptance tests pass.
- Deviations are documented.
- Secrets are redacted.
- A Git tag or release marks the milestone.
