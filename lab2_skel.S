.data

k: .word  4
A: .word  -55, 21, -55, 86   # A [1xk] vector
B: .word  12, 29, -95, -4, -77, -49, -64, 55, -57, 50, 94, 3, 36, 84, -39, 76  # B[4x4] matrix stored in row major
C: .word  -10, -20, -30, 40   # C[1 x k] initialized to some random values.


msg1:     .string "C = "
spc:      .string "  "
newln:    .string "\n"


# .text means the rest of the stuff is a program or instructions to the computer
.text
.globl main                         # make main available to all project files

main:                               # There should be one main

la x2, A 
la x3, B 
la x4, C 
lw x5, k      # x5 contains the dimension of your vector/matrix


# Step 1. call the function mvmult
jal x1, mvmult

#  Step 2. call the function printResult
jal x1, printResult



# Exit the program gracefully. Don't modify anything below this.  
   la a1, newln
    li a0, 4
    ecall

exit:
    addi a0, zero, 10 
    ecall


#YOUR CODE GOES HERE 
mvmult:
addi x6, x0, 0

loop1:
bge x6, x5, done
addi x7, x0, 0
addi x8, x0, 0

loop2:
bge x8, x5, store_result
slli x9, x8, 2
add x10, x2, x9
lw x11, 0(x10)

mul x12, x8, x5
add x12, x12, x6
slli x12, x12, 2
add x13, x3, x12
lw x14, 0(x13)
mul x15, x11, x14
add x7, x7, x15

addi x8, x8, 1
j loop2

store_result:
slli x9, x6, 2
add x10, x4, x9
sw x7, 0(x10)

addi x6, x6, 1
j loop1

done:
ret

#END of your CODE

# Don't Touch this (BEGIN)

printResult:
# Code to print "C = "
    la a1, msg1
    li a0, 4
    ecall 

     la x4, C 
     lw x5, k      # x5 contains the dimension of your vector/matrix
      li x6, 0     # forloop index variable
forloop: 
      slli x7, x6, 2         # x7 has the offset
      add  x8, x4, x7       # x8 points to C[i]
      lw a1, 0(x8)          # a1 has element C[i]
      li a0, 1
      ecall                 #print C[i]

      la a1, spc           # print space
      li a0, 4
      ecall 

      addi x6, x6, 1   
      beq  x6, x5, L
      j forloop
L:  jalr x0, 0(x1)

