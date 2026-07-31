# Installation Log

## Change record

| Field | Value |
|---|---|
| Date | |
| Operator | |
| Phase | 0 |
| Host | `property-gis` |
| OS image | Ubuntu Server 26.04 LTS amd64 |
| ISO SHA256 verified | Yes / No |
| Target disk | |
| Network method | Wired DHCP |
| SSH enabled | Yes / No |
| Result | Success / Failed / Rolled back |

## Pre-change state

Describe the operating system, disk contents, hardware condition, and backups before installation.

## Objective

Install a minimal Ubuntu Server LTS host that can be managed remotely and later run Docker Compose.

## Procedure

Record each important installer choice:

| Installer screen | Selection | Reason |
|---|---|---|
| Language | English | |
| Keyboard | | |
| Install type | Ubuntu Server | Minimal headless environment |
| Network | Wired DHCP | Router reservation will provide stable LAN address |
| Proxy | None | |
| Mirror | Default | |
| Storage | Entire selected OS disk | Dedicated host |
| LVM | | |
| Encryption | | |
| Hostname | `property-gis` | Descriptive internal host identity |
| Username | | Do not publish personal username if undesired |
| OpenSSH | Enabled | Required for headless administration |
| SSH key import | | |
| Featured snaps | None | Add services later through containers |

## Commands executed after first login

```bash
sudo apt update
sudo apt full-upgrade -y
sudo reboot
```

Add subsequent commands here exactly as executed.

## Validation evidence

```bash
hostnamectl
cat /etc/os-release
uname -a
ip -br address
lsblk -o NAME,MODEL,SIZE,FSTYPE,MOUNTPOINTS
free -h
systemctl status ssh --no-pager
```

## Problems encountered

Describe symptoms, root cause, correction, and how the correction was validated.

## Rollback plan

Explain how the previous system or data could be restored.

## Outcome

Summarize what changed and whether Phase 0 acceptance criteria passed.
