.data
msg1: .asciiz "Insira o valor da compra (1000 a 9999): "
msg2: .asciiz "Insira o valor da parcela (100 a 500): "

msg3: .asciiz "Quantidade de parcelas: "

.text
main:

le_compra:

li $v0,4
la $a0,msg1
syscall

li $v0,5
syscall
move $t0,$v0

li $t1,1000
blt $t0,$t1,le_compra

li $t1,9999
bgt $t0,$t1,le_compra

le_parcela:

li $v0,4
la $a0,msg2
syscall

li $v0,5
syscall
move $t2,$v0

li $t1,100
blt $t2,$t1,le_parcela

li $t1,500
bgt $t2,$t1,le_parcela

div $t0,$t2
mflo $t3
mfhi $t4

beq $t4,$zero,mostrar

addiu $t3,$t3,1

mostrar:

li $v0,4
la $a0,msg3
syscall

li $v0,1
move $a0,$t3
syscall