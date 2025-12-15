[![Review Assignment Due Date](https://classroom.github.com/assets/deadline-readme-button-22041afd0340ce965d47ae6ef1cefeee28c7c493a6346c4f15d667ab976d596c.svg)](https://classroom.github.com/a/WdNVORgx)

# Setup
![alt text](/figures/image.png)
Begin by creating the src file.
Then inside the src file, two files named driver.c and task1.asm
driver.c will contain code that assembles the bulk of the assembly file, such that we do not need to create the rest from scratch.
task1.asm contains the actual project files.

# Support Libraries 
asm_io.inc and asm_io.asm are supporting assembly libraries that already contain implemented input and output functionality for ease of use. These functions can be called in the task files at any point, as they are linked at runtime in ELF. 

# Driver
The driver file contains an entry point in C from the assembly code. This is not used in this project, but it is a simple explanation for how a linker file enters C from assembly.
![alt text](/figures/image-1.png)

# TASK 1
![alt text](/figures/image-2.png)

This is the inside of the task1.asm file. It contains the assembly code for the Task 1 addition problem. The first integer is moved into the EAX register, and then the second integer is added to it. The result is stored in the double word result and finally outputs the EAX still containing the total.

# Sections in Assembly
The different sections are used for different commands.

The segment .data acts as a section for storing data. Assume this is the RAM for simplicity.

The segment .bss acts as a section for calling data at runtime when the amount of storage needed is not known. Assume this is the Heap.

The segment .text is the section containing the actual assembly instructions for the problem.

# Running Task 1

![alt text](/figures/image-3.png)

Running the following commands compiles each of the files and then collects them into an ELF file (Executable and Linkable Format) and compiles them all into the executable task1

By running ./task1 the file runs and outputs the added value.

![alt text](/figures/image-4.png)

To make this neater, I have moved my task1 files directly to their own file, so from now on, whenever task1.asm or task1 should be referenced, assume that it is  /wk1task1/task1.asm or /wk1task1/task1.

![alt text](/figures/image-1-1.png)



### TASK 2
Task 2 requires the user to be able to input their name. Said name should be repeated a number of times selected by the user. (between 50 and 100)

# Read String
The program begins by prompting the user to enter their name. It then starts a loop to reach each character in the string one by one. Each time it stores the char into the eax and checks for the following cases:
    If the word ends with an enter, the final value in the EAX will be 10

    If the word is null terminated, the final value in the EAX will be '0' or 48

    If the word ends in a new line, the final value in the EAX will be 13

If these cases do not happen, then it adds the char to the next address available after the tail of the name in memory and increments the tail in the ECX.

If these cases are triggered, then the program jumps to the parse_string function. 

# Parse String
This function starts by null-terminating the name to prevent errors. It then prompts the user to enter the number of times to output. It then compares the value entered and checks that it is within the range of 50 to 100. If the value is out of this range, then the program rejects the value and outputs whether it was too large or too small. Otherwise, the program sets the EDX to the number of times to do the loop and jumps to the doLoop function.

## Enter Name
![alt text](<figures/2-1 name.png>)

## Too Short
![alt text](<figures/2-1 too short.png>)

## Too Large
![alt text](<figures/2-1 too long.png>)


# doLoop
This loop compares the ecx, the value counting the current number of times the name has been outputted, and the edx, the total number of times to loop. If the registers match, then the program jumps to the finished and terminates. If the values do not match, the name is moved into the EAX register and printed onto the screen. ECX is then incremented, and the loop is called again.

![alt text](<figures/2-1 just right.png>)




# Task 2-2
In this task, the program will dynamically assign an array with the numbers 1 to 100. It will ask the user for a range within that array to add up. It will then add all these values together and output the result. 

## Populating the array
ECX is used as the index of the current element in the array and is incremented with every new number added to the array. The base case for this algorithm is a comparison between the ECX and 101 to make sure the whole array is populated and that it stops before reaching out of the bounds of the array. As the ECX also contains the value that needs to be stored, the ECX is copied into the next memory address.
Once the array is populated, it jumps to the goToArray function

## goToArray
This function prompts the user to enter the range they want to start adding up from. It then compares the value entered and checks that the first value is not less than 0 or greater than 100. Then it prompts the user to enter the range they want to stop adding up to. This value is compared with the start value to make sure it's not smaller and won't result in an out-of-bounds exception. It also checks that it is not greater than 100. Finally, the start value is moved into the ECX, and the end value is moved into the EDX, and then jumps to sumArray.


### First value out of range
![alt text](<figures/2-3 outrange.png>)

### Second value out of range
![alt text](<figures/2-3 outrange large.png>)



## sumArray
With EAX acting as the accumulator, the function starts by XORing EAX with itself to clear it before each loop. It then compares the ECX with the EDX to check it hasn't reached the range. If it hasn't, the sumUp value containing the current total is moved into the EAX and the current address the ECX contains is added to the sumUp which is then stored in its position in memory. The ECX is incremented, and then this loop continues until the ECX is equal to the EDX, or in plain terms, the range has been reached.


## finished
Finally, the program jumps to the finished function and outputs the total sum and then terminates. 

![alt text](<figures/2-3 just right.png>)

