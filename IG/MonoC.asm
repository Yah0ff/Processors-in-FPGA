.data
.text
.globl main

main:
    lui $1, 0x1234
    ori $9, $1, 0x5678        # $t1 = 0x12345678
    addi $10, $0, 0x2000      # $t2 = 0x2000
    sw $9, 0($10)             # MD[0x2000] = 0x12345678
    
    addiu $8, $0, 16          # $t0 = 16
    addiu $9, $0, 32          # $t1 = 32
    addi $10, $0, 0x2000      # $t2 = 0x2000
    sw $9, 4($10)             # MD[0x2004] = 32
    
    addi $8, $8, 5            # $t0 = 21
    srl $11, $11, 5           # $t3 = 0
    lui $8, 0xFF              # $t0 = 0x00FF0000
    or $8, $8, $11            # $t0 = 0x00FF0000
    
    lw $12, 0($10)            # $t4 = 0x12345678
    and $12, $12, $8          # $t4 = 0x00340000
    lw $8, 4($10)             # $t0 = 32
    add $9, $8, $12           # $t1 = 0x00340020
    
    beq $9, $11, y            # No salta
    sub $9, $9, $11           # $t1 = 0x00340020
    j x                        # Salta a x
    
y:
    bne $9, $10, x            # No ejecutado
    sub $9, $9, $10           # No ejecutado
    
x:
    j x                        # Loop