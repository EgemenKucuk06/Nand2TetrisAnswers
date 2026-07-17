// This file is part of www.nand2tetris.org
// and the book "The Elements of Computing Systems"
// by Nisan and Schocken, MIT Press.
// File name: projects/4/Mult.asm

// Multiplies R0 and R1 and stores the result in R2.
// (R0, R1, R2 refer to RAM[0], RAM[1], and RAM[2], respectively.)
// The algorithm is based on repetitive addition.

@R0
D=M

@n //Loop R0 times
M=D

@i	//Counter
M=1

@R2 //Sum=0
M=0

(LOOP)
@i		//this block checks if the counter is greater than n
D=M
@n
D=D-M
@STOP
D;JGT

@R1
D=M

@R2		//this block adds R1 to R2 n times as the loop goes on
M=D+M
@i
M=M+1

@LOOP
0;JMP

(STOP)
@R2
D=M

(END)
@END
0;JMP