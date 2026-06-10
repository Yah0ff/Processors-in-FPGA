.data
.text
.globl main

main:
    addiu $t0, $zero, 3         # $t0 = 3
    sll $t1, $t0, 1             # $t1 = 3 << 1 = 6
    sll $t2, $t0, 2             # $t2 = 3 << 2 = 12
    sll $t3, $t0, 3             # $t3 = 3 << 3 = 24
    sll $t4, $t0, 4             # $t4 = 3 << 4 = 48
    j main                      # vuelve al inicio