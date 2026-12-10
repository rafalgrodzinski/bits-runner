# Audio Codec '97
Standard created by Intel that has been used since about Pentium III/Athlon and subsequently replaced by HD Audio (also by Intel).

## Initialization

## Playback


## PCI
```sh
class: 0x04
subclass: 0x01
```

## Registers
```sh
BAR0 + 0x00 Reset/Caps (2 bytes) # Writing any value resets all the registers. Reading returns a list of capabilities
BAR0 + 0x02 Master Volume (2 bytes)
BAR0 + 0x18 PCM Volume (2 bytes)

BAR1 + 0x2c (4 bytes)

NABM + 0x00 (4 bytes) # Physical address of buffer descriptors list
NABM + 0x04 (1 byte) # Current descriptor entry index
NABM + 0x05 (1 byte) # Index of the last entry to play
NABM + 0x06 (2 byte) # Status of data transfer
NABM + 0x0b (1 byte) # Transfer control
```


## Additional Resources
- "AC97": [https://wiki.osdev.org/AC97](https://wiki.osdev.org/AC97)
- "Audio Codec '97, Revision 2.3" Specification for AC'97: [https://web.archive.org/web/20180508155315id_/http://www-inst.eecs.berkeley.edu/~cs150/Documents/ac97_r23.pdf](https://web.archive.org/web/20180508155315id_/http://www-inst.eecs.berkeley.edu/~cs150/Documents/ac97_r23.pdf)