.data
msg1: .asciiz "Insira um numero entre 100 e 999: "

msg2: .asciiz "CENTENA = "
msg3: .asciiz "\nDEZENA = "
msg4: .asciiz "\nUNIDADE = "

.text
main:

leitura:

li $v0,4
la $a0,msg1
syscall

li $v0,5
syscall
move $t0,$v0


li $t1,100
blt $t0,$t1,leitura

li $t1,999
bgt $t0,$t1,leitura

li $t1,100
div $t0,$t1
mflo $t2
mfhi $t3


li $t1,10
div $t3,$t1
mflo $t4
mfhi $t5

move $t6,$t5

li $v0,4
la $a0,msg2
syscall

li $v0,1
move $a0,$t2
syscall

li $v0,4
la $a0,msg3
syscall

li $v0,1
move $a0,$t4
syscall

li $v0,4
la $a0,msg4
syscall

li $v0,1
move $a0,$t6
syscall