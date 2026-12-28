#!/bin/bash

#qemu-system-i386 -m 2048M -drive file=fdd.img,if=floppy,format=raw -serial stdio -vga vmware -audio driver=coreaudio,model=ac97 -display cocoa,zoom-to-fit=on -monitor unix:/tmp/qemu-monitor.sock,server,nowait &
qemu-system-i386 -m 2048M -drive file=hdd.img,if=ide,format=raw -serial stdio -vga vmware -audio driver=coreaudio,model=ac97 -display cocoa,zoom-to-fit=on -monitor unix:/tmp/qemu-monitor.sock,server,nowait &
sleep 0.5
osascript -e 'tell application "System Events" to tell (first process whose name starts with "qemu-system") to set size of front window to {1024, 768}'