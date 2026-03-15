.syntax unified
.cpu cortex-m4
.thumb

.global lab1
.type lab1, %function

lab1:

    /* a = 4, b = 8, c = 5 */
    mov r0, #4     /* r0 = a */
    mov r1, #8      /* r1 = b */
    mov r2, #5      /* r2 = c */

    /* (a - b) */
    subs r3, r0, r1

    /* (a - b) * 3 */
    mov r4, #3
    mul r3, r3, r4

    /* 2^c */
    mov r5, #1
    lsl r5, r5, r2

    /* (a - b) * 3 + 2^c */
    add r6, r3, r5

    /* результат у r6 */

    bx lr

.size lab1, .-lab1
