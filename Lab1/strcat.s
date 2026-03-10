.global strCat
.text

strCat:
    ADD r2, r0, #0
    ADD r3, r2, r0     
    ADD r4, r1, #0     
loop1:
    LDRB r5, [r4], #1  
    STRB r5, [r3], #1  
    CMP r5, #0         
    BNE loop1          
    mov r0, r2
    bx lr