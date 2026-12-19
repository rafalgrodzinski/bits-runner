# `.wav` Wave Audio File Format
Wave is technically not its own file format, but a chunk of RIFF (Resource Interchange File Format), which can store multiple chunks, each representing a different data type. In practice, however, wave audio data is the sole chunk with `.wav` being used for the extension, so it can be treated as a separate file format. Wave chunk consists of two sub-chunks, 'fmt ' storing the audio format and 'data' storing the data itself.

Wave is normally used for storing non-compressed PCM (Pulse Code Modulation) data, but also supports some compressed data formats, which for all purposes can be considered obsolete by now (I don't think I've ever came across a compressed wave file).

## Structure
```sh
# Chunk
0x00 (4 bytes)
'RIFF' chunk signature

0x04 (4 bytes)
Chunk size (file size - 8 bytes)

0x08 (4 bytes)
'WAVE' chunk format

# format sub-chunk
0x0c (4 bytes)
'fmt ' sub-chunk id (with space)

0x10 (4 bytes)
Sub-chunk size (sub-chunk size - 8 bytes)

0x14 (2 byte)
Audio format
1: PCM

0x16 (2 bytes)
Channels count

0x18 (4 bytes)
Sample rate

0x22 (2 bytes)
Bit depth

# data sub-chunk
0x24 (4 bytes)
'data' sub-chunk id

0x28 (4 bytes)
Data size

0x2c ()
Actual data
```


## Additional Resources
- "Audio File Format Specifications": [https://mmsp.ece.mcgill.ca/Documents/AudioFormats/WAVE/WAVE.html](https://mmsp.ece.mcgill.ca/Documents/AudioFormats/WAVE/WAVE.html)
- "WAVE PCM soundfile format": [https://ccrma.stanford.edu/courses/422-winter-2014/projects/WaveFormat/](https://ccrma.stanford.edu/courses/422-winter-2014/projects/WaveFormat/)