.data
.text
.globl main

main:

    
    # DDR0 = 0 (gpio0 como entrada)
    sw $zero, 0x4001         
    
    # DDR1 = 1 (gpio1 salida)
    ori $t0, $zero, 1
    sw $t0, 0x400D           
    
    # DDR2 = 0 (gpio2 entrada)
    sw $zero, 0x4019         
    
    # DDR3 = 1 (gpio3 salida)
    sw $t0, 0x4025          

    sw $t0, 0x400C           
    sw $t0, 0x4024          
    
loop:

    lw $t0, 0x4002           # $t0 = PIN0 
    sw $t0, 0x400C           # LED1 = botón0
    lw $t0, 0x401A           # $t0 = PIN2
    sw $t0, 0x4024           # LED3 = botón2
    
    j loop
