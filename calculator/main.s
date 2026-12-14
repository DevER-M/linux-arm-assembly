.global _start
.section .text

_start:
    bl get_input_numbers                           // stores inputs in buf1 and buf2 and their lengths at x10 and x11
                                                   // bl get_choice // operator choice stored at op_buf len 2
                                                   // input "123\n" => length is 4 for at x10 or x11
    bl get_choice

    ldr x0, =op_buf
    ldrb w0, [x0]                                   // * (&op_buf)

    bl translate_to_int
                                                   // compare operator and jump to the label
    cmp x0, #43                                    // ascii for +
    beq add
    cmp x0, #45                                    // ascii for -
    beq sub
    cmp x0, #42                                    // ascii for *
    beq mul
    cmp x0, #47                                    // ascii for /
    beq div


get_input_numbers:
    mov x8, #64
    mov x0, #1
    ldr x1, =prompt1
    mov x2, #20
    svc #0

    mov x8, #63
    mov x0, #0
    ldr x1, =buf1
    mov x2, #16
    svc #0
    sub x0, x0, #1                                 // decrease length by 1 to leave \n
    mov x10, x0                                    // save length of entered number

    mov x8, #64
    mov x0, #1
    ldr x1, =prompt2
    mov x2, #21
    svc #0

    mov x8, #63
    mov x0, #0
    ldr x1, =buf2
    mov x2, #16
    svc #0
    sub x0, x0, #1                                 // dec len by 1 skip \n
    mov x11, x0                                    // save length of entered number

    ret

translate_to_int:
                                                   // for first int
    ldr x5, =buf1

    mov x20, #0                                    // result
    mov x21, #0                                    // counter
    mov x3, #10                                    // temp store num for mul

    cmp x21, x10                                   // x10 is len of buf1
    blo loop1

    ret
/* 
translate_int_to_ascii:
                                                   // result stored as int at x27
    sub sp,sp,#32                                  // subtract stack pointer by 32 (make some space)
    mov x1,sp
    mov x2, #0                                     // counter                                  
    mov x3, #10                                    // to get x%10

    b l

l:
    mov x3, #10
    udiv x4,x27,x3                                 // x4 stores the quotient (need to calculate reminder) x4=x27//10
    msub x4,x4,x3,x27                              // x4 = x27-(x4*10) a=bq+r => r=a-bq
    add x4,x4,#'0'                                 // add 48 ie 0 to convert int to ascii number
    strb w5, [x1, x2]
    add x2, x2, #1
    mov x27,x4
    cbnz x27, l */



loop1:
                                                   // TODO: check if it is only number
    ldrb w1, [x5]                                  // * (&buf1)
    sub w1, w1, #'0'

    mul x20, x20, x3                               // x2=x2 * 10
    adds x20, x20, w1, uxtw                        // fill upper bits with zeros
    add x5, x5, #1                                 // move buf by one byte
    add x21, x21, #1                               // counter + +

    cmp x21, x10                                   // x4<len(buf1)?
    blo loop1

    mov x25, x20

    ldr x5, =buf2

    mov x20, #0                                    // result
    mov x21, #0                                    // counter
    mov x3, #10                                    // temp store num for mul

    cmp x21, x11                                   // x11 is len of buf2
    b loop2

loop2:
                                                   // TODO: check if it is only number
    ldrb w1, [x5]                                  // * (&buf1)
    sub w1, w1, #'0'

    mul x20, x20, x3                               // x2=x2 * 10
    adds x20, x20, w1, uxtw
    add x5, x5, #1                                 // move buf by one byte
    add x21, x21, #1                               // counter + +

    cmp x21, x11                                   // x4<len(buf1)?
    blo loop2
    
    mov x26, x20
    ret

get_choice:
    mov x8, #64
    mov x0, #1
    ldr x1, =operator_prompt
    mov x2, #34
    svc #0

    mov x8, #63
    mov x0, #0
    ldr x1, =op_buf
    mov x2, #2
    svc #0
    ret

add:
    add x23,x25,x26
    b exit
sub:
    sub x23, x25,x26
    b exit
mul:
    mul x23,x25,x26
    b exit
div:
    udiv x23,x25,x26
    b exit

exit:
    mov x8, #93
    mov x0, #0
    svc #0

.section .data
    buf1:
        .space 16
    buf2:
        .space 16
    op_buf:
        .space 2
    prompt1:
        .ascii "Enter first number: "              // len20
    prompt2:
        .ascii "Enter second number: "             // len21
    operator_prompt:
        .ascii "Enter operation( + , - , * , / ): " // len26

                                                   // after read x0 gets number of bytes read can use
