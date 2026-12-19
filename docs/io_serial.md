# Serial (RS-232)

## Debugging over serial
You can use screen do show messages from serial connection. New lines should be printed using '\r\n'.
```sh
screen /dev/tty* <baud_rate> # Show incoming serial data
screen -ls # Show active sessions
screen -wipe # Cleanup dead sessions
screen -XS <id> quit # Quit given session
```

## Additional Resources
- "Serial Ports": [https://wiki.osdev.org/Serial_Ports](https://wiki.osdev.org/Serial_Ports)
- "Serial Programming" Extensive description of the RS-232 standard, especially the "Programming the 8250 UART" chapter: [https://en.wikibooks.org/wiki/Serial_Programming](https://en.wikibooks.org/wiki/Serial_Programming)