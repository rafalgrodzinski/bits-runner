# `.bmp` Bitmap Image File


## Structure
```sh
0x00 (2 bytes)
'BM' signature

0x0a (4 bytes)
Offset to the actual data

0x0e (4 bytes)
Header size, it determines the used version of the format
40: V1

0x12 (4 bytes)
Width (signed)

0x16 (4 bytes)
Height (signed)

0x1c (2 bytes)
Bit depth
```