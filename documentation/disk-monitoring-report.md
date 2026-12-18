# W06-D02 Disk Monitoring Report

## Concepts
- Disk usage: Storage currently occupied on a filesystem.
- Filesystem: A structure used to organize and store files.
- Mounted partition: A filesystem attached to a directory.
- Total: Overall capacity; Used: Occupied space; Available: Remaining space.
- Usage percentage: The proportion of capacity currently used.
- Monitoring prevents unexpected storage exhaustion.
- A full filesystem can interrupt applications, logging and system operations.

## Disk usage on the Linux Mint laptop
```text
Filesystem      Size  Used Avail Use% Mounted on
tmpfs           783M  1.8M  781M   1% /run
efivarfs        124K   24K   96K  20% /sys/firmware/efi/efivars
/dev/sda3       109G   16G   88G  16% /
tmpfs           3.9G  8.7M  3.9G   1% /dev/shm
tmpfs           5.0M  8.0K  5.0M   1% /run/lock
/dev/sda2       512M  6.2M  506M   2% /boot/efi
tmpfs           783M  168K  783M   1% /run/user/1000
```

## Threshold tests
- 90%: Alert at 90% or higher.
- 80%: Alert at 80% or higher.
- 50%: Alert at 50% or higher.
- 10%: Alert at 10% or higher.
- Final configured threshold: 80%.

## Logging
Results are saved in logs/disk-monitor.log.
