.data
.text
.globl main

main:
    ori $t0, $zero, 5           # $t0 = 5
    jal sub1                    # $ra = PC+4
    ori $t1, $zero, 10          # $t1 = 10 (al retornar)
    ori $t5, $zero, 11          # $t5 = 11
    j end
    
sub1:
    addiu $sp, $sp, -4          # Reservar espacio en stack
    sw $ra, 0($sp)              # Guardar $ra en stack
    ori $t2, $zero, 0x27        # $t2 = 27
    jal sub2                    # $ra = PC+4 
    ori $t3, $zero, 15          # $t3 = 15 
    lw $ra, 0($sp)              # Recuperar $ra del stack
    addiu $sp, $sp, 4           # Liberar stack
    jr $ra                      # Retorna a main
    
sub2:
    ori $t4, $zero, 20          # $t4 = 20
    jr $ra                      # Retorna a sub1
    
end:
    j end
