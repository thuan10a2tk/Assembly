all:
	nasm -f elf64 -g -F dwarf -o sum.o sum.asm
	ld -o sum sum.o
clean:
	rm -f sum.o sum