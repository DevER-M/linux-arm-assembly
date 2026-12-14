.global _start
.section .text

_start:
                                                   //prompt 1
    mov x8, #64                                    // sets x8(syscall register) to 64(write)
    mov x0, #1                                     // sets x0 to 1 ie stdout mode
    ldr x1, =p1                                    // loads text to x1
    mov x2, #20                                    // sets length of the string
    svc #0                                         // syscall

                                                   //read 1
    mov x8, #63                                    // 63 - read
    mov x0, #0                                     // mode stdin  
    ldr x1, =buf1                                  // load register address of buf1
    mov x2, #16
    svc #0

                                                   //prompt 2
    mov x8, #64
    mov x0, #1
    ldr x1, =p2
    mov x2, #21
    svc #0

                                                   //read 2
    mov x8, #63
    mov x0, #0
    ldr x1, =buf2
    mov x2, #16
    svc #0

                                                   //convert read buffer ascii to 
                                                   //ascii int by subtracting '0' ie 48
    ldr x3,=buf1                                   // load buffer x3=&buf1
    ldrb w3, [x3]                                  // load register byte like *x3
    sub w3, w3, #'0'                               // sub w3 by 48 and to w3
 
                                                   //same for 2nd buffer
    ldr x4,=buf2
    ldrb w4, [x4]
    sub w4, w4, #'0'

    add w5,w3,w4                                   // add
    add w5, w5, #'0'                               // add +48 to output (this not work all time since if number adds up to be more than 9 it overflows)
    ldr x1, =buf1                                  // point to buffer
    strb w5, [x1]                                  // store register byte
    mov x8, #64
 
    mov x0,#1                                      // stdout
    mov x2, #1                                     // length is 1
    svc #0

                                                   //to print new line
    ldr x1, =newline
    mov x2, #1
    svc #0
 


    mov x8, #93                                    // 93 for exit
    mov x0, 69                                     // exit code ;)
    svc #0                                         // call

.section .data
    p1:
    .ascii "Enter first number: "                  // len 20
    buf1:
    .space 16
    p2:
    .ascii "Enter second number: "                 // len 21
    buf2:
    .space 16
    newline:
    .ascii "\n"
