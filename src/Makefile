
all: task1 task2-1 task2-2 task2-3

task1: ./wk1task1/task1.asm ./asm_io.asm
	nasm -f elf asm_io.asm -o asm_io.o
	gcc -m32 -c driver.c -o driver.o
	nasm -f elf ./wk1task1/task1.asm -o ./wk1task1/task1.o
	gcc -m32 driver.o ./wk1task1/task1.o asm_io.o -o ./wk1task1/output
	./wk1task1/output

task2-1: ./wk1task2/task2-1.asm ./asm_io.asm
	nasm -f elf asm_io.asm -o asm_io.o
	gcc -m32 -c driver.c -o driver.o
	nasm -f elf ./wk1task2/task2-1.asm -o ./wk1task2/task2-1.o
	gcc -m32 driver.o ./wk1task2/task2-1.o asm_io.o -o ./wk1task2/output
	./wk1task2/output

task2-2: ./wk1task2-2/task2-2.asm ./asm_io.asm
	nasm -f elf asm_io.asm -o asm_io.o
	gcc -m32 -c driver.c -o driver.o
	nasm -f elf ./wk1task2-2/task2-2.asm -o ./wk1task2-2/task2-2.o
	gcc -m32 driver.o ./wk1task2-2/task2-2.o asm_io.o -o ./wk1task2-2/output
	./wk1task2-2/output

task2-3: ./wk1task2-2/task2-3.asm ./asm_io.asm
	nasm -f elf asm_io.asm -o asm_io.o
	gcc -m32 -c driver.c -o driver.o
	nasm -f elf ./wk1task2-2/task2-3.asm -o ./wk1task2-2/task2-3.o
	gcc -m32 driver.o ./wk1task2-2/task2-3.o asm_io.o -o ./wk1task2-2/output
	./wk1task2-2/output
