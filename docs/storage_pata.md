# PATA (Parallel ATA, IDE)

## Initialization
`ProgIF` PCI register determines if the controller operates in compatibility or native mode.

## Registers
```sh
ProgIF
0 Mode Ch0 # Set when primary channel is in native mode, cleared for compatibility
1 Can change mode Ch 0 # Set if it's possible to change operation mode of primary channel
2 Mode Ch1 # Set when secondary channel is in native mode, cleared for compatibility
3 Can change mode Ch 1 # Set if it's possible to change operation mode of secondary channel
7 Bus master # Set if DMA is supported

Base + 0x00 PIO data read/write (2 bytes) 

Base + 0x06 Drive Select (1 byte)
0
⋮  LBA bits 24-27 of the block number
3
4 DRV # Set for slave, clear for master
5 1 # Unused
6 LBA # set for LBA addressing, cleared fro CHS
7 1 # Unused

Base + 0x07 Status (1 byte)
0 ERR # Set if an error has occured
1
2
3 DRQ # Set when drive is ready for PIO read/write
4 SRV
5 DF # Drive fault
6 RDY # Set if drive is ready
7 BSY # Set if drive is doing stuff
```

## Data structures
All data is stored as 16-bit little-endian numbers, so in order to properly display string data, bytes have to be swapped first.

```sh
Identify
0x14 Serial number (20 bytes)
0x2e Firmware revision (8 bytes)
0x36 Model name (40 bytes)
```

## Additional Resources
- "PCI IDE Controller": [https://wiki.osdev.org/PCI_IDE_Controller](https://wiki.osdev.org/PCI_IDE_Controller)