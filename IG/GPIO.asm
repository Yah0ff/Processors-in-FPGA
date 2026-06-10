.data
.text
.globl main

main:

    
    ori $t0, $zero, 1        
    
    # DDR0 = 1 (gpio0 salida)
    sw $t0, 0x4001
    
    # DDR1 = 0 (gpio1 entrada)
    sw $zero, 0x400D
    
    # DDR2 = 1 (gpio2 salida)
    sw $t0, 0x4019
    
    # DDR3 = 0 (gpio3 entrada)
    sw $zero, 0x4025
    
    # Encender LEDs
    sw $t0, 0x4000           # PORT0 = 1
    sw $t0, 0x4018           # PORT2 = 1
    
loop:
    lw $t0, 0x400E           # Leer PIN1 
    sw $t0, 0x4000           
    
    lw $t0, 0x4026           # Leer PIN3 
    sw $t0, 0x4018           
    
    j loop
