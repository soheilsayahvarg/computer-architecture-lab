sub r0, r0

; move 8 to r0
add r0, 1
add r0, r0
add r0, r0
add r0, r0

; loop counter
store 3

; first number
sub r0, r0
store 1

; second number
add r0, 1
store 2

; sum
store 0

#loop
load 2
add r1, 0

load 1
add r0, r1
store 2
add r2, 0

load 0
add r0, r2
store 0

sub r0, r0
add r0, r1
store 1

load 3
sub r0, 1
jz #end
store 3
jmp #loop

#end
sub r0, r0

