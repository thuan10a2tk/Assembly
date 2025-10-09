all:
	nasm -f elf64 -g -F dwarf readfile.asm -o readfile.o
	ld readfile.o -o readfile
clean:
	rm -f readfile reafile.o