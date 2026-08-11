# Installation Log

## Change record

| Field | Value |
|---|---|
| Date | Aug-11-2026 |
| Operator | b_m |
| Phase | 0 |
| Host | `gis-server` |
| OS image | Ubuntu Server 26.04 LTS amd64 |
| ISO SHA256 verified | Yes |
| Target disk | C: |
| Network method | Wired DHCP |
| SSH enabled | [YES] |
| Result | [Success] |

## Pre-change state

The HDD has a Windows OS currently installed, but the drive has failed to boot into windows at least twice, recommending the drive repair tool. Contents have not been verified. Contents have not been backed up.


## Objective

Install a minimal Ubuntu Server LTS host that can be managed remotely and later run Docker Compose.

## Procedure

Record each important installer choice:

| Installer screen | Selection | Reason |
|---|---|---|
| Language | English | Primary language |
| Keyboard | Redragon K552 Kumara Wired 87-key | Mechanical keys and it was not in use at the time of this project |
| Install type | Ubuntu Server | Minimal headless environment |
| Network | Wired DHCP | Router reservation will provide stable LAN address |
| Proxy | None | |
| Mirror | Default | |
| Storage | Entire selected OS disk | Dedicated host |
| LVM | | |
| Encryption | | |
| Hostname | `gis-server` | Descriptive internal host identity |
| Username | [REDACT] | Do not publish personal username if undesired |
| OpenSSH | [Enabled] | Required for headless administration |
| SSH key import | [PASS] | SSH'd into server from Ubuntu Laptop using terminal, PC Desktop using CommandPrompt, and Android Phone using ConnectBot app |
| Featured snaps | [None] | Add services later through containers |

## Commands executed after first login

```[Server]
sudo apt update
sudo apt upgrade -y
test -f /run/reboot-required && echo "Reboot required" || echo "No reboot required"
'''

'''[on laptop]
ssh [username]@[ip-addr]
yes
exit
'''[end laptop]

'''[Server]
sudo ufw allow OpenSSH
sudo ufw enable
sudo ufw status verbose
mkdir -p ~/gis-server-docs/phase-0
[install smart tools] sudo apt install smartmontools -y
[identify drive] lsblk -d -o NAME,SIZE,MODEL,SERIAL,TRAN
[save initial report] sudo smartctl -x /dev/sda | tee ~/gis-server-docs/phase-0/smart-initial.txt
[short test] sudo smartctl -t short /dev/sda
[save short test result] sudo smartctl -l selftest /dev/sda | tee ~/gis-server-docs/phase-0/smart-short-test.txt
[extended test] sudo smartctl -t long /dev/sda
[save extended test result] sudo smartctl -l selftest /dev/sda | tee ~/gis-server-docs/phase-0/smart-long-test.txt
[save final test results] sudo smartctl -x /dev/sda | tee ~/gis-server-docs/phase-0/smart-final.txt
sudo reboot
```


## Validation evidence

```[Server]
gis-server

"No reboot required"

Status: active
OpenSSH                    ALLOW

=== STORAGE ===
NAME                        SIZE TYPE FSTYPE      MOUNTPOINTS MODEL            SERIAL
sda                       931.5G disk                         Hitachi HDS72101 [redact]

```

## Problems encountered

### Problem1
Existing Windows installation would not boot reliably.

### Investigation
The existing disk and firmware configuration were inspected before
the Ubuntu installation.

### Resolution
Attempted to access and recover the windows OS using the advanced recovery tools available in the base windows OS. 

### Result
Windows recovery tools failed to produce valuable results. YOLO'd it and proceeded at risk to the storage device.
Ubuntu Server installation completed successfully and subsequent
boot/reboot testing passed.

## Rollback plan
The windows OS was unrecoverable, so we destructively erased it. There is no plan to recover the erased data for the original windows OS.

## Outcome
Ubuntu Server was successfully installed on the dedicated GIS host.
The system now operates headlessly and can be administered remotely
over SSH.

SSH connectivity was successfully validated from:
- Linux laptop
- Desktop workstation
- Mobile device

The server successfully reboots and returns to a remotely manageable
state without requiring a locally attached monitor or keyboard.

The system baseline looks good: Ubuntu 26.04 LTS is installed on 'gis-server', the i5-4690K is correctly detected, the Hitachi 1 TB disk is /dev/sda, the root LV is set to 450 GB, and about 479.5 GB remains free in the LVM volume group. Networking is up at [ip redact], and the system is booting in Legacy BIOS mode. However, the hard drive fails Phase 0 storage validation.

Storage validation: FAIL — replace drive before production use.
Hitachi HDS721010CLA332 1 TB HDD. SMART overall threshold status reports PASSED, but extended self-tests repeatedly fail at LBA 636460786. Drive reports 73 reallocated sectors, 218 pending sectors, 291 reallocated logical sectors, and 357 historical uncorrectable errors. SATA CRC error count is zero, indicating the failure is consistent with disk media degradation rather than the SATA interface.
