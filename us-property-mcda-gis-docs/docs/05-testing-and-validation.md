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
| Correct OS | `cat /etc/os-release` | Ubuntu Server 26.04 LTS | Ubuntu Server 26.04 | [PASS] |
| Correct hostname | `hostnamectl --static` | `gis-server` | `gis-server` | [PASS] |
| Wired network active | `ip -br address` | Ethernet interface has LAN address | | [PASS] |
| SSH running | `systemctl is-active ssh` | `active` | OpenSSH Active | [PASS] |
| Reboot persistence | Reboot and reconnect | SSH reconnect succeeds | SSH reconnects after reboot | [PASS] |
| Storage recognized | `lsblk` | Intended OS disk and partitions shown | `Hitachi HDS72101` | [PASS] |
| Memory recognized | `free -h` | Expected RAM available | === MEMORY ===
               total        used        free      shared  buff/cache   available
Mem:           6.9Gi       523Mi       5.1Gi       1.4Mi       1.5Gi       6.4Gi`| [PASS] |
| No obvious disk failure | SMART test | Healthy/no critical attributes | Overall SMART test failed due to bad sectors | [FAILED] |
| RFID safe pulse | Timed relay test | Momentary press only | RFID circuit removed | [PASS] |

## Phase closeout

A phase is not complete until:

- All acceptance tests pass.
- Deviations are documented.
- Secrets are redacted.
- A Git tag or release marks the milestone.
