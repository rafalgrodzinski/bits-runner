# Audio Codec '97
Standard created by Intel that has been used since about Pentium III/Athlon and subsequently replaced by HD Audio (also by Intel). AC'97 specifies audio mixer, which is accessible through BAR0. This is common for all the cards. However, The controller that allows the card to comunicate with the rest of the system (accessible through BAR1) can be different in different implementations. The most common is the implementation done by Intel, which has been copied by others, but it's not a given. For example Ensoniq AudioPCI also uses an AC'97 mixer, but requires a separate driver due to a different controller implementation.

## Initialization

## Playback
The general idea is to provide 32 descriptors for data buffers (they may refernce the same buffers, so for example we can have just 4 buffers references 8 times in a loop) and then constantly update data in those buffers in response to IRQ calls.

## PCI
```sh
class: 0x04
subclass: 0x01
```

## Buffer Descriptors List
```sh
0x00 (4 bytes) # Physical address to samples data
0x04 (2 bytes) # Number of samples
0x06 (2 bytes)
0
⋮  Unused
13
14 Last entry, stop playing
15 Enable interrupt when transferred
```

## Registers
```sh
BAR0 + 0x00 Reset/Caps (2 bytes) # Writing any value resets all the registers. Reading returns a list of capabilities

BAR0 + 0x02/0x04 Master/AUX Volume (2 bytes)
0
⋮  Right channel volume # 5 or 6 bits
5
6
⋮  0
7
8
⋮  Left channel volume # 5 or 6 bits
13
14 0
15 Mute

BAR0 + 0x18 PCM Out Volume (2 bytes)
0
⋮  Right channel volume
4
5
⋮  0
7
8
⋮  Left channel volume
12
13
⋮  0
14
15 Mute

BAR0 + 0x26 Powerdown Control/Status (2 bytes)
0  ADC ready
1  DAC ready
2  Mixer ready
3  Reference voltage ready
4
⋮  Unused
7


BAR1 + 0x2c (4 bytes)

BAR1 + 0x30 Global Status (4 bytes)
8  Primary codec ready
9  Secondary codec ready

# NABM (Native Audio Bus Master)
NABM + 0x00 (4 bytes) # Physical address of buffer descriptors list
0
⋮ 0
2
3
⋮ Base address # Physical base address of Buffer Descriptor List aligned to 8 bytes
31

NABM + 0x04 (1 byte) # Current descriptor entry index
0
⋮ Index
4
5
⋮ 0
7

NABM + 0x05 (1 byte) # Index of the last entry to play
0
⋮ Index
4
5
⋮ 0
7

NABM + 0x06 (2 byte) # Status of data transfer
0 DMA controller status # Set when transfering data, cleared when transfer stops
1 End of transfer # Set if current index is equal to last index
2 Last entry interrupt
3 IOC interrupt
4 FIFO error interrupt
5
⋮ Unused
15

NABM + 0x0b (1 byte) # Transfer control
0 DMA control # Set to start data transfer (paly), clear to stop (pause)
1 Reset # Set to reset thisNABM registers
2 Last entry interrupt enable # Trigger interrupt once buffer with the last index (0x05) is played
3 IOC interrupt enable
4 FIFO error interrupt enable
5
⋮ Unused
7
```


## Additional Resources
- "AC97": [https://wiki.osdev.org/AC97](https://wiki.osdev.org/AC97)
- "Audio Codec '97, Revision 2.3" Specification for AC'97: [https://web.archive.org/web/20180508155315id_/http://www-inst.eecs.berkeley.edu/~cs150/Documents/ac97_r23.pdf](https://web.archive.org/web/20180508155315id_/http://www-inst.eecs.berkeley.edu/~cs150/Documents/ac97_r23.pdf)