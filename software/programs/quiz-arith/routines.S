// SPDX-License-Identifier: MIT
// quiz-arith: high-performance base RV32I arithmetic routines

    .text

# Internal 4-bit radix-16 multiply helper (zero memory accesses)
# Input:  t0 = multiplicand a, a1 = unsigned multiplier b (> 0)
# Output: a0 = a * b mod 2^32
# Return: via t6 (clobbers a0..a3, t1..t5; preserves a4..a7, t0, s0..s11, sp, ra)
.Lmul_r16:
    slli    t3, t0, 1
    slli    t4, t0, 2
    slli    t5, t0, 3
    add     t3, t3, t0          # 3*a
    add     t4, t4, t0          # 5*a
    sub     t5, t5, t0          # 7*a
    lui     a2, %hi(.Lmul_jt)
    addi    a2, a2, %lo(.Lmul_jt)
    li      a3, 0
    li      a0, 0
.Lmul_loop:
    andi    t1, a1, 15
    slli    t1, t1, 5           # 8 instructions (32 bytes) per entry
    add     t1, a2, t1
    srli    a1, a1, 4
    jalr    zero, 0(t1)
.Lmul_jt:
    # 0
    addi    a3, a3, 4
    bnez    a1, .Lmul_loop
    jalr    zero, 0(t6)
    nop
    nop
    nop
    nop
    nop
    # 1
    sll     t2, t0, a3
    addi    a3, a3, 4
    add     a0, a0, t2
    bnez    a1, .Lmul_loop
    jalr    zero, 0(t6)
    nop
    nop
    nop
    # 2
    slli    t2, t0, 1
    sll     t2, t2, a3
    addi    a3, a3, 4
    add     a0, a0, t2
    bnez    a1, .Lmul_loop
    jalr    zero, 0(t6)
    nop
    nop
    # 3
    sll     t2, t3, a3
    addi    a3, a3, 4
    add     a0, a0, t2
    bnez    a1, .Lmul_loop
    jalr    zero, 0(t6)
    nop
    nop
    nop
    # 4
    slli    t2, t0, 2
    sll     t2, t2, a3
    addi    a3, a3, 4
    add     a0, a0, t2
    bnez    a1, .Lmul_loop
    jalr    zero, 0(t6)
    nop
    nop
    # 5
    sll     t2, t4, a3
    addi    a3, a3, 4
    add     a0, a0, t2
    bnez    a1, .Lmul_loop
    jalr    zero, 0(t6)
    nop
    nop
    nop
    # 6
    slli    t2, t3, 1
    sll     t2, t2, a3
    addi    a3, a3, 4
    add     a0, a0, t2
    bnez    a1, .Lmul_loop
    jalr    zero, 0(t6)
    nop
    nop
    # 7
    sll     t2, t5, a3
    addi    a3, a3, 4
    add     a0, a0, t2
    bnez    a1, .Lmul_loop
    jalr    zero, 0(t6)
    nop
    nop
    nop
    # 8
    slli    t2, t0, 3
    sll     t2, t2, a3
    addi    a3, a3, 4
    add     a0, a0, t2
    bnez    a1, .Lmul_loop
    jalr    zero, 0(t6)
    nop
    nop
    # 9
    slli    t2, t0, 3
    add     t2, t2, t0
    sll     t2, t2, a3
    addi    a3, a3, 4
    add     a0, a0, t2
    bnez    a1, .Lmul_loop
    jalr    zero, 0(t6)
    nop
    # 10
    slli    t2, t4, 1
    sll     t2, t2, a3
    addi    a3, a3, 4
    add     a0, a0, t2
    bnez    a1, .Lmul_loop
    jalr    zero, 0(t6)
    nop
    nop
    # 11
    slli    t2, t3, 2
    sub     t2, t2, t0
    sll     t2, t2, a3
    addi    a3, a3, 4
    add     a0, a0, t2
    bnez    a1, .Lmul_loop
    jalr    zero, 0(t6)
    nop
    # 12
    slli    t2, t3, 2
    sll     t2, t2, a3
    addi    a3, a3, 4
    add     a0, a0, t2
    bnez    a1, .Lmul_loop
    jalr    zero, 0(t6)
    nop
    nop
    # 13
    slli    t2, t5, 1
    sub     t2, t2, t0
    sll     t2, t2, a3
    addi    a3, a3, 4
    add     a0, a0, t2
    bnez    a1, .Lmul_loop
    jalr    zero, 0(t6)
    nop
    # 14
    slli    t2, t5, 1
    sll     t2, t2, a3
    addi    a3, a3, 4
    add     a0, a0, t2
    bnez    a1, .Lmul_loop
    jalr    zero, 0(t6)
    nop
    nop
    # 15
    slli    t2, t0, 4
    sub     t2, t2, t0
    sll     t2, t2, a3
    addi    a3, a3, 4
    add     a0, a0, t2
    bnez    a1, .Lmul_loop
    jalr    zero, 0(t6)
    nop

    .globl quiz_mulu
    .type quiz_mulu, @function
quiz_mulu:                      # a0 = a * b modulo 2^32
    bgeu    a0, a1, 1f
    mv      t0, a0
    mv      a0, a1
    mv      a1, t0
1:
    beqz    a1, 2f
    mv      t0, a0
    mv      t6, ra
    j       .Lmul_r16
2:
    li      a0, 0
    ret
    .size quiz_mulu, .-quiz_mulu

    .globl quiz_qmul15
    .type quiz_qmul15, @function
quiz_qmul15:                    # a0 = round_away_zero((a * b) / 2^15)
    xor     a4, a0, a1
    srai    t1, a0, 31
    srai    t2, a1, 31
    xor     a0, a0, t1
    xor     a1, a1, t2
    sub     a0, a0, t1
    sub     a1, a1, t2
    bgeu    a0, a1, 1f
    mv      t0, a0
    mv      a0, a1
    mv      a1, t0
1:
    beqz    a1, 2f
    mv      t0, a0
    jal     t6, .Lmul_r16
    lui     t1, 4               # 16384
    srai    a4, a4, 31
    add     a0, a0, t1
    srli    a0, a0, 15
    xor     a0, a0, a4
    sub     a0, a0, a4
    ret
2:
    li      a0, 0
    ret
    .size quiz_qmul15, .-quiz_qmul15

    .globl quiz_udivmod
    .type quiz_udivmod, @function
quiz_udivmod:                   # a0 = n / d, a1 = n % d (unsigned, d != 0)
    bgeu    a0, a1, 1f
    mv      a1, a0
    li      a0, 0
    ret
1:
    lui     t2, %hi(.Lclz8_tab)
    srli    t1, a0, 16
    addi    t2, t2, %lo(.Lclz8_tab)
    # t3 = clz(n)
    beqz    t1, 2f
    srli    t0, t1, 8
    beqz    t0, 3f
    add     t0, t2, t0
    lbu     t3, 0(t0)
    j       5f
3:
    add     t0, t2, t1
    lbu     t3, 0(t0)
    addi    t3, t3, 8
    j       5f
2:
    srli    t0, a0, 8
    beqz    t0, 4f
    add     t0, t2, t0
    lbu     t3, 0(t0)
    addi    t3, t3, 16
    j       5f
4:
    add     t0, t2, a0
    lbu     t3, 0(t0)
    addi    t3, t3, 24
5:
    # t4 = clz(d)
    srli    t1, a1, 16
    beqz    t1, 6f
    srli    t0, t1, 8
    beqz    t0, 7f
    add     t0, t2, t0
    lbu     t4, 0(t0)
    j       9f
7:
    add     t0, t2, t1
    lbu     t4, 0(t0)
    addi    t4, t4, 8
    j       9f
6:
    srli    t0, a1, 8
    beqz    t0, 8f
    add     t0, t2, t0
    lbu     t4, 0(t0)
    addi    t4, t4, 16
    j       9f
8:
    add     t0, t2, a1
    lbu     t4, 0(t0)
    addi    t4, t4, 24
9:
    sub     t1, t4, t3          # k = clz(d) - clz(n) in 0..31
    li      t5, 31
    sll     t0, a1, t1          # shifted divisor d << k
    sub     t5, t5, t1          # idx = 31 - k
    mv      a1, a0              # remainder = n
    slli    t3, t5, 4           # 16 * idx
    slli    t4, t5, 2           # 4 * idx
    li      a0, 0               # quotient = 0
    add     t3, t3, t4          # 20 * idx
    lui     t2, %hi(.Ldiv_tbl)
    addi    t2, t2, %lo(.Ldiv_tbl)
    add     t2, t2, t3
    jalr    zero, 0(t2)
.Ldiv_tbl:
.rept 32
    slli    a0, a0, 1
    bltu    a1, t0, 1f
    sub     a1, a1, t0
    ori     a0, a0, 1
1:
    srli    t0, t0, 1
.endr
    ret
    .size quiz_udivmod, .-quiz_udivmod

    .globl quiz_isqrt
    .type quiz_isqrt, @function
quiz_isqrt:                     # a0 = floor(sqrt(x)), a1 = x - a0 * a0
    beqz    a0, 5f
    lui     t2, %hi(.Lclz8_tab)
    srli    t1, a0, 16
    addi    t2, t2, %lo(.Lclz8_tab)
    beqz    t1, 1f
    srli    t0, t1, 8
    beqz    t0, 2f
    add     t0, t2, t0
    lbu     t3, 0(t0)
    j       4f
2:
    add     t0, t2, t1
    lbu     t3, 0(t0)
    addi    t3, t3, 8
    j       4f
1:
    srli    t0, a0, 8
    beqz    t0, 3f
    add     t0, t2, t0
    lbu     t3, 0(t0)
    addi    t3, t3, 16
    j       4f
3:
    add     t0, t2, a0
    lbu     t3, 0(t0)
    addi    t3, t3, 24
4:
    srli    t3, t3, 1           # idx = clz(x) >> 1 (0..15)
    lui     t0, 0x40000         # 0x40000000
    slli    t4, t3, 1           # 2 * idx
    srl     t0, t0, t4          # highest power of 4 <= x
    sub     a1, a0, t0          # peel first step (always fits)
    mv      a0, t0
    slli    t1, t3, 4           # 16 * idx
    slli    t2, t3, 3           # 8 * idx
    srli    t0, t0, 2
    add     t1, t1, t2          # 24 * idx
    lui     t2, %hi(.Lsqrt_tbl)
    addi    t2, t2, %lo(.Lsqrt_tbl)
    add     t2, t2, t1
    jalr    zero, 0(t2)
.Lsqrt_tbl:
.rept 15
    add     t1, a0, t0
    srli    a0, a0, 1
    bltu    a1, t1, 1f
    sub     a1, a1, t1
    add     a0, a0, t0
1:
    srli    t0, t0, 2
.endr
    ret
5:
    li      a1, 0
    ret
    .size quiz_isqrt, .-quiz_isqrt

    .globl quiz_smin
    .type quiz_smin, @function
quiz_smin:                      # a0 = signed min(a0, a1), branchless
    slt     t0, a0, a1
    xor     t1, a0, a1
    addi    t0, t0, -1
    and     t1, t1, t0
    xor     a0, a0, t1
    ret
    .size quiz_smin, .-quiz_smin

    .globl quiz_clz5
    .type quiz_clz5, @function
quiz_clz5:                      # a0 = leading zeros of a0 (a0 != 0)
    lui     t2, %hi(.Lclz8_tab)
    srli    t1, a0, 16
    addi    t2, t2, %lo(.Lclz8_tab)
    beqz    t1, 1f
    srli    t0, t1, 8
    beqz    t0, 2f
    add     t2, t2, t0
    lbu     a0, 0(t2)
    ret
2:
    add     t2, t2, t1
    lbu     a0, 0(t2)
    addi    a0, a0, 8
    ret
1:
    srli    t0, a0, 8
    beqz    t0, 3f
    add     t2, t2, t0
    lbu     a0, 0(t2)
    addi    a0, a0, 16
    ret
3:
    add     t2, t2, a0
    lbu     a0, 0(t2)
    addi    a0, a0, 24
    ret
    .size quiz_clz5, .-quiz_clz5

    .section .rodata
.Lclz8_tab:
    .byte 8, 7, 6, 6, 5, 5, 5, 5
    .byte 4, 4, 4, 4, 4, 4, 4, 4
    .byte 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3
    .byte 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2
    .byte 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2
    .byte 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
    .byte 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
    .byte 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
    .byte 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
    .byte 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
