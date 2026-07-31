$ErrorActionPreference = "Stop"

$OutputDir = Join-Path $PSScriptRoot "..\artifacts\private\phase-0-windows"
New-Item -ItemType Directory -Force -Path $OutputDir | Out-Null

systeminfo | Out-File "$OutputDir\systeminfo.txt" -Encoding utf8

Get-CimInstance Win32_ComputerSystem |
    Select-Object Manufacturer, Model, TotalPhysicalMemory |
    Format-List |
    Out-File "$OutputDir\computer-system.txt" -Encoding utf8

Get-CimInstance Win32_BaseBoard |
    Select-Object Manufacturer, Product, Version, SerialNumber |
    Format-List |
    Out-File "$OutputDir\baseboard.txt" -Encoding utf8

Get-CimInstance Win32_BIOS |
    Select-Object Manufacturer, SMBIOSBIOSVersion, ReleaseDate, SerialNumber |
    Format-List |
    Out-File "$OutputDir\bios.txt" -Encoding utf8

Get-CimInstance Win32_Processor |
    Select-Object Name, NumberOfCores, NumberOfLogicalProcessors, MaxClockSpeed |
    Format-List |
    Out-File "$OutputDir\cpu.txt" -Encoding utf8

Get-CimInstance Win32_PhysicalMemory |
    Select-Object Manufacturer, PartNumber, Capacity, Speed, DeviceLocator |
    Format-Table -AutoSize |
    Out-File "$OutputDir\memory.txt" -Encoding utf8

Get-CimInstance Win32_DiskDrive |
    Select-Object Model, InterfaceType, MediaType, Size, Status, SerialNumber |
    Format-Table -AutoSize |
    Out-File "$OutputDir\disks.txt" -Encoding utf8

Get-CimInstance Win32_NetworkAdapter |
    Where-Object { $_.PhysicalAdapter -eq $true } |
    Select-Object Name, AdapterType, MACAddress, NetEnabled |
    Format-Table -AutoSize |
    Out-File "$OutputDir\network.txt" -Encoding utf8

Get-CimInstance Win32_VideoController |
    Select-Object Name, AdapterRAM, DriverVersion |
    Format-List |
    Out-File "$OutputDir\gpu.txt" -Encoding utf8

Write-Host "Inventory written to: $OutputDir"
Write-Host "Keep the raw output private. Redact serial numbers and MAC addresses before publishing."
