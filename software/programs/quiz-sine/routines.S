// SPDX-License-Identifier: MIT
// quiz-sine: base RV32I BF16 conversion and Q15 quintic sine routines
// Derived coefficients: A = 51421, B = 20922, C = 2269 (Q = 1024)

    .text

.Lmul_r16:
    slli    t3, t0, 1
    slli    t4, t0, 2
    slli    t5, t0, 3
    add     t3, t3, t0
    add     t4, t4, t0
    sub     t5, t5, t0
    lui     a2, %hi(.Lmul_jt)
    addi    a2, a2, %lo(.Lmul_jt)
    li      a3, 0
    li      a0, 0
.Lmul_loop:
    andi    t1, a1, 15
    slli    t1, t1, 5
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

    .globl quiz_f32_to_bf16
    .type quiz_f32_to_bf16, @function
quiz_f32_to_bf16:               # a0 = BF16 pattern of binary32 a0
    srli    t0, a0, 16
    lui     t1, 8               # 0x8000
    andi    t0, t0, 1
    addi    t1, t1, -1          # 0x7FFF
    add     t0, t0, t1
    add     a0, a0, t0
    srli    a0, a0, 16
    ret
    .size quiz_f32_to_bf16, .-quiz_f32_to_bf16

    .globl quiz_fold
    .type quiz_fold, @function
quiz_fold:                      # a0 = r (0..1024), a1 = neg (0..1), branchless 10 insts
    srli    a1, a0, 11
    andi    a0, a0, 2047        # p = angle & 0x7FF
    andi    a1, a1, 1           # neg
    addi    t0, a0, -1024       # d = p - 1024
    srai    t1, t0, 31          # -1 if p < 1024 else 0
    xori    t1, t1, -1          # 0 if p < 1024 else -1
    and     t0, t0, t1          # max(p - 1024, 0)
    slli    t0, t0, 1
    sub     a0, a0, t0          # p if p <= 1024 else 2048 - p
    ret
    .size quiz_fold, .-quiz_fold

    .globl quiz_mulq15
    .type quiz_mulq15, @function
quiz_mulq15:                    # a0 = (a0 * a1) >> 15, unsigned
    bgeu    a0, a1, 1f
    mv      t0, a0
    mv      a0, a1
    mv      a1, t0
1:
    beqz    a1, 2f
    mv      t0, a0
    jal     t6, .Lmul_r16
    srli    a0, a0, 15
    ret
2:
    li      a0, 0
    ret
    .size quiz_mulq15, .-quiz_mulq15

    .globl quiz_sinq
    .type quiz_sinq, @function
quiz_sinq:                      # a0 = P(x / 1024) in Q15, x = a0 in 0..1024
    beqz    a0, 9f
    mv      a5, a0              # save x
    mv      t0, a0
    mv      a1, a0
    jal     t6, .Lmul_r16
    srli    a6, a0, 5           # u2 = (x * x) >> 5

    # t1 = 20922 - ((2269 * u2) >> 15), 2269 = 2048 + 256 - 32 - 4 + 1
    slli    t0, a6, 11
    slli    t1, a6, 8
    slli    t2, a6, 5
    slli    t3, a6, 2
    add     t0, t0, t1
    add     t2, t2, t3
    sub     t0, t0, t2
    add     t0, t0, a6
    li      t1, 20922
    srli    t0, t0, 15
    sub     a7, t1, t0          # a7 = t1

    # t2 = 51421 - ((u2 * t1) >> 15)
    mv      t0, a7
    mv      a1, a6
    bgeu    t0, a1, 1f
    mv      t0, a6
    mv      a1, a7
1:
    li      a0, 0
    beqz    a1, 2f
    jal     t6, .Lmul_r16
2:
    li      t1, 51421
    srli    a0, a0, 15
    sub     t0, t1, a0          # t0 = t2

    # p = (x * t2) >> 10
    mv      a1, a5
    jal     t6, .Lmul_r16
    srli    a0, a0, 10
9:
    ret
    .size quiz_sinq, .-quiz_sinq
