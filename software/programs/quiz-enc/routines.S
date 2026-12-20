// SPDX-License-Identifier: MIT
// quiz-enc: base RV32I instruction encoders (I, S, B, J, U formats)

    .text

    .globl quiz_mk_i
    .type quiz_mk_i, @function
quiz_mk_i:                      # a0 = opcode, a1 = funct3, a2 = rd, a3 = rs1, a4 = imm
    slli    a2, a2, 7
    slli    a1, a1, 12
    slli    a3, a3, 15
    slli    a4, a4, 20
    or      a0, a0, a2
    or      a1, a1, a3
    or      a0, a0, a4
    or      a0, a0, a1
    ret
    .size quiz_mk_i, .-quiz_mk_i

    .globl quiz_mk_s
    .type quiz_mk_s, @function
quiz_mk_s:                      # a0 = funct3, a1 = rs1, a2 = rs2, a3 = imm
    srli    t0, a3, 5
    andi    t1, a3, 31
    slli    a0, a0, 12
    slli    a1, a1, 15
    slli    a2, a2, 20
    slli    t0, t0, 25
    slli    t1, t1, 7
    ori     a0, a0, 0x23
    or      a1, a1, a2
    or      t0, t0, t1
    or      a0, a0, a1
    or      a0, a0, t0
    ret
    .size quiz_mk_s, .-quiz_mk_s

    .globl quiz_mk_b
    .type quiz_mk_b, @function
quiz_mk_b:                      # a0 = funct3, a1 = rs1, a2 = rs2, a3 = off
    srli    t0, a3, 12
    andi    t1, a3, 0x7E0       # off[10:5]
    srli    t3, a3, 11
    andi    t2, a3, 0x1E        # off[4:1]
    slli    a0, a0, 12
    slli    a1, a1, 15
    slli    a2, a2, 20
    slli    t0, t0, 31          # off[12]
    slli    t1, t1, 20          # off[10:5] at w[30:25]
    andi    t3, t3, 1           # off[11]
    ori     a0, a0, 0x63
    or      a1, a1, a2
    or      t2, t2, t3
    or      t0, t0, t1
    or      a0, a0, a1
    slli    t2, t2, 7           # {off[4:1], off[11]} at w[11:7]
    or      a0, a0, t0
    or      a0, a0, t2
    ret
    .size quiz_mk_b, .-quiz_mk_b

    .globl quiz_mk_j
    .type quiz_mk_j, @function
quiz_mk_j:                      # a0 = rd, a1 = off (-1048576..1048574)
    lui     t3, 0x800FF         # w[31] = off[31] = off[20], w[19:12] = off[19:12]
    andi    t1, a1, 0x7FE       # off[10:1]
    srli    t2, a1, 11
    slli    a0, a0, 7
    and     t3, a1, t3
    andi    t2, t2, 1           # off[11]
    ori     a0, a0, 0x6F
    or      t1, t1, t2
    or      a0, a0, t3
    slli    t1, t1, 20          # {off[10:1], off[11]} at w[30:20]
    or      a0, a0, t1
    ret
    .size quiz_mk_j, .-quiz_mk_j

    .globl quiz_mk_u
    .type quiz_mk_u, @function
quiz_mk_u:                      # a0 = opcode, a1 = rd, a2 = imm20
    slli    a1, a1, 7
    slli    a2, a2, 12
    or      a0, a0, a1
    or      a0, a0, a2
    ret
    .size quiz_mk_u, .-quiz_mk_u
