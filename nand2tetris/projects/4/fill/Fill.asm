// This file is part of www.nand2tetris.org
// and the book "The Elements of Computing Systems"
// by Nisan and Schocken, MIT Press.
// File name: projects/4/Fill.asm

// Runs an infinite loop that listens to the keyboard input. 
// When a key is pressed (any key), the program blackens the screen,
// i.e. writes "black" in every pixel. When no key is pressed, 
// the screen should be cleared.

@SCREEN
D=A
@addr
M=D          // addr = SCREEN

@8192
D=A
@count
M=D          // 8192 screen words

(LOOP1)

@KBD  //listen to the keyboard
D=M

@LOOP2 //if any key is pressed, go to LOOP2
D;JGT

@LOOP3 //if no key is pressed, go to LOOP3
D;JMP

(LOOP2) //make the screen black

@SCREEN
D=A
@addr
M=D          // addr = SCREEN

@8192
D=A
@count
M=D          // 8192 screen words

(LOOP4)
@addr
A=M
M=-1         // Set all 16 pixels in this word to black

@addr
M=M+1        // Next screen word

@count
MD=M-1
@LOOP4
D;JGT
@LOOP1
D;JMP

(LOOP3)	//make the screen white

@SCREEN
D=A
@addr
M=D          // addr = SCREEN

@8192
D=A
@count
M=D          // 8192 screen words

(LOOP5)

@addr
A=M
M=0        // Set all 16 pixels in this word to white

@addr
M=M+1        // Next screen word

@count
MD=M-1
@LOOP5
D;JGT
@LOOP1
D;JMP


@LOOP1
0;JMP


