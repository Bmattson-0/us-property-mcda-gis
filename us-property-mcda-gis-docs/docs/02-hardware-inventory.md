# Hardware Inventory

## Physical host

| Field | Value |
|---|---|
| Asset name | RFID PC |
| Intended hostname | `gis-server` |
| Location | [REDACT] |
| Chassis | Cooler Master Storm Scout 2 Mid-tower|
| Motherboard | ASROCK H87M Pro4 |
| BIOS/UEFI version | H87M Pro4 P2.00 |
| CPU | Intel(R) Core (TM) i5-4690K |
| Cores / threads | 4 cores / 4 threads |
| RAM modules | DDR3-A1: HyperX FURY BLUE (8GB)|
| Total RAM | 8192MB (DDR3-1333)|
| OS drive | Hitachi 0F10762 |
| Database/data drive | N/A |
| Network adapter | N/A |
| GPU | Nvidia GT 440 |
| Power supply | XFX TS 550W |
| Idle power draw | TBD |
| Load power draw | TBD |

## Physical preparation checklist

- [X] Back up all existing data.
- [X] Photograph and label drives before disconnecting them.
- [-] Record serial numbers privately; publish only redacted identifiers.
- [X] Clean dust from heatsinks and vents.
- [X] Hold fan blades stationary while using compressed air.
- [X] Secure loose cables away from fans.
- [X] Confirm CPU fan and case fans spin normally.
- [X] Close the side panel after servicing.
- [X] Relocate the PC away from washer/dryer vibration, lint, moisture, and heat.
- [X] Connect wired Ethernet.
- [X] Connect a temporary monitor and keyboard for installation.
- [X] Disconnect non-target storage drives during OS installation.
- [X] Verify the RFID relay uses a short momentary pulse, not a multi-second forced-off hold. [REMOVED RFID CIRCUIT]

## Storage decision

Storage for this project will be done on a spare Hitachi PN: 0F10762 1TB HDD. This drive has been sitting in my parts bin for a while and I don't have any other use for it. 
Model/Capacity: Hitachi 0F10762 / 1TB
SSD/HDD: HDD
SMART Health: [PASSED] RE:smart-final.txt (/us-property-mcda-gis/us-property-mcda-gis-docs/artifacts/public/phase-0/smart-final.txt)
Reason Selected: Currently not in use/ reduce,reuse,recycle
Partitioning Decision: Partition the entire thing as C:
Backup Destination: [ N/A ] -Drive was wiped and all previous data removed, windows failed to initialize and all efforts to revive windows for backup failed.
Restore Test Result: [ FAILED ] -windows failed to initialize or restore despite best efforts.

## Baseline evidence

Store redacted outputs under:

```text
artifacts/public/phase-0/
```

Store unredacted inventory outside Git or under:

```text
artifacts/private/
```
