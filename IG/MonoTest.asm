.data
.text
.globl main

main:
    ori $t0, $zero, 10         # $t0 = 10
    ori $t1, $zero, 6          # $t1 = 6
    ori $t2, $zero, 3          # $t2 = 3
    
    add $t3, $t0, $t1          # $t3 = 16
    sub $t4, $t3, $t2          # $t4 = 13
    and $t5, $t4, $t3          # $t5 = 0
    or $t5, $t4, $t3           # $t5 = 29
    
    slt $t0, $t5, $t4          # $t0 = 0
    beq $t0, $zero, skip       # SÍ salta
    ori $t3, $zero, 0xBAD      # NO ejecutar
    
skip:
    ori $t3, $zero, 0x27       # $t3 = 0x27
    sll $t3, $t3, 2            # $t3 = 0x9C
    
    ori $t4, $zero, 0x2000     # $t4 = 0x2000
    sw $t3, 0($t4)             # MD[0x2000] = 0x9C
    lw $t5, 0($t4)             # $t5 = 0x9C
    add $t5, $t5, $t5          # $t5 = 0x138
    
end:
    j end