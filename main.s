.syntax unified
.cpu cortex-m4
.thumb

.global main
.type main, %function

main:
    // Habilitar el reloj para GPIOA (bit 0 del RCC_AHB1ENR)
    LDR     R0, =0x40023830     // Dirección de RCC_AHB1ENR
    LDR     R1, [R0]
    ORR     R1, R1, #(1 << 0)   // Set bit 0 (GPIOAEN)
    STR     R1, [R0]

    // Configurar PA5 como salida
    LDR     R0, =0x40020000     // GPIOA base
    LDR     R1, [R0]            // MODER (offset 0x00)
    BIC     R1, R1, #(0b11 << (5 * 2)) // Limpiar bits MODER5
    ORR     R1, R1, #(0b01 << (5 * 2)) // Poner como salida (01)
    STR     R1, [R0]            // Guardar en MODER

loop:
    // Encender LED (PA5 = 1)
    LDR     R0, =0x40020014     // GPIOA_ODR (offset 0x14)
    LDR     R1, [R0]
    ORR     R1, R1, #(1 << 5) //Enciende el bit 5 posiciones a la izq
    STR     R1, [R0]

    BL      delay

    // Apagar LED (PA5 = 0)
    LDR     R0, =0x40020014     // GPIOA_ODR
    LDR     R1, [R0]
    BIC     R1, R1, //Apaga el bit 5 posiciones a la izq 
    STR     R1, [R0]

    BL      delay

    B       loop

delay:
    // Retardo simple (no preciso)
    MOV     R2, #0
    LDR     R3, =500000
dloop:
    ADD     R2, R2, #1
    CMP     R2, R3
    BLT     dloop
    BX      LR
