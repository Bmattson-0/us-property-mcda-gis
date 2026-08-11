# ADR-000: Decision title

- **Status:** Proposed
- **Date:** 2026-08-01
- **Decision owners:** b_m
- **Related phase:** Phase 0

## Context

The 1TB HDD does not boot into windows. Need to determine if the drive is faulty or if the windows driver is the issue. 

## Decision drivers

- HDD can reliably boot after Ubuntu install.
- HDD repair disk results does not infer physical damage

## Options considered

### Option A

Do not perform any testing and yolo the ubuntu install. Risk is that the drive is damaged and ubuntu will also fail to boot as windows is currently

### Option B

Perform testing to validate drive health. Risk is time will be spent to find a bad disk and a new one will be needed. Not progressing the project at all.

## Decision

Perfom testing as an admin account. First run memory test and record results, then open the cmd tool and run the following commands:
>diskpart
list disk
list volume
exit

wmic diskdrive get model,serialnumber,size,status

dir D:\Windows

chkdsk D:

type D:\Windows\System32\LogFiles\Srt\SrtTrail.txt | more

replaced SATA cable - same result
moved SATA cable from PORT 0 to PORT 6 - same result
conclude windows installation is suspect


## Consequences

### Positive

What the results show
Disk 0: Online, 931 GB usable capacity—this is the internal 1 TB drive.
Disk 1: Approximately 8 GB—the Ubuntu installer USB, as you noted.
D: Gateway: 913 GB NTFS partition, reported healthy.
C: System Reserved: 100 MB.
E: PQSERVICE: 18 GB hidden Gateway recovery partition.
WMIC drive status: OK for both the internal drive and USB.
CHKDSK:
“Windows has checked the file system and found no problems.”
0 KB in bad sectors.
Startup Repair diagnostics: Every visible test completed with error code 0x0, meaning those individual tests succeeded.


This substantially lowers the likelihood of major filesystem corruption or immediately detectable bad sectors. It also supports the theory that Windows is failing because of an OS, driver, bootloader, or hardware-configuration problem.

### Negative

DiskPart saying Healthy only describes the partition state.
WMIC saying OK is a very basic health indication.
CHKDSK is not a complete SMART test.
Neither test rules out developing sectors, interface errors, or an old drive nearing failure.

Therefore, SMART testing remains the correct next Phase 0 step. 

### Follow-up actions

HDD failed as noted in several locations. Follow-up action is to procure a new storage device, replace the existing faulty drive, and record all necessary validation steps (SMART tools, hardware baseline, etc.)
