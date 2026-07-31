# Hardware Inventory

## Physical host

| Field | Value |
|---|---|
| Asset name | RFID PC |
| Intended hostname | `property-gis` |
| Location | REDACT FROM PUBLIC REPOSITORY |
| Chassis | |
| Motherboard | |
| BIOS/UEFI version | |
| CPU | |
| Cores / threads | |
| RAM modules | |
| Total RAM | |
| OS drive | |
| Database/data drive | |
| Network adapter | |
| GPU | |
| Power supply | XFX TS 550 shown in initial photo; verify exact model |
| Idle power draw | |
| Load power draw | |

## Physical preparation checklist

- [ ] Back up all existing data.
- [ ] Photograph and label drives before disconnecting them.
- [ ] Record serial numbers privately; publish only redacted identifiers.
- [ ] Clean dust from heatsinks and vents.
- [ ] Hold fan blades stationary while using compressed air.
- [ ] Secure loose cables away from fans.
- [ ] Confirm CPU fan and case fans spin normally.
- [ ] Close the side panel after servicing.
- [ ] Relocate the PC away from washer/dryer vibration, lint, moisture, and heat.
- [ ] Connect wired Ethernet.
- [ ] Connect a temporary monitor and keyboard for installation.
- [ ] Disconnect non-target storage drives during OS installation.
- [ ] Verify the RFID relay uses a short momentary pulse, not a multi-second forced-off hold.

## Storage decision

Document which physical disk is intentionally erased for Ubuntu. Include:

- Model and capacity
- SSD/HDD
- SMART health
- Reason selected
- Partitioning decision
- Backup destination
- Restore test result

## Baseline evidence

Store redacted outputs under:

```text
artifacts/public/phase-0/
```

Store unredacted inventory outside Git or under:

```text
artifacts/private/
```
