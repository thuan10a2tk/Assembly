all:
	nasm -f elf64 -g -F dwarf writefile.asm -o writefile.o
	ld writefile.o -o writefile
clean:
	rm -f writefile.o writefile