// SPDX-License-Identifier: MIT
// quiz-nn: high-performance base RV32I puzzle, state copy, sine network, and DFS routines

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

    .globl quiz_rank
    .type quiz_rank, @function
quiz_rank:                      # a0 = p * 1197 + o (1197 = 9 * 133)
    slli    t0, a0, 2
    slli    t1, a0, 7
    add     t0, t0, a0
    add     t1, t1, t0
    slli    t0, t1, 3
    add     t0, t0, t1
    add     a0, t0, a1
    ret
    .size quiz_rank, .-quiz_rank

    .globl quiz_slot
    .type quiz_slot, @function
quiz_slot:                      # a0 = quiz_states + 130 * i
    lui     t2, %hi(quiz_states)
    slli    t0, a0, 7
    slli    t1, a0, 1
    addi    t2, t2, %lo(quiz_states)
    add     t0, t0, t1
    add     a0, t2, t0
    ret
    .size quiz_slot, .-quiz_slot

    .globl quiz_state_copy
    .type quiz_state_copy, @function
quiz_state_copy:                # 130 bytes (32 words + 1 halfword), fully unrolled
    beq     a0, a1, 9f
    lui     t2, %hi(quiz_states)
    slli    t0, a0, 7
    slli    t3, a0, 1
    slli    t1, a1, 7
    slli    t4, a1, 1
    addi    t2, t2, %lo(quiz_states)
    add     t0, t0, t3
    add     t1, t1, t4
    add     t0, t2, t0          # dst
    add     t1, t2, t1          # src
    lw      t2, 0(t1)
    lw      t3, 4(t1)
    lw      t4, 8(t1)
    lw      t5, 12(t1)
    sw      t2, 0(t0)
    sw      t3, 4(t0)
    sw      t4, 8(t0)
    sw      t5, 12(t0)
    lw      t2, 16(t1)
    lw      t3, 20(t1)
    lw      t4, 24(t1)
    lw      t5, 28(t1)
    sw      t2, 16(t0)
    sw      t3, 20(t0)
    sw      t4, 24(t0)
    sw      t5, 28(t0)
    lw      t2, 32(t1)
    lw      t3, 36(t1)
    lw      t4, 40(t1)
    lw      t5, 44(t1)
    sw      t2, 32(t0)
    sw      t3, 36(t0)
    sw      t4, 40(t0)
    sw      t5, 44(t0)
    lw      t2, 48(t1)
    lw      t3, 52(t1)
    lw      t4, 56(t1)
    lw      t5, 60(t1)
    sw      t2, 48(t0)
    sw      t3, 52(t0)
    sw      t4, 56(t0)
    sw      t5, 60(t0)
    lw      t2, 64(t1)
    lw      t3, 68(t1)
    lw      t4, 72(t1)
    lw      t5, 76(t1)
    sw      t2, 64(t0)
    sw      t3, 68(t0)
    sw      t4, 72(t0)
    sw      t5, 76(t0)
    lw      t2, 80(t1)
    lw      t3, 84(t1)
    lw      t4, 88(t1)
    lw      t5, 92(t1)
    sw      t2, 80(t0)
    sw      t3, 84(t0)
    sw      t4, 88(t0)
    sw      t5, 92(t0)
    lw      t2, 96(t1)
    lw      t3, 100(t1)
    lw      t4, 104(t1)
    lw      t5, 108(t1)
    sw      t2, 96(t0)
    sw      t3, 100(t0)
    sw      t4, 104(t0)
    sw      t5, 108(t0)
    lw      t2, 112(t1)
    lw      t3, 116(t1)
    lw      t4, 120(t1)
    lw      t5, 124(t1)
    lh      t6, 128(t1)
    sw      t2, 112(t0)
    sw      t3, 116(t0)
    sw      t4, 120(t0)
    sw      t5, 124(t0)
    sh      t6, 128(t0)
9:
    ret
    .size quiz_state_copy, .-quiz_state_copy

    .globl quiz_mul16
    .type quiz_mul16, @function
quiz_mul16:                     # a0 = a * b mod 2^32, b in -4096..4096
    beqz    a1, 1f
    srai    t2, a1, 31
    xor     a1, a1, t2
    xor     t0, a0, t2
    sub     a1, a1, t2          # |b| (> 0)
    sub     t0, t0, t2          # sign-adjusted a
    mv      t6, ra
    j       .Lmul_r16
1:
    li      a0, 0
    ret
    .size quiz_mul16, .-quiz_mul16

    .globl quiz_net
    .type quiz_net, @function
quiz_net:                       # a0 = net(u, p), u = a0 (0..4096), p = a1 (2-byte aligned)
    addi    sp, sp, -16
    lh      a4, 48(a1)          # B2
    sw      s0, 0(sp)
    mv      a5, a0              # u (0..4096)
    mv      a6, a1              # p_cur
    addi    a7, a1, 16          # p_end (tab = a7 + 34)
    slli    a4, a4, 12          # acc = B2 * 4096
1:
    # z = ((W[j] * u) >> 12) + B[j]
    lh      t0, 0(a6)           # W[j]
    mv      a1, a5              # u
    li      a0, 0
    beqz    a1, 2f
    jal     t6, .Lmul_r16
2:
    lh      t0, 16(a6)          # B[j]
    srai    a0, a0, 12
    lui     t2, 4               # 16384
    add     a0, a0, t0          # z
    add     a0, a0, t2          # t = z + 16384

    # Clamp t to [0, 32767]
    srai    t1, a0, 31
    lui     t0, 8               # 32768
    xori    t1, t1, -1
    addi    t0, t0, -1          # 32767
    and     a0, a0, t1          # max(t, 0)
    slt     t1, t0, a0
    xor     t2, t0, a0
    sub     t1, zero, t1
    and     t2, t2, t1
    xor     a0, a0, t2          # min(t, 32767)

    # act = tab[i] + (((tab[i+1] - tab[i]) * f) >> 10)
    srli    t0, a0, 10          # i (0..31)
    andi    a1, a0, 1023        # f (0..1023)
    slli    t0, t0, 1
    addi    t1, a7, 34          # tab = p + 50
    add     t0, t1, t0
    lh      s0, 0(t0)           # tab[i]
    lh      t1, 2(t0)           # tab[i+1]
    sub     t0, t1, s0          # diff
    li      a0, 0
    beqz    a1, 3f
    jal     t6, .Lmul_r16
3:
    lh      t0, 32(a6)          # V[j]
    srai    a0, a0, 10
    add     a1, s0, a0          # act (-4096..4096)

    # acc += V[j] * act
    beqz    a1, 4f
    srai    t1, a1, 31
    xor     a1, a1, t1
    xor     t0, t0, t1
    sub     a1, a1, t1          # |act|
    sub     t0, t0, t1          # sign-adjusted V[j]
    jal     t6, .Lmul_r16
    add     a4, a4, a0
4:
    addi    a6, a6, 2
    bne     a6, a7, 1b
    lw      s0, 0(sp)
    srai    a0, a4, 12
    addi    sp, sp, 16
    ret
    .size quiz_net, .-quiz_net

    .globl quiz_dfs
    .type quiz_dfs, @function
quiz_dfs:                       # a0 = sum over m = n..0 of (x ^ m), 16-byte frame/level
    beqz    a0, 1f
    addi    sp, sp, -16
    xor     t0, a1, a0
    sw      ra, 0(sp)
    sw      t0, 4(sp)
    addi    a0, a0, -1
    jal     ra, quiz_dfs
    lw      ra, 0(sp)
    lw      t0, 4(sp)
    addi    sp, sp, 16
    add     a0, a0, t0
    ret
1:
    mv      a0, a1
    ret
    .size quiz_dfs, .-quiz_dfs
