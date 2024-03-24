
/home/kawaii/WorkSpace/Pantheon/kernel-qemu:	file format elf64-littleriscv

Disassembly of section .text:

ffffffc080200000 <stext>:
ffffffc080200000: 2a 82	mv	tp, a0

ffffffc080200002 <.Lpcrel_hi0>:
ffffffc080200002: 17 61 00 00  	auipc	sp, 6
ffffffc080200006: 13 01 e1 ff  	addi	sp, sp, -2
ffffffc08020000a: 41 65	lui	a0, 16
ffffffc08020000c: 93 05 12 00  	addi	a1, tp, 1
ffffffc080200010: 33 05 b5 02  	mul	a0, a0, a1
ffffffc080200014: 2a 91	add	sp, sp, a0

ffffffc080200016 <.Lpcrel_hi1>:
ffffffc080200016: 97 42 00 00  	auipc	t0, 4
ffffffc08020001a: 93 82 a2 fe  	addi	t0, t0, -22
ffffffc08020001e: 93 d2 c2 00  	srli	t0, t0, 12
ffffffc080200022: 7d 53	li	t1, -1
ffffffc080200024: 7e 13	slli	t1, t1, 63
ffffffc080200026: b3 e2 62 00  	or	t0, t0, t1
ffffffc08020002a: 73 90 02 18  	csrw	satp, t0
ffffffc08020002e: 73 00 00 12  	sfence.vma
ffffffc080200032: 97 20 00 00  	auipc	ra, 2
ffffffc080200036: e7 80 a0 ed  	jalr	-294(ra)
		...
ffffffc080200ffe: 00 00	unimp	

ffffffc080201000 <strampoline>:
ffffffc080201000: 35 71	addi	sp, sp, -160
ffffffc080201002: 06 ed	sd	ra, 152(sp)
ffffffc080201004: 22 e9	sd	s0, 144(sp)
ffffffc080201006: 00 11	addi	s0, sp, 160
ffffffc080201008: 0c 6d	ld	a1, 24(a0)
ffffffc08020100a: 90 61	ld	a2, 0(a1)
ffffffc08020100c: 94 65	ld	a3, 8(a1)
ffffffc08020100e: 23 38 c4 f8  	sd	a2, -112(s0)
ffffffc080201012: 23 3c d4 f8  	sd	a3, -104(s0)
ffffffc080201016: 8c 49	lw	a1, 16(a1)
ffffffc080201018: 08 69	ld	a0, 16(a0)
ffffffc08020101a: 23 22 b4 fa  	sw	a1, -92(s0)
ffffffc08020101e: 11 e5	bnez	a0, 0xffffffc08020102a <strampoline+0x2a>
ffffffc080201020: 97 10 00 00  	auipc	ra, 1
ffffffc080201024: e7 80 80 ab  	jalr	-1352(ra)
ffffffc080201028: 00 00	unimp	
ffffffc08020102a: 23 34 a4 fa  	sd	a0, -88(s0)
ffffffc08020102e: 13 05 04 f9  	addi	a0, s0, -112
ffffffc080201032: 23 30 a4 f6  	sd	a0, -160(s0)

ffffffc080201036 <.LBB0_5>:
ffffffc080201036: 17 15 00 00  	auipc	a0, 1
ffffffc08020103a: 13 05 45 a8  	addi	a0, a0, -1404
ffffffc08020103e: 23 34 a4 f6  	sd	a0, -152(s0)
ffffffc080201042: 13 05 44 fa  	addi	a0, s0, -92
ffffffc080201046: 23 38 a4 f6  	sd	a0, -144(s0)

ffffffc08020104a <.LBB0_6>:
ffffffc08020104a: 17 05 00 00  	auipc	a0, 0
ffffffc08020104e: 13 05 65 3d  	addi	a0, a0, 982
ffffffc080201052: 23 3c a4 f6  	sd	a0, -136(s0)
ffffffc080201056: 13 05 84 fa  	addi	a0, s0, -88
ffffffc08020105a: 23 30 a4 f8  	sd	a0, -128(s0)

ffffffc08020105e <.LBB0_7>:
ffffffc08020105e: 17 15 00 00  	auipc	a0, 1
ffffffc080201062: 13 05 45 fe  	addi	a0, a0, -28
ffffffc080201066: 23 34 a4 f8  	sd	a0, -120(s0)
ffffffc08020106a: 13 05 84 fe  	addi	a0, s0, -24
ffffffc08020106e: 23 38 a4 fa  	sd	a0, -80(s0)

ffffffc080201072 <.LBB0_8>:
ffffffc080201072: 17 25 00 00  	auipc	a0, 2
ffffffc080201076: 13 05 e5 fe  	addi	a0, a0, -18
ffffffc08020107a: 23 3c a4 fa  	sd	a0, -72(s0)
ffffffc08020107e: 11 45	li	a0, 4
ffffffc080201080: 23 30 a4 fc  	sd	a0, -64(s0)
ffffffc080201084: 23 34 04 fc  	sd	zero, -56(s0)
ffffffc080201088: 13 05 04 f6  	addi	a0, s0, -160
ffffffc08020108c: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc080201090: 0d 45	li	a0, 3
ffffffc080201092: 23 30 a4 fe  	sd	a0, -32(s0)

ffffffc080201096 <.LBB0_9>:
ffffffc080201096: 97 25 00 00  	auipc	a1, 2
ffffffc08020109a: 93 85 25 1a  	addi	a1, a1, 418
ffffffc08020109e: 13 05 04 fb  	addi	a0, s0, -80
ffffffc0802010a2: 13 06 84 fb  	addi	a2, s0, -72
ffffffc0802010a6: 97 00 00 00  	auipc	ra, 0
ffffffc0802010aa: e7 80 40 3a  	jalr	932(ra)
ffffffc0802010ae: 01 c9	beqz	a0, 0xffffffc0802010be <.LBB0_9+0x28>
ffffffc0802010b0: 13 05 84 fe  	addi	a0, s0, -24
ffffffc0802010b4: 97 10 00 00  	auipc	ra, 1
ffffffc0802010b8: e7 80 40 ab  	jalr	-1356(ra)
ffffffc0802010bc: 00 00	unimp	
ffffffc0802010be: 97 10 00 00  	auipc	ra, 1
ffffffc0802010c2: e7 80 60 b3  	jalr	-1226(ra)
ffffffc0802010c6: 00 00	unimp	
ffffffc0802010c8: 41 11	addi	sp, sp, -16
ffffffc0802010ca: 06 e4	sd	ra, 8(sp)
ffffffc0802010cc: 22 e0	sd	s0, 0(sp)
ffffffc0802010ce: 00 08	addi	s0, sp, 16

ffffffc0802010d0 <.LBB1_1>:
ffffffc0802010d0: 17 45 00 00  	auipc	a0, 4
ffffffc0802010d4: 13 05 05 f3  	addi	a0, a0, -208
ffffffc0802010d8: 08 61	ld	a0, 0(a0)
ffffffc0802010da: a2 60	ld	ra, 8(sp)
ffffffc0802010dc: 02 64	ld	s0, 0(sp)
ffffffc0802010de: 41 01	addi	sp, sp, 16
ffffffc0802010e0: 82 80	ret

ffffffc0802010e2 <core::fmt::num::imp::fmt_u64::h7d364eecd25b6e87>:
ffffffc0802010e2: 35 71	addi	sp, sp, -160
ffffffc0802010e4: 06 ed	sd	ra, 152(sp)
ffffffc0802010e6: 22 e9	sd	s0, 144(sp)
ffffffc0802010e8: 26 e5	sd	s1, 136(sp)
ffffffc0802010ea: 4a e1	sd	s2, 128(sp)
ffffffc0802010ec: ce fc	sd	s3, 120(sp)
ffffffc0802010ee: d2 f8	sd	s4, 112(sp)
ffffffc0802010f0: d6 f4	sd	s5, 104(sp)
ffffffc0802010f2: da f0	sd	s6, 96(sp)
ffffffc0802010f4: de ec	sd	s7, 88(sp)
ffffffc0802010f6: e2 e8	sd	s8, 80(sp)
ffffffc0802010f8: e6 e4	sd	s9, 72(sp)
ffffffc0802010fa: ea e0	sd	s10, 64(sp)
ffffffc0802010fc: 6e fc	sd	s11, 56(sp)
ffffffc0802010fe: 00 11	addi	s0, sp, 160
ffffffc080201100: b2 8b	mv	s7, a2
ffffffc080201102: 13 57 45 00  	srli	a4, a0, 4
ffffffc080201106: 93 06 70 02  	li	a3, 39
ffffffc08020110a: 93 07 10 27  	li	a5, 625

ffffffc08020110e <.LBB2_45>:
ffffffc08020110e: 97 23 00 00  	auipc	t2, 2
ffffffc080201112: 93 83 a3 fa  	addi	t2, t2, -86
ffffffc080201116: 63 72 f7 04  	bgeu	a4, a5, 0xffffffc08020115a <.LBB2_45+0x4c>
ffffffc08020111a: 13 07 30 06  	li	a4, 99
ffffffc08020111e: 63 65 a7 0c  	bltu	a4, a0, 0xffffffc0802011e8 <.LBB2_46+0x8c>
ffffffc080201122: 29 46	li	a2, 10
ffffffc080201124: 63 73 c5 10  	bgeu	a0, a2, 0xffffffc08020122a <.LBB2_46+0xce>
ffffffc080201128: fd 16	addi	a3, a3, -1
ffffffc08020112a: 13 06 14 f7  	addi	a2, s0, -143
ffffffc08020112e: 36 96	add	a2, a2, a3
ffffffc080201130: 1b 05 05 03  	addiw	a0, a0, 48
ffffffc080201134: 23 00 a6 00  	sb	a0, 0(a2)
ffffffc080201138: 13 06 14 f7  	addi	a2, s0, -143
ffffffc08020113c: 13 05 70 02  	li	a0, 39
ffffffc080201140: 33 09 d5 40  	sub	s2, a0, a3
ffffffc080201144: 63 99 05 10  	bnez	a1, 0xffffffc080201256 <.LBB2_46+0xfa>
ffffffc080201148: 03 a5 0b 03  	lw	a0, 48(s7)
ffffffc08020114c: 93 05 80 02  	li	a1, 40
ffffffc080201150: b3 8c d5 40  	sub	s9, a1, a3
ffffffc080201154: 13 0a d0 02  	li	s4, 45
ffffffc080201158: 11 aa	j	0xffffffc08020126c <.LBB2_46+0x110>
ffffffc08020115a: 81 46	li	a3, 0

ffffffc08020115c <.LBB2_46>:
ffffffc08020115c: 17 47 00 00  	auipc	a4, 4
ffffffc080201160: 13 07 c7 ea  	addi	a4, a4, -340
ffffffc080201164: 83 32 07 00  	ld	t0, 0(a4)
ffffffc080201168: 09 67	lui	a4, 2
ffffffc08020116a: 1b 03 07 71  	addiw	t1, a4, 1808
ffffffc08020116e: 05 67	lui	a4, 1
ffffffc080201170: 1b 0e b7 47  	addiw	t3, a4, 1147
ffffffc080201174: 13 08 40 06  	li	a6, 100
ffffffc080201178: 93 08 14 f7  	addi	a7, s0, -143
ffffffc08020117c: 37 e7 f5 05  	lui	a4, 24414
ffffffc080201180: 9b 0e f7 0f  	addiw	t4, a4, 255
ffffffc080201184: aa 87	mv	a5, a0
ffffffc080201186: 33 35 55 02  	mulhu	a0, a0, t0
ffffffc08020118a: 2d 81	srli	a0, a0, 11
ffffffc08020118c: 3b 06 65 02  	mulw	a2, a0, t1
ffffffc080201190: 3b 86 c7 40  	subw	a2, a5, a2
ffffffc080201194: 93 14 06 03  	slli	s1, a2, 48
ffffffc080201198: c9 90	srli	s1, s1, 50
ffffffc08020119a: b3 84 c4 03  	mul	s1, s1, t3
ffffffc08020119e: c5 80	srli	s1, s1, 17
ffffffc0802011a0: 13 97 14 00  	slli	a4, s1, 1
ffffffc0802011a4: bb 84 04 03  	mulw	s1, s1, a6
ffffffc0802011a8: 05 9e	subw	a2, a2, s1
ffffffc0802011aa: 46 16	slli	a2, a2, 49
ffffffc0802011ac: 41 92	srli	a2, a2, 48
ffffffc0802011ae: 1e 97	add	a4, a4, t2
ffffffc0802011b0: b3 84 d8 00  	add	s1, a7, a3
ffffffc0802011b4: 03 4f 07 00  	lbu	t5, 0(a4)
ffffffc0802011b8: 83 0f 17 00  	lb	t6, 1(a4)
ffffffc0802011bc: 1e 96	add	a2, a2, t2
ffffffc0802011be: 03 07 16 00  	lb	a4, 1(a2)
ffffffc0802011c2: 03 46 06 00  	lbu	a2, 0(a2)
ffffffc0802011c6: 23 82 f4 03  	sb	t6, 36(s1)
ffffffc0802011ca: a3 81 e4 03  	sb	t5, 35(s1)
ffffffc0802011ce: 23 83 e4 02  	sb	a4, 38(s1)
ffffffc0802011d2: a3 82 c4 02  	sb	a2, 37(s1)
ffffffc0802011d6: f1 16	addi	a3, a3, -4
ffffffc0802011d8: e3 e6 fe fa  	bltu	t4, a5, 0xffffffc080201184 <.LBB2_46+0x28>
ffffffc0802011dc: 93 86 76 02  	addi	a3, a3, 39
ffffffc0802011e0: 13 07 30 06  	li	a4, 99
ffffffc0802011e4: e3 7f a7 f2  	bgeu	a4, a0, 0xffffffc080201122 <.LBB2_45+0x14>
ffffffc0802011e8: 13 16 05 03  	slli	a2, a0, 48
ffffffc0802011ec: 49 92	srli	a2, a2, 50
ffffffc0802011ee: 05 67	lui	a4, 1
ffffffc0802011f0: 1b 07 b7 47  	addiw	a4, a4, 1147
ffffffc0802011f4: 33 06 e6 02  	mul	a2, a2, a4
ffffffc0802011f8: 45 82	srli	a2, a2, 17
ffffffc0802011fa: 13 07 40 06  	li	a4, 100
ffffffc0802011fe: 3b 07 e6 02  	mulw	a4, a2, a4
ffffffc080201202: 19 9d	subw	a0, a0, a4
ffffffc080201204: 46 15	slli	a0, a0, 49
ffffffc080201206: 41 91	srli	a0, a0, 48
ffffffc080201208: f9 16	addi	a3, a3, -2
ffffffc08020120a: 1e 95	add	a0, a0, t2
ffffffc08020120c: 03 07 15 00  	lb	a4, 1(a0)
ffffffc080201210: 03 45 05 00  	lbu	a0, 0(a0)
ffffffc080201214: 93 07 14 f7  	addi	a5, s0, -143
ffffffc080201218: b6 97	add	a5, a5, a3
ffffffc08020121a: a3 80 e7 00  	sb	a4, 1(a5)
ffffffc08020121e: 23 80 a7 00  	sb	a0, 0(a5)
ffffffc080201222: 32 85	mv	a0, a2
ffffffc080201224: 29 46	li	a2, 10
ffffffc080201226: e3 61 c5 f0  	bltu	a0, a2, 0xffffffc080201128 <.LBB2_45+0x1a>
ffffffc08020122a: 06 05	slli	a0, a0, 1
ffffffc08020122c: f9 16	addi	a3, a3, -2
ffffffc08020122e: 1e 95	add	a0, a0, t2
ffffffc080201230: 03 06 15 00  	lb	a2, 1(a0)
ffffffc080201234: 03 45 05 00  	lbu	a0, 0(a0)
ffffffc080201238: 13 07 14 f7  	addi	a4, s0, -143
ffffffc08020123c: 36 97	add	a4, a4, a3
ffffffc08020123e: a3 00 c7 00  	sb	a2, 1(a4)
ffffffc080201242: 23 00 a7 00  	sb	a0, 0(a4)
ffffffc080201246: 13 06 14 f7  	addi	a2, s0, -143
ffffffc08020124a: 13 05 70 02  	li	a0, 39
ffffffc08020124e: 33 09 d5 40  	sub	s2, a0, a3
ffffffc080201252: e3 8b 05 ee  	beqz	a1, 0xffffffc080201148 <.LBB2_45+0x3a>
ffffffc080201256: 03 e5 0b 03  	lwu	a0, 48(s7)
ffffffc08020125a: 93 75 15 00  	andi	a1, a0, 1
ffffffc08020125e: 37 0a 11 00  	lui	s4, 272
ffffffc080201262: 99 c1	beqz	a1, 0xffffffc080201268 <.LBB2_46+0x10c>
ffffffc080201264: 13 0a b0 02  	li	s4, 43
ffffffc080201268: b3 0c b9 00  	add	s9, s2, a1
ffffffc08020126c: b3 09 d6 00  	add	s3, a2, a3
ffffffc080201270: 83 b5 0b 00  	ld	a1, 0(s7)
ffffffc080201274: 13 16 d5 03  	slli	a2, a0, 61
ffffffc080201278: 7d 96	srai	a2, a2, 63

ffffffc08020127a <.LBB2_47>:
ffffffc08020127a: 97 26 00 00  	auipc	a3, 2
ffffffc08020127e: 93 86 66 07  	addi	a3, a3, 118
ffffffc080201282: 33 7b d6 00  	and	s6, a2, a3
ffffffc080201286: 85 c9	beqz	a1, 0xffffffc0802012b6 <.LBB2_47+0x3c>
ffffffc080201288: 03 bd 8b 00  	ld	s10, 8(s7)
ffffffc08020128c: 63 f5 ac 03  	bgeu	s9, s10, 0xffffffc0802012b6 <.LBB2_47+0x3c>
ffffffc080201290: 21 89	andi	a0, a0, 8
ffffffc080201292: 35 e5	bnez	a0, 0xffffffc0802012fe <.LBB2_47+0x84>
ffffffc080201294: 83 c5 8b 03  	lbu	a1, 56(s7)
ffffffc080201298: 0d 46	li	a2, 3
ffffffc08020129a: 05 45	li	a0, 1
ffffffc08020129c: 63 83 c5 00  	beq	a1, a2, 0xffffffc0802012a2 <.LBB2_47+0x28>
ffffffc0802012a0: 2e 85	mv	a0, a1
ffffffc0802012a2: 93 75 35 00  	andi	a1, a0, 3
ffffffc0802012a6: 33 05 9d 41  	sub	a0, s10, s9
ffffffc0802012aa: dd c1	beqz	a1, 0xffffffc080201350 <.LBB2_47+0xd6>
ffffffc0802012ac: 05 46	li	a2, 1
ffffffc0802012ae: 63 94 c5 0a  	bne	a1, a2, 0xffffffc080201356 <.LBB2_47+0xdc>
ffffffc0802012b2: 01 4d	li	s10, 0
ffffffc0802012b4: 75 a0	j	0xffffffc080201360 <.LBB2_47+0xe6>
ffffffc0802012b6: 03 bc 0b 02  	ld	s8, 32(s7)
ffffffc0802012ba: 83 b4 8b 02  	ld	s1, 40(s7)
ffffffc0802012be: 62 85	mv	a0, s8
ffffffc0802012c0: a6 85	mv	a1, s1
ffffffc0802012c2: 52 86	mv	a2, s4
ffffffc0802012c4: da 86	mv	a3, s6
ffffffc0802012c6: 97 00 00 00  	auipc	ra, 0
ffffffc0802012ca: e7 80 a0 38  	jalr	906(ra)
ffffffc0802012ce: 85 4a	li	s5, 1
ffffffc0802012d0: 19 e5	bnez	a0, 0xffffffc0802012de <.LBB2_47+0x64>
ffffffc0802012d2: 94 6c	ld	a3, 24(s1)
ffffffc0802012d4: 62 85	mv	a0, s8
ffffffc0802012d6: ce 85	mv	a1, s3
ffffffc0802012d8: 4a 86	mv	a2, s2
ffffffc0802012da: 82 96	jalr	a3
ffffffc0802012dc: aa 8a	mv	s5, a0
ffffffc0802012de: 56 85	mv	a0, s5
ffffffc0802012e0: ea 60	ld	ra, 152(sp)
ffffffc0802012e2: 4a 64	ld	s0, 144(sp)
ffffffc0802012e4: aa 64	ld	s1, 136(sp)
ffffffc0802012e6: 0a 69	ld	s2, 128(sp)
ffffffc0802012e8: e6 79	ld	s3, 120(sp)
ffffffc0802012ea: 46 7a	ld	s4, 112(sp)
ffffffc0802012ec: a6 7a	ld	s5, 104(sp)
ffffffc0802012ee: 06 7b	ld	s6, 96(sp)
ffffffc0802012f0: e6 6b	ld	s7, 88(sp)
ffffffc0802012f2: 46 6c	ld	s8, 80(sp)
ffffffc0802012f4: a6 6c	ld	s9, 72(sp)
ffffffc0802012f6: 06 6d	ld	s10, 64(sp)
ffffffc0802012f8: e2 7d	ld	s11, 56(sp)
ffffffc0802012fa: 0d 61	addi	sp, sp, 160
ffffffc0802012fc: 82 80	ret
ffffffc0802012fe: 83 a4 4b 03  	lw	s1, 52(s7)
ffffffc080201302: 13 05 00 03  	li	a0, 48
ffffffc080201306: 83 c5 8b 03  	lbu	a1, 56(s7)
ffffffc08020130a: 23 34 b4 f6  	sd	a1, -152(s0)
ffffffc08020130e: 03 bc 0b 02  	ld	s8, 32(s7)
ffffffc080201312: 83 bd 8b 02  	ld	s11, 40(s7)
ffffffc080201316: 23 aa ab 02  	sw	a0, 52(s7)
ffffffc08020131a: 85 4a	li	s5, 1
ffffffc08020131c: 23 8c 5b 03  	sb	s5, 56(s7)
ffffffc080201320: 62 85	mv	a0, s8
ffffffc080201322: ee 85	mv	a1, s11
ffffffc080201324: 52 86	mv	a2, s4
ffffffc080201326: da 86	mv	a3, s6
ffffffc080201328: 97 00 00 00  	auipc	ra, 0
ffffffc08020132c: e7 80 80 32  	jalr	808(ra)
ffffffc080201330: 5d f5	bnez	a0, 0xffffffc0802012de <.LBB2_47+0x64>
ffffffc080201332: 26 8a	mv	s4, s1
ffffffc080201334: 33 05 9d 41  	sub	a0, s10, s9
ffffffc080201338: 93 04 15 00  	addi	s1, a0, 1
ffffffc08020133c: fd 14	addi	s1, s1, -1
ffffffc08020133e: c9 c4	beqz	s1, 0xffffffc0802013c8 <.LBB2_47+0x14e>
ffffffc080201340: 03 b6 0d 02  	ld	a2, 32(s11)
ffffffc080201344: 93 05 00 03  	li	a1, 48
ffffffc080201348: 62 85	mv	a0, s8
ffffffc08020134a: 02 96	jalr	a2
ffffffc08020134c: 65 d9	beqz	a0, 0xffffffc08020133c <.LBB2_47+0xc2>
ffffffc08020134e: 41 bf	j	0xffffffc0802012de <.LBB2_47+0x64>
ffffffc080201350: 2a 8d	mv	s10, a0
ffffffc080201352: 2e 85	mv	a0, a1
ffffffc080201354: 31 a0	j	0xffffffc080201360 <.LBB2_47+0xe6>
ffffffc080201356: 93 05 15 00  	addi	a1, a0, 1
ffffffc08020135a: 05 81	srli	a0, a0, 1
ffffffc08020135c: 13 dd 15 00  	srli	s10, a1, 1
ffffffc080201360: 03 bc 0b 02  	ld	s8, 32(s7)
ffffffc080201364: 83 bc 8b 02  	ld	s9, 40(s7)
ffffffc080201368: 83 ab 4b 03  	lw	s7, 52(s7)
ffffffc08020136c: 93 04 15 00  	addi	s1, a0, 1
ffffffc080201370: fd 14	addi	s1, s1, -1
ffffffc080201372: 89 c8	beqz	s1, 0xffffffc080201384 <.LBB2_47+0x10a>
ffffffc080201374: 03 b6 0c 02  	ld	a2, 32(s9)
ffffffc080201378: 62 85	mv	a0, s8
ffffffc08020137a: de 85	mv	a1, s7
ffffffc08020137c: 02 96	jalr	a2
ffffffc08020137e: 6d d9	beqz	a0, 0xffffffc080201370 <.LBB2_47+0xf6>
ffffffc080201380: 85 4a	li	s5, 1
ffffffc080201382: b1 bf	j	0xffffffc0802012de <.LBB2_47+0x64>
ffffffc080201384: 37 05 11 00  	lui	a0, 272
ffffffc080201388: 85 4a	li	s5, 1
ffffffc08020138a: e3 8a ab f4  	beq	s7, a0, 0xffffffc0802012de <.LBB2_47+0x64>
ffffffc08020138e: 62 85	mv	a0, s8
ffffffc080201390: e6 85	mv	a1, s9
ffffffc080201392: 52 86	mv	a2, s4
ffffffc080201394: da 86	mv	a3, s6
ffffffc080201396: 97 00 00 00  	auipc	ra, 0
ffffffc08020139a: e7 80 a0 2b  	jalr	698(ra)
ffffffc08020139e: 21 f1	bnez	a0, 0xffffffc0802012de <.LBB2_47+0x64>
ffffffc0802013a0: 83 b6 8c 01  	ld	a3, 24(s9)
ffffffc0802013a4: 62 85	mv	a0, s8
ffffffc0802013a6: ce 85	mv	a1, s3
ffffffc0802013a8: 4a 86	mv	a2, s2
ffffffc0802013aa: 82 96	jalr	a3
ffffffc0802013ac: 0d f9	bnez	a0, 0xffffffc0802012de <.LBB2_47+0x64>
ffffffc0802013ae: 81 44	li	s1, 0
ffffffc0802013b0: 63 0b 9d 02  	beq	s10, s1, 0xffffffc0802013e6 <.LBB2_47+0x16c>
ffffffc0802013b4: 03 b6 0c 02  	ld	a2, 32(s9)
ffffffc0802013b8: 85 04	addi	s1, s1, 1
ffffffc0802013ba: 62 85	mv	a0, s8
ffffffc0802013bc: de 85	mv	a1, s7
ffffffc0802013be: 02 96	jalr	a2
ffffffc0802013c0: 65 d9	beqz	a0, 0xffffffc0802013b0 <.LBB2_47+0x136>
ffffffc0802013c2: 13 85 f4 ff  	addi	a0, s1, -1
ffffffc0802013c6: 0d a0	j	0xffffffc0802013e8 <.LBB2_47+0x16e>
ffffffc0802013c8: 83 b6 8d 01  	ld	a3, 24(s11)
ffffffc0802013cc: 62 85	mv	a0, s8
ffffffc0802013ce: ce 85	mv	a1, s3
ffffffc0802013d0: 4a 86	mv	a2, s2
ffffffc0802013d2: 82 96	jalr	a3
ffffffc0802013d4: 09 f5	bnez	a0, 0xffffffc0802012de <.LBB2_47+0x64>
ffffffc0802013d6: 81 4a	li	s5, 0
ffffffc0802013d8: 23 aa 4b 03  	sw	s4, 52(s7)
ffffffc0802013dc: 03 35 84 f6  	ld	a0, -152(s0)
ffffffc0802013e0: 23 8c ab 02  	sb	a0, 56(s7)
ffffffc0802013e4: ed bd	j	0xffffffc0802012de <.LBB2_47+0x64>
ffffffc0802013e6: 6a 85	mv	a0, s10
ffffffc0802013e8: b3 3a a5 01  	sltu	s5, a0, s10
ffffffc0802013ec: cd bd	j	0xffffffc0802012de <.LBB2_47+0x64>

ffffffc0802013ee <core::fmt::num::imp::_$LT$impl$u20$core..fmt..Display$u20$for$u20$i32$GT$::fmt::h8ec2644a07ba279b>:
ffffffc0802013ee: 41 11	addi	sp, sp, -16
ffffffc0802013f0: 06 e4	sd	ra, 8(sp)
ffffffc0802013f2: 22 e0	sd	s0, 0(sp)
ffffffc0802013f4: 00 08	addi	s0, sp, 16
ffffffc0802013f6: 08 41	lw	a0, 0(a0)
ffffffc0802013f8: 13 26 05 00  	slti	a2, a0, 0
ffffffc0802013fc: 13 46 16 00  	xori	a2, a2, 1
ffffffc080201400: 9b 56 f5 41  	sraiw	a3, a0, 31
ffffffc080201404: 35 8d	xor	a0, a0, a3
ffffffc080201406: 15 9d	subw	a0, a0, a3
ffffffc080201408: 02 15	slli	a0, a0, 32
ffffffc08020140a: 01 91	srli	a0, a0, 32
ffffffc08020140c: ae 86	mv	a3, a1
ffffffc08020140e: b2 85	mv	a1, a2
ffffffc080201410: 36 86	mv	a2, a3
ffffffc080201412: a2 60	ld	ra, 8(sp)
ffffffc080201414: 02 64	ld	s0, 0(sp)
ffffffc080201416: 41 01	addi	sp, sp, 16
ffffffc080201418: 17 03 00 00  	auipc	t1, 0
ffffffc08020141c: 67 00 a3 cc  	jr	-822(t1)

ffffffc080201420 <core::fmt::num::imp::_$LT$impl$u20$core..fmt..Display$u20$for$u20$u32$GT$::fmt::h6a3c50fa003e5343>:
ffffffc080201420: 41 11	addi	sp, sp, -16
ffffffc080201422: 06 e4	sd	ra, 8(sp)
ffffffc080201424: 22 e0	sd	s0, 0(sp)
ffffffc080201426: 00 08	addi	s0, sp, 16
ffffffc080201428: 03 65 05 00  	lwu	a0, 0(a0)
ffffffc08020142c: 2e 86	mv	a2, a1
ffffffc08020142e: 85 45	li	a1, 1
ffffffc080201430: a2 60	ld	ra, 8(sp)
ffffffc080201432: 02 64	ld	s0, 0(sp)
ffffffc080201434: 41 01	addi	sp, sp, 16
ffffffc080201436: 17 03 00 00  	auipc	t1, 0
ffffffc08020143a: 67 00 c3 ca  	jr	-852(t1)

ffffffc08020143e <core::ops::function::FnOnce::call_once::h2b598354d344480a>:
ffffffc08020143e: 41 11	addi	sp, sp, -16
ffffffc080201440: 06 e4	sd	ra, 8(sp)
ffffffc080201442: 22 e0	sd	s0, 0(sp)
ffffffc080201444: 00 08	addi	s0, sp, 16
ffffffc080201446: 08 61	ld	a0, 0(a0)
ffffffc080201448: 01 a0	j	0xffffffc080201448 <core::ops::function::FnOnce::call_once::h2b598354d344480a+0xa>

ffffffc08020144a <core::fmt::write::h5f20ddc3cea1147d>:
ffffffc08020144a: 75 71	addi	sp, sp, -144
ffffffc08020144c: 06 e5	sd	ra, 136(sp)
ffffffc08020144e: 22 e1	sd	s0, 128(sp)
ffffffc080201450: a6 fc	sd	s1, 120(sp)
ffffffc080201452: ca f8	sd	s2, 112(sp)
ffffffc080201454: ce f4	sd	s3, 104(sp)
ffffffc080201456: d2 f0	sd	s4, 96(sp)
ffffffc080201458: d6 ec	sd	s5, 88(sp)
ffffffc08020145a: da e8	sd	s6, 80(sp)
ffffffc08020145c: de e4	sd	s7, 72(sp)
ffffffc08020145e: 00 09	addi	s0, sp, 144
ffffffc080201460: b2 89	mv	s3, a2
ffffffc080201462: 05 46	li	a2, 1
ffffffc080201464: 16 16	slli	a2, a2, 37
ffffffc080201466: 23 34 c4 fa  	sd	a2, -88(s0)
ffffffc08020146a: 0d 46	li	a2, 3
ffffffc08020146c: 23 08 c4 fa  	sb	a2, -80(s0)
ffffffc080201470: 03 b6 09 01  	ld	a2, 16(s3)
ffffffc080201474: 23 3c 04 f6  	sd	zero, -136(s0)
ffffffc080201478: 23 34 04 f8  	sd	zero, -120(s0)
ffffffc08020147c: 23 3c a4 f8  	sd	a0, -104(s0)
ffffffc080201480: 23 30 b4 fa  	sd	a1, -96(s0)
ffffffc080201484: 79 ce	beqz	a2, 0xffffffc080201562 <.LBB6_32+0xb2>
ffffffc080201486: 03 b5 89 01  	ld	a0, 24(s3)
ffffffc08020148a: 63 08 05 12  	beqz	a0, 0xffffffc0802015ba <.LBB6_32+0x10a>
ffffffc08020148e: 83 b5 09 00  	ld	a1, 0(s3)
ffffffc080201492: 93 06 f5 ff  	addi	a3, a0, -1
ffffffc080201496: 8e 06	slli	a3, a3, 3
ffffffc080201498: 8d 82	srli	a3, a3, 3
ffffffc08020149a: 13 89 16 00  	addi	s2, a3, 1
ffffffc08020149e: 93 8a 85 00  	addi	s5, a1, 8
ffffffc0802014a2: 93 05 80 03  	li	a1, 56
ffffffc0802014a6: 33 0a b5 02  	mul	s4, a0, a1
ffffffc0802014aa: 93 04 86 01  	addi	s1, a2, 24
ffffffc0802014ae: 05 4b	li	s6, 1

ffffffc0802014b0 <.LBB6_32>:
ffffffc0802014b0: 97 0b 00 00  	auipc	s7, 0
ffffffc0802014b4: 93 8b eb f8  	addi	s7, s7, -114
ffffffc0802014b8: 03 b6 0a 00  	ld	a2, 0(s5)
ffffffc0802014bc: 19 ca	beqz	a2, 0xffffffc0802014d2 <.LBB6_32+0x22>
ffffffc0802014be: 83 36 04 fa  	ld	a3, -96(s0)
ffffffc0802014c2: 03 35 84 f9  	ld	a0, -104(s0)
ffffffc0802014c6: 83 b5 8a ff  	ld	a1, -8(s5)
ffffffc0802014ca: 94 6e	ld	a3, 24(a3)
ffffffc0802014cc: 82 96	jalr	a3
ffffffc0802014ce: 63 10 05 12  	bnez	a0, 0xffffffc0802015ee <.LBB6_32+0x13e>
ffffffc0802014d2: 88 48	lw	a0, 16(s1)
ffffffc0802014d4: 23 26 a4 fa  	sw	a0, -84(s0)
ffffffc0802014d8: 03 85 84 01  	lb	a0, 24(s1)
ffffffc0802014dc: 23 08 a4 fa  	sb	a0, -80(s0)
ffffffc0802014e0: cc 48	lw	a1, 20(s1)
ffffffc0802014e2: 03 b5 09 02  	ld	a0, 32(s3)
ffffffc0802014e6: 23 24 b4 fa  	sw	a1, -88(s0)
ffffffc0802014ea: 94 60	ld	a3, 0(s1)
ffffffc0802014ec: 8c 64	ld	a1, 8(s1)
ffffffc0802014ee: 89 ce	beqz	a3, 0xffffffc080201508 <.LBB6_32+0x58>
ffffffc0802014f0: 01 46	li	a2, 0
ffffffc0802014f2: 63 9c 66 01  	bne	a3, s6, 0xffffffc08020150a <.LBB6_32+0x5a>
ffffffc0802014f6: 92 05	slli	a1, a1, 4
ffffffc0802014f8: aa 95	add	a1, a1, a0
ffffffc0802014fa: 90 65	ld	a2, 8(a1)
ffffffc0802014fc: 63 04 76 01  	beq	a2, s7, 0xffffffc080201504 <.LBB6_32+0x54>
ffffffc080201500: 01 46	li	a2, 0
ffffffc080201502: 21 a0	j	0xffffffc08020150a <.LBB6_32+0x5a>
ffffffc080201504: 8c 61	ld	a1, 0(a1)
ffffffc080201506: 8c 61	ld	a1, 0(a1)
ffffffc080201508: 05 46	li	a2, 1
ffffffc08020150a: 23 3c c4 f6  	sd	a2, -136(s0)
ffffffc08020150e: 23 30 b4 f8  	sd	a1, -128(s0)
ffffffc080201512: 83 b6 04 ff  	ld	a3, -16(s1)
ffffffc080201516: 83 b5 84 ff  	ld	a1, -8(s1)
ffffffc08020151a: 89 ce	beqz	a3, 0xffffffc080201534 <.LBB6_32+0x84>
ffffffc08020151c: 01 46	li	a2, 0
ffffffc08020151e: 63 9c 66 01  	bne	a3, s6, 0xffffffc080201536 <.LBB6_32+0x86>
ffffffc080201522: 92 05	slli	a1, a1, 4
ffffffc080201524: aa 95	add	a1, a1, a0
ffffffc080201526: 90 65	ld	a2, 8(a1)
ffffffc080201528: 63 04 76 01  	beq	a2, s7, 0xffffffc080201530 <.LBB6_32+0x80>
ffffffc08020152c: 01 46	li	a2, 0
ffffffc08020152e: 21 a0	j	0xffffffc080201536 <.LBB6_32+0x86>
ffffffc080201530: 8c 61	ld	a1, 0(a1)
ffffffc080201532: 8c 61	ld	a1, 0(a1)
ffffffc080201534: 05 46	li	a2, 1
ffffffc080201536: 23 34 c4 f8  	sd	a2, -120(s0)
ffffffc08020153a: 23 38 b4 f8  	sd	a1, -112(s0)
ffffffc08020153e: 83 b5 84 fe  	ld	a1, -24(s1)
ffffffc080201542: 92 05	slli	a1, a1, 4
ffffffc080201544: 2e 95	add	a0, a0, a1
ffffffc080201546: 10 65	ld	a2, 8(a0)
ffffffc080201548: 08 61	ld	a0, 0(a0)
ffffffc08020154a: 93 05 84 f7  	addi	a1, s0, -136
ffffffc08020154e: 02 96	jalr	a2
ffffffc080201550: 59 ed	bnez	a0, 0xffffffc0802015ee <.LBB6_32+0x13e>
ffffffc080201552: c1 0a	addi	s5, s5, 16
ffffffc080201554: 13 0a 8a fc  	addi	s4, s4, -56
ffffffc080201558: 93 84 84 03  	addi	s1, s1, 56
ffffffc08020155c: e3 1e 0a f4  	bnez	s4, 0xffffffc0802014b8 <.LBB6_32+0x8>
ffffffc080201560: b1 a8	j	0xffffffc0802015bc <.LBB6_32+0x10c>
ffffffc080201562: 03 b5 89 02  	ld	a0, 40(s3)
ffffffc080201566: 25 c1	beqz	a0, 0xffffffc0802015c6 <.LBB6_32+0x116>
ffffffc080201568: 83 b5 09 02  	ld	a1, 32(s3)
ffffffc08020156c: 03 b6 09 00  	ld	a2, 0(s3)
ffffffc080201570: 93 06 f5 ff  	addi	a3, a0, -1
ffffffc080201574: 92 06	slli	a3, a3, 4
ffffffc080201576: 91 82	srli	a3, a3, 4
ffffffc080201578: 13 89 16 00  	addi	s2, a3, 1
ffffffc08020157c: 13 0a 86 00  	addi	s4, a2, 8
ffffffc080201580: 93 84 85 00  	addi	s1, a1, 8
ffffffc080201584: 93 1a 45 00  	slli	s5, a0, 4
ffffffc080201588: 03 36 0a 00  	ld	a2, 0(s4)
ffffffc08020158c: 11 ca	beqz	a2, 0xffffffc0802015a0 <.LBB6_32+0xf0>
ffffffc08020158e: 83 36 04 fa  	ld	a3, -96(s0)
ffffffc080201592: 03 35 84 f9  	ld	a0, -104(s0)
ffffffc080201596: 83 35 8a ff  	ld	a1, -8(s4)
ffffffc08020159a: 94 6e	ld	a3, 24(a3)
ffffffc08020159c: 82 96	jalr	a3
ffffffc08020159e: 21 e9	bnez	a0, 0xffffffc0802015ee <.LBB6_32+0x13e>
ffffffc0802015a0: 90 60	ld	a2, 0(s1)
ffffffc0802015a2: 03 b5 84 ff  	ld	a0, -8(s1)
ffffffc0802015a6: 93 05 84 f7  	addi	a1, s0, -136
ffffffc0802015aa: 02 96	jalr	a2
ffffffc0802015ac: 29 e1	bnez	a0, 0xffffffc0802015ee <.LBB6_32+0x13e>
ffffffc0802015ae: 41 0a	addi	s4, s4, 16
ffffffc0802015b0: c1 1a	addi	s5, s5, -16
ffffffc0802015b2: c1 04	addi	s1, s1, 16
ffffffc0802015b4: e3 9a 0a fc  	bnez	s5, 0xffffffc080201588 <.LBB6_32+0xd8>
ffffffc0802015b8: 11 a0	j	0xffffffc0802015bc <.LBB6_32+0x10c>
ffffffc0802015ba: 01 49	li	s2, 0
ffffffc0802015bc: 03 b5 89 00  	ld	a0, 8(s3)
ffffffc0802015c0: 63 68 a9 00  	bltu	s2, a0, 0xffffffc0802015d0 <.LBB6_32+0x120>
ffffffc0802015c4: 3d a0	j	0xffffffc0802015f2 <.LBB6_32+0x142>
ffffffc0802015c6: 01 49	li	s2, 0
ffffffc0802015c8: 03 b5 89 00  	ld	a0, 8(s3)
ffffffc0802015cc: 63 73 a9 02  	bgeu	s2, a0, 0xffffffc0802015f2 <.LBB6_32+0x142>
ffffffc0802015d0: 03 b5 09 00  	ld	a0, 0(s3)
ffffffc0802015d4: 93 15 49 00  	slli	a1, s2, 4
ffffffc0802015d8: 33 06 b5 00  	add	a2, a0, a1
ffffffc0802015dc: 83 36 04 fa  	ld	a3, -96(s0)
ffffffc0802015e0: 03 35 84 f9  	ld	a0, -104(s0)
ffffffc0802015e4: 0c 62	ld	a1, 0(a2)
ffffffc0802015e6: 10 66	ld	a2, 8(a2)
ffffffc0802015e8: 94 6e	ld	a3, 24(a3)
ffffffc0802015ea: 82 96	jalr	a3
ffffffc0802015ec: 19 c1	beqz	a0, 0xffffffc0802015f2 <.LBB6_32+0x142>
ffffffc0802015ee: 05 45	li	a0, 1
ffffffc0802015f0: 11 a0	j	0xffffffc0802015f4 <.LBB6_32+0x144>
ffffffc0802015f2: 01 45	li	a0, 0
ffffffc0802015f4: aa 60	ld	ra, 136(sp)
ffffffc0802015f6: 0a 64	ld	s0, 128(sp)
ffffffc0802015f8: e6 74	ld	s1, 120(sp)
ffffffc0802015fa: 46 79	ld	s2, 112(sp)
ffffffc0802015fc: a6 79	ld	s3, 104(sp)
ffffffc0802015fe: 06 7a	ld	s4, 96(sp)
ffffffc080201600: e6 6a	ld	s5, 88(sp)
ffffffc080201602: 46 6b	ld	s6, 80(sp)
ffffffc080201604: a6 6b	ld	s7, 72(sp)
ffffffc080201606: 49 61	addi	sp, sp, 144
ffffffc080201608: 82 80	ret

ffffffc08020160a <_$LT$core..fmt..Arguments$u20$as$u20$core..fmt..Display$GT$::fmt::hbc49178a34fae159>:
ffffffc08020160a: 39 71	addi	sp, sp, -64
ffffffc08020160c: 06 fc	sd	ra, 56(sp)
ffffffc08020160e: 22 f8	sd	s0, 48(sp)
ffffffc080201610: 80 00	addi	s0, sp, 64
ffffffc080201612: 10 75	ld	a2, 40(a0)
ffffffc080201614: 18 71	ld	a4, 32(a0)
ffffffc080201616: 1c 6d	ld	a5, 24(a0)
ffffffc080201618: 23 34 c4 fe  	sd	a2, -24(s0)
ffffffc08020161c: 94 71	ld	a3, 32(a1)
ffffffc08020161e: 23 30 e4 fe  	sd	a4, -32(s0)
ffffffc080201622: 23 3c f4 fc  	sd	a5, -40(s0)
ffffffc080201626: 10 69	ld	a2, 16(a0)
ffffffc080201628: 18 65	ld	a4, 8(a0)
ffffffc08020162a: 08 61	ld	a0, 0(a0)
ffffffc08020162c: 8c 75	ld	a1, 40(a1)
ffffffc08020162e: 23 38 c4 fc  	sd	a2, -48(s0)
ffffffc080201632: 23 34 e4 fc  	sd	a4, -56(s0)
ffffffc080201636: 23 30 a4 fc  	sd	a0, -64(s0)
ffffffc08020163a: 13 06 04 fc  	addi	a2, s0, -64
ffffffc08020163e: 36 85	mv	a0, a3
ffffffc080201640: 97 00 00 00  	auipc	ra, 0
ffffffc080201644: e7 80 a0 e0  	jalr	-502(ra)
ffffffc080201648: e2 70	ld	ra, 56(sp)
ffffffc08020164a: 42 74	ld	s0, 48(sp)
ffffffc08020164c: 21 61	addi	sp, sp, 64
ffffffc08020164e: 82 80	ret

ffffffc080201650 <core::fmt::Formatter::pad_integral::write_prefix::h22b9269c3da895e1>:
ffffffc080201650: 79 71	addi	sp, sp, -48
ffffffc080201652: 06 f4	sd	ra, 40(sp)
ffffffc080201654: 22 f0	sd	s0, 32(sp)
ffffffc080201656: 26 ec	sd	s1, 24(sp)
ffffffc080201658: 4a e8	sd	s2, 16(sp)
ffffffc08020165a: 4e e4	sd	s3, 8(sp)
ffffffc08020165c: 00 18	addi	s0, sp, 48
ffffffc08020165e: 1b 07 06 00  	sext.w	a4, a2
ffffffc080201662: b7 07 11 00  	lui	a5, 272
ffffffc080201666: b6 84	mv	s1, a3
ffffffc080201668: ae 89	mv	s3, a1
ffffffc08020166a: 2a 89	mv	s2, a0
ffffffc08020166c: 63 0a f7 00  	beq	a4, a5, 0xffffffc080201680 <core::fmt::Formatter::pad_integral::write_prefix::h22b9269c3da895e1+0x30>
ffffffc080201670: 83 b6 09 02  	ld	a3, 32(s3)
ffffffc080201674: 4a 85	mv	a0, s2
ffffffc080201676: b2 85	mv	a1, a2
ffffffc080201678: 82 96	jalr	a3
ffffffc08020167a: aa 85	mv	a1, a0
ffffffc08020167c: 05 45	li	a0, 1
ffffffc08020167e: 99 ed	bnez	a1, 0xffffffc08020169c <core::fmt::Formatter::pad_integral::write_prefix::h22b9269c3da895e1+0x4c>
ffffffc080201680: 89 cc	beqz	s1, 0xffffffc08020169a <core::fmt::Formatter::pad_integral::write_prefix::h22b9269c3da895e1+0x4a>
ffffffc080201682: 83 b7 89 01  	ld	a5, 24(s3)
ffffffc080201686: 4a 85	mv	a0, s2
ffffffc080201688: a6 85	mv	a1, s1
ffffffc08020168a: 01 46	li	a2, 0
ffffffc08020168c: a2 70	ld	ra, 40(sp)
ffffffc08020168e: 02 74	ld	s0, 32(sp)
ffffffc080201690: e2 64	ld	s1, 24(sp)
ffffffc080201692: 42 69	ld	s2, 16(sp)
ffffffc080201694: a2 69	ld	s3, 8(sp)
ffffffc080201696: 45 61	addi	sp, sp, 48
ffffffc080201698: 82 87	jr	a5
ffffffc08020169a: 01 45	li	a0, 0
ffffffc08020169c: a2 70	ld	ra, 40(sp)
ffffffc08020169e: 02 74	ld	s0, 32(sp)
ffffffc0802016a0: e2 64	ld	s1, 24(sp)
ffffffc0802016a2: 42 69	ld	s2, 16(sp)
ffffffc0802016a4: a2 69	ld	s3, 8(sp)
ffffffc0802016a6: 45 61	addi	sp, sp, 48
ffffffc0802016a8: 82 80	ret

ffffffc0802016aa <core::fmt::Formatter::pad::h9cc4017d2a67ccb3>:
ffffffc0802016aa: 5d 71	addi	sp, sp, -80
ffffffc0802016ac: 86 e4	sd	ra, 72(sp)
ffffffc0802016ae: a2 e0	sd	s0, 64(sp)
ffffffc0802016b0: 26 fc	sd	s1, 56(sp)
ffffffc0802016b2: 4a f8	sd	s2, 48(sp)
ffffffc0802016b4: 4e f4	sd	s3, 40(sp)
ffffffc0802016b6: 52 f0	sd	s4, 32(sp)
ffffffc0802016b8: 56 ec	sd	s5, 24(sp)
ffffffc0802016ba: 5a e8	sd	s6, 16(sp)
ffffffc0802016bc: 5e e4	sd	s7, 8(sp)
ffffffc0802016be: 62 e0	sd	s8, 0(sp)
ffffffc0802016c0: 80 08	addi	s0, sp, 80
ffffffc0802016c2: 83 32 05 00  	ld	t0, 0(a0)
ffffffc0802016c6: 14 69	ld	a3, 16(a0)
ffffffc0802016c8: 13 87 f2 ff  	addi	a4, t0, -1
ffffffc0802016cc: 33 37 e0 00  	snez	a4, a4
ffffffc0802016d0: 93 87 f6 ff  	addi	a5, a3, -1
ffffffc0802016d4: b3 37 f0 00  	snez	a5, a5
ffffffc0802016d8: 7d 8f	and	a4, a4, a5
ffffffc0802016da: b2 89	mv	s3, a2
ffffffc0802016dc: 2e 89	mv	s2, a1
ffffffc0802016de: 63 18 07 1a  	bnez	a4, 0xffffffc08020188e <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1e4>
ffffffc0802016e2: 85 45	li	a1, 1
ffffffc0802016e4: 63 9a b6 10  	bne	a3, a1, 0xffffffc0802017f8 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc0802016e8: 10 6d	ld	a2, 24(a0)
ffffffc0802016ea: 81 45	li	a1, 0
ffffffc0802016ec: b3 03 39 01  	add	t2, s2, s3
ffffffc0802016f0: 93 07 16 00  	addi	a5, a2, 1
ffffffc0802016f4: 37 03 11 00  	lui	t1, 272
ffffffc0802016f8: 13 08 f0 0d  	li	a6, 223
ffffffc0802016fc: 93 08 00 0f  	li	a7, 240
ffffffc080201700: 4a 86	mv	a2, s2
ffffffc080201702: 01 a8	j	0xffffffc080201712 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x68>
ffffffc080201704: 93 04 16 00  	addi	s1, a2, 1
ffffffc080201708: 91 8d	sub	a1, a1, a2
ffffffc08020170a: a6 95	add	a1, a1, s1
ffffffc08020170c: 26 86	mv	a2, s1
ffffffc08020170e: 63 85 66 0e  	beq	a3, t1, 0xffffffc0802017f8 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc080201712: fd 17	addi	a5, a5, -1
ffffffc080201714: bd c7	beqz	a5, 0xffffffc080201782 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0xd8>
ffffffc080201716: 63 01 76 0e  	beq	a2, t2, 0xffffffc0802017f8 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc08020171a: 03 07 06 00  	lb	a4, 0(a2)
ffffffc08020171e: 93 76 f7 0f  	andi	a3, a4, 255
ffffffc080201722: e3 51 07 fe  	bgez	a4, 0xffffffc080201704 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x5a>
ffffffc080201726: 03 47 16 00  	lbu	a4, 1(a2)
ffffffc08020172a: 93 fe f6 01  	andi	t4, a3, 31
ffffffc08020172e: 13 77 f7 03  	andi	a4, a4, 63
ffffffc080201732: 63 7b d8 02  	bgeu	a6, a3, 0xffffffc080201768 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0xbe>
ffffffc080201736: 83 44 26 00  	lbu	s1, 2(a2)
ffffffc08020173a: 1a 07	slli	a4, a4, 6
ffffffc08020173c: 93 f4 f4 03  	andi	s1, s1, 63
ffffffc080201740: 33 6e 97 00  	or	t3, a4, s1
ffffffc080201744: 63 e8 16 03  	bltu	a3, a7, 0xffffffc080201774 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0xca>
ffffffc080201748: 83 46 36 00  	lbu	a3, 3(a2)
ffffffc08020174c: 13 97 de 03  	slli	a4, t4, 61
ffffffc080201750: 2d 93	srli	a4, a4, 43
ffffffc080201752: 93 14 6e 00  	slli	s1, t3, 6
ffffffc080201756: 93 f6 f6 03  	andi	a3, a3, 63
ffffffc08020175a: c5 8e	or	a3, a3, s1
ffffffc08020175c: d9 8e	or	a3, a3, a4
ffffffc08020175e: 63 8d 66 08  	beq	a3, t1, 0xffffffc0802017f8 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc080201762: 93 04 46 00  	addi	s1, a2, 4
ffffffc080201766: 4d b7	j	0xffffffc080201708 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x5e>
ffffffc080201768: 93 04 26 00  	addi	s1, a2, 2
ffffffc08020176c: 93 96 6e 00  	slli	a3, t4, 6
ffffffc080201770: d9 8e	or	a3, a3, a4
ffffffc080201772: 59 bf	j	0xffffffc080201708 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x5e>
ffffffc080201774: 93 04 36 00  	addi	s1, a2, 3
ffffffc080201778: 93 96 ce 00  	slli	a3, t4, 12
ffffffc08020177c: b3 66 de 00  	or	a3, t3, a3
ffffffc080201780: 61 b7	j	0xffffffc080201708 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x5e>
ffffffc080201782: 63 0b 76 06  	beq	a2, t2, 0xffffffc0802017f8 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc080201786: 83 06 06 00  	lb	a3, 0(a2)
ffffffc08020178a: 63 d3 06 04  	bgez	a3, 0xffffffc0802017d0 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x126>
ffffffc08020178e: 93 f6 f6 0f  	andi	a3, a3, 255
ffffffc080201792: 13 07 00 0e  	li	a4, 224
ffffffc080201796: 63 ed e6 02  	bltu	a3, a4, 0xffffffc0802017d0 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x126>
ffffffc08020179a: 13 07 00 0f  	li	a4, 240
ffffffc08020179e: 63 e9 e6 02  	bltu	a3, a4, 0xffffffc0802017d0 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x126>
ffffffc0802017a2: 03 47 16 00  	lbu	a4, 1(a2)
ffffffc0802017a6: 83 47 26 00  	lbu	a5, 2(a2)
ffffffc0802017aa: 13 77 f7 03  	andi	a4, a4, 63
ffffffc0802017ae: 93 f7 f7 03  	andi	a5, a5, 63
ffffffc0802017b2: 03 46 36 00  	lbu	a2, 3(a2)
ffffffc0802017b6: f6 16	slli	a3, a3, 61
ffffffc0802017b8: ad 92	srli	a3, a3, 43
ffffffc0802017ba: 32 07	slli	a4, a4, 12
ffffffc0802017bc: 9a 07	slli	a5, a5, 6
ffffffc0802017be: 5d 8f	or	a4, a4, a5
ffffffc0802017c0: 13 76 f6 03  	andi	a2, a2, 63
ffffffc0802017c4: 59 8e	or	a2, a2, a4
ffffffc0802017c6: 55 8e	or	a2, a2, a3
ffffffc0802017c8: b7 06 11 00  	lui	a3, 272
ffffffc0802017cc: 63 06 d6 02  	beq	a2, a3, 0xffffffc0802017f8 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc0802017d0: 85 c1	beqz	a1, 0xffffffc0802017f0 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x146>
ffffffc0802017d2: 63 fd 35 01  	bgeu	a1, s3, 0xffffffc0802017ec <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x142>
ffffffc0802017d6: 33 06 b9 00  	add	a2, s2, a1
ffffffc0802017da: 03 06 06 00  	lb	a2, 0(a2)
ffffffc0802017de: 93 06 00 fc  	li	a3, -64
ffffffc0802017e2: 63 57 d6 00  	bge	a2, a3, 0xffffffc0802017f0 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x146>
ffffffc0802017e6: 01 46	li	a2, 0
ffffffc0802017e8: 11 e6	bnez	a2, 0xffffffc0802017f4 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14a>
ffffffc0802017ea: 39 a0	j	0xffffffc0802017f8 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc0802017ec: e3 9d 35 ff  	bne	a1, s3, 0xffffffc0802017e6 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x13c>
ffffffc0802017f0: 4a 86	mv	a2, s2
ffffffc0802017f2: 19 c2	beqz	a2, 0xffffffc0802017f8 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc0802017f4: ae 89	mv	s3, a1
ffffffc0802017f6: 32 89	mv	s2, a2
ffffffc0802017f8: 63 8b 02 08  	beqz	t0, 0xffffffc08020188e <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1e4>
ffffffc0802017fc: 03 38 85 00  	ld	a6, 8(a0)
ffffffc080201800: 93 05 00 02  	li	a1, 32
ffffffc080201804: 63 f2 b9 02  	bgeu	s3, a1, 0xffffffc080201828 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x17e>
ffffffc080201808: 81 4f	li	t6, 0
ffffffc08020180a: 63 80 09 06  	beqz	s3, 0xffffffc08020186a <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1c0>
ffffffc08020180e: ce 85	mv	a1, s3
ffffffc080201810: ca 86	mv	a3, s2
ffffffc080201812: 03 86 06 00  	lb	a2, 0(a3)
ffffffc080201816: 85 06	addi	a3, a3, 1
ffffffc080201818: 13 26 06 fc  	slti	a2, a2, -64
ffffffc08020181c: 13 46 16 00  	xori	a2, a2, 1
ffffffc080201820: fd 15	addi	a1, a1, -1
ffffffc080201822: b2 9f	add	t6, t6, a2
ffffffc080201824: fd f5	bnez	a1, 0xffffffc080201812 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x168>
ffffffc080201826: 91 a0	j	0xffffffc08020186a <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1c0>
ffffffc080201828: 93 05 79 00  	addi	a1, s2, 7
ffffffc08020182c: 93 f7 85 ff  	andi	a5, a1, -8
ffffffc080201830: 33 87 27 41  	sub	a4, a5, s2
ffffffc080201834: 63 ee e9 00  	bltu	s3, a4, 0xffffffc080201850 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1a6>
ffffffc080201838: b3 88 e9 40  	sub	a7, s3, a4
ffffffc08020183c: 13 d3 38 00  	srli	t1, a7, 3
ffffffc080201840: 93 35 13 00  	seqz	a1, t1
ffffffc080201844: 13 36 97 00  	sltiu	a2, a4, 9
ffffffc080201848: 13 46 16 00  	xori	a2, a2, 1
ffffffc08020184c: d1 8d	or	a1, a1, a2
ffffffc08020184e: e9 c5	beqz	a1, 0xffffffc080201918 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x26e>
ffffffc080201850: 81 4f	li	t6, 0
ffffffc080201852: ce 85	mv	a1, s3
ffffffc080201854: ca 86	mv	a3, s2
ffffffc080201856: 03 87 06 00  	lb	a4, 0(a3)
ffffffc08020185a: 85 06	addi	a3, a3, 1
ffffffc08020185c: 13 27 07 fc  	slti	a4, a4, -64
ffffffc080201860: 13 47 17 00  	xori	a4, a4, 1
ffffffc080201864: fd 15	addi	a1, a1, -1
ffffffc080201866: ba 9f	add	t6, t6, a4
ffffffc080201868: fd f5	bnez	a1, 0xffffffc080201856 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1ac>
ffffffc08020186a: 63 f2 0f 03  	bgeu	t6, a6, 0xffffffc08020188e <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1e4>
ffffffc08020186e: 83 45 85 03  	lbu	a1, 56(a0)
ffffffc080201872: 0d 46	li	a2, 3
ffffffc080201874: 81 46	li	a3, 0
ffffffc080201876: 63 83 c5 00  	beq	a1, a2, 0xffffffc08020187c <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1d2>
ffffffc08020187a: ae 86	mv	a3, a1
ffffffc08020187c: 8d 8a	andi	a3, a3, 3
ffffffc08020187e: b3 05 f8 41  	sub	a1, a6, t6
ffffffc080201882: 9d c6	beqz	a3, 0xffffffc0802018b0 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x206>
ffffffc080201884: 05 46	li	a2, 1
ffffffc080201886: 63 98 c6 02  	bne	a3, a2, 0xffffffc0802018b6 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x20c>
ffffffc08020188a: 01 4b	li	s6, 0
ffffffc08020188c: 15 a8	j	0xffffffc0802018c0 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x216>
ffffffc08020188e: 0c 75	ld	a1, 40(a0)
ffffffc080201890: 08 71	ld	a0, 32(a0)
ffffffc080201892: 9c 6d	ld	a5, 24(a1)
ffffffc080201894: ca 85	mv	a1, s2
ffffffc080201896: 4e 86	mv	a2, s3
ffffffc080201898: a6 60	ld	ra, 72(sp)
ffffffc08020189a: 06 64	ld	s0, 64(sp)
ffffffc08020189c: e2 74	ld	s1, 56(sp)
ffffffc08020189e: 42 79	ld	s2, 48(sp)
ffffffc0802018a0: a2 79	ld	s3, 40(sp)
ffffffc0802018a2: 02 7a	ld	s4, 32(sp)
ffffffc0802018a4: e2 6a	ld	s5, 24(sp)
ffffffc0802018a6: 42 6b	ld	s6, 16(sp)
ffffffc0802018a8: a2 6b	ld	s7, 8(sp)
ffffffc0802018aa: 02 6c	ld	s8, 0(sp)
ffffffc0802018ac: 61 61	addi	sp, sp, 80
ffffffc0802018ae: 82 87	jr	a5
ffffffc0802018b0: 2e 8b	mv	s6, a1
ffffffc0802018b2: b6 85	mv	a1, a3
ffffffc0802018b4: 31 a0	j	0xffffffc0802018c0 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x216>
ffffffc0802018b6: 13 86 15 00  	addi	a2, a1, 1
ffffffc0802018ba: 85 81	srli	a1, a1, 1
ffffffc0802018bc: 13 5b 16 00  	srli	s6, a2, 1
ffffffc0802018c0: 03 3a 05 02  	ld	s4, 32(a0)
ffffffc0802018c4: 83 3b 85 02  	ld	s7, 40(a0)
ffffffc0802018c8: 03 2c 45 03  	lw	s8, 52(a0)
ffffffc0802018cc: 93 84 15 00  	addi	s1, a1, 1
ffffffc0802018d0: fd 14	addi	s1, s1, -1
ffffffc0802018d2: 89 c8	beqz	s1, 0xffffffc0802018e4 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x23a>
ffffffc0802018d4: 03 b6 0b 02  	ld	a2, 32(s7)
ffffffc0802018d8: 52 85	mv	a0, s4
ffffffc0802018da: e2 85	mv	a1, s8
ffffffc0802018dc: 02 96	jalr	a2
ffffffc0802018de: 6d d9	beqz	a0, 0xffffffc0802018d0 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x226>
ffffffc0802018e0: 85 4a	li	s5, 1
ffffffc0802018e2: 61 a2	j	0xffffffc080201a6a <.LBB9_77+0x104>
ffffffc0802018e4: 37 05 11 00  	lui	a0, 272
ffffffc0802018e8: 85 4a	li	s5, 1
ffffffc0802018ea: 63 00 ac 18  	beq	s8, a0, 0xffffffc080201a6a <.LBB9_77+0x104>
ffffffc0802018ee: 83 b6 8b 01  	ld	a3, 24(s7)
ffffffc0802018f2: 52 85	mv	a0, s4
ffffffc0802018f4: ca 85	mv	a1, s2
ffffffc0802018f6: 4e 86	mv	a2, s3
ffffffc0802018f8: 82 96	jalr	a3
ffffffc0802018fa: 63 18 05 16  	bnez	a0, 0xffffffc080201a6a <.LBB9_77+0x104>
ffffffc0802018fe: 81 44	li	s1, 0
ffffffc080201900: 63 02 9b 16  	beq	s6, s1, 0xffffffc080201a64 <.LBB9_77+0xfe>
ffffffc080201904: 03 b6 0b 02  	ld	a2, 32(s7)
ffffffc080201908: 85 04	addi	s1, s1, 1
ffffffc08020190a: 52 85	mv	a0, s4
ffffffc08020190c: e2 85	mv	a1, s8
ffffffc08020190e: 02 96	jalr	a2
ffffffc080201910: 65 d9	beqz	a0, 0xffffffc080201900 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x256>
ffffffc080201912: 13 85 f4 ff  	addi	a0, s1, -1
ffffffc080201916: 81 aa	j	0xffffffc080201a66 <.LBB9_77+0x100>
ffffffc080201918: 13 f6 78 00  	andi	a2, a7, 7
ffffffc08020191c: 81 45	li	a1, 0
ffffffc08020191e: 11 cf	beqz	a4, 0xffffffc08020193a <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x290>
ffffffc080201920: b3 07 f9 40  	sub	a5, s2, a5
ffffffc080201924: ca 84	mv	s1, s2
ffffffc080201926: 83 86 04 00  	lb	a3, 0(s1)
ffffffc08020192a: 85 04	addi	s1, s1, 1
ffffffc08020192c: 93 a6 06 fc  	slti	a3, a3, -64
ffffffc080201930: 93 c6 16 00  	xori	a3, a3, 1
ffffffc080201934: 85 07	addi	a5, a5, 1
ffffffc080201936: b6 95	add	a1, a1, a3
ffffffc080201938: fd f7	bnez	a5, 0xffffffc080201926 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x27c>
ffffffc08020193a: b3 03 e9 00  	add	t2, s2, a4
ffffffc08020193e: 81 47	li	a5, 0
ffffffc080201940: 11 ce	beqz	a2, 0xffffffc08020195c <.LBB9_76>
ffffffc080201942: 93 f6 88 ff  	andi	a3, a7, -8
ffffffc080201946: 9e 96	add	a3, a3, t2
ffffffc080201948: 03 87 06 00  	lb	a4, 0(a3)
ffffffc08020194c: 85 06	addi	a3, a3, 1
ffffffc08020194e: 13 27 07 fc  	slti	a4, a4, -64
ffffffc080201952: 13 47 17 00  	xori	a4, a4, 1
ffffffc080201956: 7d 16	addi	a2, a2, -1
ffffffc080201958: ba 97	add	a5, a5, a4
ffffffc08020195a: 7d f6	bnez	a2, 0xffffffc080201948 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x29e>

ffffffc08020195c <.LBB9_76>:
ffffffc08020195c: 17 36 00 00  	auipc	a2, 3
ffffffc080201960: 13 06 46 6b  	addi	a2, a2, 1716
ffffffc080201964: 18 62	ld	a4, 0(a2)

ffffffc080201966 <.LBB9_77>:
ffffffc080201966: 17 36 00 00  	auipc	a2, 3
ffffffc08020196a: 13 06 26 6b  	addi	a2, a2, 1714
ffffffc08020196e: 83 32 06 00  	ld	t0, 0(a2)
ffffffc080201972: 37 16 00 10  	lui	a2, 65537
ffffffc080201976: 12 06	slli	a2, a2, 4
ffffffc080201978: 05 06	addi	a2, a2, 1
ffffffc08020197a: 42 06	slli	a2, a2, 16
ffffffc08020197c: 93 08 16 00  	addi	a7, a2, 1
ffffffc080201980: b3 8f b7 00  	add	t6, a5, a1
ffffffc080201984: 1d a0	j	0xffffffc0802019aa <.LBB9_77+0x44>
ffffffc080201986: 93 97 3e 00  	slli	a5, t4, 3
ffffffc08020198a: be 93	add	t2, t2, a5
ffffffc08020198c: 33 03 de 41  	sub	t1, t3, t4
ffffffc080201990: 93 f5 3e 00  	andi	a1, t4, 3
ffffffc080201994: b3 f7 54 00  	and	a5, s1, t0
ffffffc080201998: a1 80	srli	s1, s1, 8
ffffffc08020199a: b3 f4 54 00  	and	s1, s1, t0
ffffffc08020199e: a6 97	add	a5, a5, s1
ffffffc0802019a0: b3 87 17 03  	mul	a5, a5, a7
ffffffc0802019a4: c1 93	srli	a5, a5, 48
ffffffc0802019a6: be 9f	add	t6, t6, a5
ffffffc0802019a8: a5 ed	bnez	a1, 0xffffffc080201a20 <.LBB9_77+0xba>
ffffffc0802019aa: e3 00 03 ec  	beqz	t1, 0xffffffc08020186a <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1c0>
ffffffc0802019ae: 1a 8e	mv	t3, t1
ffffffc0802019b0: 93 06 00 0c  	li	a3, 192
ffffffc0802019b4: 9a 8e	mv	t4, t1
ffffffc0802019b6: 63 64 d3 00  	bltu	t1, a3, 0xffffffc0802019be <.LBB9_77+0x58>
ffffffc0802019ba: 93 0e 00 0c  	li	t4, 192
ffffffc0802019be: 93 f7 ce 0f  	andi	a5, t4, 252
ffffffc0802019c2: 93 96 37 00  	slli	a3, a5, 3
ffffffc0802019c6: 33 8f d3 00  	add	t5, t2, a3
ffffffc0802019ca: 81 44	li	s1, 0
ffffffc0802019cc: cd df	beqz	a5, 0xffffffc080201986 <.LBB9_77+0x20>
ffffffc0802019ce: 9e 87	mv	a5, t2
ffffffc0802019d0: 8c 63	ld	a1, 0(a5)
ffffffc0802019d2: 93 c6 f5 ff  	not	a3, a1
ffffffc0802019d6: 9d 82	srli	a3, a3, 7
ffffffc0802019d8: 99 81	srli	a1, a1, 6
ffffffc0802019da: 90 67	ld	a2, 8(a5)
ffffffc0802019dc: d5 8d	or	a1, a1, a3
ffffffc0802019de: f9 8d	and	a1, a1, a4
ffffffc0802019e0: a6 95	add	a1, a1, s1
ffffffc0802019e2: 93 46 f6 ff  	not	a3, a2
ffffffc0802019e6: 9d 82	srli	a3, a3, 7
ffffffc0802019e8: 19 82	srli	a2, a2, 6
ffffffc0802019ea: 84 6b	ld	s1, 16(a5)
ffffffc0802019ec: 55 8e	or	a2, a2, a3
ffffffc0802019ee: 79 8e	and	a2, a2, a4
ffffffc0802019f0: b2 95	add	a1, a1, a2
ffffffc0802019f2: 13 c6 f4 ff  	not	a2, s1
ffffffc0802019f6: 1d 82	srli	a2, a2, 7
ffffffc0802019f8: 93 d6 64 00  	srli	a3, s1, 6
ffffffc0802019fc: 84 6f	ld	s1, 24(a5)
ffffffc0802019fe: 55 8e	or	a2, a2, a3
ffffffc080201a00: 79 8e	and	a2, a2, a4
ffffffc080201a02: b2 95	add	a1, a1, a2
ffffffc080201a04: 13 c6 f4 ff  	not	a2, s1
ffffffc080201a08: 1d 82	srli	a2, a2, 7
ffffffc080201a0a: 93 d6 64 00  	srli	a3, s1, 6
ffffffc080201a0e: 55 8e	or	a2, a2, a3
ffffffc080201a10: 79 8e	and	a2, a2, a4
ffffffc080201a12: 93 87 07 02  	addi	a5, a5, 32
ffffffc080201a16: b3 04 b6 00  	add	s1, a2, a1
ffffffc080201a1a: e3 9b e7 fb  	bne	a5, t5, 0xffffffc0802019d0 <.LBB9_77+0x6a>
ffffffc080201a1e: a5 b7	j	0xffffffc080201986 <.LBB9_77+0x20>
ffffffc080201a20: 93 05 00 0c  	li	a1, 192
ffffffc080201a24: 63 64 be 00  	bltu	t3, a1, 0xffffffc080201a2c <.LBB9_77+0xc6>
ffffffc080201a28: 13 0e 00 0c  	li	t3, 192
ffffffc080201a2c: 81 45	li	a1, 0
ffffffc080201a2e: 13 76 3e 00  	andi	a2, t3, 3
ffffffc080201a32: 93 17 36 00  	slli	a5, a2, 3
ffffffc080201a36: 03 36 0f 00  	ld	a2, 0(t5)
ffffffc080201a3a: 21 0f	addi	t5, t5, 8
ffffffc080201a3c: 93 46 f6 ff  	not	a3, a2
ffffffc080201a40: 9d 82	srli	a3, a3, 7
ffffffc080201a42: 19 82	srli	a2, a2, 6
ffffffc080201a44: 55 8e	or	a2, a2, a3
ffffffc080201a46: 79 8e	and	a2, a2, a4
ffffffc080201a48: e1 17	addi	a5, a5, -8
ffffffc080201a4a: b2 95	add	a1, a1, a2
ffffffc080201a4c: ed f7	bnez	a5, 0xffffffc080201a36 <.LBB9_77+0xd0>
ffffffc080201a4e: 33 f6 55 00  	and	a2, a1, t0
ffffffc080201a52: a1 81	srli	a1, a1, 8
ffffffc080201a54: b3 f5 55 00  	and	a1, a1, t0
ffffffc080201a58: b2 95	add	a1, a1, a2
ffffffc080201a5a: b3 85 15 03  	mul	a1, a1, a7
ffffffc080201a5e: c1 91	srli	a1, a1, 48
ffffffc080201a60: ae 9f	add	t6, t6, a1
ffffffc080201a62: 21 b5	j	0xffffffc08020186a <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1c0>
ffffffc080201a64: 5a 85	mv	a0, s6
ffffffc080201a66: b3 3a 65 01  	sltu	s5, a0, s6
ffffffc080201a6a: 56 85	mv	a0, s5
ffffffc080201a6c: a6 60	ld	ra, 72(sp)
ffffffc080201a6e: 06 64	ld	s0, 64(sp)
ffffffc080201a70: e2 74	ld	s1, 56(sp)
ffffffc080201a72: 42 79	ld	s2, 48(sp)
ffffffc080201a74: a2 79	ld	s3, 40(sp)
ffffffc080201a76: 02 7a	ld	s4, 32(sp)
ffffffc080201a78: e2 6a	ld	s5, 24(sp)
ffffffc080201a7a: 42 6b	ld	s6, 16(sp)
ffffffc080201a7c: a2 6b	ld	s7, 8(sp)
ffffffc080201a7e: 02 6c	ld	s8, 0(sp)
ffffffc080201a80: 61 61	addi	sp, sp, 80
ffffffc080201a82: 82 80	ret

ffffffc080201a84 <_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$::fmt::h26af117cb2cfde4a>:
ffffffc080201a84: 41 11	addi	sp, sp, -16
ffffffc080201a86: 06 e4	sd	ra, 8(sp)
ffffffc080201a88: 22 e0	sd	s0, 0(sp)
ffffffc080201a8a: 00 08	addi	s0, sp, 16
ffffffc080201a8c: 10 65	ld	a2, 8(a0)
ffffffc080201a8e: 08 61	ld	a0, 0(a0)
ffffffc080201a90: 1c 6e	ld	a5, 24(a2)
ffffffc080201a92: a2 60	ld	ra, 8(sp)
ffffffc080201a94: 02 64	ld	s0, 0(sp)
ffffffc080201a96: 41 01	addi	sp, sp, 16
ffffffc080201a98: 82 87	jr	a5
ffffffc080201a9a: 41 11	addi	sp, sp, -16
ffffffc080201a9c: 06 e4	sd	ra, 8(sp)
ffffffc080201a9e: 22 e0	sd	s0, 0(sp)
ffffffc080201aa0: 00 08	addi	s0, sp, 16
ffffffc080201aa2: 90 75	ld	a2, 40(a1)
ffffffc080201aa4: 88 71	ld	a0, 32(a1)
ffffffc080201aa6: 1c 6e	ld	a5, 24(a2)

ffffffc080201aa8 <.LBB11_1>:
ffffffc080201aa8: 97 15 00 00  	auipc	a1, 1
ffffffc080201aac: 93 85 85 6d  	addi	a1, a1, 1752
ffffffc080201ab0: 15 46	li	a2, 5
ffffffc080201ab2: a2 60	ld	ra, 8(sp)
ffffffc080201ab4: 02 64	ld	s0, 0(sp)
ffffffc080201ab6: 41 01	addi	sp, sp, 16
ffffffc080201ab8: 82 87	jr	a5

ffffffc080201aba <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::h1d24ea26744595e7>:
ffffffc080201aba: 41 11	addi	sp, sp, -16
ffffffc080201abc: 06 e4	sd	ra, 8(sp)
ffffffc080201abe: 22 e0	sd	s0, 0(sp)
ffffffc080201ac0: 00 08	addi	s0, sp, 16
ffffffc080201ac2: 14 61	ld	a3, 0(a0)
ffffffc080201ac4: 10 65	ld	a2, 8(a0)
ffffffc080201ac6: 2e 85	mv	a0, a1
ffffffc080201ac8: b6 85	mv	a1, a3
ffffffc080201aca: a2 60	ld	ra, 8(sp)
ffffffc080201acc: 02 64	ld	s0, 0(sp)
ffffffc080201ace: 41 01	addi	sp, sp, 16
ffffffc080201ad0: 17 03 00 00  	auipc	t1, 0
ffffffc080201ad4: 67 00 a3 bd  	jr	-1062(t1)

ffffffc080201ad8 <core::panicking::panic::h2fcd3526658087dd>:
ffffffc080201ad8: 5d 71	addi	sp, sp, -80
ffffffc080201ada: 86 e4	sd	ra, 72(sp)
ffffffc080201adc: a2 e0	sd	s0, 64(sp)
ffffffc080201ade: 80 08	addi	s0, sp, 80

ffffffc080201ae0 <.LBB13_1>:
ffffffc080201ae0: 17 15 00 00  	auipc	a0, 1
ffffffc080201ae4: 13 05 15 52  	addi	a0, a0, 1313
ffffffc080201ae8: 23 30 a4 fe  	sd	a0, -32(s0)
ffffffc080201aec: 13 05 b0 02  	li	a0, 43
ffffffc080201af0: 23 34 a4 fe  	sd	a0, -24(s0)
ffffffc080201af4: 13 05 04 fe  	addi	a0, s0, -32
ffffffc080201af8: 23 38 a4 fa  	sd	a0, -80(s0)
ffffffc080201afc: 05 45	li	a0, 1
ffffffc080201afe: 23 3c a4 fa  	sd	a0, -72(s0)
ffffffc080201b02: 23 30 04 fc  	sd	zero, -64(s0)

ffffffc080201b06 <.LBB13_2>:
ffffffc080201b06: 17 15 00 00  	auipc	a0, 1
ffffffc080201b0a: 13 05 a5 7e  	addi	a0, a0, 2026
ffffffc080201b0e: 23 38 a4 fc  	sd	a0, -48(s0)
ffffffc080201b12: 23 3c 04 fc  	sd	zero, -40(s0)

ffffffc080201b16 <.LBB13_3>:
ffffffc080201b16: 97 15 00 00  	auipc	a1, 1
ffffffc080201b1a: 93 85 a5 58  	addi	a1, a1, 1418
ffffffc080201b1e: 13 05 04 fb  	addi	a0, s0, -80
ffffffc080201b22: 97 00 00 00  	auipc	ra, 0
ffffffc080201b26: e7 80 a0 00  	jalr	10(ra)
ffffffc080201b2a: 00 00	unimp	

ffffffc080201b2c <core::panicking::panic_fmt::hb3aa97d7c990d54f>:
ffffffc080201b2c: 39 71	addi	sp, sp, -64
ffffffc080201b2e: 06 fc	sd	ra, 56(sp)
ffffffc080201b30: 22 f8	sd	s0, 48(sp)
ffffffc080201b32: 80 00	addi	s0, sp, 64

ffffffc080201b34 <.LBB14_1>:
ffffffc080201b34: 17 16 00 00  	auipc	a2, 1
ffffffc080201b38: 13 06 c6 7b  	addi	a2, a2, 1980
ffffffc080201b3c: 23 34 c4 fc  	sd	a2, -56(s0)

ffffffc080201b40 <.LBB14_2>:
ffffffc080201b40: 17 16 00 00  	auipc	a2, 1
ffffffc080201b44: 13 06 86 64  	addi	a2, a2, 1608
ffffffc080201b48: 23 38 c4 fc  	sd	a2, -48(s0)
ffffffc080201b4c: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc080201b50: 23 30 b4 fe  	sd	a1, -32(s0)
ffffffc080201b54: 05 45	li	a0, 1
ffffffc080201b56: 23 04 a4 fe  	sb	a0, -24(s0)
ffffffc080201b5a: 13 05 84 fc  	addi	a0, s0, -56
ffffffc080201b5e: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080201b62: e7 80 20 4a  	jalr	1186(ra)
ffffffc080201b66: 00 00	unimp	

ffffffc080201b68 <core::result::unwrap_failed::h88e925ce5db4cc37>:
ffffffc080201b68: 19 71	addi	sp, sp, -128
ffffffc080201b6a: 86 fc	sd	ra, 120(sp)
ffffffc080201b6c: a2 f8	sd	s0, 112(sp)
ffffffc080201b6e: 00 01	addi	s0, sp, 128

ffffffc080201b70 <.LBB15_1>:
ffffffc080201b70: 97 15 00 00  	auipc	a1, 1
ffffffc080201b74: 93 85 85 6f  	addi	a1, a1, 1784
ffffffc080201b78: 23 30 b4 f8  	sd	a1, -128(s0)
ffffffc080201b7c: 93 05 b0 02  	li	a1, 43
ffffffc080201b80: 23 34 b4 f8  	sd	a1, -120(s0)
ffffffc080201b84: 23 38 a4 f8  	sd	a0, -112(s0)

ffffffc080201b88 <.LBB15_2>:
ffffffc080201b88: 17 15 00 00  	auipc	a0, 1
ffffffc080201b8c: 13 05 05 71  	addi	a0, a0, 1808
ffffffc080201b90: 23 3c a4 f8  	sd	a0, -104(s0)
ffffffc080201b94: 13 05 04 f8  	addi	a0, s0, -128
ffffffc080201b98: 23 38 a4 fc  	sd	a0, -48(s0)

ffffffc080201b9c <.LBB15_3>:
ffffffc080201b9c: 17 05 00 00  	auipc	a0, 0
ffffffc080201ba0: 13 05 e5 f1  	addi	a0, a0, -226
ffffffc080201ba4: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc080201ba8: 13 05 04 f9  	addi	a0, s0, -112
ffffffc080201bac: 23 30 a4 fe  	sd	a0, -32(s0)

ffffffc080201bb0 <.LBB15_4>:
ffffffc080201bb0: 17 05 00 00  	auipc	a0, 0
ffffffc080201bb4: 13 05 45 ed  	addi	a0, a0, -300
ffffffc080201bb8: 23 34 a4 fe  	sd	a0, -24(s0)

ffffffc080201bbc <.LBB15_5>:
ffffffc080201bbc: 17 15 00 00  	auipc	a0, 1
ffffffc080201bc0: 13 05 45 5f  	addi	a0, a0, 1524
ffffffc080201bc4: 23 30 a4 fa  	sd	a0, -96(s0)
ffffffc080201bc8: 09 45	li	a0, 2
ffffffc080201bca: 23 34 a4 fa  	sd	a0, -88(s0)
ffffffc080201bce: 23 38 04 fa  	sd	zero, -80(s0)
ffffffc080201bd2: 93 05 04 fd  	addi	a1, s0, -48
ffffffc080201bd6: 23 30 b4 fc  	sd	a1, -64(s0)
ffffffc080201bda: 23 34 a4 fc  	sd	a0, -56(s0)

ffffffc080201bde <.LBB15_6>:
ffffffc080201bde: 97 15 00 00  	auipc	a1, 1
ffffffc080201be2: 93 85 a5 6f  	addi	a1, a1, 1786
ffffffc080201be6: 13 05 04 fa  	addi	a0, s0, -96
ffffffc080201bea: 97 00 00 00  	auipc	ra, 0
ffffffc080201bee: e7 80 20 f4  	jalr	-190(ra)
ffffffc080201bf2: 00 00	unimp	

ffffffc080201bf4 <klog::sbi::shutdown::hc8a1e6990b5d7543>:
ffffffc080201bf4: 19 71	addi	sp, sp, -128
ffffffc080201bf6: 86 fc	sd	ra, 120(sp)
ffffffc080201bf8: a2 f8	sd	s0, 112(sp)
ffffffc080201bfa: 00 01	addi	s0, sp, 128
ffffffc080201bfc: a1 48	li	a7, 8
ffffffc080201bfe: 81 45	li	a1, 0
ffffffc080201c00: 01 46	li	a2, 0
ffffffc080201c02: 01 45	li	a0, 0
ffffffc080201c04: 73 00 00 00  	ecall	

ffffffc080201c08 <.LBB16_1>:
ffffffc080201c08: 17 15 00 00  	auipc	a0, 1
ffffffc080201c0c: 13 05 85 5e  	addi	a0, a0, 1512
ffffffc080201c10: 23 30 a4 fc  	sd	a0, -64(s0)
ffffffc080201c14: 05 45	li	a0, 1
ffffffc080201c16: 23 34 a4 fc  	sd	a0, -56(s0)
ffffffc080201c1a: 23 38 04 fc  	sd	zero, -48(s0)

ffffffc080201c1e <.LBB16_2>:
ffffffc080201c1e: 97 15 00 00  	auipc	a1, 1
ffffffc080201c22: 93 85 25 6d  	addi	a1, a1, 1746
ffffffc080201c26: 23 30 b4 fe  	sd	a1, -32(s0)
ffffffc080201c2a: 23 34 04 fe  	sd	zero, -24(s0)
ffffffc080201c2e: 93 05 04 fc  	addi	a1, s0, -64
ffffffc080201c32: 23 38 b4 fa  	sd	a1, -80(s0)

ffffffc080201c36 <.LBB16_3>:
ffffffc080201c36: 97 05 00 00  	auipc	a1, 0
ffffffc080201c3a: 93 85 45 9d  	addi	a1, a1, -1580
ffffffc080201c3e: 23 3c b4 fa  	sd	a1, -72(s0)

ffffffc080201c42 <.LBB16_4>:
ffffffc080201c42: 97 25 00 00  	auipc	a1, 2
ffffffc080201c46: 93 85 65 8a  	addi	a1, a1, -1882
ffffffc080201c4a: 23 30 b4 f8  	sd	a1, -128(s0)
ffffffc080201c4e: 23 34 a4 f8  	sd	a0, -120(s0)
ffffffc080201c52: 23 38 04 f8  	sd	zero, -112(s0)
ffffffc080201c56: 93 05 04 fb  	addi	a1, s0, -80
ffffffc080201c5a: 23 30 b4 fa  	sd	a1, -96(s0)
ffffffc080201c5e: 23 34 a4 fa  	sd	a0, -88(s0)

ffffffc080201c62 <.LBB16_5>:
ffffffc080201c62: 97 15 00 00  	auipc	a1, 1
ffffffc080201c66: 93 85 e5 5b  	addi	a1, a1, 1470
ffffffc080201c6a: 13 05 04 f8  	addi	a0, s0, -128
ffffffc080201c6e: 97 00 00 00  	auipc	ra, 0
ffffffc080201c72: e7 80 e0 eb  	jalr	-322(ra)
ffffffc080201c76: 00 00	unimp	

ffffffc080201c78 <klog::imp::print::hfd736ebdfb3d3f36>:
ffffffc080201c78: 5d 71	addi	sp, sp, -80
ffffffc080201c7a: 86 e4	sd	ra, 72(sp)
ffffffc080201c7c: a2 e0	sd	s0, 64(sp)
ffffffc080201c7e: 80 08	addi	s0, sp, 80
ffffffc080201c80: 0c 75	ld	a1, 40(a0)
ffffffc080201c82: 10 71	ld	a2, 32(a0)
ffffffc080201c84: 93 06 84 fe  	addi	a3, s0, -24
ffffffc080201c88: 23 38 d4 fa  	sd	a3, -80(s0)
ffffffc080201c8c: 23 30 b4 fe  	sd	a1, -32(s0)
ffffffc080201c90: 23 3c c4 fc  	sd	a2, -40(s0)
ffffffc080201c94: 0c 6d	ld	a1, 24(a0)
ffffffc080201c96: 10 69	ld	a2, 16(a0)
ffffffc080201c98: 14 65	ld	a3, 8(a0)
ffffffc080201c9a: 08 61	ld	a0, 0(a0)
ffffffc080201c9c: 23 38 b4 fc  	sd	a1, -48(s0)
ffffffc080201ca0: 23 34 c4 fc  	sd	a2, -56(s0)
ffffffc080201ca4: 23 30 d4 fc  	sd	a3, -64(s0)
ffffffc080201ca8: 23 3c a4 fa  	sd	a0, -72(s0)

ffffffc080201cac <.LBB17_3>:
ffffffc080201cac: 97 15 00 00  	auipc	a1, 1
ffffffc080201cb0: 93 85 c5 58  	addi	a1, a1, 1420
ffffffc080201cb4: 13 05 04 fb  	addi	a0, s0, -80
ffffffc080201cb8: 13 06 84 fb  	addi	a2, s0, -72
ffffffc080201cbc: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080201cc0: e7 80 e0 78  	jalr	1934(ra)
ffffffc080201cc4: 09 e5	bnez	a0, 0xffffffc080201cce <.LBB17_3+0x22>
ffffffc080201cc6: a6 60	ld	ra, 72(sp)
ffffffc080201cc8: 06 64	ld	s0, 64(sp)
ffffffc080201cca: 61 61	addi	sp, sp, 80
ffffffc080201ccc: 82 80	ret
ffffffc080201cce: 13 05 84 fe  	addi	a0, s0, -24
ffffffc080201cd2: 97 00 00 00  	auipc	ra, 0
ffffffc080201cd6: e7 80 60 e9  	jalr	-362(ra)
ffffffc080201cda: 00 00	unimp	
ffffffc080201cdc: 41 11	addi	sp, sp, -16
ffffffc080201cde: 06 e4	sd	ra, 8(sp)
ffffffc080201ce0: 22 e0	sd	s0, 0(sp)
ffffffc080201ce2: 00 08	addi	s0, sp, 16
ffffffc080201ce4: a2 60	ld	ra, 8(sp)
ffffffc080201ce6: 02 64	ld	s0, 0(sp)
ffffffc080201ce8: 41 01	addi	sp, sp, 16
ffffffc080201cea: 82 80	ret
ffffffc080201cec: 41 11	addi	sp, sp, -16
ffffffc080201cee: 06 e4	sd	ra, 8(sp)
ffffffc080201cf0: 22 e0	sd	s0, 0(sp)
ffffffc080201cf2: 00 08	addi	s0, sp, 16
ffffffc080201cf4: 41 c2	beqz	a2, 0xffffffc080201d74 <.LBB17_3+0xc8>
ffffffc080201cf6: ae 86	mv	a3, a1
ffffffc080201cf8: 33 87 c5 00  	add	a4, a1, a2
ffffffc080201cfc: 13 03 f0 0d  	li	t1, 223
ffffffc080201d00: 13 08 00 0f  	li	a6, 240
ffffffc080201d04: b7 02 11 00  	lui	t0, 272
ffffffc080201d08: 85 48	li	a7, 1
ffffffc080201d0a: 01 a8	j	0xffffffc080201d1a <.LBB17_3+0x6e>
ffffffc080201d0c: 85 06	addi	a3, a3, 1
ffffffc080201d0e: 81 45	li	a1, 0
ffffffc080201d10: 01 46	li	a2, 0
ffffffc080201d12: 73 00 00 00  	ecall	
ffffffc080201d16: 63 8f e6 04  	beq	a3, a4, 0xffffffc080201d74 <.LBB17_3+0xc8>
ffffffc080201d1a: 83 85 06 00  	lb	a1, 0(a3)
ffffffc080201d1e: 13 f5 f5 0f  	andi	a0, a1, 255
ffffffc080201d22: e3 d5 05 fe  	bgez	a1, 0xffffffc080201d0c <.LBB17_3+0x60>
ffffffc080201d26: 03 c6 16 00  	lbu	a2, 1(a3)
ffffffc080201d2a: 93 75 f5 01  	andi	a1, a0, 31
ffffffc080201d2e: 13 76 f6 03  	andi	a2, a2, 63
ffffffc080201d32: 63 77 a3 02  	bgeu	t1, a0, 0xffffffc080201d60 <.LBB17_3+0xb4>
ffffffc080201d36: 83 c7 26 00  	lbu	a5, 2(a3)
ffffffc080201d3a: 1a 06	slli	a2, a2, 6
ffffffc080201d3c: 93 f7 f7 03  	andi	a5, a5, 63
ffffffc080201d40: 5d 8e	or	a2, a2, a5
ffffffc080201d42: 63 64 05 03  	bltu	a0, a6, 0xffffffc080201d6a <.LBB17_3+0xbe>
ffffffc080201d46: 03 c5 36 00  	lbu	a0, 3(a3)
ffffffc080201d4a: f6 15	slli	a1, a1, 61
ffffffc080201d4c: ad 91	srli	a1, a1, 43
ffffffc080201d4e: 1a 06	slli	a2, a2, 6
ffffffc080201d50: 13 75 f5 03  	andi	a0, a0, 63
ffffffc080201d54: 51 8d	or	a0, a0, a2
ffffffc080201d56: 4d 8d	or	a0, a0, a1
ffffffc080201d58: 63 0e 55 00  	beq	a0, t0, 0xffffffc080201d74 <.LBB17_3+0xc8>
ffffffc080201d5c: 91 06	addi	a3, a3, 4
ffffffc080201d5e: 45 bf	j	0xffffffc080201d0e <.LBB17_3+0x62>
ffffffc080201d60: 89 06	addi	a3, a3, 2
ffffffc080201d62: 13 95 65 00  	slli	a0, a1, 6
ffffffc080201d66: 51 8d	or	a0, a0, a2
ffffffc080201d68: 5d b7	j	0xffffffc080201d0e <.LBB17_3+0x62>
ffffffc080201d6a: 8d 06	addi	a3, a3, 3
ffffffc080201d6c: 13 95 c5 00  	slli	a0, a1, 12
ffffffc080201d70: 51 8d	or	a0, a0, a2
ffffffc080201d72: 71 bf	j	0xffffffc080201d0e <.LBB17_3+0x62>
ffffffc080201d74: 01 45	li	a0, 0
ffffffc080201d76: a2 60	ld	ra, 8(sp)
ffffffc080201d78: 02 64	ld	s0, 0(sp)
ffffffc080201d7a: 41 01	addi	sp, sp, 16
ffffffc080201d7c: 82 80	ret
ffffffc080201d7e: 01 11	addi	sp, sp, -32
ffffffc080201d80: 06 ec	sd	ra, 24(sp)
ffffffc080201d82: 22 e8	sd	s0, 16(sp)
ffffffc080201d84: 00 10	addi	s0, sp, 32
ffffffc080201d86: 1b 85 05 00  	sext.w	a0, a1
ffffffc080201d8a: 13 06 00 08  	li	a2, 128
ffffffc080201d8e: 23 26 04 fe  	sw	zero, -20(s0)
ffffffc080201d92: 63 76 c5 00  	bgeu	a0, a2, 0xffffffc080201d9e <.LBB17_3+0xf2>
ffffffc080201d96: 23 06 b4 fe  	sb	a1, -20(s0)
ffffffc080201d9a: 05 45	li	a0, 1
ffffffc080201d9c: 51 a8	j	0xffffffc080201e30 <.LBB17_3+0x184>
ffffffc080201d9e: 1b d5 b5 00  	srliw	a0, a1, 11
ffffffc080201da2: 19 ed	bnez	a0, 0xffffffc080201dc0 <.LBB17_3+0x114>
ffffffc080201da4: 13 d5 65 00  	srli	a0, a1, 6
ffffffc080201da8: 13 65 05 0c  	ori	a0, a0, 192
ffffffc080201dac: 23 06 a4 fe  	sb	a0, -20(s0)
ffffffc080201db0: 13 f5 f5 03  	andi	a0, a1, 63
ffffffc080201db4: 13 65 05 08  	ori	a0, a0, 128
ffffffc080201db8: a3 06 a4 fe  	sb	a0, -19(s0)
ffffffc080201dbc: 09 45	li	a0, 2
ffffffc080201dbe: 8d a8	j	0xffffffc080201e30 <.LBB17_3+0x184>
ffffffc080201dc0: 1b d5 05 01  	srliw	a0, a1, 16
ffffffc080201dc4: 05 e9	bnez	a0, 0xffffffc080201df4 <.LBB17_3+0x148>
ffffffc080201dc6: 13 95 05 02  	slli	a0, a1, 32
ffffffc080201dca: 01 91	srli	a0, a0, 32
ffffffc080201dcc: 1b d6 c5 00  	srliw	a2, a1, 12
ffffffc080201dd0: 13 66 06 0e  	ori	a2, a2, 224
ffffffc080201dd4: 23 06 c4 fe  	sb	a2, -20(s0)
ffffffc080201dd8: 52 15	slli	a0, a0, 52
ffffffc080201dda: 69 91	srli	a0, a0, 58
ffffffc080201ddc: 13 65 05 08  	ori	a0, a0, 128
ffffffc080201de0: a3 06 a4 fe  	sb	a0, -19(s0)
ffffffc080201de4: 13 f5 f5 03  	andi	a0, a1, 63
ffffffc080201de8: 13 65 05 08  	ori	a0, a0, 128
ffffffc080201dec: 23 07 a4 fe  	sb	a0, -18(s0)
ffffffc080201df0: 0d 45	li	a0, 3
ffffffc080201df2: 3d a8	j	0xffffffc080201e30 <.LBB17_3+0x184>
ffffffc080201df4: 13 95 05 02  	slli	a0, a1, 32
ffffffc080201df8: 01 91	srli	a0, a0, 32
ffffffc080201dfa: 13 16 b5 02  	slli	a2, a0, 43
ffffffc080201dfe: 75 92	srli	a2, a2, 61
ffffffc080201e00: 13 66 06 0f  	ori	a2, a2, 240
ffffffc080201e04: 23 06 c4 fe  	sb	a2, -20(s0)
ffffffc080201e08: 13 16 e5 02  	slli	a2, a0, 46
ffffffc080201e0c: 69 92	srli	a2, a2, 58
ffffffc080201e0e: 13 66 06 08  	ori	a2, a2, 128
ffffffc080201e12: a3 06 c4 fe  	sb	a2, -19(s0)
ffffffc080201e16: 52 15	slli	a0, a0, 52
ffffffc080201e18: 69 91	srli	a0, a0, 58
ffffffc080201e1a: 13 65 05 08  	ori	a0, a0, 128
ffffffc080201e1e: 23 07 a4 fe  	sb	a0, -18(s0)
ffffffc080201e22: 13 f5 f5 03  	andi	a0, a1, 63
ffffffc080201e26: 13 65 05 08  	ori	a0, a0, 128
ffffffc080201e2a: a3 07 a4 fe  	sb	a0, -17(s0)
ffffffc080201e2e: 11 45	li	a0, 4
ffffffc080201e30: 93 06 c4 fe  	addi	a3, s0, -20
ffffffc080201e34: 33 87 a6 00  	add	a4, a3, a0
ffffffc080201e38: 13 03 f0 0d  	li	t1, 223
ffffffc080201e3c: 13 08 00 0f  	li	a6, 240
ffffffc080201e40: b7 02 11 00  	lui	t0, 272
ffffffc080201e44: 85 48	li	a7, 1
ffffffc080201e46: 01 a8	j	0xffffffc080201e56 <.LBB17_3+0x1aa>
ffffffc080201e48: 85 06	addi	a3, a3, 1
ffffffc080201e4a: 81 45	li	a1, 0
ffffffc080201e4c: 01 46	li	a2, 0
ffffffc080201e4e: 73 00 00 00  	ecall	
ffffffc080201e52: 63 8f e6 04  	beq	a3, a4, 0xffffffc080201eb0 <.LBB17_3+0x204>
ffffffc080201e56: 83 85 06 00  	lb	a1, 0(a3)
ffffffc080201e5a: 13 f5 f5 0f  	andi	a0, a1, 255
ffffffc080201e5e: e3 d5 05 fe  	bgez	a1, 0xffffffc080201e48 <.LBB17_3+0x19c>
ffffffc080201e62: 03 c6 16 00  	lbu	a2, 1(a3)
ffffffc080201e66: 93 75 f5 01  	andi	a1, a0, 31
ffffffc080201e6a: 13 76 f6 03  	andi	a2, a2, 63
ffffffc080201e6e: 63 77 a3 02  	bgeu	t1, a0, 0xffffffc080201e9c <.LBB17_3+0x1f0>
ffffffc080201e72: 83 c7 26 00  	lbu	a5, 2(a3)
ffffffc080201e76: 1a 06	slli	a2, a2, 6
ffffffc080201e78: 93 f7 f7 03  	andi	a5, a5, 63
ffffffc080201e7c: 5d 8e	or	a2, a2, a5
ffffffc080201e7e: 63 64 05 03  	bltu	a0, a6, 0xffffffc080201ea6 <.LBB17_3+0x1fa>
ffffffc080201e82: 03 c5 36 00  	lbu	a0, 3(a3)
ffffffc080201e86: f6 15	slli	a1, a1, 61
ffffffc080201e88: ad 91	srli	a1, a1, 43
ffffffc080201e8a: 1a 06	slli	a2, a2, 6
ffffffc080201e8c: 13 75 f5 03  	andi	a0, a0, 63
ffffffc080201e90: 51 8d	or	a0, a0, a2
ffffffc080201e92: 4d 8d	or	a0, a0, a1
ffffffc080201e94: 63 0e 55 00  	beq	a0, t0, 0xffffffc080201eb0 <.LBB17_3+0x204>
ffffffc080201e98: 91 06	addi	a3, a3, 4
ffffffc080201e9a: 45 bf	j	0xffffffc080201e4a <.LBB17_3+0x19e>
ffffffc080201e9c: 89 06	addi	a3, a3, 2
ffffffc080201e9e: 13 95 65 00  	slli	a0, a1, 6
ffffffc080201ea2: 51 8d	or	a0, a0, a2
ffffffc080201ea4: 5d b7	j	0xffffffc080201e4a <.LBB17_3+0x19e>
ffffffc080201ea6: 8d 06	addi	a3, a3, 3
ffffffc080201ea8: 13 95 c5 00  	slli	a0, a1, 12
ffffffc080201eac: 51 8d	or	a0, a0, a2
ffffffc080201eae: 71 bf	j	0xffffffc080201e4a <.LBB17_3+0x19e>
ffffffc080201eb0: 01 45	li	a0, 0
ffffffc080201eb2: e2 60	ld	ra, 24(sp)
ffffffc080201eb4: 42 64	ld	s0, 16(sp)
ffffffc080201eb6: 05 61	addi	sp, sp, 32
ffffffc080201eb8: 82 80	ret
ffffffc080201eba: 5d 71	addi	sp, sp, -80
ffffffc080201ebc: 86 e4	sd	ra, 72(sp)
ffffffc080201ebe: a2 e0	sd	s0, 64(sp)
ffffffc080201ec0: 80 08	addi	s0, sp, 80
ffffffc080201ec2: 08 61	ld	a0, 0(a0)
ffffffc080201ec4: 90 75	ld	a2, 40(a1)
ffffffc080201ec6: 94 71	ld	a3, 32(a1)
ffffffc080201ec8: 23 3c a4 fa  	sd	a0, -72(s0)
ffffffc080201ecc: 23 34 c4 fe  	sd	a2, -24(s0)
ffffffc080201ed0: 23 30 d4 fe  	sd	a3, -32(s0)
ffffffc080201ed4: 88 6d	ld	a0, 24(a1)
ffffffc080201ed6: 90 69	ld	a2, 16(a1)
ffffffc080201ed8: 94 65	ld	a3, 8(a1)
ffffffc080201eda: 8c 61	ld	a1, 0(a1)
ffffffc080201edc: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc080201ee0: 23 38 c4 fc  	sd	a2, -48(s0)
ffffffc080201ee4: 23 34 d4 fc  	sd	a3, -56(s0)
ffffffc080201ee8: 23 30 b4 fc  	sd	a1, -64(s0)

ffffffc080201eec <.LBB21_1>:
ffffffc080201eec: 97 15 00 00  	auipc	a1, 1
ffffffc080201ef0: 93 85 c5 34  	addi	a1, a1, 844
ffffffc080201ef4: 13 05 84 fb  	addi	a0, s0, -72
ffffffc080201ef8: 13 06 04 fc  	addi	a2, s0, -64
ffffffc080201efc: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080201f00: e7 80 e0 54  	jalr	1358(ra)
ffffffc080201f04: a6 60	ld	ra, 72(sp)
ffffffc080201f06: 06 64	ld	s0, 64(sp)
ffffffc080201f08: 61 61	addi	sp, sp, 80
ffffffc080201f0a: 82 80	ret

ffffffc080201f0c <fake_main>:
ffffffc080201f0c: 41 11	addi	sp, sp, -16
ffffffc080201f0e: 06 e4	sd	ra, 8(sp)
ffffffc080201f10: 22 e0	sd	s0, 0(sp)
ffffffc080201f12: 00 08	addi	s0, sp, 16
ffffffc080201f14: 7d 55	li	a0, -1
ffffffc080201f16: 1a 15	slli	a0, a0, 38
ffffffc080201f18: 2a 91	add	sp, sp, a0

ffffffc080201f1a <.Lpcrel_hi2>:
ffffffc080201f1a: 97 02 00 00  	auipc	t0, 0
ffffffc080201f1e: 93 82 42 01  	addi	t0, t0, 20
ffffffc080201f22: aa 92	add	t0, t0, a0
ffffffc080201f24: 82 82	jr	t0
ffffffc080201f26: a2 60	ld	ra, 8(sp)
ffffffc080201f28: 02 64	ld	s0, 0(sp)
ffffffc080201f2a: 41 01	addi	sp, sp, 16
ffffffc080201f2c: 82 80	ret

ffffffc080201f2e <rust_main>:
ffffffc080201f2e: 35 71	addi	sp, sp, -160
ffffffc080201f30: 06 ed	sd	ra, 152(sp)
ffffffc080201f32: 22 e9	sd	s0, 144(sp)
ffffffc080201f34: 26 e5	sd	s1, 136(sp)
ffffffc080201f36: 4a e1	sd	s2, 128(sp)
ffffffc080201f38: ce fc	sd	s3, 120(sp)
ffffffc080201f3a: 00 11	addi	s0, sp, 160

ffffffc080201f3c <.LBB23_1>:
ffffffc080201f3c: 17 15 00 00  	auipc	a0, 1
ffffffc080201f40: 13 05 c5 4f  	addi	a0, a0, 1276
ffffffc080201f44: 23 34 a4 fa  	sd	a0, -88(s0)
ffffffc080201f48: 05 49	li	s2, 1
ffffffc080201f4a: 23 38 24 fb  	sd	s2, -80(s0)
ffffffc080201f4e: 23 3c 04 fa  	sd	zero, -72(s0)

ffffffc080201f52 <.LBB23_2>:
ffffffc080201f52: 97 14 00 00  	auipc	s1, 1
ffffffc080201f56: 93 84 e4 39  	addi	s1, s1, 926
ffffffc080201f5a: 23 34 94 fc  	sd	s1, -56(s0)
ffffffc080201f5e: 23 38 04 fc  	sd	zero, -48(s0)
ffffffc080201f62: 13 05 84 fa  	addi	a0, s0, -88
ffffffc080201f66: 97 00 00 00  	auipc	ra, 0
ffffffc080201f6a: e7 80 20 d1  	jalr	-750(ra)

ffffffc080201f6e <.LBB23_3>:
ffffffc080201f6e: 17 15 00 00  	auipc	a0, 1
ffffffc080201f72: 13 05 25 4f  	addi	a0, a0, 1266
ffffffc080201f76: 23 34 a4 fa  	sd	a0, -88(s0)
ffffffc080201f7a: 23 38 24 fb  	sd	s2, -80(s0)
ffffffc080201f7e: 23 3c 04 fa  	sd	zero, -72(s0)
ffffffc080201f82: 23 34 94 fc  	sd	s1, -56(s0)
ffffffc080201f86: 23 38 04 fc  	sd	zero, -48(s0)
ffffffc080201f8a: 13 05 84 fa  	addi	a0, s0, -88
ffffffc080201f8e: 97 00 00 00  	auipc	ra, 0
ffffffc080201f92: e7 80 a0 ce  	jalr	-790(ra)

ffffffc080201f96 <.LBB23_4>:
ffffffc080201f96: 17 15 00 00  	auipc	a0, 1
ffffffc080201f9a: 13 05 25 52  	addi	a0, a0, 1314
ffffffc080201f9e: 23 34 a4 f6  	sd	a0, -152(s0)

ffffffc080201fa2 <.LBB23_5>:
ffffffc080201fa2: 17 f5 ff ff  	auipc	a0, 1048575
ffffffc080201fa6: 13 05 c5 44  	addi	a0, a0, 1100
ffffffc080201faa: 23 38 a4 f6  	sd	a0, -144(s0)

ffffffc080201fae <.LBB23_6>:
ffffffc080201fae: 17 15 00 00  	auipc	a0, 1
ffffffc080201fb2: 13 05 a5 4e  	addi	a0, a0, 1258
ffffffc080201fb6: 23 34 a4 fa  	sd	a0, -88(s0)
ffffffc080201fba: 09 45	li	a0, 2
ffffffc080201fbc: 23 38 a4 fa  	sd	a0, -80(s0)
ffffffc080201fc0: 23 3c 04 fa  	sd	zero, -72(s0)
ffffffc080201fc4: 13 05 84 f6  	addi	a0, s0, -152
ffffffc080201fc8: 23 34 a4 fc  	sd	a0, -56(s0)
ffffffc080201fcc: 23 38 24 fd  	sd	s2, -48(s0)
ffffffc080201fd0: 13 05 84 fa  	addi	a0, s0, -88
ffffffc080201fd4: 93 09 84 fa  	addi	s3, s0, -88
ffffffc080201fd8: 97 00 00 00  	auipc	ra, 0
ffffffc080201fdc: e7 80 00 ca  	jalr	-864(ra)

ffffffc080201fe0 <.LBB23_7>:
ffffffc080201fe0: 17 15 00 00  	auipc	a0, 1
ffffffc080201fe4: 13 05 05 54  	addi	a0, a0, 1344
ffffffc080201fe8: 23 34 a4 fa  	sd	a0, -88(s0)
ffffffc080201fec: 23 38 24 fb  	sd	s2, -80(s0)
ffffffc080201ff0: 23 3c 04 fa  	sd	zero, -72(s0)
ffffffc080201ff4: 23 34 94 fc  	sd	s1, -56(s0)
ffffffc080201ff8: 23 38 04 fc  	sd	zero, -48(s0)
ffffffc080201ffc: 23 3c 34 f9  	sd	s3, -104(s0)

ffffffc080202000 <.LBB23_8>:
ffffffc080202000: 17 f5 ff ff  	auipc	a0, 1048575
ffffffc080202004: 13 05 a5 60  	addi	a0, a0, 1546
ffffffc080202008: 23 30 a4 fa  	sd	a0, -96(s0)

ffffffc08020200c <.LBB23_9>:
ffffffc08020200c: 17 15 00 00  	auipc	a0, 1
ffffffc080202010: 13 05 c5 4d  	addi	a0, a0, 1244
ffffffc080202014: 23 34 a4 f6  	sd	a0, -152(s0)
ffffffc080202018: 23 38 24 f7  	sd	s2, -144(s0)
ffffffc08020201c: 23 3c 04 f6  	sd	zero, -136(s0)
ffffffc080202020: 13 05 84 f9  	addi	a0, s0, -104
ffffffc080202024: 23 34 a4 f8  	sd	a0, -120(s0)
ffffffc080202028: 23 38 24 f9  	sd	s2, -112(s0)

ffffffc08020202c <.LBB23_10>:
ffffffc08020202c: 97 15 00 00  	auipc	a1, 1
ffffffc080202030: 93 85 45 52  	addi	a1, a1, 1316
ffffffc080202034: 13 05 84 f6  	addi	a0, s0, -152
ffffffc080202038: 97 00 00 00  	auipc	ra, 0
ffffffc08020203c: e7 80 40 af  	jalr	-1292(ra)
ffffffc080202040: 00 00	unimp	

ffffffc080202042 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb1ae196a46063bdb>:
ffffffc080202042: 39 71	addi	sp, sp, -64
ffffffc080202044: 06 fc	sd	ra, 56(sp)
ffffffc080202046: 22 f8	sd	s0, 48(sp)
ffffffc080202048: 80 00	addi	s0, sp, 64
ffffffc08020204a: 10 61	ld	a2, 0(a0)
ffffffc08020204c: 08 76	ld	a0, 40(a2)
ffffffc08020204e: 23 34 a4 fe  	sd	a0, -24(s0)
ffffffc080202052: 08 72	ld	a0, 32(a2)
ffffffc080202054: 23 30 a4 fe  	sd	a0, -32(s0)
ffffffc080202058: 08 6e	ld	a0, 24(a2)
ffffffc08020205a: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc08020205e: 08 6a	ld	a0, 16(a2)
ffffffc080202060: 23 38 a4 fc  	sd	a0, -48(s0)
ffffffc080202064: 14 66	ld	a3, 8(a2)
ffffffc080202066: 88 71	ld	a0, 32(a1)
ffffffc080202068: 23 34 d4 fc  	sd	a3, -56(s0)
ffffffc08020206c: 10 62	ld	a2, 0(a2)
ffffffc08020206e: 8c 75	ld	a1, 40(a1)
ffffffc080202070: 23 30 c4 fc  	sd	a2, -64(s0)
ffffffc080202074: 13 06 04 fc  	addi	a2, s0, -64
ffffffc080202078: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc08020207c: e7 80 20 3d  	jalr	978(ra)
ffffffc080202080: e2 70	ld	ra, 56(sp)
ffffffc080202082: 42 74	ld	s0, 48(sp)
ffffffc080202084: 21 61	addi	sp, sp, 64
ffffffc080202086: 82 80	ret

Disassembly of section .plt:

ffffffc080202090 <.plt>:
ffffffc080202090: 97 33 00 00  	auipc	t2, 3
ffffffc080202094: 33 03 c3 41  	sub	t1, t1, t3
ffffffc080202098: 03 be 03 f9  	ld	t3, -112(t2)
ffffffc08020209c: 13 03 43 fd  	addi	t1, t1, -44
ffffffc0802020a0: 93 82 03 f9  	addi	t0, t2, -112
ffffffc0802020a4: 13 53 13 00  	srli	t1, t1, 1
ffffffc0802020a8: 83 b2 82 00  	ld	t0, 8(t0)
ffffffc0802020ac: 67 00 0e 00  	jr	t3
ffffffc0802020b0: 17 3e 00 00  	auipc	t3, 3
ffffffc0802020b4: 03 3e 0e f8  	ld	t3, -128(t3)
ffffffc0802020b8: 67 03 0e 00  	jalr	t1, t3
ffffffc0802020bc: 13 00 00 00  	nop
ffffffc0802020c0: 17 3e 00 00  	auipc	t3, 3
ffffffc0802020c4: 03 3e 8e f7  	ld	t3, -136(t3)
ffffffc0802020c8: 67 03 0e 00  	jalr	t1, t3
ffffffc0802020cc: 13 00 00 00  	nop
ffffffc0802020d0: 17 3e 00 00  	auipc	t3, 3
ffffffc0802020d4: 03 3e 0e f7  	ld	t3, -144(t3)
ffffffc0802020d8: 67 03 0e 00  	jalr	t1, t3
ffffffc0802020dc: 13 00 00 00  	nop
ffffffc0802020e0: 17 3e 00 00  	auipc	t3, 3
ffffffc0802020e4: 03 3e 8e f6  	ld	t3, -152(t3)
ffffffc0802020e8: 67 03 0e 00  	jalr	t1, t3
ffffffc0802020ec: 13 00 00 00  	nop
ffffffc0802020f0: 17 3e 00 00  	auipc	t3, 3
ffffffc0802020f4: 03 3e 0e f6  	ld	t3, -160(t3)
ffffffc0802020f8: 67 03 0e 00  	jalr	t1, t3
ffffffc0802020fc: 13 00 00 00  	nop
ffffffc080202100: 17 3e 00 00  	auipc	t3, 3
ffffffc080202104: 03 3e 8e f5  	ld	t3, -168(t3)
ffffffc080202108: 67 03 0e 00  	jalr	t1, t3
ffffffc08020210c: 13 00 00 00  	nop
