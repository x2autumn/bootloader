# Bootloader
Bootloader programmed in basic Assembly and C 

## Setup:

Install nasm (**Netwide assembler**) - open source assembler/disassembler for x86 architecture
```bash
sudo pacman -S nasm
```
Install linker tools (if needed): Run ``` sudo pacman -S binutils ``` if you need ld to link object files into standalone executables.

Install qemu-system-x86 for x86 architecture virtual machines
```bash
sudo pacman -S qemu-system-x86
```

Run ``` make all ```

## Display using qemu as a gtk window:
```bash
qemu-system-x86_64 -display gtk -drive format=raw,file=./bin/boot.bin
```
