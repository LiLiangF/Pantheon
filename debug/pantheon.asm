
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
ffffffc080200036: e7 80 80 75  	jalr	1880(ra)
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
ffffffc08020101e: 11 ed	bnez	a0, 0xffffffc08020103a <.LBB0_6+0x12>

ffffffc080201020 <.LBB0_5>:
ffffffc080201020: 17 25 00 00  	auipc	a0, 2
ffffffc080201024: 13 05 05 52  	addi	a0, a0, 1312

ffffffc080201028 <.LBB0_6>:
ffffffc080201028: 97 25 00 00  	auipc	a1, 2
ffffffc08020102c: 93 85 85 04  	addi	a1, a1, 72
ffffffc080201030: 97 10 00 00  	auipc	ra, 1
ffffffc080201034: e7 80 c0 fd  	jalr	-36(ra)
ffffffc080201038: 00 00	unimp	
ffffffc08020103a: 23 34 a4 fa  	sd	a0, -88(s0)
ffffffc08020103e: 13 05 04 f9  	addi	a0, s0, -112
ffffffc080201042: 23 30 a4 f6  	sd	a0, -160(s0)

ffffffc080201046 <.LBB0_7>:
ffffffc080201046: 17 15 00 00  	auipc	a0, 1
ffffffc08020104a: 13 05 85 fa  	addi	a0, a0, -88
ffffffc08020104e: 23 34 a4 f6  	sd	a0, -152(s0)
ffffffc080201052: 13 05 44 fa  	addi	a0, s0, -92
ffffffc080201056: 23 38 a4 f6  	sd	a0, -144(s0)

ffffffc08020105a <.LBB0_8>:
ffffffc08020105a: 17 15 00 00  	auipc	a0, 1
ffffffc08020105e: 13 05 45 86  	addi	a0, a0, -1948
ffffffc080201062: 23 3c a4 f6  	sd	a0, -136(s0)
ffffffc080201066: 13 05 84 fa  	addi	a0, s0, -88
ffffffc08020106a: 23 30 a4 f8  	sd	a0, -128(s0)

ffffffc08020106e <.LBB0_9>:
ffffffc08020106e: 17 15 00 00  	auipc	a0, 1
ffffffc080201072: 13 05 25 32  	addi	a0, a0, 802
ffffffc080201076: 23 34 a4 f8  	sd	a0, -120(s0)
ffffffc08020107a: 13 05 84 fe  	addi	a0, s0, -24
ffffffc08020107e: 23 38 a4 fa  	sd	a0, -80(s0)

ffffffc080201082 <.LBB0_10>:
ffffffc080201082: 17 25 00 00  	auipc	a0, 2
ffffffc080201086: 13 05 e5 fa  	addi	a0, a0, -82
ffffffc08020108a: 23 3c a4 fa  	sd	a0, -72(s0)
ffffffc08020108e: 11 45	li	a0, 4
ffffffc080201090: 23 30 a4 fc  	sd	a0, -64(s0)
ffffffc080201094: 23 34 04 fc  	sd	zero, -56(s0)
ffffffc080201098: 13 05 04 f6  	addi	a0, s0, -160
ffffffc08020109c: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc0802010a0: 0d 45	li	a0, 3
ffffffc0802010a2: 23 30 a4 fe  	sd	a0, -32(s0)

ffffffc0802010a6 <.LBB0_11>:
ffffffc0802010a6: 97 25 00 00  	auipc	a1, 2
ffffffc0802010aa: 93 85 a5 62  	addi	a1, a1, 1578
ffffffc0802010ae: 13 05 04 fb  	addi	a0, s0, -80
ffffffc0802010b2: 13 06 84 fb  	addi	a2, s0, -72
ffffffc0802010b6: 97 10 00 00  	auipc	ra, 1
ffffffc0802010ba: e7 80 80 8c  	jalr	-1848(ra)
ffffffc0802010be: 05 c5	beqz	a0, 0xffffffc0802010e6 <.LBB0_14+0x16>

ffffffc0802010c0 <.LBB0_12>:
ffffffc0802010c0: 17 25 00 00  	auipc	a0, 2
ffffffc0802010c4: 13 05 05 64  	addi	a0, a0, 1600

ffffffc0802010c8 <.LBB0_13>:
ffffffc0802010c8: 17 26 00 00  	auipc	a2, 2
ffffffc0802010cc: 13 06 86 66  	addi	a2, a2, 1640

ffffffc0802010d0 <.LBB0_14>:
ffffffc0802010d0: 97 26 00 00  	auipc	a3, 2
ffffffc0802010d4: 93 86 06 6a  	addi	a3, a3, 1696
ffffffc0802010d8: 93 05 84 fe  	addi	a1, s0, -24
ffffffc0802010dc: 97 10 00 00  	auipc	ra, 1
ffffffc0802010e0: e7 80 00 fb  	jalr	-80(ra)
ffffffc0802010e4: 00 00	unimp	
ffffffc0802010e6: 97 10 00 00  	auipc	ra, 1
ffffffc0802010ea: e7 80 c0 01  	jalr	28(ra)
ffffffc0802010ee: 00 00	unimp	
ffffffc0802010f0: 15 71	addi	sp, sp, -224
ffffffc0802010f2: 86 ed	sd	ra, 216(sp)
ffffffc0802010f4: a2 e9	sd	s0, 208(sp)
ffffffc0802010f6: a6 e5	sd	s1, 200(sp)
ffffffc0802010f8: ca e1	sd	s2, 192(sp)
ffffffc0802010fa: 4e fd	sd	s3, 184(sp)
ffffffc0802010fc: 52 f9	sd	s4, 176(sp)
ffffffc0802010fe: 56 f5	sd	s5, 168(sp)
ffffffc080201100: 5a f1	sd	s6, 160(sp)
ffffffc080201102: 5e ed	sd	s7, 152(sp)
ffffffc080201104: 62 e9	sd	s8, 144(sp)
ffffffc080201106: 66 e5	sd	s9, 136(sp)
ffffffc080201108: 6a e1	sd	s10, 128(sp)
ffffffc08020110a: ee fc	sd	s11, 120(sp)
ffffffc08020110c: 80 11	addi	s0, sp, 224
ffffffc08020110e: 32 8c	mv	s8, a2
ffffffc080201110: ae 84	mv	s1, a1
ffffffc080201112: 01 4d	li	s10, 0
ffffffc080201114: 23 34 04 f4  	sd	zero, -184(s0)
ffffffc080201118: 01 49	li	s2, 0
ffffffc08020111a: 81 49	li	s3, 0

ffffffc08020111c <.LBB1_42>:
ffffffc08020111c: 97 45 00 00  	auipc	a1, 4
ffffffc080201120: 93 85 45 ee  	addi	a1, a1, -284
ffffffc080201124: 03 bb 05 00  	ld	s6, 0(a1)

ffffffc080201128 <.LBB1_43>:
ffffffc080201128: 97 45 00 00  	auipc	a1, 4
ffffffc08020112c: 93 85 05 ee  	addi	a1, a1, -288
ffffffc080201130: 83 bb 05 00  	ld	s7, 0(a1)

ffffffc080201134 <.LBB1_44>:
ffffffc080201134: 97 45 00 00  	auipc	a1, 4
ffffffc080201138: 93 85 c5 ed  	addi	a1, a1, -292
ffffffc08020113c: 83 bc 05 00  	ld	s9, 0(a1)
ffffffc080201140: 23 38 04 f4  	sd	zero, -176(s0)
ffffffc080201144: 23 3c c4 f4  	sd	a2, -168(s0)
ffffffc080201148: 23 30 94 f6  	sd	s1, -160(s0)
ffffffc08020114c: 23 34 c4 f6  	sd	a2, -152(s0)
ffffffc080201150: 23 38 04 f6  	sd	zero, -144(s0)
ffffffc080201154: 23 3c c4 f6  	sd	a2, -136(s0)
ffffffc080201158: 85 45	li	a1, 1
ffffffc08020115a: 23 30 b4 f8  	sd	a1, -128(s0)
ffffffc08020115e: 95 45	li	a1, 5
ffffffc080201160: 86 15	slli	a1, a1, 33
ffffffc080201162: a9 05	addi	a1, a1, 10
ffffffc080201164: 23 34 b4 f8  	sd	a1, -120(s0)
ffffffc080201168: 0c 69	ld	a1, 16(a0)
ffffffc08020116a: 23 30 b4 f4  	sd	a1, -192(s0)
ffffffc08020116e: 0c 61	ld	a1, 0(a0)
ffffffc080201170: 23 3c b4 f2  	sd	a1, -200(s0)
ffffffc080201174: 08 65	ld	a0, 8(a0)
ffffffc080201176: 23 38 a4 f2  	sd	a0, -208(s0)

ffffffc08020117a <.LBB1_45>:
ffffffc08020117a: 17 25 00 00  	auipc	a0, 2
ffffffc08020117e: 13 05 65 fd  	addi	a0, a0, -42
ffffffc080201182: 23 34 a4 f2  	sd	a0, -216(s0)
ffffffc080201186: 29 4a	li	s4, 10
ffffffc080201188: 2d a0	j	0xffffffc0802011b2 <.LBB1_45+0x38>
ffffffc08020118a: 33 05 b6 00  	add	a0, a2, a1
ffffffc08020118e: 03 45 f5 ff  	lbu	a0, -1(a0)
ffffffc080201192: 59 15	addi	a0, a0, -10
ffffffc080201194: 13 35 15 00  	seqz	a0, a0
ffffffc080201198: 83 36 04 f4  	ld	a3, -192(s0)
ffffffc08020119c: 23 80 a6 00  	sb	a0, 0(a3)
ffffffc0802011a0: 03 35 04 f3  	ld	a0, -208(s0)
ffffffc0802011a4: 14 6d	ld	a3, 24(a0)
ffffffc0802011a6: 03 35 84 f3  	ld	a0, -200(s0)
ffffffc0802011aa: 82 96	jalr	a3
ffffffc0802011ac: 6e 8d	mv	s10, s11
ffffffc0802011ae: 63 13 05 14  	bnez	a0, 0xffffffc0802012f4 <.LBB1_45+0x17a>
ffffffc0802011b2: 13 f5 f9 0f  	andi	a0, s3, 255
ffffffc0802011b6: 63 1d 05 12  	bnez	a0, 0xffffffc0802012f0 <.LBB1_45+0x176>
ffffffc0802011ba: 63 75 2c 01  	bgeu	s8, s2, 0xffffffc0802011c4 <.LBB1_45+0x4a>
ffffffc0802011be: d5 a0	j	0xffffffc0802012a2 <.LBB1_45+0x128>
ffffffc0802011c0: 63 61 2c 0f  	bltu	s8, s2, 0xffffffc0802012a2 <.LBB1_45+0x128>
ffffffc0802011c4: b3 05 2c 41  	sub	a1, s8, s2
ffffffc0802011c8: 33 86 24 01  	add	a2, s1, s2
ffffffc0802011cc: 41 45	li	a0, 16
ffffffc0802011ce: 63 ff a5 00  	bgeu	a1, a0, 0xffffffc0802011ec <.LBB1_45+0x72>
ffffffc0802011d2: 63 07 89 0d  	beq	s2, s8, 0xffffffc0802012a0 <.LBB1_45+0x126>
ffffffc0802011d6: 81 46	li	a3, 0
ffffffc0802011d8: 33 05 d6 00  	add	a0, a2, a3
ffffffc0802011dc: 03 45 05 00  	lbu	a0, 0(a0)
ffffffc0802011e0: 63 0b 45 09  	beq	a0, s4, 0xffffffc080201276 <.LBB1_45+0xfc>
ffffffc0802011e4: 85 06	addi	a3, a3, 1
ffffffc0802011e6: e3 99 d5 fe  	bne	a1, a3, 0xffffffc0802011d8 <.LBB1_45+0x5e>
ffffffc0802011ea: 5d a8	j	0xffffffc0802012a0 <.LBB1_45+0x126>
ffffffc0802011ec: 13 05 76 00  	addi	a0, a2, 7
ffffffc0802011f0: 61 99	andi	a0, a0, -8
ffffffc0802011f2: 63 1e c5 04  	bne	a0, a2, 0xffffffc08020124e <.LBB1_45+0xd4>
ffffffc0802011f6: 01 45	li	a0, 0
ffffffc0802011f8: 93 86 05 ff  	addi	a3, a1, -16
ffffffc0802011fc: 26 88	mv	a6, s1
ffffffc0802011fe: 33 07 a6 00  	add	a4, a2, a0
ffffffc080201202: 1c 63	ld	a5, 0(a4)
ffffffc080201204: 93 c4 f7 ff  	not	s1, a5
ffffffc080201208: b3 c7 97 01  	xor	a5, a5, s9
ffffffc08020120c: da 97	add	a5, a5, s6
ffffffc08020120e: b3 f4 74 01  	and	s1, s1, s7
ffffffc080201212: e5 8f	and	a5, a5, s1
ffffffc080201214: 91 ef	bnez	a5, 0xffffffc080201230 <.LBB1_45+0xb6>
ffffffc080201216: 18 67	ld	a4, 8(a4)
ffffffc080201218: 93 47 f7 ff  	not	a5, a4
ffffffc08020121c: 33 47 97 01  	xor	a4, a4, s9
ffffffc080201220: 5a 97	add	a4, a4, s6
ffffffc080201222: b3 f7 77 01  	and	a5, a5, s7
ffffffc080201226: 7d 8f	and	a4, a4, a5
ffffffc080201228: 01 e7	bnez	a4, 0xffffffc080201230 <.LBB1_45+0xb6>
ffffffc08020122a: 41 05	addi	a0, a0, 16
ffffffc08020122c: e3 f9 a6 fc  	bgeu	a3, a0, 0xffffffc0802011fe <.LBB1_45+0x84>
ffffffc080201230: 63 e2 a5 0e  	bltu	a1, a0, 0xffffffc080201314 <.LBB1_45+0x19a>
ffffffc080201234: c2 84	mv	s1, a6
ffffffc080201236: 63 85 a5 06  	beq	a1, a0, 0xffffffc0802012a0 <.LBB1_45+0x126>
ffffffc08020123a: b3 06 a6 00  	add	a3, a2, a0
ffffffc08020123e: 83 c6 06 00  	lbu	a3, 0(a3)
ffffffc080201242: 63 89 46 03  	beq	a3, s4, 0xffffffc080201274 <.LBB1_45+0xfa>
ffffffc080201246: 05 05	addi	a0, a0, 1
ffffffc080201248: e3 99 a5 fe  	bne	a1, a0, 0xffffffc08020123a <.LBB1_45+0xc0>
ffffffc08020124c: 91 a8	j	0xffffffc0802012a0 <.LBB1_45+0x126>
ffffffc08020124e: 11 8d	sub	a0, a0, a2
ffffffc080201250: 63 63 b5 00  	bltu	a0, a1, 0xffffffc080201256 <.LBB1_45+0xdc>
ffffffc080201254: 2e 85	mv	a0, a1
ffffffc080201256: 81 46	li	a3, 0
ffffffc080201258: 33 07 d6 00  	add	a4, a2, a3
ffffffc08020125c: 03 47 07 00  	lbu	a4, 0(a4)
ffffffc080201260: 63 0b 47 01  	beq	a4, s4, 0xffffffc080201276 <.LBB1_45+0xfc>
ffffffc080201264: 85 06	addi	a3, a3, 1
ffffffc080201266: e3 19 d5 fe  	bne	a0, a3, 0xffffffc080201258 <.LBB1_45+0xde>
ffffffc08020126a: 93 86 05 ff  	addi	a3, a1, -16
ffffffc08020126e: e3 f7 a6 f8  	bgeu	a3, a0, 0xffffffc0802011fc <.LBB1_45+0x82>
ffffffc080201272: d1 b7	j	0xffffffc080201236 <.LBB1_45+0xbc>
ffffffc080201274: aa 86	mv	a3, a0
ffffffc080201276: 33 85 26 01  	add	a0, a3, s2
ffffffc08020127a: 13 09 15 00  	addi	s2, a0, 1
ffffffc08020127e: 93 35 19 00  	seqz	a1, s2
ffffffc080201282: 33 36 2c 01  	sltu	a2, s8, s2
ffffffc080201286: d1 8d	or	a1, a1, a2
ffffffc080201288: 85 fd	bnez	a1, 0xffffffc0802011c0 <.LBB1_45+0x46>
ffffffc08020128a: 26 95	add	a0, a0, s1
ffffffc08020128c: 03 45 05 00  	lbu	a0, 0(a0)
ffffffc080201290: 83 45 c4 f8  	lbu	a1, -116(s0)
ffffffc080201294: e3 16 b5 f2  	bne	a0, a1, 0xffffffc0802011c0 <.LBB1_45+0x46>
ffffffc080201298: 81 49	li	s3, 0
ffffffc08020129a: ca 8d	mv	s11, s2
ffffffc08020129c: ca 8a	mv	s5, s2
ffffffc08020129e: 15 a0	j	0xffffffc0802012c2 <.LBB1_45+0x148>
ffffffc0802012a0: 62 89	mv	s2, s8
ffffffc0802012a2: 03 45 84 f4  	lbu	a0, -184(s0)
ffffffc0802012a6: 33 35 a0 00  	snez	a0, a0
ffffffc0802012aa: b3 45 8d 01  	xor	a1, s10, s8
ffffffc0802012ae: 93 b5 15 00  	seqz	a1, a1
ffffffc0802012b2: 4d 8d	or	a0, a0, a1
ffffffc0802012b4: 85 45	li	a1, 1
ffffffc0802012b6: 23 34 b4 f4  	sd	a1, -184(s0)
ffffffc0802012ba: ea 8d	mv	s11, s10
ffffffc0802012bc: 85 49	li	s3, 1
ffffffc0802012be: e2 8a	mv	s5, s8
ffffffc0802012c0: 05 e9	bnez	a0, 0xffffffc0802012f0 <.LBB1_45+0x176>
ffffffc0802012c2: 03 35 04 f4  	ld	a0, -192(s0)
ffffffc0802012c6: 03 45 05 00  	lbu	a0, 0(a0)
ffffffc0802012ca: 19 c9	beqz	a0, 0xffffffc0802012e0 <.LBB1_45+0x166>
ffffffc0802012cc: 03 35 04 f3  	ld	a0, -208(s0)
ffffffc0802012d0: 14 6d	ld	a3, 24(a0)
ffffffc0802012d2: 11 46	li	a2, 4
ffffffc0802012d4: 03 35 84 f3  	ld	a0, -200(s0)
ffffffc0802012d8: 83 35 84 f2  	ld	a1, -216(s0)
ffffffc0802012dc: 82 96	jalr	a3
ffffffc0802012de: 19 e9	bnez	a0, 0xffffffc0802012f4 <.LBB1_45+0x17a>
ffffffc0802012e0: b3 85 a4 01  	add	a1, s1, s10
ffffffc0802012e4: 33 86 aa 41  	sub	a2, s5, s10
ffffffc0802012e8: e3 91 aa eb  	bne	s5, s10, 0xffffffc08020118a <.LBB1_45+0x10>
ffffffc0802012ec: 01 45	li	a0, 0
ffffffc0802012ee: 6d b5	j	0xffffffc080201198 <.LBB1_45+0x1e>
ffffffc0802012f0: 01 45	li	a0, 0
ffffffc0802012f2: 11 a0	j	0xffffffc0802012f6 <.LBB1_45+0x17c>
ffffffc0802012f4: 05 45	li	a0, 1
ffffffc0802012f6: ee 60	ld	ra, 216(sp)
ffffffc0802012f8: 4e 64	ld	s0, 208(sp)
ffffffc0802012fa: ae 64	ld	s1, 200(sp)
ffffffc0802012fc: 0e 69	ld	s2, 192(sp)
ffffffc0802012fe: ea 79	ld	s3, 184(sp)
ffffffc080201300: 4a 7a	ld	s4, 176(sp)
ffffffc080201302: aa 7a	ld	s5, 168(sp)
ffffffc080201304: 0a 7b	ld	s6, 160(sp)
ffffffc080201306: ea 6b	ld	s7, 152(sp)
ffffffc080201308: 4a 6c	ld	s8, 144(sp)
ffffffc08020130a: aa 6c	ld	s9, 136(sp)
ffffffc08020130c: 0a 6d	ld	s10, 128(sp)
ffffffc08020130e: e6 7d	ld	s11, 120(sp)
ffffffc080201310: 2d 61	addi	sp, sp, 224
ffffffc080201312: 82 80	ret
ffffffc080201314: 97 00 00 00  	auipc	ra, 0
ffffffc080201318: e7 80 40 5e  	jalr	1508(ra)
ffffffc08020131c: 00 00	unimp	
ffffffc08020131e: 01 11	addi	sp, sp, -32
ffffffc080201320: 06 ec	sd	ra, 24(sp)
ffffffc080201322: 22 e8	sd	s0, 16(sp)
ffffffc080201324: 00 10	addi	s0, sp, 32
ffffffc080201326: 1b 86 05 00  	sext.w	a2, a1
ffffffc08020132a: 93 06 00 08  	li	a3, 128
ffffffc08020132e: 23 26 04 fe  	sw	zero, -20(s0)
ffffffc080201332: 63 76 d6 00  	bgeu	a2, a3, 0xffffffc08020133e <.LBB1_45+0x1c4>
ffffffc080201336: 23 06 b4 fe  	sb	a1, -20(s0)
ffffffc08020133a: 05 46	li	a2, 1
ffffffc08020133c: 51 a8	j	0xffffffc0802013d0 <.LBB1_45+0x256>
ffffffc08020133e: 1b d6 b5 00  	srliw	a2, a1, 11
ffffffc080201342: 19 ee	bnez	a2, 0xffffffc080201360 <.LBB1_45+0x1e6>
ffffffc080201344: 13 d6 65 00  	srli	a2, a1, 6
ffffffc080201348: 13 66 06 0c  	ori	a2, a2, 192
ffffffc08020134c: 23 06 c4 fe  	sb	a2, -20(s0)
ffffffc080201350: 93 f5 f5 03  	andi	a1, a1, 63
ffffffc080201354: 93 e5 05 08  	ori	a1, a1, 128
ffffffc080201358: a3 06 b4 fe  	sb	a1, -19(s0)
ffffffc08020135c: 09 46	li	a2, 2
ffffffc08020135e: 8d a8	j	0xffffffc0802013d0 <.LBB1_45+0x256>
ffffffc080201360: 1b d6 05 01  	srliw	a2, a1, 16
ffffffc080201364: 05 ea	bnez	a2, 0xffffffc080201394 <.LBB1_45+0x21a>
ffffffc080201366: 13 96 05 02  	slli	a2, a1, 32
ffffffc08020136a: 01 92	srli	a2, a2, 32
ffffffc08020136c: 9b d6 c5 00  	srliw	a3, a1, 12
ffffffc080201370: 93 e6 06 0e  	ori	a3, a3, 224
ffffffc080201374: 23 06 d4 fe  	sb	a3, -20(s0)
ffffffc080201378: 52 16	slli	a2, a2, 52
ffffffc08020137a: 69 92	srli	a2, a2, 58
ffffffc08020137c: 13 66 06 08  	ori	a2, a2, 128
ffffffc080201380: a3 06 c4 fe  	sb	a2, -19(s0)
ffffffc080201384: 93 f5 f5 03  	andi	a1, a1, 63
ffffffc080201388: 93 e5 05 08  	ori	a1, a1, 128
ffffffc08020138c: 23 07 b4 fe  	sb	a1, -18(s0)
ffffffc080201390: 0d 46	li	a2, 3
ffffffc080201392: 3d a8	j	0xffffffc0802013d0 <.LBB1_45+0x256>
ffffffc080201394: 13 96 05 02  	slli	a2, a1, 32
ffffffc080201398: 01 92	srli	a2, a2, 32
ffffffc08020139a: 93 16 b6 02  	slli	a3, a2, 43
ffffffc08020139e: f5 92	srli	a3, a3, 61
ffffffc0802013a0: 93 e6 06 0f  	ori	a3, a3, 240
ffffffc0802013a4: 23 06 d4 fe  	sb	a3, -20(s0)
ffffffc0802013a8: 93 16 e6 02  	slli	a3, a2, 46
ffffffc0802013ac: e9 92	srli	a3, a3, 58
ffffffc0802013ae: 93 e6 06 08  	ori	a3, a3, 128
ffffffc0802013b2: a3 06 d4 fe  	sb	a3, -19(s0)
ffffffc0802013b6: 52 16	slli	a2, a2, 52
ffffffc0802013b8: 69 92	srli	a2, a2, 58
ffffffc0802013ba: 13 66 06 08  	ori	a2, a2, 128
ffffffc0802013be: 23 07 c4 fe  	sb	a2, -18(s0)
ffffffc0802013c2: 93 f5 f5 03  	andi	a1, a1, 63
ffffffc0802013c6: 93 e5 05 08  	ori	a1, a1, 128
ffffffc0802013ca: a3 07 b4 fe  	sb	a1, -17(s0)
ffffffc0802013ce: 11 46	li	a2, 4
ffffffc0802013d0: 93 05 c4 fe  	addi	a1, s0, -20
ffffffc0802013d4: 97 00 00 00  	auipc	ra, 0
ffffffc0802013d8: e7 80 c0 d1  	jalr	-740(ra)
ffffffc0802013dc: e2 60	ld	ra, 24(sp)
ffffffc0802013de: 42 64	ld	s0, 16(sp)
ffffffc0802013e0: 05 61	addi	sp, sp, 32
ffffffc0802013e2: 82 80	ret
ffffffc0802013e4: 5d 71	addi	sp, sp, -80
ffffffc0802013e6: 86 e4	sd	ra, 72(sp)
ffffffc0802013e8: a2 e0	sd	s0, 64(sp)
ffffffc0802013ea: 80 08	addi	s0, sp, 80
ffffffc0802013ec: 90 75	ld	a2, 40(a1)
ffffffc0802013ee: 94 71	ld	a3, 32(a1)
ffffffc0802013f0: 23 3c a4 fa  	sd	a0, -72(s0)
ffffffc0802013f4: 23 34 c4 fe  	sd	a2, -24(s0)
ffffffc0802013f8: 23 30 d4 fe  	sd	a3, -32(s0)
ffffffc0802013fc: 88 6d	ld	a0, 24(a1)
ffffffc0802013fe: 90 69	ld	a2, 16(a1)
ffffffc080201400: 94 65	ld	a3, 8(a1)
ffffffc080201402: 8c 61	ld	a1, 0(a1)
ffffffc080201404: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc080201408: 23 38 c4 fc  	sd	a2, -48(s0)
ffffffc08020140c: 23 34 d4 fc  	sd	a3, -56(s0)
ffffffc080201410: 23 30 b4 fc  	sd	a1, -64(s0)

ffffffc080201414 <.LBB3_1>:
ffffffc080201414: 97 25 00 00  	auipc	a1, 2
ffffffc080201418: 93 85 45 d5  	addi	a1, a1, -684
ffffffc08020141c: 13 05 84 fb  	addi	a0, s0, -72
ffffffc080201420: 13 06 04 fc  	addi	a2, s0, -64
ffffffc080201424: 97 00 00 00  	auipc	ra, 0
ffffffc080201428: e7 80 a0 55  	jalr	1370(ra)
ffffffc08020142c: a6 60	ld	ra, 72(sp)
ffffffc08020142e: 06 64	ld	s0, 64(sp)
ffffffc080201430: 61 61	addi	sp, sp, 80
ffffffc080201432: 82 80	ret
ffffffc080201434: 41 11	addi	sp, sp, -16
ffffffc080201436: 06 e4	sd	ra, 8(sp)
ffffffc080201438: 22 e0	sd	s0, 0(sp)
ffffffc08020143a: 00 08	addi	s0, sp, 16
ffffffc08020143c: 08 61	ld	a0, 0(a0)
ffffffc08020143e: a2 60	ld	ra, 8(sp)
ffffffc080201440: 02 64	ld	s0, 0(sp)
ffffffc080201442: 41 01	addi	sp, sp, 16
ffffffc080201444: 17 03 00 00  	auipc	t1, 0
ffffffc080201448: 67 00 c3 ca  	jr	-852(t1)
ffffffc08020144c: 01 11	addi	sp, sp, -32
ffffffc08020144e: 06 ec	sd	ra, 24(sp)
ffffffc080201450: 22 e8	sd	s0, 16(sp)
ffffffc080201452: 00 10	addi	s0, sp, 32
ffffffc080201454: 08 61	ld	a0, 0(a0)
ffffffc080201456: 1b 86 05 00  	sext.w	a2, a1
ffffffc08020145a: 93 06 00 08  	li	a3, 128
ffffffc08020145e: 23 26 04 fe  	sw	zero, -20(s0)
ffffffc080201462: 63 76 d6 00  	bgeu	a2, a3, 0xffffffc08020146e <.LBB3_1+0x5a>
ffffffc080201466: 23 06 b4 fe  	sb	a1, -20(s0)
ffffffc08020146a: 05 46	li	a2, 1
ffffffc08020146c: 51 a8	j	0xffffffc080201500 <.LBB3_1+0xec>
ffffffc08020146e: 1b d6 b5 00  	srliw	a2, a1, 11
ffffffc080201472: 19 ee	bnez	a2, 0xffffffc080201490 <.LBB3_1+0x7c>
ffffffc080201474: 13 d6 65 00  	srli	a2, a1, 6
ffffffc080201478: 13 66 06 0c  	ori	a2, a2, 192
ffffffc08020147c: 23 06 c4 fe  	sb	a2, -20(s0)
ffffffc080201480: 93 f5 f5 03  	andi	a1, a1, 63
ffffffc080201484: 93 e5 05 08  	ori	a1, a1, 128
ffffffc080201488: a3 06 b4 fe  	sb	a1, -19(s0)
ffffffc08020148c: 09 46	li	a2, 2
ffffffc08020148e: 8d a8	j	0xffffffc080201500 <.LBB3_1+0xec>
ffffffc080201490: 1b d6 05 01  	srliw	a2, a1, 16
ffffffc080201494: 05 ea	bnez	a2, 0xffffffc0802014c4 <.LBB3_1+0xb0>
ffffffc080201496: 13 96 05 02  	slli	a2, a1, 32
ffffffc08020149a: 01 92	srli	a2, a2, 32
ffffffc08020149c: 9b d6 c5 00  	srliw	a3, a1, 12
ffffffc0802014a0: 93 e6 06 0e  	ori	a3, a3, 224
ffffffc0802014a4: 23 06 d4 fe  	sb	a3, -20(s0)
ffffffc0802014a8: 52 16	slli	a2, a2, 52
ffffffc0802014aa: 69 92	srli	a2, a2, 58
ffffffc0802014ac: 13 66 06 08  	ori	a2, a2, 128
ffffffc0802014b0: a3 06 c4 fe  	sb	a2, -19(s0)
ffffffc0802014b4: 93 f5 f5 03  	andi	a1, a1, 63
ffffffc0802014b8: 93 e5 05 08  	ori	a1, a1, 128
ffffffc0802014bc: 23 07 b4 fe  	sb	a1, -18(s0)
ffffffc0802014c0: 0d 46	li	a2, 3
ffffffc0802014c2: 3d a8	j	0xffffffc080201500 <.LBB3_1+0xec>
ffffffc0802014c4: 13 96 05 02  	slli	a2, a1, 32
ffffffc0802014c8: 01 92	srli	a2, a2, 32
ffffffc0802014ca: 93 16 b6 02  	slli	a3, a2, 43
ffffffc0802014ce: f5 92	srli	a3, a3, 61
ffffffc0802014d0: 93 e6 06 0f  	ori	a3, a3, 240
ffffffc0802014d4: 23 06 d4 fe  	sb	a3, -20(s0)
ffffffc0802014d8: 93 16 e6 02  	slli	a3, a2, 46
ffffffc0802014dc: e9 92	srli	a3, a3, 58
ffffffc0802014de: 93 e6 06 08  	ori	a3, a3, 128
ffffffc0802014e2: a3 06 d4 fe  	sb	a3, -19(s0)
ffffffc0802014e6: 52 16	slli	a2, a2, 52
ffffffc0802014e8: 69 92	srli	a2, a2, 58
ffffffc0802014ea: 13 66 06 08  	ori	a2, a2, 128
ffffffc0802014ee: 23 07 c4 fe  	sb	a2, -18(s0)
ffffffc0802014f2: 93 f5 f5 03  	andi	a1, a1, 63
ffffffc0802014f6: 93 e5 05 08  	ori	a1, a1, 128
ffffffc0802014fa: a3 07 b4 fe  	sb	a1, -17(s0)
ffffffc0802014fe: 11 46	li	a2, 4
ffffffc080201500: 93 05 c4 fe  	addi	a1, s0, -20
ffffffc080201504: 97 00 00 00  	auipc	ra, 0
ffffffc080201508: e7 80 c0 be  	jalr	-1044(ra)
ffffffc08020150c: e2 60	ld	ra, 24(sp)
ffffffc08020150e: 42 64	ld	s0, 16(sp)
ffffffc080201510: 05 61	addi	sp, sp, 32
ffffffc080201512: 82 80	ret
ffffffc080201514: 5d 71	addi	sp, sp, -80
ffffffc080201516: 86 e4	sd	ra, 72(sp)
ffffffc080201518: a2 e0	sd	s0, 64(sp)
ffffffc08020151a: 80 08	addi	s0, sp, 80
ffffffc08020151c: 08 61	ld	a0, 0(a0)
ffffffc08020151e: 90 75	ld	a2, 40(a1)
ffffffc080201520: 94 71	ld	a3, 32(a1)
ffffffc080201522: 23 3c a4 fa  	sd	a0, -72(s0)
ffffffc080201526: 23 34 c4 fe  	sd	a2, -24(s0)
ffffffc08020152a: 23 30 d4 fe  	sd	a3, -32(s0)
ffffffc08020152e: 88 6d	ld	a0, 24(a1)
ffffffc080201530: 90 69	ld	a2, 16(a1)
ffffffc080201532: 94 65	ld	a3, 8(a1)
ffffffc080201534: 8c 61	ld	a1, 0(a1)
ffffffc080201536: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc08020153a: 23 38 c4 fc  	sd	a2, -48(s0)
ffffffc08020153e: 23 34 d4 fc  	sd	a3, -56(s0)
ffffffc080201542: 23 30 b4 fc  	sd	a1, -64(s0)

ffffffc080201546 <.LBB6_1>:
ffffffc080201546: 97 25 00 00  	auipc	a1, 2
ffffffc08020154a: 93 85 25 c2  	addi	a1, a1, -990
ffffffc08020154e: 13 05 84 fb  	addi	a0, s0, -72
ffffffc080201552: 13 06 04 fc  	addi	a2, s0, -64
ffffffc080201556: 97 00 00 00  	auipc	ra, 0
ffffffc08020155a: e7 80 80 42  	jalr	1064(ra)
ffffffc08020155e: a6 60	ld	ra, 72(sp)
ffffffc080201560: 06 64	ld	s0, 64(sp)
ffffffc080201562: 61 61	addi	sp, sp, 80
ffffffc080201564: 82 80	ret
ffffffc080201566: 41 11	addi	sp, sp, -16
ffffffc080201568: 06 e4	sd	ra, 8(sp)
ffffffc08020156a: 22 e0	sd	s0, 0(sp)
ffffffc08020156c: 00 08	addi	s0, sp, 16

ffffffc08020156e <.LBB7_1>:
ffffffc08020156e: 17 45 00 00  	auipc	a0, 4
ffffffc080201572: 13 05 a5 aa  	addi	a0, a0, -1366
ffffffc080201576: 08 61	ld	a0, 0(a0)
ffffffc080201578: a2 60	ld	ra, 8(sp)
ffffffc08020157a: 02 64	ld	s0, 0(sp)
ffffffc08020157c: 41 01	addi	sp, sp, 16
ffffffc08020157e: 82 80	ret

ffffffc080201580 <core::fmt::num::imp::fmt_u64::h7d364eecd25b6e87>:
ffffffc080201580: 35 71	addi	sp, sp, -160
ffffffc080201582: 06 ed	sd	ra, 152(sp)
ffffffc080201584: 22 e9	sd	s0, 144(sp)
ffffffc080201586: 26 e5	sd	s1, 136(sp)
ffffffc080201588: 4a e1	sd	s2, 128(sp)
ffffffc08020158a: ce fc	sd	s3, 120(sp)
ffffffc08020158c: d2 f8	sd	s4, 112(sp)
ffffffc08020158e: d6 f4	sd	s5, 104(sp)
ffffffc080201590: da f0	sd	s6, 96(sp)
ffffffc080201592: de ec	sd	s7, 88(sp)
ffffffc080201594: e2 e8	sd	s8, 80(sp)
ffffffc080201596: e6 e4	sd	s9, 72(sp)
ffffffc080201598: ea e0	sd	s10, 64(sp)
ffffffc08020159a: 6e fc	sd	s11, 56(sp)
ffffffc08020159c: 00 11	addi	s0, sp, 160
ffffffc08020159e: b2 8b	mv	s7, a2
ffffffc0802015a0: 13 57 45 00  	srli	a4, a0, 4
ffffffc0802015a4: 93 06 70 02  	li	a3, 39
ffffffc0802015a8: 93 07 10 27  	li	a5, 625

ffffffc0802015ac <.LBB8_45>:
ffffffc0802015ac: 97 23 00 00  	auipc	t2, 2
ffffffc0802015b0: 93 83 c3 ad  	addi	t2, t2, -1316
ffffffc0802015b4: 63 72 f7 04  	bgeu	a4, a5, 0xffffffc0802015f8 <.LBB8_45+0x4c>
ffffffc0802015b8: 13 07 30 06  	li	a4, 99
ffffffc0802015bc: 63 65 a7 0c  	bltu	a4, a0, 0xffffffc080201686 <.LBB8_46+0x8c>
ffffffc0802015c0: 29 46	li	a2, 10
ffffffc0802015c2: 63 73 c5 10  	bgeu	a0, a2, 0xffffffc0802016c8 <.LBB8_46+0xce>
ffffffc0802015c6: fd 16	addi	a3, a3, -1
ffffffc0802015c8: 13 06 14 f7  	addi	a2, s0, -143
ffffffc0802015cc: 36 96	add	a2, a2, a3
ffffffc0802015ce: 1b 05 05 03  	addiw	a0, a0, 48
ffffffc0802015d2: 23 00 a6 00  	sb	a0, 0(a2)
ffffffc0802015d6: 13 06 14 f7  	addi	a2, s0, -143
ffffffc0802015da: 13 05 70 02  	li	a0, 39
ffffffc0802015de: 33 09 d5 40  	sub	s2, a0, a3
ffffffc0802015e2: 63 99 05 10  	bnez	a1, 0xffffffc0802016f4 <.LBB8_46+0xfa>
ffffffc0802015e6: 03 a5 0b 03  	lw	a0, 48(s7)
ffffffc0802015ea: 93 05 80 02  	li	a1, 40
ffffffc0802015ee: b3 8c d5 40  	sub	s9, a1, a3
ffffffc0802015f2: 13 0a d0 02  	li	s4, 45
ffffffc0802015f6: 11 aa	j	0xffffffc08020170a <.LBB8_46+0x110>
ffffffc0802015f8: 81 46	li	a3, 0

ffffffc0802015fa <.LBB8_46>:
ffffffc0802015fa: 17 47 00 00  	auipc	a4, 4
ffffffc0802015fe: 13 07 67 a2  	addi	a4, a4, -1498
ffffffc080201602: 83 32 07 00  	ld	t0, 0(a4)
ffffffc080201606: 09 67	lui	a4, 2
ffffffc080201608: 1b 03 07 71  	addiw	t1, a4, 1808
ffffffc08020160c: 05 67	lui	a4, 1
ffffffc08020160e: 1b 0e b7 47  	addiw	t3, a4, 1147
ffffffc080201612: 13 08 40 06  	li	a6, 100
ffffffc080201616: 93 08 14 f7  	addi	a7, s0, -143
ffffffc08020161a: 37 e7 f5 05  	lui	a4, 24414
ffffffc08020161e: 9b 0e f7 0f  	addiw	t4, a4, 255
ffffffc080201622: aa 87	mv	a5, a0
ffffffc080201624: 33 35 55 02  	mulhu	a0, a0, t0
ffffffc080201628: 2d 81	srli	a0, a0, 11
ffffffc08020162a: 3b 06 65 02  	mulw	a2, a0, t1
ffffffc08020162e: 3b 86 c7 40  	subw	a2, a5, a2
ffffffc080201632: 93 14 06 03  	slli	s1, a2, 48
ffffffc080201636: c9 90	srli	s1, s1, 50
ffffffc080201638: b3 84 c4 03  	mul	s1, s1, t3
ffffffc08020163c: c5 80	srli	s1, s1, 17
ffffffc08020163e: 13 97 14 00  	slli	a4, s1, 1
ffffffc080201642: bb 84 04 03  	mulw	s1, s1, a6
ffffffc080201646: 05 9e	subw	a2, a2, s1
ffffffc080201648: 46 16	slli	a2, a2, 49
ffffffc08020164a: 41 92	srli	a2, a2, 48
ffffffc08020164c: 1e 97	add	a4, a4, t2
ffffffc08020164e: b3 84 d8 00  	add	s1, a7, a3
ffffffc080201652: 03 4f 07 00  	lbu	t5, 0(a4)
ffffffc080201656: 83 0f 17 00  	lb	t6, 1(a4)
ffffffc08020165a: 1e 96	add	a2, a2, t2
ffffffc08020165c: 03 07 16 00  	lb	a4, 1(a2)
ffffffc080201660: 03 46 06 00  	lbu	a2, 0(a2)
ffffffc080201664: 23 82 f4 03  	sb	t6, 36(s1)
ffffffc080201668: a3 81 e4 03  	sb	t5, 35(s1)
ffffffc08020166c: 23 83 e4 02  	sb	a4, 38(s1)
ffffffc080201670: a3 82 c4 02  	sb	a2, 37(s1)
ffffffc080201674: f1 16	addi	a3, a3, -4
ffffffc080201676: e3 e6 fe fa  	bltu	t4, a5, 0xffffffc080201622 <.LBB8_46+0x28>
ffffffc08020167a: 93 86 76 02  	addi	a3, a3, 39
ffffffc08020167e: 13 07 30 06  	li	a4, 99
ffffffc080201682: e3 7f a7 f2  	bgeu	a4, a0, 0xffffffc0802015c0 <.LBB8_45+0x14>
ffffffc080201686: 13 16 05 03  	slli	a2, a0, 48
ffffffc08020168a: 49 92	srli	a2, a2, 50
ffffffc08020168c: 05 67	lui	a4, 1
ffffffc08020168e: 1b 07 b7 47  	addiw	a4, a4, 1147
ffffffc080201692: 33 06 e6 02  	mul	a2, a2, a4
ffffffc080201696: 45 82	srli	a2, a2, 17
ffffffc080201698: 13 07 40 06  	li	a4, 100
ffffffc08020169c: 3b 07 e6 02  	mulw	a4, a2, a4
ffffffc0802016a0: 19 9d	subw	a0, a0, a4
ffffffc0802016a2: 46 15	slli	a0, a0, 49
ffffffc0802016a4: 41 91	srli	a0, a0, 48
ffffffc0802016a6: f9 16	addi	a3, a3, -2
ffffffc0802016a8: 1e 95	add	a0, a0, t2
ffffffc0802016aa: 03 07 15 00  	lb	a4, 1(a0)
ffffffc0802016ae: 03 45 05 00  	lbu	a0, 0(a0)
ffffffc0802016b2: 93 07 14 f7  	addi	a5, s0, -143
ffffffc0802016b6: b6 97	add	a5, a5, a3
ffffffc0802016b8: a3 80 e7 00  	sb	a4, 1(a5)
ffffffc0802016bc: 23 80 a7 00  	sb	a0, 0(a5)
ffffffc0802016c0: 32 85	mv	a0, a2
ffffffc0802016c2: 29 46	li	a2, 10
ffffffc0802016c4: e3 61 c5 f0  	bltu	a0, a2, 0xffffffc0802015c6 <.LBB8_45+0x1a>
ffffffc0802016c8: 06 05	slli	a0, a0, 1
ffffffc0802016ca: f9 16	addi	a3, a3, -2
ffffffc0802016cc: 1e 95	add	a0, a0, t2
ffffffc0802016ce: 03 06 15 00  	lb	a2, 1(a0)
ffffffc0802016d2: 03 45 05 00  	lbu	a0, 0(a0)
ffffffc0802016d6: 13 07 14 f7  	addi	a4, s0, -143
ffffffc0802016da: 36 97	add	a4, a4, a3
ffffffc0802016dc: a3 00 c7 00  	sb	a2, 1(a4)
ffffffc0802016e0: 23 00 a7 00  	sb	a0, 0(a4)
ffffffc0802016e4: 13 06 14 f7  	addi	a2, s0, -143
ffffffc0802016e8: 13 05 70 02  	li	a0, 39
ffffffc0802016ec: 33 09 d5 40  	sub	s2, a0, a3
ffffffc0802016f0: e3 8b 05 ee  	beqz	a1, 0xffffffc0802015e6 <.LBB8_45+0x3a>
ffffffc0802016f4: 03 e5 0b 03  	lwu	a0, 48(s7)
ffffffc0802016f8: 93 75 15 00  	andi	a1, a0, 1
ffffffc0802016fc: 37 0a 11 00  	lui	s4, 272
ffffffc080201700: 99 c1	beqz	a1, 0xffffffc080201706 <.LBB8_46+0x10c>
ffffffc080201702: 13 0a b0 02  	li	s4, 43
ffffffc080201706: b3 0c b9 00  	add	s9, s2, a1
ffffffc08020170a: b3 09 d6 00  	add	s3, a2, a3
ffffffc08020170e: 83 b5 0b 00  	ld	a1, 0(s7)
ffffffc080201712: 13 16 d5 03  	slli	a2, a0, 61
ffffffc080201716: 7d 96	srai	a2, a2, 63

ffffffc080201718 <.LBB8_47>:
ffffffc080201718: 97 26 00 00  	auipc	a3, 2
ffffffc08020171c: 93 86 86 14  	addi	a3, a3, 328
ffffffc080201720: 33 7b d6 00  	and	s6, a2, a3
ffffffc080201724: 85 c9	beqz	a1, 0xffffffc080201754 <.LBB8_47+0x3c>
ffffffc080201726: 03 bd 8b 00  	ld	s10, 8(s7)
ffffffc08020172a: 63 f5 ac 03  	bgeu	s9, s10, 0xffffffc080201754 <.LBB8_47+0x3c>
ffffffc08020172e: 21 89	andi	a0, a0, 8
ffffffc080201730: 35 e5	bnez	a0, 0xffffffc08020179c <.LBB8_47+0x84>
ffffffc080201732: 83 c5 8b 03  	lbu	a1, 56(s7)
ffffffc080201736: 0d 46	li	a2, 3
ffffffc080201738: 05 45	li	a0, 1
ffffffc08020173a: 63 83 c5 00  	beq	a1, a2, 0xffffffc080201740 <.LBB8_47+0x28>
ffffffc08020173e: 2e 85	mv	a0, a1
ffffffc080201740: 93 75 35 00  	andi	a1, a0, 3
ffffffc080201744: 33 05 9d 41  	sub	a0, s10, s9
ffffffc080201748: dd c1	beqz	a1, 0xffffffc0802017ee <.LBB8_47+0xd6>
ffffffc08020174a: 05 46	li	a2, 1
ffffffc08020174c: 63 94 c5 0a  	bne	a1, a2, 0xffffffc0802017f4 <.LBB8_47+0xdc>
ffffffc080201750: 01 4d	li	s10, 0
ffffffc080201752: 75 a0	j	0xffffffc0802017fe <.LBB8_47+0xe6>
ffffffc080201754: 03 bc 0b 02  	ld	s8, 32(s7)
ffffffc080201758: 83 b4 8b 02  	ld	s1, 40(s7)
ffffffc08020175c: 62 85	mv	a0, s8
ffffffc08020175e: a6 85	mv	a1, s1
ffffffc080201760: 52 86	mv	a2, s4
ffffffc080201762: da 86	mv	a3, s6
ffffffc080201764: 97 00 00 00  	auipc	ra, 0
ffffffc080201768: e7 80 00 42  	jalr	1056(ra)
ffffffc08020176c: 85 4a	li	s5, 1
ffffffc08020176e: 19 e5	bnez	a0, 0xffffffc08020177c <.LBB8_47+0x64>
ffffffc080201770: 94 6c	ld	a3, 24(s1)
ffffffc080201772: 62 85	mv	a0, s8
ffffffc080201774: ce 85	mv	a1, s3
ffffffc080201776: 4a 86	mv	a2, s2
ffffffc080201778: 82 96	jalr	a3
ffffffc08020177a: aa 8a	mv	s5, a0
ffffffc08020177c: 56 85	mv	a0, s5
ffffffc08020177e: ea 60	ld	ra, 152(sp)
ffffffc080201780: 4a 64	ld	s0, 144(sp)
ffffffc080201782: aa 64	ld	s1, 136(sp)
ffffffc080201784: 0a 69	ld	s2, 128(sp)
ffffffc080201786: e6 79	ld	s3, 120(sp)
ffffffc080201788: 46 7a	ld	s4, 112(sp)
ffffffc08020178a: a6 7a	ld	s5, 104(sp)
ffffffc08020178c: 06 7b	ld	s6, 96(sp)
ffffffc08020178e: e6 6b	ld	s7, 88(sp)
ffffffc080201790: 46 6c	ld	s8, 80(sp)
ffffffc080201792: a6 6c	ld	s9, 72(sp)
ffffffc080201794: 06 6d	ld	s10, 64(sp)
ffffffc080201796: e2 7d	ld	s11, 56(sp)
ffffffc080201798: 0d 61	addi	sp, sp, 160
ffffffc08020179a: 82 80	ret
ffffffc08020179c: 83 a4 4b 03  	lw	s1, 52(s7)
ffffffc0802017a0: 13 05 00 03  	li	a0, 48
ffffffc0802017a4: 83 c5 8b 03  	lbu	a1, 56(s7)
ffffffc0802017a8: 23 34 b4 f6  	sd	a1, -152(s0)
ffffffc0802017ac: 03 bc 0b 02  	ld	s8, 32(s7)
ffffffc0802017b0: 83 bd 8b 02  	ld	s11, 40(s7)
ffffffc0802017b4: 23 aa ab 02  	sw	a0, 52(s7)
ffffffc0802017b8: 85 4a	li	s5, 1
ffffffc0802017ba: 23 8c 5b 03  	sb	s5, 56(s7)
ffffffc0802017be: 62 85	mv	a0, s8
ffffffc0802017c0: ee 85	mv	a1, s11
ffffffc0802017c2: 52 86	mv	a2, s4
ffffffc0802017c4: da 86	mv	a3, s6
ffffffc0802017c6: 97 00 00 00  	auipc	ra, 0
ffffffc0802017ca: e7 80 e0 3b  	jalr	958(ra)
ffffffc0802017ce: 5d f5	bnez	a0, 0xffffffc08020177c <.LBB8_47+0x64>
ffffffc0802017d0: 26 8a	mv	s4, s1
ffffffc0802017d2: 33 05 9d 41  	sub	a0, s10, s9
ffffffc0802017d6: 93 04 15 00  	addi	s1, a0, 1
ffffffc0802017da: fd 14	addi	s1, s1, -1
ffffffc0802017dc: c9 c4	beqz	s1, 0xffffffc080201866 <.LBB8_47+0x14e>
ffffffc0802017de: 03 b6 0d 02  	ld	a2, 32(s11)
ffffffc0802017e2: 93 05 00 03  	li	a1, 48
ffffffc0802017e6: 62 85	mv	a0, s8
ffffffc0802017e8: 02 96	jalr	a2
ffffffc0802017ea: 65 d9	beqz	a0, 0xffffffc0802017da <.LBB8_47+0xc2>
ffffffc0802017ec: 41 bf	j	0xffffffc08020177c <.LBB8_47+0x64>
ffffffc0802017ee: 2a 8d	mv	s10, a0
ffffffc0802017f0: 2e 85	mv	a0, a1
ffffffc0802017f2: 31 a0	j	0xffffffc0802017fe <.LBB8_47+0xe6>
ffffffc0802017f4: 93 05 15 00  	addi	a1, a0, 1
ffffffc0802017f8: 05 81	srli	a0, a0, 1
ffffffc0802017fa: 13 dd 15 00  	srli	s10, a1, 1
ffffffc0802017fe: 03 bc 0b 02  	ld	s8, 32(s7)
ffffffc080201802: 83 bc 8b 02  	ld	s9, 40(s7)
ffffffc080201806: 83 ab 4b 03  	lw	s7, 52(s7)
ffffffc08020180a: 93 04 15 00  	addi	s1, a0, 1
ffffffc08020180e: fd 14	addi	s1, s1, -1
ffffffc080201810: 89 c8	beqz	s1, 0xffffffc080201822 <.LBB8_47+0x10a>
ffffffc080201812: 03 b6 0c 02  	ld	a2, 32(s9)
ffffffc080201816: 62 85	mv	a0, s8
ffffffc080201818: de 85	mv	a1, s7
ffffffc08020181a: 02 96	jalr	a2
ffffffc08020181c: 6d d9	beqz	a0, 0xffffffc08020180e <.LBB8_47+0xf6>
ffffffc08020181e: 85 4a	li	s5, 1
ffffffc080201820: b1 bf	j	0xffffffc08020177c <.LBB8_47+0x64>
ffffffc080201822: 37 05 11 00  	lui	a0, 272
ffffffc080201826: 85 4a	li	s5, 1
ffffffc080201828: e3 8a ab f4  	beq	s7, a0, 0xffffffc08020177c <.LBB8_47+0x64>
ffffffc08020182c: 62 85	mv	a0, s8
ffffffc08020182e: e6 85	mv	a1, s9
ffffffc080201830: 52 86	mv	a2, s4
ffffffc080201832: da 86	mv	a3, s6
ffffffc080201834: 97 00 00 00  	auipc	ra, 0
ffffffc080201838: e7 80 00 35  	jalr	848(ra)
ffffffc08020183c: 21 f1	bnez	a0, 0xffffffc08020177c <.LBB8_47+0x64>
ffffffc08020183e: 83 b6 8c 01  	ld	a3, 24(s9)
ffffffc080201842: 62 85	mv	a0, s8
ffffffc080201844: ce 85	mv	a1, s3
ffffffc080201846: 4a 86	mv	a2, s2
ffffffc080201848: 82 96	jalr	a3
ffffffc08020184a: 0d f9	bnez	a0, 0xffffffc08020177c <.LBB8_47+0x64>
ffffffc08020184c: 81 44	li	s1, 0
ffffffc08020184e: 63 0b 9d 02  	beq	s10, s1, 0xffffffc080201884 <.LBB8_47+0x16c>
ffffffc080201852: 03 b6 0c 02  	ld	a2, 32(s9)
ffffffc080201856: 85 04	addi	s1, s1, 1
ffffffc080201858: 62 85	mv	a0, s8
ffffffc08020185a: de 85	mv	a1, s7
ffffffc08020185c: 02 96	jalr	a2
ffffffc08020185e: 65 d9	beqz	a0, 0xffffffc08020184e <.LBB8_47+0x136>
ffffffc080201860: 13 85 f4 ff  	addi	a0, s1, -1
ffffffc080201864: 0d a0	j	0xffffffc080201886 <.LBB8_47+0x16e>
ffffffc080201866: 83 b6 8d 01  	ld	a3, 24(s11)
ffffffc08020186a: 62 85	mv	a0, s8
ffffffc08020186c: ce 85	mv	a1, s3
ffffffc08020186e: 4a 86	mv	a2, s2
ffffffc080201870: 82 96	jalr	a3
ffffffc080201872: 09 f5	bnez	a0, 0xffffffc08020177c <.LBB8_47+0x64>
ffffffc080201874: 81 4a	li	s5, 0
ffffffc080201876: 23 aa 4b 03  	sw	s4, 52(s7)
ffffffc08020187a: 03 35 84 f6  	ld	a0, -152(s0)
ffffffc08020187e: 23 8c ab 02  	sb	a0, 56(s7)
ffffffc080201882: ed bd	j	0xffffffc08020177c <.LBB8_47+0x64>
ffffffc080201884: 6a 85	mv	a0, s10
ffffffc080201886: b3 3a a5 01  	sltu	s5, a0, s10
ffffffc08020188a: cd bd	j	0xffffffc08020177c <.LBB8_47+0x64>

ffffffc08020188c <core::fmt::num::imp::_$LT$impl$u20$core..fmt..Display$u20$for$u20$i32$GT$::fmt::h8ec2644a07ba279b>:
ffffffc08020188c: 41 11	addi	sp, sp, -16
ffffffc08020188e: 06 e4	sd	ra, 8(sp)
ffffffc080201890: 22 e0	sd	s0, 0(sp)
ffffffc080201892: 00 08	addi	s0, sp, 16
ffffffc080201894: 08 41	lw	a0, 0(a0)
ffffffc080201896: 13 26 05 00  	slti	a2, a0, 0
ffffffc08020189a: 13 46 16 00  	xori	a2, a2, 1
ffffffc08020189e: 9b 56 f5 41  	sraiw	a3, a0, 31
ffffffc0802018a2: 35 8d	xor	a0, a0, a3
ffffffc0802018a4: 15 9d	subw	a0, a0, a3
ffffffc0802018a6: 02 15	slli	a0, a0, 32
ffffffc0802018a8: 01 91	srli	a0, a0, 32
ffffffc0802018aa: ae 86	mv	a3, a1
ffffffc0802018ac: b2 85	mv	a1, a2
ffffffc0802018ae: 36 86	mv	a2, a3
ffffffc0802018b0: a2 60	ld	ra, 8(sp)
ffffffc0802018b2: 02 64	ld	s0, 0(sp)
ffffffc0802018b4: 41 01	addi	sp, sp, 16
ffffffc0802018b6: 17 03 00 00  	auipc	t1, 0
ffffffc0802018ba: 67 00 a3 cc  	jr	-822(t1)

ffffffc0802018be <core::fmt::num::imp::_$LT$impl$u20$core..fmt..Display$u20$for$u20$u32$GT$::fmt::h6a3c50fa003e5343>:
ffffffc0802018be: 41 11	addi	sp, sp, -16
ffffffc0802018c0: 06 e4	sd	ra, 8(sp)
ffffffc0802018c2: 22 e0	sd	s0, 0(sp)
ffffffc0802018c4: 00 08	addi	s0, sp, 16
ffffffc0802018c6: 03 65 05 00  	lwu	a0, 0(a0)
ffffffc0802018ca: 2e 86	mv	a2, a1
ffffffc0802018cc: 85 45	li	a1, 1
ffffffc0802018ce: a2 60	ld	ra, 8(sp)
ffffffc0802018d0: 02 64	ld	s0, 0(sp)
ffffffc0802018d2: 41 01	addi	sp, sp, 16
ffffffc0802018d4: 17 03 00 00  	auipc	t1, 0
ffffffc0802018d8: 67 00 c3 ca  	jr	-852(t1)

ffffffc0802018dc <core::fmt::num::imp::_$LT$impl$u20$core..fmt..Display$u20$for$u20$usize$GT$::fmt::h348bc1358fb0ba2d>:
ffffffc0802018dc: 41 11	addi	sp, sp, -16
ffffffc0802018de: 06 e4	sd	ra, 8(sp)
ffffffc0802018e0: 22 e0	sd	s0, 0(sp)
ffffffc0802018e2: 00 08	addi	s0, sp, 16
ffffffc0802018e4: 08 61	ld	a0, 0(a0)
ffffffc0802018e6: 2e 86	mv	a2, a1
ffffffc0802018e8: 85 45	li	a1, 1
ffffffc0802018ea: a2 60	ld	ra, 8(sp)
ffffffc0802018ec: 02 64	ld	s0, 0(sp)
ffffffc0802018ee: 41 01	addi	sp, sp, 16
ffffffc0802018f0: 17 03 00 00  	auipc	t1, 0
ffffffc0802018f4: 67 00 03 c9  	jr	-880(t1)

ffffffc0802018f8 <core::slice::index::slice_start_index_len_fail::hfc3e7a9468c23c18>:
ffffffc0802018f8: 41 11	addi	sp, sp, -16
ffffffc0802018fa: 06 e4	sd	ra, 8(sp)
ffffffc0802018fc: 22 e0	sd	s0, 0(sp)
ffffffc0802018fe: 00 08	addi	s0, sp, 16
ffffffc080201900: 97 00 00 00  	auipc	ra, 0
ffffffc080201904: e7 80 a0 00  	jalr	10(ra)
ffffffc080201908: 00 00	unimp	

ffffffc08020190a <core::slice::index::slice_start_index_len_fail_rt::h9ca40b0f1c1d8693>:
ffffffc08020190a: 59 71	addi	sp, sp, -112
ffffffc08020190c: 86 f4	sd	ra, 104(sp)
ffffffc08020190e: a2 f0	sd	s0, 96(sp)
ffffffc080201910: 80 18	addi	s0, sp, 112
ffffffc080201912: 23 38 a4 f8  	sd	a0, -112(s0)
ffffffc080201916: 23 3c b4 f8  	sd	a1, -104(s0)
ffffffc08020191a: 13 05 04 f9  	addi	a0, s0, -112
ffffffc08020191e: 23 38 a4 fc  	sd	a0, -48(s0)

ffffffc080201922 <.LBB13_1>:
ffffffc080201922: 17 05 00 00  	auipc	a0, 0
ffffffc080201926: 13 05 a5 fb  	addi	a0, a0, -70
ffffffc08020192a: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc08020192e: 93 05 84 f9  	addi	a1, s0, -104
ffffffc080201932: 23 30 b4 fe  	sd	a1, -32(s0)
ffffffc080201936: 23 34 a4 fe  	sd	a0, -24(s0)

ffffffc08020193a <.LBB13_2>:
ffffffc08020193a: 17 25 00 00  	auipc	a0, 2
ffffffc08020193e: 13 05 65 93  	addi	a0, a0, -1738
ffffffc080201942: 23 30 a4 fa  	sd	a0, -96(s0)
ffffffc080201946: 09 45	li	a0, 2
ffffffc080201948: 23 34 a4 fa  	sd	a0, -88(s0)
ffffffc08020194c: 23 38 04 fa  	sd	zero, -80(s0)
ffffffc080201950: 93 05 04 fd  	addi	a1, s0, -48
ffffffc080201954: 23 30 b4 fc  	sd	a1, -64(s0)
ffffffc080201958: 23 34 a4 fc  	sd	a0, -56(s0)

ffffffc08020195c <.LBB13_3>:
ffffffc08020195c: 97 25 00 00  	auipc	a1, 2
ffffffc080201960: 93 85 45 8c  	addi	a1, a1, -1852
ffffffc080201964: 13 05 04 fa  	addi	a0, s0, -96
ffffffc080201968: 97 00 00 00  	auipc	ra, 0
ffffffc08020196c: e7 80 80 6e  	jalr	1768(ra)
ffffffc080201970: 00 00	unimp	

ffffffc080201972 <core::ops::function::FnOnce::call_once::h2b598354d344480a>:
ffffffc080201972: 41 11	addi	sp, sp, -16
ffffffc080201974: 06 e4	sd	ra, 8(sp)
ffffffc080201976: 22 e0	sd	s0, 0(sp)
ffffffc080201978: 00 08	addi	s0, sp, 16
ffffffc08020197a: 08 61	ld	a0, 0(a0)
ffffffc08020197c: 01 a0	j	0xffffffc08020197c <core::ops::function::FnOnce::call_once::h2b598354d344480a+0xa>

ffffffc08020197e <core::fmt::write::h5f20ddc3cea1147d>:
ffffffc08020197e: 75 71	addi	sp, sp, -144
ffffffc080201980: 06 e5	sd	ra, 136(sp)
ffffffc080201982: 22 e1	sd	s0, 128(sp)
ffffffc080201984: a6 fc	sd	s1, 120(sp)
ffffffc080201986: ca f8	sd	s2, 112(sp)
ffffffc080201988: ce f4	sd	s3, 104(sp)
ffffffc08020198a: d2 f0	sd	s4, 96(sp)
ffffffc08020198c: d6 ec	sd	s5, 88(sp)
ffffffc08020198e: da e8	sd	s6, 80(sp)
ffffffc080201990: de e4	sd	s7, 72(sp)
ffffffc080201992: 00 09	addi	s0, sp, 144
ffffffc080201994: b2 89	mv	s3, a2
ffffffc080201996: 05 46	li	a2, 1
ffffffc080201998: 16 16	slli	a2, a2, 37
ffffffc08020199a: 23 34 c4 fa  	sd	a2, -88(s0)
ffffffc08020199e: 0d 46	li	a2, 3
ffffffc0802019a0: 23 08 c4 fa  	sb	a2, -80(s0)
ffffffc0802019a4: 03 b6 09 01  	ld	a2, 16(s3)
ffffffc0802019a8: 23 3c 04 f6  	sd	zero, -136(s0)
ffffffc0802019ac: 23 34 04 f8  	sd	zero, -120(s0)
ffffffc0802019b0: 23 3c a4 f8  	sd	a0, -104(s0)
ffffffc0802019b4: 23 30 b4 fa  	sd	a1, -96(s0)
ffffffc0802019b8: 79 ce	beqz	a2, 0xffffffc080201a96 <.LBB15_32+0xb2>
ffffffc0802019ba: 03 b5 89 01  	ld	a0, 24(s3)
ffffffc0802019be: 63 08 05 12  	beqz	a0, 0xffffffc080201aee <.LBB15_32+0x10a>
ffffffc0802019c2: 83 b5 09 00  	ld	a1, 0(s3)
ffffffc0802019c6: 93 06 f5 ff  	addi	a3, a0, -1
ffffffc0802019ca: 8e 06	slli	a3, a3, 3
ffffffc0802019cc: 8d 82	srli	a3, a3, 3
ffffffc0802019ce: 13 89 16 00  	addi	s2, a3, 1
ffffffc0802019d2: 93 8a 85 00  	addi	s5, a1, 8
ffffffc0802019d6: 93 05 80 03  	li	a1, 56
ffffffc0802019da: 33 0a b5 02  	mul	s4, a0, a1
ffffffc0802019de: 93 04 86 01  	addi	s1, a2, 24
ffffffc0802019e2: 05 4b	li	s6, 1

ffffffc0802019e4 <.LBB15_32>:
ffffffc0802019e4: 97 0b 00 00  	auipc	s7, 0
ffffffc0802019e8: 93 8b eb f8  	addi	s7, s7, -114
ffffffc0802019ec: 03 b6 0a 00  	ld	a2, 0(s5)
ffffffc0802019f0: 19 ca	beqz	a2, 0xffffffc080201a06 <.LBB15_32+0x22>
ffffffc0802019f2: 83 36 04 fa  	ld	a3, -96(s0)
ffffffc0802019f6: 03 35 84 f9  	ld	a0, -104(s0)
ffffffc0802019fa: 83 b5 8a ff  	ld	a1, -8(s5)
ffffffc0802019fe: 94 6e	ld	a3, 24(a3)
ffffffc080201a00: 82 96	jalr	a3
ffffffc080201a02: 63 10 05 12  	bnez	a0, 0xffffffc080201b22 <.LBB15_32+0x13e>
ffffffc080201a06: 88 48	lw	a0, 16(s1)
ffffffc080201a08: 23 26 a4 fa  	sw	a0, -84(s0)
ffffffc080201a0c: 03 85 84 01  	lb	a0, 24(s1)
ffffffc080201a10: 23 08 a4 fa  	sb	a0, -80(s0)
ffffffc080201a14: cc 48	lw	a1, 20(s1)
ffffffc080201a16: 03 b5 09 02  	ld	a0, 32(s3)
ffffffc080201a1a: 23 24 b4 fa  	sw	a1, -88(s0)
ffffffc080201a1e: 94 60	ld	a3, 0(s1)
ffffffc080201a20: 8c 64	ld	a1, 8(s1)
ffffffc080201a22: 89 ce	beqz	a3, 0xffffffc080201a3c <.LBB15_32+0x58>
ffffffc080201a24: 01 46	li	a2, 0
ffffffc080201a26: 63 9c 66 01  	bne	a3, s6, 0xffffffc080201a3e <.LBB15_32+0x5a>
ffffffc080201a2a: 92 05	slli	a1, a1, 4
ffffffc080201a2c: aa 95	add	a1, a1, a0
ffffffc080201a2e: 90 65	ld	a2, 8(a1)
ffffffc080201a30: 63 04 76 01  	beq	a2, s7, 0xffffffc080201a38 <.LBB15_32+0x54>
ffffffc080201a34: 01 46	li	a2, 0
ffffffc080201a36: 21 a0	j	0xffffffc080201a3e <.LBB15_32+0x5a>
ffffffc080201a38: 8c 61	ld	a1, 0(a1)
ffffffc080201a3a: 8c 61	ld	a1, 0(a1)
ffffffc080201a3c: 05 46	li	a2, 1
ffffffc080201a3e: 23 3c c4 f6  	sd	a2, -136(s0)
ffffffc080201a42: 23 30 b4 f8  	sd	a1, -128(s0)
ffffffc080201a46: 83 b6 04 ff  	ld	a3, -16(s1)
ffffffc080201a4a: 83 b5 84 ff  	ld	a1, -8(s1)
ffffffc080201a4e: 89 ce	beqz	a3, 0xffffffc080201a68 <.LBB15_32+0x84>
ffffffc080201a50: 01 46	li	a2, 0
ffffffc080201a52: 63 9c 66 01  	bne	a3, s6, 0xffffffc080201a6a <.LBB15_32+0x86>
ffffffc080201a56: 92 05	slli	a1, a1, 4
ffffffc080201a58: aa 95	add	a1, a1, a0
ffffffc080201a5a: 90 65	ld	a2, 8(a1)
ffffffc080201a5c: 63 04 76 01  	beq	a2, s7, 0xffffffc080201a64 <.LBB15_32+0x80>
ffffffc080201a60: 01 46	li	a2, 0
ffffffc080201a62: 21 a0	j	0xffffffc080201a6a <.LBB15_32+0x86>
ffffffc080201a64: 8c 61	ld	a1, 0(a1)
ffffffc080201a66: 8c 61	ld	a1, 0(a1)
ffffffc080201a68: 05 46	li	a2, 1
ffffffc080201a6a: 23 34 c4 f8  	sd	a2, -120(s0)
ffffffc080201a6e: 23 38 b4 f8  	sd	a1, -112(s0)
ffffffc080201a72: 83 b5 84 fe  	ld	a1, -24(s1)
ffffffc080201a76: 92 05	slli	a1, a1, 4
ffffffc080201a78: 2e 95	add	a0, a0, a1
ffffffc080201a7a: 10 65	ld	a2, 8(a0)
ffffffc080201a7c: 08 61	ld	a0, 0(a0)
ffffffc080201a7e: 93 05 84 f7  	addi	a1, s0, -136
ffffffc080201a82: 02 96	jalr	a2
ffffffc080201a84: 59 ed	bnez	a0, 0xffffffc080201b22 <.LBB15_32+0x13e>
ffffffc080201a86: c1 0a	addi	s5, s5, 16
ffffffc080201a88: 13 0a 8a fc  	addi	s4, s4, -56
ffffffc080201a8c: 93 84 84 03  	addi	s1, s1, 56
ffffffc080201a90: e3 1e 0a f4  	bnez	s4, 0xffffffc0802019ec <.LBB15_32+0x8>
ffffffc080201a94: b1 a8	j	0xffffffc080201af0 <.LBB15_32+0x10c>
ffffffc080201a96: 03 b5 89 02  	ld	a0, 40(s3)
ffffffc080201a9a: 25 c1	beqz	a0, 0xffffffc080201afa <.LBB15_32+0x116>
ffffffc080201a9c: 83 b5 09 02  	ld	a1, 32(s3)
ffffffc080201aa0: 03 b6 09 00  	ld	a2, 0(s3)
ffffffc080201aa4: 93 06 f5 ff  	addi	a3, a0, -1
ffffffc080201aa8: 92 06	slli	a3, a3, 4
ffffffc080201aaa: 91 82	srli	a3, a3, 4
ffffffc080201aac: 13 89 16 00  	addi	s2, a3, 1
ffffffc080201ab0: 13 0a 86 00  	addi	s4, a2, 8
ffffffc080201ab4: 93 84 85 00  	addi	s1, a1, 8
ffffffc080201ab8: 93 1a 45 00  	slli	s5, a0, 4
ffffffc080201abc: 03 36 0a 00  	ld	a2, 0(s4)
ffffffc080201ac0: 11 ca	beqz	a2, 0xffffffc080201ad4 <.LBB15_32+0xf0>
ffffffc080201ac2: 83 36 04 fa  	ld	a3, -96(s0)
ffffffc080201ac6: 03 35 84 f9  	ld	a0, -104(s0)
ffffffc080201aca: 83 35 8a ff  	ld	a1, -8(s4)
ffffffc080201ace: 94 6e	ld	a3, 24(a3)
ffffffc080201ad0: 82 96	jalr	a3
ffffffc080201ad2: 21 e9	bnez	a0, 0xffffffc080201b22 <.LBB15_32+0x13e>
ffffffc080201ad4: 90 60	ld	a2, 0(s1)
ffffffc080201ad6: 03 b5 84 ff  	ld	a0, -8(s1)
ffffffc080201ada: 93 05 84 f7  	addi	a1, s0, -136
ffffffc080201ade: 02 96	jalr	a2
ffffffc080201ae0: 29 e1	bnez	a0, 0xffffffc080201b22 <.LBB15_32+0x13e>
ffffffc080201ae2: 41 0a	addi	s4, s4, 16
ffffffc080201ae4: c1 1a	addi	s5, s5, -16
ffffffc080201ae6: c1 04	addi	s1, s1, 16
ffffffc080201ae8: e3 9a 0a fc  	bnez	s5, 0xffffffc080201abc <.LBB15_32+0xd8>
ffffffc080201aec: 11 a0	j	0xffffffc080201af0 <.LBB15_32+0x10c>
ffffffc080201aee: 01 49	li	s2, 0
ffffffc080201af0: 03 b5 89 00  	ld	a0, 8(s3)
ffffffc080201af4: 63 68 a9 00  	bltu	s2, a0, 0xffffffc080201b04 <.LBB15_32+0x120>
ffffffc080201af8: 3d a0	j	0xffffffc080201b26 <.LBB15_32+0x142>
ffffffc080201afa: 01 49	li	s2, 0
ffffffc080201afc: 03 b5 89 00  	ld	a0, 8(s3)
ffffffc080201b00: 63 73 a9 02  	bgeu	s2, a0, 0xffffffc080201b26 <.LBB15_32+0x142>
ffffffc080201b04: 03 b5 09 00  	ld	a0, 0(s3)
ffffffc080201b08: 93 15 49 00  	slli	a1, s2, 4
ffffffc080201b0c: 33 06 b5 00  	add	a2, a0, a1
ffffffc080201b10: 83 36 04 fa  	ld	a3, -96(s0)
ffffffc080201b14: 03 35 84 f9  	ld	a0, -104(s0)
ffffffc080201b18: 0c 62	ld	a1, 0(a2)
ffffffc080201b1a: 10 66	ld	a2, 8(a2)
ffffffc080201b1c: 94 6e	ld	a3, 24(a3)
ffffffc080201b1e: 82 96	jalr	a3
ffffffc080201b20: 19 c1	beqz	a0, 0xffffffc080201b26 <.LBB15_32+0x142>
ffffffc080201b22: 05 45	li	a0, 1
ffffffc080201b24: 11 a0	j	0xffffffc080201b28 <.LBB15_32+0x144>
ffffffc080201b26: 01 45	li	a0, 0
ffffffc080201b28: aa 60	ld	ra, 136(sp)
ffffffc080201b2a: 0a 64	ld	s0, 128(sp)
ffffffc080201b2c: e6 74	ld	s1, 120(sp)
ffffffc080201b2e: 46 79	ld	s2, 112(sp)
ffffffc080201b30: a6 79	ld	s3, 104(sp)
ffffffc080201b32: 06 7a	ld	s4, 96(sp)
ffffffc080201b34: e6 6a	ld	s5, 88(sp)
ffffffc080201b36: 46 6b	ld	s6, 80(sp)
ffffffc080201b38: a6 6b	ld	s7, 72(sp)
ffffffc080201b3a: 49 61	addi	sp, sp, 144
ffffffc080201b3c: 82 80	ret

ffffffc080201b3e <_$LT$core..fmt..Arguments$u20$as$u20$core..fmt..Display$GT$::fmt::hbc49178a34fae159>:
ffffffc080201b3e: 39 71	addi	sp, sp, -64
ffffffc080201b40: 06 fc	sd	ra, 56(sp)
ffffffc080201b42: 22 f8	sd	s0, 48(sp)
ffffffc080201b44: 80 00	addi	s0, sp, 64
ffffffc080201b46: 10 75	ld	a2, 40(a0)
ffffffc080201b48: 18 71	ld	a4, 32(a0)
ffffffc080201b4a: 1c 6d	ld	a5, 24(a0)
ffffffc080201b4c: 23 34 c4 fe  	sd	a2, -24(s0)
ffffffc080201b50: 94 71	ld	a3, 32(a1)
ffffffc080201b52: 23 30 e4 fe  	sd	a4, -32(s0)
ffffffc080201b56: 23 3c f4 fc  	sd	a5, -40(s0)
ffffffc080201b5a: 10 69	ld	a2, 16(a0)
ffffffc080201b5c: 18 65	ld	a4, 8(a0)
ffffffc080201b5e: 08 61	ld	a0, 0(a0)
ffffffc080201b60: 8c 75	ld	a1, 40(a1)
ffffffc080201b62: 23 38 c4 fc  	sd	a2, -48(s0)
ffffffc080201b66: 23 34 e4 fc  	sd	a4, -56(s0)
ffffffc080201b6a: 23 30 a4 fc  	sd	a0, -64(s0)
ffffffc080201b6e: 13 06 04 fc  	addi	a2, s0, -64
ffffffc080201b72: 36 85	mv	a0, a3
ffffffc080201b74: 97 00 00 00  	auipc	ra, 0
ffffffc080201b78: e7 80 a0 e0  	jalr	-502(ra)
ffffffc080201b7c: e2 70	ld	ra, 56(sp)
ffffffc080201b7e: 42 74	ld	s0, 48(sp)
ffffffc080201b80: 21 61	addi	sp, sp, 64
ffffffc080201b82: 82 80	ret

ffffffc080201b84 <core::fmt::Formatter::pad_integral::write_prefix::h22b9269c3da895e1>:
ffffffc080201b84: 79 71	addi	sp, sp, -48
ffffffc080201b86: 06 f4	sd	ra, 40(sp)
ffffffc080201b88: 22 f0	sd	s0, 32(sp)
ffffffc080201b8a: 26 ec	sd	s1, 24(sp)
ffffffc080201b8c: 4a e8	sd	s2, 16(sp)
ffffffc080201b8e: 4e e4	sd	s3, 8(sp)
ffffffc080201b90: 00 18	addi	s0, sp, 48
ffffffc080201b92: 1b 07 06 00  	sext.w	a4, a2
ffffffc080201b96: b7 07 11 00  	lui	a5, 272
ffffffc080201b9a: b6 84	mv	s1, a3
ffffffc080201b9c: ae 89	mv	s3, a1
ffffffc080201b9e: 2a 89	mv	s2, a0
ffffffc080201ba0: 63 0a f7 00  	beq	a4, a5, 0xffffffc080201bb4 <core::fmt::Formatter::pad_integral::write_prefix::h22b9269c3da895e1+0x30>
ffffffc080201ba4: 83 b6 09 02  	ld	a3, 32(s3)
ffffffc080201ba8: 4a 85	mv	a0, s2
ffffffc080201baa: b2 85	mv	a1, a2
ffffffc080201bac: 82 96	jalr	a3
ffffffc080201bae: aa 85	mv	a1, a0
ffffffc080201bb0: 05 45	li	a0, 1
ffffffc080201bb2: 99 ed	bnez	a1, 0xffffffc080201bd0 <core::fmt::Formatter::pad_integral::write_prefix::h22b9269c3da895e1+0x4c>
ffffffc080201bb4: 89 cc	beqz	s1, 0xffffffc080201bce <core::fmt::Formatter::pad_integral::write_prefix::h22b9269c3da895e1+0x4a>
ffffffc080201bb6: 83 b7 89 01  	ld	a5, 24(s3)
ffffffc080201bba: 4a 85	mv	a0, s2
ffffffc080201bbc: a6 85	mv	a1, s1
ffffffc080201bbe: 01 46	li	a2, 0
ffffffc080201bc0: a2 70	ld	ra, 40(sp)
ffffffc080201bc2: 02 74	ld	s0, 32(sp)
ffffffc080201bc4: e2 64	ld	s1, 24(sp)
ffffffc080201bc6: 42 69	ld	s2, 16(sp)
ffffffc080201bc8: a2 69	ld	s3, 8(sp)
ffffffc080201bca: 45 61	addi	sp, sp, 48
ffffffc080201bcc: 82 87	jr	a5
ffffffc080201bce: 01 45	li	a0, 0
ffffffc080201bd0: a2 70	ld	ra, 40(sp)
ffffffc080201bd2: 02 74	ld	s0, 32(sp)
ffffffc080201bd4: e2 64	ld	s1, 24(sp)
ffffffc080201bd6: 42 69	ld	s2, 16(sp)
ffffffc080201bd8: a2 69	ld	s3, 8(sp)
ffffffc080201bda: 45 61	addi	sp, sp, 48
ffffffc080201bdc: 82 80	ret

ffffffc080201bde <core::fmt::Formatter::pad::h9cc4017d2a67ccb3>:
ffffffc080201bde: 5d 71	addi	sp, sp, -80
ffffffc080201be0: 86 e4	sd	ra, 72(sp)
ffffffc080201be2: a2 e0	sd	s0, 64(sp)
ffffffc080201be4: 26 fc	sd	s1, 56(sp)
ffffffc080201be6: 4a f8	sd	s2, 48(sp)
ffffffc080201be8: 4e f4	sd	s3, 40(sp)
ffffffc080201bea: 52 f0	sd	s4, 32(sp)
ffffffc080201bec: 56 ec	sd	s5, 24(sp)
ffffffc080201bee: 5a e8	sd	s6, 16(sp)
ffffffc080201bf0: 5e e4	sd	s7, 8(sp)
ffffffc080201bf2: 62 e0	sd	s8, 0(sp)
ffffffc080201bf4: 80 08	addi	s0, sp, 80
ffffffc080201bf6: 83 32 05 00  	ld	t0, 0(a0)
ffffffc080201bfa: 14 69	ld	a3, 16(a0)
ffffffc080201bfc: 13 87 f2 ff  	addi	a4, t0, -1
ffffffc080201c00: 33 37 e0 00  	snez	a4, a4
ffffffc080201c04: 93 87 f6 ff  	addi	a5, a3, -1
ffffffc080201c08: b3 37 f0 00  	snez	a5, a5
ffffffc080201c0c: 7d 8f	and	a4, a4, a5
ffffffc080201c0e: b2 89	mv	s3, a2
ffffffc080201c10: 2e 89	mv	s2, a1
ffffffc080201c12: 63 18 07 1a  	bnez	a4, 0xffffffc080201dc2 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1e4>
ffffffc080201c16: 85 45	li	a1, 1
ffffffc080201c18: 63 9a b6 10  	bne	a3, a1, 0xffffffc080201d2c <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc080201c1c: 10 6d	ld	a2, 24(a0)
ffffffc080201c1e: 81 45	li	a1, 0
ffffffc080201c20: b3 03 39 01  	add	t2, s2, s3
ffffffc080201c24: 93 07 16 00  	addi	a5, a2, 1
ffffffc080201c28: 37 03 11 00  	lui	t1, 272
ffffffc080201c2c: 13 08 f0 0d  	li	a6, 223
ffffffc080201c30: 93 08 00 0f  	li	a7, 240
ffffffc080201c34: 4a 86	mv	a2, s2
ffffffc080201c36: 01 a8	j	0xffffffc080201c46 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x68>
ffffffc080201c38: 93 04 16 00  	addi	s1, a2, 1
ffffffc080201c3c: 91 8d	sub	a1, a1, a2
ffffffc080201c3e: a6 95	add	a1, a1, s1
ffffffc080201c40: 26 86	mv	a2, s1
ffffffc080201c42: 63 85 66 0e  	beq	a3, t1, 0xffffffc080201d2c <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc080201c46: fd 17	addi	a5, a5, -1
ffffffc080201c48: bd c7	beqz	a5, 0xffffffc080201cb6 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0xd8>
ffffffc080201c4a: 63 01 76 0e  	beq	a2, t2, 0xffffffc080201d2c <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc080201c4e: 03 07 06 00  	lb	a4, 0(a2)
ffffffc080201c52: 93 76 f7 0f  	andi	a3, a4, 255
ffffffc080201c56: e3 51 07 fe  	bgez	a4, 0xffffffc080201c38 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x5a>
ffffffc080201c5a: 03 47 16 00  	lbu	a4, 1(a2)
ffffffc080201c5e: 93 fe f6 01  	andi	t4, a3, 31
ffffffc080201c62: 13 77 f7 03  	andi	a4, a4, 63
ffffffc080201c66: 63 7b d8 02  	bgeu	a6, a3, 0xffffffc080201c9c <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0xbe>
ffffffc080201c6a: 83 44 26 00  	lbu	s1, 2(a2)
ffffffc080201c6e: 1a 07	slli	a4, a4, 6
ffffffc080201c70: 93 f4 f4 03  	andi	s1, s1, 63
ffffffc080201c74: 33 6e 97 00  	or	t3, a4, s1
ffffffc080201c78: 63 e8 16 03  	bltu	a3, a7, 0xffffffc080201ca8 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0xca>
ffffffc080201c7c: 83 46 36 00  	lbu	a3, 3(a2)
ffffffc080201c80: 13 97 de 03  	slli	a4, t4, 61
ffffffc080201c84: 2d 93	srli	a4, a4, 43
ffffffc080201c86: 93 14 6e 00  	slli	s1, t3, 6
ffffffc080201c8a: 93 f6 f6 03  	andi	a3, a3, 63
ffffffc080201c8e: c5 8e	or	a3, a3, s1
ffffffc080201c90: d9 8e	or	a3, a3, a4
ffffffc080201c92: 63 8d 66 08  	beq	a3, t1, 0xffffffc080201d2c <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc080201c96: 93 04 46 00  	addi	s1, a2, 4
ffffffc080201c9a: 4d b7	j	0xffffffc080201c3c <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x5e>
ffffffc080201c9c: 93 04 26 00  	addi	s1, a2, 2
ffffffc080201ca0: 93 96 6e 00  	slli	a3, t4, 6
ffffffc080201ca4: d9 8e	or	a3, a3, a4
ffffffc080201ca6: 59 bf	j	0xffffffc080201c3c <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x5e>
ffffffc080201ca8: 93 04 36 00  	addi	s1, a2, 3
ffffffc080201cac: 93 96 ce 00  	slli	a3, t4, 12
ffffffc080201cb0: b3 66 de 00  	or	a3, t3, a3
ffffffc080201cb4: 61 b7	j	0xffffffc080201c3c <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x5e>
ffffffc080201cb6: 63 0b 76 06  	beq	a2, t2, 0xffffffc080201d2c <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc080201cba: 83 06 06 00  	lb	a3, 0(a2)
ffffffc080201cbe: 63 d3 06 04  	bgez	a3, 0xffffffc080201d04 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x126>
ffffffc080201cc2: 93 f6 f6 0f  	andi	a3, a3, 255
ffffffc080201cc6: 13 07 00 0e  	li	a4, 224
ffffffc080201cca: 63 ed e6 02  	bltu	a3, a4, 0xffffffc080201d04 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x126>
ffffffc080201cce: 13 07 00 0f  	li	a4, 240
ffffffc080201cd2: 63 e9 e6 02  	bltu	a3, a4, 0xffffffc080201d04 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x126>
ffffffc080201cd6: 03 47 16 00  	lbu	a4, 1(a2)
ffffffc080201cda: 83 47 26 00  	lbu	a5, 2(a2)
ffffffc080201cde: 13 77 f7 03  	andi	a4, a4, 63
ffffffc080201ce2: 93 f7 f7 03  	andi	a5, a5, 63
ffffffc080201ce6: 03 46 36 00  	lbu	a2, 3(a2)
ffffffc080201cea: f6 16	slli	a3, a3, 61
ffffffc080201cec: ad 92	srli	a3, a3, 43
ffffffc080201cee: 32 07	slli	a4, a4, 12
ffffffc080201cf0: 9a 07	slli	a5, a5, 6
ffffffc080201cf2: 5d 8f	or	a4, a4, a5
ffffffc080201cf4: 13 76 f6 03  	andi	a2, a2, 63
ffffffc080201cf8: 59 8e	or	a2, a2, a4
ffffffc080201cfa: 55 8e	or	a2, a2, a3
ffffffc080201cfc: b7 06 11 00  	lui	a3, 272
ffffffc080201d00: 63 06 d6 02  	beq	a2, a3, 0xffffffc080201d2c <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc080201d04: 85 c1	beqz	a1, 0xffffffc080201d24 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x146>
ffffffc080201d06: 63 fd 35 01  	bgeu	a1, s3, 0xffffffc080201d20 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x142>
ffffffc080201d0a: 33 06 b9 00  	add	a2, s2, a1
ffffffc080201d0e: 03 06 06 00  	lb	a2, 0(a2)
ffffffc080201d12: 93 06 00 fc  	li	a3, -64
ffffffc080201d16: 63 57 d6 00  	bge	a2, a3, 0xffffffc080201d24 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x146>
ffffffc080201d1a: 01 46	li	a2, 0
ffffffc080201d1c: 11 e6	bnez	a2, 0xffffffc080201d28 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14a>
ffffffc080201d1e: 39 a0	j	0xffffffc080201d2c <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc080201d20: e3 9d 35 ff  	bne	a1, s3, 0xffffffc080201d1a <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x13c>
ffffffc080201d24: 4a 86	mv	a2, s2
ffffffc080201d26: 19 c2	beqz	a2, 0xffffffc080201d2c <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc080201d28: ae 89	mv	s3, a1
ffffffc080201d2a: 32 89	mv	s2, a2
ffffffc080201d2c: 63 8b 02 08  	beqz	t0, 0xffffffc080201dc2 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1e4>
ffffffc080201d30: 03 38 85 00  	ld	a6, 8(a0)
ffffffc080201d34: 93 05 00 02  	li	a1, 32
ffffffc080201d38: 63 f2 b9 02  	bgeu	s3, a1, 0xffffffc080201d5c <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x17e>
ffffffc080201d3c: 81 4f	li	t6, 0
ffffffc080201d3e: 63 80 09 06  	beqz	s3, 0xffffffc080201d9e <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1c0>
ffffffc080201d42: ce 85	mv	a1, s3
ffffffc080201d44: ca 86	mv	a3, s2
ffffffc080201d46: 03 86 06 00  	lb	a2, 0(a3)
ffffffc080201d4a: 85 06	addi	a3, a3, 1
ffffffc080201d4c: 13 26 06 fc  	slti	a2, a2, -64
ffffffc080201d50: 13 46 16 00  	xori	a2, a2, 1
ffffffc080201d54: fd 15	addi	a1, a1, -1
ffffffc080201d56: b2 9f	add	t6, t6, a2
ffffffc080201d58: fd f5	bnez	a1, 0xffffffc080201d46 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x168>
ffffffc080201d5a: 91 a0	j	0xffffffc080201d9e <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1c0>
ffffffc080201d5c: 93 05 79 00  	addi	a1, s2, 7
ffffffc080201d60: 93 f7 85 ff  	andi	a5, a1, -8
ffffffc080201d64: 33 87 27 41  	sub	a4, a5, s2
ffffffc080201d68: 63 ee e9 00  	bltu	s3, a4, 0xffffffc080201d84 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1a6>
ffffffc080201d6c: b3 88 e9 40  	sub	a7, s3, a4
ffffffc080201d70: 13 d3 38 00  	srli	t1, a7, 3
ffffffc080201d74: 93 35 13 00  	seqz	a1, t1
ffffffc080201d78: 13 36 97 00  	sltiu	a2, a4, 9
ffffffc080201d7c: 13 46 16 00  	xori	a2, a2, 1
ffffffc080201d80: d1 8d	or	a1, a1, a2
ffffffc080201d82: e9 c5	beqz	a1, 0xffffffc080201e4c <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x26e>
ffffffc080201d84: 81 4f	li	t6, 0
ffffffc080201d86: ce 85	mv	a1, s3
ffffffc080201d88: ca 86	mv	a3, s2
ffffffc080201d8a: 03 87 06 00  	lb	a4, 0(a3)
ffffffc080201d8e: 85 06	addi	a3, a3, 1
ffffffc080201d90: 13 27 07 fc  	slti	a4, a4, -64
ffffffc080201d94: 13 47 17 00  	xori	a4, a4, 1
ffffffc080201d98: fd 15	addi	a1, a1, -1
ffffffc080201d9a: ba 9f	add	t6, t6, a4
ffffffc080201d9c: fd f5	bnez	a1, 0xffffffc080201d8a <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1ac>
ffffffc080201d9e: 63 f2 0f 03  	bgeu	t6, a6, 0xffffffc080201dc2 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1e4>
ffffffc080201da2: 83 45 85 03  	lbu	a1, 56(a0)
ffffffc080201da6: 0d 46	li	a2, 3
ffffffc080201da8: 81 46	li	a3, 0
ffffffc080201daa: 63 83 c5 00  	beq	a1, a2, 0xffffffc080201db0 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1d2>
ffffffc080201dae: ae 86	mv	a3, a1
ffffffc080201db0: 8d 8a	andi	a3, a3, 3
ffffffc080201db2: b3 05 f8 41  	sub	a1, a6, t6
ffffffc080201db6: 9d c6	beqz	a3, 0xffffffc080201de4 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x206>
ffffffc080201db8: 05 46	li	a2, 1
ffffffc080201dba: 63 98 c6 02  	bne	a3, a2, 0xffffffc080201dea <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x20c>
ffffffc080201dbe: 01 4b	li	s6, 0
ffffffc080201dc0: 15 a8	j	0xffffffc080201df4 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x216>
ffffffc080201dc2: 0c 75	ld	a1, 40(a0)
ffffffc080201dc4: 08 71	ld	a0, 32(a0)
ffffffc080201dc6: 9c 6d	ld	a5, 24(a1)
ffffffc080201dc8: ca 85	mv	a1, s2
ffffffc080201dca: 4e 86	mv	a2, s3
ffffffc080201dcc: a6 60	ld	ra, 72(sp)
ffffffc080201dce: 06 64	ld	s0, 64(sp)
ffffffc080201dd0: e2 74	ld	s1, 56(sp)
ffffffc080201dd2: 42 79	ld	s2, 48(sp)
ffffffc080201dd4: a2 79	ld	s3, 40(sp)
ffffffc080201dd6: 02 7a	ld	s4, 32(sp)
ffffffc080201dd8: e2 6a	ld	s5, 24(sp)
ffffffc080201dda: 42 6b	ld	s6, 16(sp)
ffffffc080201ddc: a2 6b	ld	s7, 8(sp)
ffffffc080201dde: 02 6c	ld	s8, 0(sp)
ffffffc080201de0: 61 61	addi	sp, sp, 80
ffffffc080201de2: 82 87	jr	a5
ffffffc080201de4: 2e 8b	mv	s6, a1
ffffffc080201de6: b6 85	mv	a1, a3
ffffffc080201de8: 31 a0	j	0xffffffc080201df4 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x216>
ffffffc080201dea: 13 86 15 00  	addi	a2, a1, 1
ffffffc080201dee: 85 81	srli	a1, a1, 1
ffffffc080201df0: 13 5b 16 00  	srli	s6, a2, 1
ffffffc080201df4: 03 3a 05 02  	ld	s4, 32(a0)
ffffffc080201df8: 83 3b 85 02  	ld	s7, 40(a0)
ffffffc080201dfc: 03 2c 45 03  	lw	s8, 52(a0)
ffffffc080201e00: 93 84 15 00  	addi	s1, a1, 1
ffffffc080201e04: fd 14	addi	s1, s1, -1
ffffffc080201e06: 89 c8	beqz	s1, 0xffffffc080201e18 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x23a>
ffffffc080201e08: 03 b6 0b 02  	ld	a2, 32(s7)
ffffffc080201e0c: 52 85	mv	a0, s4
ffffffc080201e0e: e2 85	mv	a1, s8
ffffffc080201e10: 02 96	jalr	a2
ffffffc080201e12: 6d d9	beqz	a0, 0xffffffc080201e04 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x226>
ffffffc080201e14: 85 4a	li	s5, 1
ffffffc080201e16: 61 a2	j	0xffffffc080201f9e <.LBB18_77+0x104>
ffffffc080201e18: 37 05 11 00  	lui	a0, 272
ffffffc080201e1c: 85 4a	li	s5, 1
ffffffc080201e1e: 63 00 ac 18  	beq	s8, a0, 0xffffffc080201f9e <.LBB18_77+0x104>
ffffffc080201e22: 83 b6 8b 01  	ld	a3, 24(s7)
ffffffc080201e26: 52 85	mv	a0, s4
ffffffc080201e28: ca 85	mv	a1, s2
ffffffc080201e2a: 4e 86	mv	a2, s3
ffffffc080201e2c: 82 96	jalr	a3
ffffffc080201e2e: 63 18 05 16  	bnez	a0, 0xffffffc080201f9e <.LBB18_77+0x104>
ffffffc080201e32: 81 44	li	s1, 0
ffffffc080201e34: 63 02 9b 16  	beq	s6, s1, 0xffffffc080201f98 <.LBB18_77+0xfe>
ffffffc080201e38: 03 b6 0b 02  	ld	a2, 32(s7)
ffffffc080201e3c: 85 04	addi	s1, s1, 1
ffffffc080201e3e: 52 85	mv	a0, s4
ffffffc080201e40: e2 85	mv	a1, s8
ffffffc080201e42: 02 96	jalr	a2
ffffffc080201e44: 65 d9	beqz	a0, 0xffffffc080201e34 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x256>
ffffffc080201e46: 13 85 f4 ff  	addi	a0, s1, -1
ffffffc080201e4a: 81 aa	j	0xffffffc080201f9a <.LBB18_77+0x100>
ffffffc080201e4c: 13 f6 78 00  	andi	a2, a7, 7
ffffffc080201e50: 81 45	li	a1, 0
ffffffc080201e52: 11 cf	beqz	a4, 0xffffffc080201e6e <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x290>
ffffffc080201e54: b3 07 f9 40  	sub	a5, s2, a5
ffffffc080201e58: ca 84	mv	s1, s2
ffffffc080201e5a: 83 86 04 00  	lb	a3, 0(s1)
ffffffc080201e5e: 85 04	addi	s1, s1, 1
ffffffc080201e60: 93 a6 06 fc  	slti	a3, a3, -64
ffffffc080201e64: 93 c6 16 00  	xori	a3, a3, 1
ffffffc080201e68: 85 07	addi	a5, a5, 1
ffffffc080201e6a: b6 95	add	a1, a1, a3
ffffffc080201e6c: fd f7	bnez	a5, 0xffffffc080201e5a <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x27c>
ffffffc080201e6e: b3 03 e9 00  	add	t2, s2, a4
ffffffc080201e72: 81 47	li	a5, 0
ffffffc080201e74: 11 ce	beqz	a2, 0xffffffc080201e90 <.LBB18_76>
ffffffc080201e76: 93 f6 88 ff  	andi	a3, a7, -8
ffffffc080201e7a: 9e 96	add	a3, a3, t2
ffffffc080201e7c: 03 87 06 00  	lb	a4, 0(a3)
ffffffc080201e80: 85 06	addi	a3, a3, 1
ffffffc080201e82: 13 27 07 fc  	slti	a4, a4, -64
ffffffc080201e86: 13 47 17 00  	xori	a4, a4, 1
ffffffc080201e8a: 7d 16	addi	a2, a2, -1
ffffffc080201e8c: ba 97	add	a5, a5, a4
ffffffc080201e8e: 7d f6	bnez	a2, 0xffffffc080201e7c <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x29e>

ffffffc080201e90 <.LBB18_76>:
ffffffc080201e90: 17 36 00 00  	auipc	a2, 3
ffffffc080201e94: 13 06 86 19  	addi	a2, a2, 408
ffffffc080201e98: 18 62	ld	a4, 0(a2)

ffffffc080201e9a <.LBB18_77>:
ffffffc080201e9a: 17 36 00 00  	auipc	a2, 3
ffffffc080201e9e: 13 06 66 19  	addi	a2, a2, 406
ffffffc080201ea2: 83 32 06 00  	ld	t0, 0(a2)
ffffffc080201ea6: 37 16 00 10  	lui	a2, 65537
ffffffc080201eaa: 12 06	slli	a2, a2, 4
ffffffc080201eac: 05 06	addi	a2, a2, 1
ffffffc080201eae: 42 06	slli	a2, a2, 16
ffffffc080201eb0: 93 08 16 00  	addi	a7, a2, 1
ffffffc080201eb4: b3 8f b7 00  	add	t6, a5, a1
ffffffc080201eb8: 1d a0	j	0xffffffc080201ede <.LBB18_77+0x44>
ffffffc080201eba: 93 97 3e 00  	slli	a5, t4, 3
ffffffc080201ebe: be 93	add	t2, t2, a5
ffffffc080201ec0: 33 03 de 41  	sub	t1, t3, t4
ffffffc080201ec4: 93 f5 3e 00  	andi	a1, t4, 3
ffffffc080201ec8: b3 f7 54 00  	and	a5, s1, t0
ffffffc080201ecc: a1 80	srli	s1, s1, 8
ffffffc080201ece: b3 f4 54 00  	and	s1, s1, t0
ffffffc080201ed2: a6 97	add	a5, a5, s1
ffffffc080201ed4: b3 87 17 03  	mul	a5, a5, a7
ffffffc080201ed8: c1 93	srli	a5, a5, 48
ffffffc080201eda: be 9f	add	t6, t6, a5
ffffffc080201edc: a5 ed	bnez	a1, 0xffffffc080201f54 <.LBB18_77+0xba>
ffffffc080201ede: e3 00 03 ec  	beqz	t1, 0xffffffc080201d9e <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1c0>
ffffffc080201ee2: 1a 8e	mv	t3, t1
ffffffc080201ee4: 93 06 00 0c  	li	a3, 192
ffffffc080201ee8: 9a 8e	mv	t4, t1
ffffffc080201eea: 63 64 d3 00  	bltu	t1, a3, 0xffffffc080201ef2 <.LBB18_77+0x58>
ffffffc080201eee: 93 0e 00 0c  	li	t4, 192
ffffffc080201ef2: 93 f7 ce 0f  	andi	a5, t4, 252
ffffffc080201ef6: 93 96 37 00  	slli	a3, a5, 3
ffffffc080201efa: 33 8f d3 00  	add	t5, t2, a3
ffffffc080201efe: 81 44	li	s1, 0
ffffffc080201f00: cd df	beqz	a5, 0xffffffc080201eba <.LBB18_77+0x20>
ffffffc080201f02: 9e 87	mv	a5, t2
ffffffc080201f04: 8c 63	ld	a1, 0(a5)
ffffffc080201f06: 93 c6 f5 ff  	not	a3, a1
ffffffc080201f0a: 9d 82	srli	a3, a3, 7
ffffffc080201f0c: 99 81	srli	a1, a1, 6
ffffffc080201f0e: 90 67	ld	a2, 8(a5)
ffffffc080201f10: d5 8d	or	a1, a1, a3
ffffffc080201f12: f9 8d	and	a1, a1, a4
ffffffc080201f14: a6 95	add	a1, a1, s1
ffffffc080201f16: 93 46 f6 ff  	not	a3, a2
ffffffc080201f1a: 9d 82	srli	a3, a3, 7
ffffffc080201f1c: 19 82	srli	a2, a2, 6
ffffffc080201f1e: 84 6b	ld	s1, 16(a5)
ffffffc080201f20: 55 8e	or	a2, a2, a3
ffffffc080201f22: 79 8e	and	a2, a2, a4
ffffffc080201f24: b2 95	add	a1, a1, a2
ffffffc080201f26: 13 c6 f4 ff  	not	a2, s1
ffffffc080201f2a: 1d 82	srli	a2, a2, 7
ffffffc080201f2c: 93 d6 64 00  	srli	a3, s1, 6
ffffffc080201f30: 84 6f	ld	s1, 24(a5)
ffffffc080201f32: 55 8e	or	a2, a2, a3
ffffffc080201f34: 79 8e	and	a2, a2, a4
ffffffc080201f36: b2 95	add	a1, a1, a2
ffffffc080201f38: 13 c6 f4 ff  	not	a2, s1
ffffffc080201f3c: 1d 82	srli	a2, a2, 7
ffffffc080201f3e: 93 d6 64 00  	srli	a3, s1, 6
ffffffc080201f42: 55 8e	or	a2, a2, a3
ffffffc080201f44: 79 8e	and	a2, a2, a4
ffffffc080201f46: 93 87 07 02  	addi	a5, a5, 32
ffffffc080201f4a: b3 04 b6 00  	add	s1, a2, a1
ffffffc080201f4e: e3 9b e7 fb  	bne	a5, t5, 0xffffffc080201f04 <.LBB18_77+0x6a>
ffffffc080201f52: a5 b7	j	0xffffffc080201eba <.LBB18_77+0x20>
ffffffc080201f54: 93 05 00 0c  	li	a1, 192
ffffffc080201f58: 63 64 be 00  	bltu	t3, a1, 0xffffffc080201f60 <.LBB18_77+0xc6>
ffffffc080201f5c: 13 0e 00 0c  	li	t3, 192
ffffffc080201f60: 81 45	li	a1, 0
ffffffc080201f62: 13 76 3e 00  	andi	a2, t3, 3
ffffffc080201f66: 93 17 36 00  	slli	a5, a2, 3
ffffffc080201f6a: 03 36 0f 00  	ld	a2, 0(t5)
ffffffc080201f6e: 21 0f	addi	t5, t5, 8
ffffffc080201f70: 93 46 f6 ff  	not	a3, a2
ffffffc080201f74: 9d 82	srli	a3, a3, 7
ffffffc080201f76: 19 82	srli	a2, a2, 6
ffffffc080201f78: 55 8e	or	a2, a2, a3
ffffffc080201f7a: 79 8e	and	a2, a2, a4
ffffffc080201f7c: e1 17	addi	a5, a5, -8
ffffffc080201f7e: b2 95	add	a1, a1, a2
ffffffc080201f80: ed f7	bnez	a5, 0xffffffc080201f6a <.LBB18_77+0xd0>
ffffffc080201f82: 33 f6 55 00  	and	a2, a1, t0
ffffffc080201f86: a1 81	srli	a1, a1, 8
ffffffc080201f88: b3 f5 55 00  	and	a1, a1, t0
ffffffc080201f8c: b2 95	add	a1, a1, a2
ffffffc080201f8e: b3 85 15 03  	mul	a1, a1, a7
ffffffc080201f92: c1 91	srli	a1, a1, 48
ffffffc080201f94: ae 9f	add	t6, t6, a1
ffffffc080201f96: 21 b5	j	0xffffffc080201d9e <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1c0>
ffffffc080201f98: 5a 85	mv	a0, s6
ffffffc080201f9a: b3 3a 65 01  	sltu	s5, a0, s6
ffffffc080201f9e: 56 85	mv	a0, s5
ffffffc080201fa0: a6 60	ld	ra, 72(sp)
ffffffc080201fa2: 06 64	ld	s0, 64(sp)
ffffffc080201fa4: e2 74	ld	s1, 56(sp)
ffffffc080201fa6: 42 79	ld	s2, 48(sp)
ffffffc080201fa8: a2 79	ld	s3, 40(sp)
ffffffc080201faa: 02 7a	ld	s4, 32(sp)
ffffffc080201fac: e2 6a	ld	s5, 24(sp)
ffffffc080201fae: 42 6b	ld	s6, 16(sp)
ffffffc080201fb0: a2 6b	ld	s7, 8(sp)
ffffffc080201fb2: 02 6c	ld	s8, 0(sp)
ffffffc080201fb4: 61 61	addi	sp, sp, 80
ffffffc080201fb6: 82 80	ret

ffffffc080201fb8 <_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$::fmt::h26af117cb2cfde4a>:
ffffffc080201fb8: 41 11	addi	sp, sp, -16
ffffffc080201fba: 06 e4	sd	ra, 8(sp)
ffffffc080201fbc: 22 e0	sd	s0, 0(sp)
ffffffc080201fbe: 00 08	addi	s0, sp, 16
ffffffc080201fc0: 10 65	ld	a2, 8(a0)
ffffffc080201fc2: 08 61	ld	a0, 0(a0)
ffffffc080201fc4: 1c 6e	ld	a5, 24(a2)
ffffffc080201fc6: a2 60	ld	ra, 8(sp)
ffffffc080201fc8: 02 64	ld	s0, 0(sp)
ffffffc080201fca: 41 01	addi	sp, sp, 16
ffffffc080201fcc: 82 87	jr	a5
ffffffc080201fce: 41 11	addi	sp, sp, -16
ffffffc080201fd0: 06 e4	sd	ra, 8(sp)
ffffffc080201fd2: 22 e0	sd	s0, 0(sp)
ffffffc080201fd4: 00 08	addi	s0, sp, 16
ffffffc080201fd6: 90 75	ld	a2, 40(a1)
ffffffc080201fd8: 88 71	ld	a0, 32(a1)
ffffffc080201fda: 1c 6e	ld	a5, 24(a2)

ffffffc080201fdc <.LBB20_1>:
ffffffc080201fdc: 97 15 00 00  	auipc	a1, 1
ffffffc080201fe0: 93 85 45 2e  	addi	a1, a1, 740
ffffffc080201fe4: 15 46	li	a2, 5
ffffffc080201fe6: a2 60	ld	ra, 8(sp)
ffffffc080201fe8: 02 64	ld	s0, 0(sp)
ffffffc080201fea: 41 01	addi	sp, sp, 16
ffffffc080201fec: 82 87	jr	a5

ffffffc080201fee <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::h1d24ea26744595e7>:
ffffffc080201fee: 41 11	addi	sp, sp, -16
ffffffc080201ff0: 06 e4	sd	ra, 8(sp)
ffffffc080201ff2: 22 e0	sd	s0, 0(sp)
ffffffc080201ff4: 00 08	addi	s0, sp, 16
ffffffc080201ff6: 14 61	ld	a3, 0(a0)
ffffffc080201ff8: 10 65	ld	a2, 8(a0)
ffffffc080201ffa: 2e 85	mv	a0, a1
ffffffc080201ffc: b6 85	mv	a1, a3
ffffffc080201ffe: a2 60	ld	ra, 8(sp)
ffffffc080202000: 02 64	ld	s0, 0(sp)
ffffffc080202002: 41 01	addi	sp, sp, 16
ffffffc080202004: 17 03 00 00  	auipc	t1, 0
ffffffc080202008: 67 00 a3 bd  	jr	-1062(t1)

ffffffc08020200c <core::panicking::panic::h2fcd3526658087dd>:
ffffffc08020200c: 5d 71	addi	sp, sp, -80
ffffffc08020200e: 86 e4	sd	ra, 72(sp)
ffffffc080202010: a2 e0	sd	s0, 64(sp)
ffffffc080202012: 80 08	addi	s0, sp, 80
ffffffc080202014: 23 30 a4 fe  	sd	a0, -32(s0)
ffffffc080202018: 13 05 b0 02  	li	a0, 43
ffffffc08020201c: 23 34 a4 fe  	sd	a0, -24(s0)
ffffffc080202020: 13 05 04 fe  	addi	a0, s0, -32
ffffffc080202024: 23 38 a4 fa  	sd	a0, -80(s0)
ffffffc080202028: 05 45	li	a0, 1
ffffffc08020202a: 23 3c a4 fa  	sd	a0, -72(s0)
ffffffc08020202e: 23 30 04 fc  	sd	zero, -64(s0)

ffffffc080202032 <.LBB22_1>:
ffffffc080202032: 17 25 00 00  	auipc	a0, 2
ffffffc080202036: 13 05 e5 82  	addi	a0, a0, -2002
ffffffc08020203a: 23 38 a4 fc  	sd	a0, -48(s0)
ffffffc08020203e: 23 3c 04 fc  	sd	zero, -40(s0)
ffffffc080202042: 13 05 04 fb  	addi	a0, s0, -80
ffffffc080202046: 97 00 00 00  	auipc	ra, 0
ffffffc08020204a: e7 80 a0 00  	jalr	10(ra)
ffffffc08020204e: 00 00	unimp	

ffffffc080202050 <core::panicking::panic_fmt::hb3aa97d7c990d54f>:
ffffffc080202050: 39 71	addi	sp, sp, -64
ffffffc080202052: 06 fc	sd	ra, 56(sp)
ffffffc080202054: 22 f8	sd	s0, 48(sp)
ffffffc080202056: 80 00	addi	s0, sp, 64

ffffffc080202058 <.LBB23_1>:
ffffffc080202058: 17 26 00 00  	auipc	a2, 2
ffffffc08020205c: 13 06 86 80  	addi	a2, a2, -2040
ffffffc080202060: 23 34 c4 fc  	sd	a2, -56(s0)

ffffffc080202064 <.LBB23_2>:
ffffffc080202064: 17 16 00 00  	auipc	a2, 1
ffffffc080202068: 13 06 46 26  	addi	a2, a2, 612
ffffffc08020206c: 23 38 c4 fc  	sd	a2, -48(s0)
ffffffc080202070: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc080202074: 23 30 b4 fe  	sd	a1, -32(s0)
ffffffc080202078: 05 45	li	a0, 1
ffffffc08020207a: 23 04 a4 fe  	sb	a0, -24(s0)
ffffffc08020207e: 13 05 84 fc  	addi	a0, s0, -56
ffffffc080202082: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080202086: e7 80 e0 f7  	jalr	-130(ra)
ffffffc08020208a: 00 00	unimp	

ffffffc08020208c <core::result::unwrap_failed::h88e925ce5db4cc37>:
ffffffc08020208c: 19 71	addi	sp, sp, -128
ffffffc08020208e: 86 fc	sd	ra, 120(sp)
ffffffc080202090: a2 f8	sd	s0, 112(sp)
ffffffc080202092: 00 01	addi	s0, sp, 128
ffffffc080202094: 23 30 a4 f8  	sd	a0, -128(s0)
ffffffc080202098: 13 05 b0 02  	li	a0, 43
ffffffc08020209c: 23 34 a4 f8  	sd	a0, -120(s0)
ffffffc0802020a0: 23 38 b4 f8  	sd	a1, -112(s0)
ffffffc0802020a4: 23 3c c4 f8  	sd	a2, -104(s0)
ffffffc0802020a8: 13 05 04 f8  	addi	a0, s0, -128
ffffffc0802020ac: 23 38 a4 fc  	sd	a0, -48(s0)

ffffffc0802020b0 <.LBB24_1>:
ffffffc0802020b0: 17 05 00 00  	auipc	a0, 0
ffffffc0802020b4: 13 05 e5 f3  	addi	a0, a0, -194
ffffffc0802020b8: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc0802020bc: 13 05 04 f9  	addi	a0, s0, -112
ffffffc0802020c0: 23 30 a4 fe  	sd	a0, -32(s0)

ffffffc0802020c4 <.LBB24_2>:
ffffffc0802020c4: 17 05 00 00  	auipc	a0, 0
ffffffc0802020c8: 13 05 45 ef  	addi	a0, a0, -268
ffffffc0802020cc: 23 34 a4 fe  	sd	a0, -24(s0)

ffffffc0802020d0 <.LBB24_3>:
ffffffc0802020d0: 17 15 00 00  	auipc	a0, 1
ffffffc0802020d4: 13 05 05 22  	addi	a0, a0, 544
ffffffc0802020d8: 23 30 a4 fa  	sd	a0, -96(s0)
ffffffc0802020dc: 09 45	li	a0, 2
ffffffc0802020de: 23 34 a4 fa  	sd	a0, -88(s0)
ffffffc0802020e2: 23 38 04 fa  	sd	zero, -80(s0)
ffffffc0802020e6: 93 05 04 fd  	addi	a1, s0, -48
ffffffc0802020ea: 23 30 b4 fc  	sd	a1, -64(s0)
ffffffc0802020ee: 23 34 a4 fc  	sd	a0, -56(s0)
ffffffc0802020f2: 13 05 04 fa  	addi	a0, s0, -96
ffffffc0802020f6: b6 85	mv	a1, a3
ffffffc0802020f8: 97 00 00 00  	auipc	ra, 0
ffffffc0802020fc: e7 80 80 f5  	jalr	-168(ra)
ffffffc080202100: 00 00	unimp	

ffffffc080202102 <klog::sbi::shutdown::hc8a1e6990b5d7543>:
ffffffc080202102: 19 71	addi	sp, sp, -128
ffffffc080202104: 86 fc	sd	ra, 120(sp)
ffffffc080202106: a2 f8	sd	s0, 112(sp)
ffffffc080202108: 00 01	addi	s0, sp, 128
ffffffc08020210a: a1 48	li	a7, 8
ffffffc08020210c: 81 45	li	a1, 0
ffffffc08020210e: 01 46	li	a2, 0
ffffffc080202110: 01 45	li	a0, 0
ffffffc080202112: 73 00 00 00  	ecall	

ffffffc080202116 <.LBB25_1>:
ffffffc080202116: 17 15 00 00  	auipc	a0, 1
ffffffc08020211a: 13 05 a5 25  	addi	a0, a0, 602
ffffffc08020211e: 23 30 a4 fc  	sd	a0, -64(s0)
ffffffc080202122: 05 45	li	a0, 1
ffffffc080202124: 23 34 a4 fc  	sd	a0, -56(s0)
ffffffc080202128: 23 38 04 fc  	sd	zero, -48(s0)

ffffffc08020212c <.LBB25_2>:
ffffffc08020212c: 97 15 00 00  	auipc	a1, 1
ffffffc080202130: 93 85 45 73  	addi	a1, a1, 1844
ffffffc080202134: 23 30 b4 fe  	sd	a1, -32(s0)
ffffffc080202138: 23 34 04 fe  	sd	zero, -24(s0)
ffffffc08020213c: 93 05 04 fc  	addi	a1, s0, -64
ffffffc080202140: 23 38 b4 fa  	sd	a1, -80(s0)

ffffffc080202144 <.LBB25_3>:
ffffffc080202144: 97 05 00 00  	auipc	a1, 0
ffffffc080202148: 93 85 a5 9f  	addi	a1, a1, -1542
ffffffc08020214c: 23 3c b4 fa  	sd	a1, -72(s0)

ffffffc080202150 <.LBB25_4>:
ffffffc080202150: 97 15 00 00  	auipc	a1, 1
ffffffc080202154: 93 85 05 1f  	addi	a1, a1, 496
ffffffc080202158: 23 30 b4 f8  	sd	a1, -128(s0)
ffffffc08020215c: 23 34 a4 f8  	sd	a0, -120(s0)
ffffffc080202160: 23 38 04 f8  	sd	zero, -112(s0)
ffffffc080202164: 93 05 04 fb  	addi	a1, s0, -80
ffffffc080202168: 23 30 b4 fa  	sd	a1, -96(s0)
ffffffc08020216c: 23 34 a4 fa  	sd	a0, -88(s0)

ffffffc080202170 <.LBB25_5>:
ffffffc080202170: 97 15 00 00  	auipc	a1, 1
ffffffc080202174: 93 85 05 23  	addi	a1, a1, 560
ffffffc080202178: 13 05 04 f8  	addi	a0, s0, -128
ffffffc08020217c: 97 00 00 00  	auipc	ra, 0
ffffffc080202180: e7 80 40 ed  	jalr	-300(ra)
ffffffc080202184: 00 00	unimp	
ffffffc080202186: 41 11	addi	sp, sp, -16
ffffffc080202188: 06 e4	sd	ra, 8(sp)
ffffffc08020218a: 22 e0	sd	s0, 0(sp)
ffffffc08020218c: 00 08	addi	s0, sp, 16
ffffffc08020218e: 88 61	ld	a0, 0(a1)
ffffffc080202190: 13 35 55 00  	sltiu	a0, a0, 5
ffffffc080202194: a2 60	ld	ra, 8(sp)
ffffffc080202196: 02 64	ld	s0, 0(sp)
ffffffc080202198: 41 01	addi	sp, sp, 16
ffffffc08020219a: 82 80	ret
ffffffc08020219c: 55 71	addi	sp, sp, -208
ffffffc08020219e: 86 e5	sd	ra, 200(sp)
ffffffc0802021a0: a2 e1	sd	s0, 192(sp)
ffffffc0802021a2: 80 09	addi	s0, sp, 208
ffffffc0802021a4: 88 61	ld	a0, 0(a1)
ffffffc0802021a6: 11 46	li	a2, 4
ffffffc0802021a8: 63 67 a6 10  	bltu	a2, a0, 0xffffffc0802022b6 <.LBB27_22+0x1a>
ffffffc0802021ac: 09 46	li	a2, 2
ffffffc0802021ae: 63 47 a6 00  	blt	a2, a0, 0xffffffc0802021bc <.LBB25_5+0x4c>
ffffffc0802021b2: 05 46	li	a2, 1
ffffffc0802021b4: 63 1a c5 00  	bne	a0, a2, 0xffffffc0802021c8 <.LBB25_5+0x58>
ffffffc0802021b8: 7d 46	li	a2, 31
ffffffc0802021ba: 21 a8	j	0xffffffc0802021d2 <.LBB25_5+0x62>
ffffffc0802021bc: 0d 46	li	a2, 3
ffffffc0802021be: 63 18 c5 00  	bne	a0, a2, 0xffffffc0802021ce <.LBB25_5+0x5e>
ffffffc0802021c2: 13 06 20 02  	li	a2, 34
ffffffc0802021c6: 31 a0	j	0xffffffc0802021d2 <.LBB25_5+0x62>
ffffffc0802021c8: 13 06 d0 05  	li	a2, 93
ffffffc0802021cc: 19 a0	j	0xffffffc0802021d2 <.LBB25_5+0x62>
ffffffc0802021ce: 13 06 00 02  	li	a2, 32
ffffffc0802021d2: 23 2a c4 f2  	sw	a2, -204(s0)
ffffffc0802021d6: b0 71	ld	a2, 96(a1)
ffffffc0802021d8: 89 46	li	a3, 2
ffffffc0802021da: 23 34 a4 f8  	sd	a0, -120(s0)
ffffffc0802021de: 63 00 d6 0e  	beq	a2, a3, 0xffffffc0802022be <.LBB27_23>
ffffffc0802021e2: a8 79	ld	a0, 112(a1)
ffffffc0802021e4: b0 75	ld	a2, 104(a1)
ffffffc0802021e6: b4 5d	lw	a3, 120(a1)
ffffffc0802021e8: 23 38 c4 f8  	sd	a2, -112(s0)
ffffffc0802021ec: 23 3c a4 f8  	sd	a0, -104(s0)
ffffffc0802021f0: e5 c6	beqz	a3, 0xffffffc0802022d8 <.LBB27_25>
ffffffc0802021f2: e8 5d	lw	a0, 124(a1)
ffffffc0802021f4: 23 22 a4 fa  	sw	a0, -92(s0)
ffffffc0802021f8: 13 85 85 01  	addi	a0, a1, 24
ffffffc0802021fc: 23 34 a4 fa  	sd	a0, -88(s0)
ffffffc080202200: 13 05 44 f3  	addi	a0, s0, -204
ffffffc080202204: 23 3c a4 f2  	sd	a0, -200(s0)

ffffffc080202208 <.LBB27_15>:
ffffffc080202208: 17 f5 ff ff  	auipc	a0, 1048575
ffffffc08020220c: 13 05 45 68  	addi	a0, a0, 1668
ffffffc080202210: 23 30 a4 f4  	sd	a0, -192(s0)
ffffffc080202214: 13 05 84 f8  	addi	a0, s0, -120
ffffffc080202218: 23 34 a4 f4  	sd	a0, -184(s0)

ffffffc08020221c <.LBB27_16>:
ffffffc08020221c: 17 05 00 00  	auipc	a0, 0
ffffffc080202220: 13 05 a5 3d  	addi	a0, a0, 986
ffffffc080202224: 23 38 a4 f4  	sd	a0, -176(s0)
ffffffc080202228: 13 05 04 f9  	addi	a0, s0, -112
ffffffc08020222c: 23 3c a4 f4  	sd	a0, -168(s0)

ffffffc080202230 <.LBB27_17>:
ffffffc080202230: 17 05 00 00  	auipc	a0, 0
ffffffc080202234: 13 05 e5 db  	addi	a0, a0, -578
ffffffc080202238: 23 30 a4 f6  	sd	a0, -160(s0)
ffffffc08020223c: 13 05 44 fa  	addi	a0, s0, -92
ffffffc080202240: 23 34 a4 f6  	sd	a0, -152(s0)

ffffffc080202244 <.LBB27_18>:
ffffffc080202244: 17 f5 ff ff  	auipc	a0, 1048575
ffffffc080202248: 13 05 a5 67  	addi	a0, a0, 1658
ffffffc08020224c: 23 38 a4 f6  	sd	a0, -144(s0)
ffffffc080202250: 13 05 84 fa  	addi	a0, s0, -88
ffffffc080202254: 23 3c a4 f6  	sd	a0, -136(s0)

ffffffc080202258 <.LBB27_19>:
ffffffc080202258: 17 05 00 00  	auipc	a0, 0
ffffffc08020225c: 13 05 85 13  	addi	a0, a0, 312
ffffffc080202260: 23 30 a4 f8  	sd	a0, -128(s0)
ffffffc080202264: 13 05 84 fe  	addi	a0, s0, -24
ffffffc080202268: 23 38 a4 fa  	sd	a0, -80(s0)

ffffffc08020226c <.LBB27_20>:
ffffffc08020226c: 17 15 00 00  	auipc	a0, 1
ffffffc080202270: 13 05 c5 15  	addi	a0, a0, 348
ffffffc080202274: 23 3c a4 fa  	sd	a0, -72(s0)
ffffffc080202278: 19 45	li	a0, 6
ffffffc08020227a: 23 30 a4 fc  	sd	a0, -64(s0)

ffffffc08020227e <.LBB27_21>:
ffffffc08020227e: 17 15 00 00  	auipc	a0, 1
ffffffc080202282: 13 05 a5 1a  	addi	a0, a0, 426
ffffffc080202286: 23 34 a4 fc  	sd	a0, -56(s0)
ffffffc08020228a: 15 45	li	a0, 5
ffffffc08020228c: 23 38 a4 fc  	sd	a0, -48(s0)
ffffffc080202290: 93 05 84 f3  	addi	a1, s0, -200
ffffffc080202294: 23 3c b4 fc  	sd	a1, -40(s0)
ffffffc080202298: 23 30 a4 fe  	sd	a0, -32(s0)

ffffffc08020229c <.LBB27_22>:
ffffffc08020229c: 97 15 00 00  	auipc	a1, 1
ffffffc0802022a0: 93 85 45 43  	addi	a1, a1, 1076
ffffffc0802022a4: 13 05 04 fb  	addi	a0, s0, -80
ffffffc0802022a8: 13 06 84 fb  	addi	a2, s0, -72
ffffffc0802022ac: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc0802022b0: e7 80 20 6d  	jalr	1746(ra)
ffffffc0802022b4: 1d ed	bnez	a0, 0xffffffc0802022f2 <.LBB27_27>
ffffffc0802022b6: ae 60	ld	ra, 200(sp)
ffffffc0802022b8: 0e 64	ld	s0, 192(sp)
ffffffc0802022ba: 69 61	addi	sp, sp, 208
ffffffc0802022bc: 82 80	ret

ffffffc0802022be <.LBB27_23>:
ffffffc0802022be: 17 15 00 00  	auipc	a0, 1
ffffffc0802022c2: 13 05 25 28  	addi	a0, a0, 642

ffffffc0802022c6 <.LBB27_24>:
ffffffc0802022c6: 97 15 00 00  	auipc	a1, 1
ffffffc0802022ca: 93 85 25 2e  	addi	a1, a1, 738
ffffffc0802022ce: 97 00 00 00  	auipc	ra, 0
ffffffc0802022d2: e7 80 e0 d3  	jalr	-706(ra)
ffffffc0802022d6: 00 00	unimp	

ffffffc0802022d8 <.LBB27_25>:
ffffffc0802022d8: 17 15 00 00  	auipc	a0, 1
ffffffc0802022dc: 13 05 85 26  	addi	a0, a0, 616

ffffffc0802022e0 <.LBB27_26>:
ffffffc0802022e0: 97 15 00 00  	auipc	a1, 1
ffffffc0802022e4: 93 85 05 2b  	addi	a1, a1, 688
ffffffc0802022e8: 97 00 00 00  	auipc	ra, 0
ffffffc0802022ec: e7 80 40 d2  	jalr	-732(ra)
ffffffc0802022f0: 00 00	unimp	

ffffffc0802022f2 <.LBB27_27>:
ffffffc0802022f2: 17 15 00 00  	auipc	a0, 1
ffffffc0802022f6: 13 05 e5 40  	addi	a0, a0, 1038

ffffffc0802022fa <.LBB27_28>:
ffffffc0802022fa: 17 16 00 00  	auipc	a2, 1
ffffffc0802022fe: 13 06 66 43  	addi	a2, a2, 1078

ffffffc080202302 <.LBB27_29>:
ffffffc080202302: 97 16 00 00  	auipc	a3, 1
ffffffc080202306: 93 86 e6 46  	addi	a3, a3, 1134
ffffffc08020230a: 93 05 84 fe  	addi	a1, s0, -24
ffffffc08020230e: 97 00 00 00  	auipc	ra, 0
ffffffc080202312: e7 80 e0 d7  	jalr	-642(ra)
ffffffc080202316: 00 00	unimp	
ffffffc080202318: 19 71	addi	sp, sp, -128
ffffffc08020231a: 86 fc	sd	ra, 120(sp)
ffffffc08020231c: a2 f8	sd	s0, 112(sp)
ffffffc08020231e: 00 01	addi	s0, sp, 128

ffffffc080202320 <.LBB28_1>:
ffffffc080202320: 17 15 00 00  	auipc	a0, 1
ffffffc080202324: 13 05 05 30  	addi	a0, a0, 768
ffffffc080202328: 23 30 a4 fc  	sd	a0, -64(s0)
ffffffc08020232c: 05 45	li	a0, 1
ffffffc08020232e: 23 34 a4 fc  	sd	a0, -56(s0)
ffffffc080202332: 23 38 04 fc  	sd	zero, -48(s0)

ffffffc080202336 <.LBB28_2>:
ffffffc080202336: 97 15 00 00  	auipc	a1, 1
ffffffc08020233a: 93 85 a5 52  	addi	a1, a1, 1322
ffffffc08020233e: 23 30 b4 fe  	sd	a1, -32(s0)
ffffffc080202342: 23 34 04 fe  	sd	zero, -24(s0)
ffffffc080202346: 93 05 04 fc  	addi	a1, s0, -64
ffffffc08020234a: 23 38 b4 fa  	sd	a1, -80(s0)

ffffffc08020234e <.LBB28_3>:
ffffffc08020234e: 97 f5 ff ff  	auipc	a1, 1048575
ffffffc080202352: 93 85 05 7f  	addi	a1, a1, 2032
ffffffc080202356: 23 3c b4 fa  	sd	a1, -72(s0)

ffffffc08020235a <.LBB28_4>:
ffffffc08020235a: 97 15 00 00  	auipc	a1, 1
ffffffc08020235e: 93 85 e5 27  	addi	a1, a1, 638
ffffffc080202362: 23 30 b4 f8  	sd	a1, -128(s0)
ffffffc080202366: 23 34 a4 f8  	sd	a0, -120(s0)
ffffffc08020236a: 23 38 04 f8  	sd	zero, -112(s0)
ffffffc08020236e: 93 05 04 fb  	addi	a1, s0, -80
ffffffc080202372: 23 30 b4 fa  	sd	a1, -96(s0)
ffffffc080202376: 23 34 a4 fa  	sd	a0, -88(s0)

ffffffc08020237a <.LBB28_5>:
ffffffc08020237a: 97 15 00 00  	auipc	a1, 1
ffffffc08020237e: 93 85 65 2b  	addi	a1, a1, 694
ffffffc080202382: 13 05 04 f8  	addi	a0, s0, -128
ffffffc080202386: 97 00 00 00  	auipc	ra, 0
ffffffc08020238a: e7 80 a0 cc  	jalr	-822(ra)
ffffffc08020238e: 00 00	unimp	

ffffffc080202390 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc>:
ffffffc080202390: 39 71	addi	sp, sp, -64
ffffffc080202392: 06 fc	sd	ra, 56(sp)
ffffffc080202394: 22 f8	sd	s0, 48(sp)
ffffffc080202396: 80 00	addi	s0, sp, 64
ffffffc080202398: 10 61	ld	a2, 0(a0)
ffffffc08020239a: 08 76	ld	a0, 40(a2)
ffffffc08020239c: 23 34 a4 fe  	sd	a0, -24(s0)
ffffffc0802023a0: 08 72	ld	a0, 32(a2)
ffffffc0802023a2: 23 30 a4 fe  	sd	a0, -32(s0)
ffffffc0802023a6: 08 6e	ld	a0, 24(a2)
ffffffc0802023a8: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc0802023ac: 08 6a	ld	a0, 16(a2)
ffffffc0802023ae: 23 38 a4 fc  	sd	a0, -48(s0)
ffffffc0802023b2: 14 66	ld	a3, 8(a2)
ffffffc0802023b4: 88 71	ld	a0, 32(a1)
ffffffc0802023b6: 23 34 d4 fc  	sd	a3, -56(s0)
ffffffc0802023ba: 10 62	ld	a2, 0(a2)
ffffffc0802023bc: 8c 75	ld	a1, 40(a1)
ffffffc0802023be: 23 30 c4 fc  	sd	a2, -64(s0)
ffffffc0802023c2: 13 06 04 fc  	addi	a2, s0, -64
ffffffc0802023c6: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc0802023ca: e7 80 80 5b  	jalr	1464(ra)
ffffffc0802023ce: e2 70	ld	ra, 56(sp)
ffffffc0802023d0: 42 74	ld	s0, 48(sp)
ffffffc0802023d2: 21 61	addi	sp, sp, 64
ffffffc0802023d4: 82 80	ret
ffffffc0802023d6: 41 11	addi	sp, sp, -16
ffffffc0802023d8: 06 e4	sd	ra, 8(sp)
ffffffc0802023da: 22 e0	sd	s0, 0(sp)
ffffffc0802023dc: 00 08	addi	s0, sp, 16
ffffffc0802023de: 41 c2	beqz	a2, 0xffffffc08020245e <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0xce>
ffffffc0802023e0: ae 86	mv	a3, a1
ffffffc0802023e2: 33 87 c5 00  	add	a4, a1, a2
ffffffc0802023e6: 13 03 f0 0d  	li	t1, 223
ffffffc0802023ea: 13 08 00 0f  	li	a6, 240
ffffffc0802023ee: b7 02 11 00  	lui	t0, 272
ffffffc0802023f2: 85 48	li	a7, 1
ffffffc0802023f4: 01 a8	j	0xffffffc080202404 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x74>
ffffffc0802023f6: 85 06	addi	a3, a3, 1
ffffffc0802023f8: 81 45	li	a1, 0
ffffffc0802023fa: 01 46	li	a2, 0
ffffffc0802023fc: 73 00 00 00  	ecall	
ffffffc080202400: 63 8f e6 04  	beq	a3, a4, 0xffffffc08020245e <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0xce>
ffffffc080202404: 83 85 06 00  	lb	a1, 0(a3)
ffffffc080202408: 13 f5 f5 0f  	andi	a0, a1, 255
ffffffc08020240c: e3 d5 05 fe  	bgez	a1, 0xffffffc0802023f6 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x66>
ffffffc080202410: 03 c6 16 00  	lbu	a2, 1(a3)
ffffffc080202414: 93 75 f5 01  	andi	a1, a0, 31
ffffffc080202418: 13 76 f6 03  	andi	a2, a2, 63
ffffffc08020241c: 63 77 a3 02  	bgeu	t1, a0, 0xffffffc08020244a <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0xba>
ffffffc080202420: 83 c7 26 00  	lbu	a5, 2(a3)
ffffffc080202424: 1a 06	slli	a2, a2, 6
ffffffc080202426: 93 f7 f7 03  	andi	a5, a5, 63
ffffffc08020242a: 5d 8e	or	a2, a2, a5
ffffffc08020242c: 63 64 05 03  	bltu	a0, a6, 0xffffffc080202454 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0xc4>
ffffffc080202430: 03 c5 36 00  	lbu	a0, 3(a3)
ffffffc080202434: f6 15	slli	a1, a1, 61
ffffffc080202436: ad 91	srli	a1, a1, 43
ffffffc080202438: 1a 06	slli	a2, a2, 6
ffffffc08020243a: 13 75 f5 03  	andi	a0, a0, 63
ffffffc08020243e: 51 8d	or	a0, a0, a2
ffffffc080202440: 4d 8d	or	a0, a0, a1
ffffffc080202442: 63 0e 55 00  	beq	a0, t0, 0xffffffc08020245e <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0xce>
ffffffc080202446: 91 06	addi	a3, a3, 4
ffffffc080202448: 45 bf	j	0xffffffc0802023f8 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x68>
ffffffc08020244a: 89 06	addi	a3, a3, 2
ffffffc08020244c: 13 95 65 00  	slli	a0, a1, 6
ffffffc080202450: 51 8d	or	a0, a0, a2
ffffffc080202452: 5d b7	j	0xffffffc0802023f8 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x68>
ffffffc080202454: 8d 06	addi	a3, a3, 3
ffffffc080202456: 13 95 c5 00  	slli	a0, a1, 12
ffffffc08020245a: 51 8d	or	a0, a0, a2
ffffffc08020245c: 71 bf	j	0xffffffc0802023f8 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x68>
ffffffc08020245e: 01 45	li	a0, 0
ffffffc080202460: a2 60	ld	ra, 8(sp)
ffffffc080202462: 02 64	ld	s0, 0(sp)
ffffffc080202464: 41 01	addi	sp, sp, 16
ffffffc080202466: 82 80	ret
ffffffc080202468: 01 11	addi	sp, sp, -32
ffffffc08020246a: 06 ec	sd	ra, 24(sp)
ffffffc08020246c: 22 e8	sd	s0, 16(sp)
ffffffc08020246e: 00 10	addi	s0, sp, 32
ffffffc080202470: 1b 85 05 00  	sext.w	a0, a1
ffffffc080202474: 13 06 00 08  	li	a2, 128
ffffffc080202478: 23 26 04 fe  	sw	zero, -20(s0)
ffffffc08020247c: 63 76 c5 00  	bgeu	a0, a2, 0xffffffc080202488 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0xf8>
ffffffc080202480: 23 06 b4 fe  	sb	a1, -20(s0)
ffffffc080202484: 05 45	li	a0, 1
ffffffc080202486: 51 a8	j	0xffffffc08020251a <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x18a>
ffffffc080202488: 1b d5 b5 00  	srliw	a0, a1, 11
ffffffc08020248c: 19 ed	bnez	a0, 0xffffffc0802024aa <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x11a>
ffffffc08020248e: 13 d5 65 00  	srli	a0, a1, 6
ffffffc080202492: 13 65 05 0c  	ori	a0, a0, 192
ffffffc080202496: 23 06 a4 fe  	sb	a0, -20(s0)
ffffffc08020249a: 13 f5 f5 03  	andi	a0, a1, 63
ffffffc08020249e: 13 65 05 08  	ori	a0, a0, 128
ffffffc0802024a2: a3 06 a4 fe  	sb	a0, -19(s0)
ffffffc0802024a6: 09 45	li	a0, 2
ffffffc0802024a8: 8d a8	j	0xffffffc08020251a <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x18a>
ffffffc0802024aa: 1b d5 05 01  	srliw	a0, a1, 16
ffffffc0802024ae: 05 e9	bnez	a0, 0xffffffc0802024de <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x14e>
ffffffc0802024b0: 13 95 05 02  	slli	a0, a1, 32
ffffffc0802024b4: 01 91	srli	a0, a0, 32
ffffffc0802024b6: 1b d6 c5 00  	srliw	a2, a1, 12
ffffffc0802024ba: 13 66 06 0e  	ori	a2, a2, 224
ffffffc0802024be: 23 06 c4 fe  	sb	a2, -20(s0)
ffffffc0802024c2: 52 15	slli	a0, a0, 52
ffffffc0802024c4: 69 91	srli	a0, a0, 58
ffffffc0802024c6: 13 65 05 08  	ori	a0, a0, 128
ffffffc0802024ca: a3 06 a4 fe  	sb	a0, -19(s0)
ffffffc0802024ce: 13 f5 f5 03  	andi	a0, a1, 63
ffffffc0802024d2: 13 65 05 08  	ori	a0, a0, 128
ffffffc0802024d6: 23 07 a4 fe  	sb	a0, -18(s0)
ffffffc0802024da: 0d 45	li	a0, 3
ffffffc0802024dc: 3d a8	j	0xffffffc08020251a <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x18a>
ffffffc0802024de: 13 95 05 02  	slli	a0, a1, 32
ffffffc0802024e2: 01 91	srli	a0, a0, 32
ffffffc0802024e4: 13 16 b5 02  	slli	a2, a0, 43
ffffffc0802024e8: 75 92	srli	a2, a2, 61
ffffffc0802024ea: 13 66 06 0f  	ori	a2, a2, 240
ffffffc0802024ee: 23 06 c4 fe  	sb	a2, -20(s0)
ffffffc0802024f2: 13 16 e5 02  	slli	a2, a0, 46
ffffffc0802024f6: 69 92	srli	a2, a2, 58
ffffffc0802024f8: 13 66 06 08  	ori	a2, a2, 128
ffffffc0802024fc: a3 06 c4 fe  	sb	a2, -19(s0)
ffffffc080202500: 52 15	slli	a0, a0, 52
ffffffc080202502: 69 91	srli	a0, a0, 58
ffffffc080202504: 13 65 05 08  	ori	a0, a0, 128
ffffffc080202508: 23 07 a4 fe  	sb	a0, -18(s0)
ffffffc08020250c: 13 f5 f5 03  	andi	a0, a1, 63
ffffffc080202510: 13 65 05 08  	ori	a0, a0, 128
ffffffc080202514: a3 07 a4 fe  	sb	a0, -17(s0)
ffffffc080202518: 11 45	li	a0, 4
ffffffc08020251a: 93 06 c4 fe  	addi	a3, s0, -20
ffffffc08020251e: 33 87 a6 00  	add	a4, a3, a0
ffffffc080202522: 13 03 f0 0d  	li	t1, 223
ffffffc080202526: 13 08 00 0f  	li	a6, 240
ffffffc08020252a: b7 02 11 00  	lui	t0, 272
ffffffc08020252e: 85 48	li	a7, 1
ffffffc080202530: 01 a8	j	0xffffffc080202540 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x1b0>
ffffffc080202532: 85 06	addi	a3, a3, 1
ffffffc080202534: 81 45	li	a1, 0
ffffffc080202536: 01 46	li	a2, 0
ffffffc080202538: 73 00 00 00  	ecall	
ffffffc08020253c: 63 8f e6 04  	beq	a3, a4, 0xffffffc08020259a <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x20a>
ffffffc080202540: 83 85 06 00  	lb	a1, 0(a3)
ffffffc080202544: 13 f5 f5 0f  	andi	a0, a1, 255
ffffffc080202548: e3 d5 05 fe  	bgez	a1, 0xffffffc080202532 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x1a2>
ffffffc08020254c: 03 c6 16 00  	lbu	a2, 1(a3)
ffffffc080202550: 93 75 f5 01  	andi	a1, a0, 31
ffffffc080202554: 13 76 f6 03  	andi	a2, a2, 63
ffffffc080202558: 63 77 a3 02  	bgeu	t1, a0, 0xffffffc080202586 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x1f6>
ffffffc08020255c: 83 c7 26 00  	lbu	a5, 2(a3)
ffffffc080202560: 1a 06	slli	a2, a2, 6
ffffffc080202562: 93 f7 f7 03  	andi	a5, a5, 63
ffffffc080202566: 5d 8e	or	a2, a2, a5
ffffffc080202568: 63 64 05 03  	bltu	a0, a6, 0xffffffc080202590 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x200>
ffffffc08020256c: 03 c5 36 00  	lbu	a0, 3(a3)
ffffffc080202570: f6 15	slli	a1, a1, 61
ffffffc080202572: ad 91	srli	a1, a1, 43
ffffffc080202574: 1a 06	slli	a2, a2, 6
ffffffc080202576: 13 75 f5 03  	andi	a0, a0, 63
ffffffc08020257a: 51 8d	or	a0, a0, a2
ffffffc08020257c: 4d 8d	or	a0, a0, a1
ffffffc08020257e: 63 0e 55 00  	beq	a0, t0, 0xffffffc08020259a <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x20a>
ffffffc080202582: 91 06	addi	a3, a3, 4
ffffffc080202584: 45 bf	j	0xffffffc080202534 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x1a4>
ffffffc080202586: 89 06	addi	a3, a3, 2
ffffffc080202588: 13 95 65 00  	slli	a0, a1, 6
ffffffc08020258c: 51 8d	or	a0, a0, a2
ffffffc08020258e: 5d b7	j	0xffffffc080202534 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x1a4>
ffffffc080202590: 8d 06	addi	a3, a3, 3
ffffffc080202592: 13 95 c5 00  	slli	a0, a1, 12
ffffffc080202596: 51 8d	or	a0, a0, a2
ffffffc080202598: 71 bf	j	0xffffffc080202534 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x1a4>
ffffffc08020259a: 01 45	li	a0, 0
ffffffc08020259c: e2 60	ld	ra, 24(sp)
ffffffc08020259e: 42 64	ld	s0, 16(sp)
ffffffc0802025a0: 05 61	addi	sp, sp, 32
ffffffc0802025a2: 82 80	ret
ffffffc0802025a4: 5d 71	addi	sp, sp, -80
ffffffc0802025a6: 86 e4	sd	ra, 72(sp)
ffffffc0802025a8: a2 e0	sd	s0, 64(sp)
ffffffc0802025aa: 80 08	addi	s0, sp, 80
ffffffc0802025ac: 08 61	ld	a0, 0(a0)
ffffffc0802025ae: 90 75	ld	a2, 40(a1)
ffffffc0802025b0: 94 71	ld	a3, 32(a1)
ffffffc0802025b2: 23 3c a4 fa  	sd	a0, -72(s0)
ffffffc0802025b6: 23 34 c4 fe  	sd	a2, -24(s0)
ffffffc0802025ba: 23 30 d4 fe  	sd	a3, -32(s0)
ffffffc0802025be: 88 6d	ld	a0, 24(a1)
ffffffc0802025c0: 90 69	ld	a2, 16(a1)
ffffffc0802025c2: 94 65	ld	a3, 8(a1)
ffffffc0802025c4: 8c 61	ld	a1, 0(a1)
ffffffc0802025c6: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc0802025ca: 23 38 c4 fc  	sd	a2, -48(s0)
ffffffc0802025ce: 23 34 d4 fc  	sd	a3, -56(s0)
ffffffc0802025d2: 23 30 b4 fc  	sd	a1, -64(s0)

ffffffc0802025d6 <.LBB32_1>:
ffffffc0802025d6: 97 15 00 00  	auipc	a1, 1
ffffffc0802025da: 93 85 a5 0f  	addi	a1, a1, 250
ffffffc0802025de: 13 05 84 fb  	addi	a0, s0, -72
ffffffc0802025e2: 13 06 04 fc  	addi	a2, s0, -64
ffffffc0802025e6: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc0802025ea: e7 80 80 39  	jalr	920(ra)
ffffffc0802025ee: a6 60	ld	ra, 72(sp)
ffffffc0802025f0: 06 64	ld	s0, 64(sp)
ffffffc0802025f2: 61 61	addi	sp, sp, 80
ffffffc0802025f4: 82 80	ret

ffffffc0802025f6 <_$LT$log..Level$u20$as$u20$core..fmt..Display$GT$::fmt::hdcd570d8b8ea9bad>:
ffffffc0802025f6: 41 11	addi	sp, sp, -16
ffffffc0802025f8: 06 e4	sd	ra, 8(sp)
ffffffc0802025fa: 22 e0	sd	s0, 0(sp)
ffffffc0802025fc: 00 08	addi	s0, sp, 16
ffffffc0802025fe: 08 61	ld	a0, 0(a0)
ffffffc080202600: 12 05	slli	a0, a0, 4

ffffffc080202602 <.LBB33_1>:
ffffffc080202602: 17 16 00 00  	auipc	a2, 1
ffffffc080202606: 13 06 e6 1e  	addi	a2, a2, 494
ffffffc08020260a: 32 95	add	a0, a0, a2
ffffffc08020260c: 14 61	ld	a3, 0(a0)
ffffffc08020260e: 10 65	ld	a2, 8(a0)
ffffffc080202610: 2e 85	mv	a0, a1
ffffffc080202612: b6 85	mv	a1, a3
ffffffc080202614: a2 60	ld	ra, 8(sp)
ffffffc080202616: 02 64	ld	s0, 0(sp)
ffffffc080202618: 41 01	addi	sp, sp, 16
ffffffc08020261a: 17 f3 ff ff  	auipc	t1, 1048575
ffffffc08020261e: 67 00 43 5c  	jr	1476(t1)
ffffffc080202622: 41 11	addi	sp, sp, -16
ffffffc080202624: 06 e4	sd	ra, 8(sp)
ffffffc080202626: 22 e0	sd	s0, 0(sp)
ffffffc080202628: 00 08	addi	s0, sp, 16
ffffffc08020262a: 01 45	li	a0, 0
ffffffc08020262c: a2 60	ld	ra, 8(sp)
ffffffc08020262e: 02 64	ld	s0, 0(sp)
ffffffc080202630: 41 01	addi	sp, sp, 16
ffffffc080202632: 82 80	ret
ffffffc080202634: 41 11	addi	sp, sp, -16
ffffffc080202636: 06 e4	sd	ra, 8(sp)
ffffffc080202638: 22 e0	sd	s0, 0(sp)
ffffffc08020263a: 00 08	addi	s0, sp, 16
ffffffc08020263c: a2 60	ld	ra, 8(sp)
ffffffc08020263e: 02 64	ld	s0, 0(sp)
ffffffc080202640: 41 01	addi	sp, sp, 16
ffffffc080202642: 82 80	ret
ffffffc080202644: 41 11	addi	sp, sp, -16
ffffffc080202646: 06 e4	sd	ra, 8(sp)
ffffffc080202648: 22 e0	sd	s0, 0(sp)
ffffffc08020264a: 00 08	addi	s0, sp, 16
ffffffc08020264c: a2 60	ld	ra, 8(sp)
ffffffc08020264e: 02 64	ld	s0, 0(sp)
ffffffc080202650: 41 01	addi	sp, sp, 16
ffffffc080202652: 82 80	ret
ffffffc080202654: 41 11	addi	sp, sp, -16
ffffffc080202656: 06 e4	sd	ra, 8(sp)
ffffffc080202658: 22 e0	sd	s0, 0(sp)
ffffffc08020265a: 00 08	addi	s0, sp, 16
ffffffc08020265c: a2 60	ld	ra, 8(sp)
ffffffc08020265e: 02 64	ld	s0, 0(sp)
ffffffc080202660: 41 01	addi	sp, sp, 16
ffffffc080202662: 82 80	ret
ffffffc080202664: 35 71	addi	sp, sp, -160
ffffffc080202666: 06 ed	sd	ra, 152(sp)
ffffffc080202668: 22 e9	sd	s0, 144(sp)
ffffffc08020266a: 26 e5	sd	s1, 136(sp)
ffffffc08020266c: 4a e1	sd	s2, 128(sp)
ffffffc08020266e: ce fc	sd	s3, 120(sp)
ffffffc080202670: d2 f8	sd	s4, 112(sp)
ffffffc080202672: d6 f4	sd	s5, 104(sp)
ffffffc080202674: da f0	sd	s6, 96(sp)
ffffffc080202676: 00 11	addi	s0, sp, 160
ffffffc080202678: ae 84	mv	s1, a1
ffffffc08020267a: 83 ba 85 02  	ld	s5, 40(a1)
ffffffc08020267e: 03 b9 05 02  	ld	s2, 32(a1)
ffffffc080202682: 03 ba 8a 01  	ld	s4, 24(s5)

ffffffc080202686 <.LBB38_9>:
ffffffc080202686: 97 15 00 00  	auipc	a1, 1
ffffffc08020268a: 93 85 a5 1c  	addi	a1, a1, 458
ffffffc08020268e: 39 46	li	a2, 14
ffffffc080202690: 4a 85	mv	a0, s2
ffffffc080202692: 02 9a	jalr	s4
ffffffc080202694: 85 49	li	s3, 1
ffffffc080202696: 79 ed	bnez	a0, 0xffffffc080202774 <.LBB38_16+0x10>
ffffffc080202698: 03 eb 04 03  	lwu	s6, 48(s1)
ffffffc08020269c: 13 75 4b 00  	andi	a0, s6, 4
ffffffc0802026a0: 1d e5	bnez	a0, 0xffffffc0802026ce <.LBB38_12>

ffffffc0802026a2 <.LBB38_10>:
ffffffc0802026a2: 97 15 00 00  	auipc	a1, 1
ffffffc0802026a6: 93 85 e5 ab  	addi	a1, a1, -1346
ffffffc0802026aa: 05 46	li	a2, 1
ffffffc0802026ac: 85 49	li	s3, 1
ffffffc0802026ae: 4a 85	mv	a0, s2
ffffffc0802026b0: 02 9a	jalr	s4
ffffffc0802026b2: 69 e1	bnez	a0, 0xffffffc080202774 <.LBB38_16+0x10>

ffffffc0802026b4 <.LBB38_11>:
ffffffc0802026b4: 97 15 00 00  	auipc	a1, 1
ffffffc0802026b8: 93 85 a5 1a  	addi	a1, a1, 426
ffffffc0802026bc: 09 46	li	a2, 2
ffffffc0802026be: 26 85	mv	a0, s1
ffffffc0802026c0: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc0802026c4: e7 80 e0 51  	jalr	1310(ra)
ffffffc0802026c8: 85 49	li	s3, 1
ffffffc0802026ca: 49 cd	beqz	a0, 0xffffffc080202764 <.LBB38_16>
ffffffc0802026cc: 65 a0	j	0xffffffc080202774 <.LBB38_16+0x10>

ffffffc0802026ce <.LBB38_12>:
ffffffc0802026ce: 97 15 00 00  	auipc	a1, 1
ffffffc0802026d2: 93 85 05 a9  	addi	a1, a1, -1392
ffffffc0802026d6: 09 46	li	a2, 2
ffffffc0802026d8: 4a 85	mv	a0, s2
ffffffc0802026da: 02 9a	jalr	s4
ffffffc0802026dc: 41 ed	bnez	a0, 0xffffffc080202774 <.LBB38_16+0x10>
ffffffc0802026de: 85 49	li	s3, 1
ffffffc0802026e0: a3 0f 34 f7  	sb	s3, -129(s0)
ffffffc0802026e4: 23 30 24 f7  	sd	s2, -160(s0)
ffffffc0802026e8: 23 34 54 f7  	sd	s5, -152(s0)
ffffffc0802026ec: 13 05 f4 f7  	addi	a0, s0, -129
ffffffc0802026f0: 23 38 a4 f6  	sd	a0, -144(s0)
ffffffc0802026f4: c8 58	lw	a0, 52(s1)
ffffffc0802026f6: 83 85 84 03  	lb	a1, 56(s1)
ffffffc0802026fa: 90 60	ld	a2, 0(s1)
ffffffc0802026fc: 94 64	ld	a3, 8(s1)
ffffffc0802026fe: 98 68	ld	a4, 16(s1)
ffffffc080202700: 9c 6c	ld	a5, 24(s1)
ffffffc080202702: 23 28 64 fb  	sw	s6, -80(s0)
ffffffc080202706: 23 2a a4 fa  	sw	a0, -76(s0)
ffffffc08020270a: 23 0c b4 fa  	sb	a1, -72(s0)
ffffffc08020270e: 23 30 c4 f8  	sd	a2, -128(s0)
ffffffc080202712: 23 34 d4 f8  	sd	a3, -120(s0)
ffffffc080202716: 23 38 e4 f8  	sd	a4, -112(s0)
ffffffc08020271a: 23 3c f4 f8  	sd	a5, -104(s0)
ffffffc08020271e: 13 05 04 f6  	addi	a0, s0, -160
ffffffc080202722: 23 30 a4 fa  	sd	a0, -96(s0)

ffffffc080202726 <.LBB38_13>:
ffffffc080202726: 17 15 00 00  	auipc	a0, 1
ffffffc08020272a: 13 05 a5 b6  	addi	a0, a0, -1174
ffffffc08020272e: 23 34 a4 fa  	sd	a0, -88(s0)

ffffffc080202732 <.LBB38_14>:
ffffffc080202732: 97 15 00 00  	auipc	a1, 1
ffffffc080202736: 93 85 c5 12  	addi	a1, a1, 300
ffffffc08020273a: 13 05 04 f8  	addi	a0, s0, -128
ffffffc08020273e: 09 46	li	a2, 2
ffffffc080202740: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080202744: e7 80 e0 49  	jalr	1182(ra)
ffffffc080202748: 15 e5	bnez	a0, 0xffffffc080202774 <.LBB38_16+0x10>

ffffffc08020274a <.LBB38_15>:
ffffffc08020274a: 97 15 00 00  	auipc	a1, 1
ffffffc08020274e: 93 85 25 a1  	addi	a1, a1, -1518
ffffffc080202752: 13 05 04 f6  	addi	a0, s0, -160
ffffffc080202756: 09 46	li	a2, 2
ffffffc080202758: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc08020275c: e7 80 80 99  	jalr	-1640(ra)
ffffffc080202760: 85 49	li	s3, 1
ffffffc080202762: 09 e9	bnez	a0, 0xffffffc080202774 <.LBB38_16+0x10>

ffffffc080202764 <.LBB38_16>:
ffffffc080202764: 97 15 00 00  	auipc	a1, 1
ffffffc080202768: 93 85 d5 9f  	addi	a1, a1, -1539
ffffffc08020276c: 05 46	li	a2, 1
ffffffc08020276e: 4a 85	mv	a0, s2
ffffffc080202770: 02 9a	jalr	s4
ffffffc080202772: aa 89	mv	s3, a0
ffffffc080202774: 4e 85	mv	a0, s3
ffffffc080202776: ea 60	ld	ra, 152(sp)
ffffffc080202778: 4a 64	ld	s0, 144(sp)
ffffffc08020277a: aa 64	ld	s1, 136(sp)
ffffffc08020277c: 0a 69	ld	s2, 128(sp)
ffffffc08020277e: e6 79	ld	s3, 120(sp)
ffffffc080202780: 46 7a	ld	s4, 112(sp)
ffffffc080202782: a6 7a	ld	s5, 104(sp)
ffffffc080202784: 06 7b	ld	s6, 96(sp)
ffffffc080202786: 0d 61	addi	sp, sp, 160
ffffffc080202788: 82 80	ret

ffffffc08020278a <fake_main>:
ffffffc08020278a: 41 11	addi	sp, sp, -16
ffffffc08020278c: 06 e4	sd	ra, 8(sp)
ffffffc08020278e: 22 e0	sd	s0, 0(sp)
ffffffc080202790: 00 08	addi	s0, sp, 16
ffffffc080202792: 7d 55	li	a0, -1
ffffffc080202794: 1a 15	slli	a0, a0, 38
ffffffc080202796: 2a 91	add	sp, sp, a0

ffffffc080202798 <.Lpcrel_hi2>:
ffffffc080202798: 97 02 00 00  	auipc	t0, 0
ffffffc08020279c: 93 82 42 01  	addi	t0, t0, 20
ffffffc0802027a0: aa 92	add	t0, t0, a0
ffffffc0802027a2: 82 82	jr	t0
ffffffc0802027a4: a2 60	ld	ra, 8(sp)
ffffffc0802027a6: 02 64	ld	s0, 0(sp)
ffffffc0802027a8: 41 01	addi	sp, sp, 16
ffffffc0802027aa: 82 80	ret

ffffffc0802027ac <rust_main>:
ffffffc0802027ac: 51 71	addi	sp, sp, -240
ffffffc0802027ae: 86 f5	sd	ra, 232(sp)
ffffffc0802027b0: a2 f1	sd	s0, 224(sp)
ffffffc0802027b2: a6 ed	sd	s1, 216(sp)
ffffffc0802027b4: ca e9	sd	s2, 208(sp)
ffffffc0802027b6: ce e5	sd	s3, 200(sp)
ffffffc0802027b8: d2 e1	sd	s4, 192(sp)
ffffffc0802027ba: 56 fd	sd	s5, 184(sp)
ffffffc0802027bc: 5a f9	sd	s6, 176(sp)
ffffffc0802027be: 5e f5	sd	s7, 168(sp)
ffffffc0802027c0: 80 19	addi	s0, sp, 240
ffffffc0802027c2: 12 85	mv	a0, tp
ffffffc0802027c4: 11 c1	beqz	a0, 0xffffffc0802027c8 <.LBB40_18>
ffffffc0802027c6: 01 a0	j	0xffffffc0802027c6 <rust_main+0x1a>

ffffffc0802027c8 <.LBB40_18>:
ffffffc0802027c8: 17 49 02 00  	auipc	s2, 36
ffffffc0802027cc: 13 09 89 83  	addi	s2, s2, -1992
ffffffc0802027d0: 05 45	li	a0, 1
ffffffc0802027d2: af 35 09 16  	lr.d.aqrl	a1, (s2)
ffffffc0802027d6: 81 e5	bnez	a1, 0xffffffc0802027de <.LBB40_18+0x16>
ffffffc0802027d8: 2f 36 a9 1e  	sc.d.aqrl	a2, a0, (s2)
ffffffc0802027dc: 7d fa	bnez	a2, 0xffffffc0802027d2 <.LBB40_18+0xa>
ffffffc0802027de: 63 9e 05 1c  	bnez	a1, 0xffffffc0802029ba <.LBB40_37+0xa>

ffffffc0802027e2 <.LBB40_19>:
ffffffc0802027e2: 97 39 00 00  	auipc	s3, 3
ffffffc0802027e6: 93 89 69 85  	addi	s3, s3, -1962

ffffffc0802027ea <.LBB40_20>:
ffffffc0802027ea: 97 15 00 00  	auipc	a1, 1
ffffffc0802027ee: 93 85 65 e7  	addi	a1, a1, -394
ffffffc0802027f2: 23 b0 b9 00  	sd	a1, 0(s3)
ffffffc0802027f6: 0f 00 10 03  	fence	rw, w
ffffffc0802027fa: 89 45	li	a1, 2
ffffffc0802027fc: 23 30 b9 00  	sd	a1, 0(s2)

ffffffc080202800 <.LBB40_21>:
ffffffc080202800: 17 4a 02 00  	auipc	s4, 36
ffffffc080202804: 13 0a 8a 80  	addi	s4, s4, -2040
ffffffc080202808: 8d 45	li	a1, 3
ffffffc08020280a: 23 30 ba 00  	sd	a1, 0(s4)
ffffffc08020280e: 93 04 04 fb  	addi	s1, s0, -80
ffffffc080202812: 23 38 94 f0  	sd	s1, -240(s0)

ffffffc080202816 <.LBB40_22>:
ffffffc080202816: 97 15 00 00  	auipc	a1, 1
ffffffc08020281a: 93 85 25 19  	addi	a1, a1, 402
ffffffc08020281e: 23 38 b4 f2  	sd	a1, -208(s0)
ffffffc080202822: 23 3c a4 f2  	sd	a0, -200(s0)
ffffffc080202826: 23 30 04 f4  	sd	zero, -192(s0)

ffffffc08020282a <.LBB40_23>:
ffffffc08020282a: 17 1b 00 00  	auipc	s6, 1
ffffffc08020282e: 13 0b 6b 03  	addi	s6, s6, 54
ffffffc080202832: 23 38 64 f5  	sd	s6, -176(s0)
ffffffc080202836: 23 3c 04 f4  	sd	zero, -168(s0)

ffffffc08020283a <.LBB40_24>:
ffffffc08020283a: 97 15 00 00  	auipc	a1, 1
ffffffc08020283e: 93 85 65 e9  	addi	a1, a1, -362
ffffffc080202842: 13 05 04 f1  	addi	a0, s0, -240
ffffffc080202846: 13 06 04 f3  	addi	a2, s0, -208
ffffffc08020284a: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc08020284e: e7 80 40 13  	jalr	308(ra)
ffffffc080202852: 63 17 05 14  	bnez	a0, 0xffffffc0802029a0 <.LBB40_35>
ffffffc080202856: 23 38 94 f0  	sd	s1, -240(s0)

ffffffc08020285a <.LBB40_25>:
ffffffc08020285a: 17 15 00 00  	auipc	a0, 1
ffffffc08020285e: 13 05 65 17  	addi	a0, a0, 374
ffffffc080202862: 23 38 a4 f2  	sd	a0, -208(s0)
ffffffc080202866: 85 4a	li	s5, 1
ffffffc080202868: 23 3c 54 f3  	sd	s5, -200(s0)
ffffffc08020286c: 23 30 04 f4  	sd	zero, -192(s0)
ffffffc080202870: 23 38 64 f5  	sd	s6, -176(s0)
ffffffc080202874: 23 3c 04 f4  	sd	zero, -168(s0)

ffffffc080202878 <.LBB40_26>:
ffffffc080202878: 97 15 00 00  	auipc	a1, 1
ffffffc08020287c: 93 85 85 e5  	addi	a1, a1, -424
ffffffc080202880: 13 05 04 f1  	addi	a0, s0, -240
ffffffc080202884: 13 06 04 f3  	addi	a2, s0, -208
ffffffc080202888: 93 0b 04 f1  	addi	s7, s0, -240
ffffffc08020288c: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080202890: e7 80 20 0f  	jalr	242(ra)
ffffffc080202894: 63 16 05 10  	bnez	a0, 0xffffffc0802029a0 <.LBB40_35>
ffffffc080202898: 12 85	mv	a0, tp
ffffffc08020289a: 23 30 a4 f2  	sd	a0, -224(s0)
ffffffc08020289e: 13 05 04 f2  	addi	a0, s0, -224
ffffffc0802028a2: 23 38 a4 f0  	sd	a0, -240(s0)

ffffffc0802028a6 <.LBB40_27>:
ffffffc0802028a6: 17 f5 ff ff  	auipc	a0, 1048575
ffffffc0802028aa: 13 05 65 03  	addi	a0, a0, 54
ffffffc0802028ae: 23 3c a4 f0  	sd	a0, -232(s0)
ffffffc0802028b2: 13 05 04 fb  	addi	a0, s0, -80
ffffffc0802028b6: 23 34 a4 f2  	sd	a0, -216(s0)

ffffffc0802028ba <.LBB40_28>:
ffffffc0802028ba: 17 15 00 00  	auipc	a0, 1
ffffffc0802028be: 13 05 e5 14  	addi	a0, a0, 334
ffffffc0802028c2: 23 38 a4 f2  	sd	a0, -208(s0)
ffffffc0802028c6: 89 44	li	s1, 2
ffffffc0802028c8: 23 3c 94 f2  	sd	s1, -200(s0)
ffffffc0802028cc: 23 30 04 f4  	sd	zero, -192(s0)
ffffffc0802028d0: 23 38 74 f5  	sd	s7, -176(s0)
ffffffc0802028d4: 23 3c 54 f5  	sd	s5, -168(s0)

ffffffc0802028d8 <.LBB40_29>:
ffffffc0802028d8: 97 15 00 00  	auipc	a1, 1
ffffffc0802028dc: 93 85 85 df  	addi	a1, a1, -520
ffffffc0802028e0: 13 05 84 f2  	addi	a0, s0, -216
ffffffc0802028e4: 13 06 04 f3  	addi	a2, s0, -208
ffffffc0802028e8: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc0802028ec: e7 80 60 09  	jalr	150(ra)
ffffffc0802028f0: 45 e9	bnez	a0, 0xffffffc0802029a0 <.LBB40_35>
ffffffc0802028f2: 03 35 0a 00  	ld	a0, 0(s4)
ffffffc0802028f6: 63 fa a4 08  	bgeu	s1, a0, 0xffffffc08020298a <.LBB40_34+0x24>
ffffffc0802028fa: 03 35 09 00  	ld	a0, 0(s2)
ffffffc0802028fe: 89 45	li	a1, 2
ffffffc080202900: 0f 00 30 02  	fence	r, rw
ffffffc080202904: 63 0b b5 00  	beq	a0, a1, 0xffffffc08020291a <.LBB40_31+0xa>

ffffffc080202908 <.LBB40_30>:
ffffffc080202908: 97 15 00 00  	auipc	a1, 1
ffffffc08020290c: 93 85 85 e9  	addi	a1, a1, -360

ffffffc080202910 <.LBB40_31>:
ffffffc080202910: 17 15 00 00  	auipc	a0, 1
ffffffc080202914: 13 05 05 f4  	addi	a0, a0, -192
ffffffc080202918: 21 a0	j	0xffffffc080202920 <.LBB40_31+0x10>
ffffffc08020291a: 83 b5 09 00  	ld	a1, 0(s3)
ffffffc08020291e: 5a 85	mv	a0, s6
ffffffc080202920: 0d 46	li	a2, 3
ffffffc080202922: 23 38 c4 f2  	sd	a2, -208(s0)

ffffffc080202926 <.LBB40_32>:
ffffffc080202926: 17 16 00 00  	auipc	a2, 1
ffffffc08020292a: 13 06 a6 11  	addi	a2, a2, 282
ffffffc08020292e: 23 3c c4 f2  	sd	a2, -200(s0)
ffffffc080202932: a1 46	li	a3, 8
ffffffc080202934: 23 30 d4 f4  	sd	a3, -192(s0)

ffffffc080202938 <.LBB40_33>:
ffffffc080202938: 17 17 00 00  	auipc	a4, 1
ffffffc08020293c: 13 07 87 0f  	addi	a4, a4, 248
ffffffc080202940: 23 34 e4 f4  	sd	a4, -184(s0)
ffffffc080202944: 05 47	li	a4, 1
ffffffc080202946: 23 38 e4 f4  	sd	a4, -176(s0)
ffffffc08020294a: 23 3c 04 f4  	sd	zero, -168(s0)
ffffffc08020294e: 23 34 64 f7  	sd	s6, -152(s0)
ffffffc080202952: 23 38 04 f6  	sd	zero, -144(s0)
ffffffc080202956: 23 3c 04 f6  	sd	zero, -136(s0)
ffffffc08020295a: 23 30 c4 f8  	sd	a2, -128(s0)
ffffffc08020295e: 23 34 d4 f8  	sd	a3, -120(s0)
ffffffc080202962: 23 38 04 f8  	sd	zero, -112(s0)

ffffffc080202966 <.LBB40_34>:
ffffffc080202966: 17 16 00 00  	auipc	a2, 1
ffffffc08020296a: 13 06 26 0e  	addi	a2, a2, 226
ffffffc08020296e: 23 3c c4 f8  	sd	a2, -104(s0)
ffffffc080202972: 6d 46	li	a2, 27
ffffffc080202974: 23 30 c4 fa  	sd	a2, -96(s0)
ffffffc080202978: 35 46	li	a2, 13
ffffffc08020297a: 0a 16	slli	a2, a2, 34
ffffffc08020297c: 05 06	addi	a2, a2, 1
ffffffc08020297e: 23 34 c4 fa  	sd	a2, -88(s0)
ffffffc080202982: 90 75	ld	a2, 40(a1)
ffffffc080202984: 93 05 04 f3  	addi	a1, s0, -208
ffffffc080202988: 02 96	jalr	a2
ffffffc08020298a: ae 70	ld	ra, 232(sp)
ffffffc08020298c: 0e 74	ld	s0, 224(sp)
ffffffc08020298e: ee 64	ld	s1, 216(sp)
ffffffc080202990: 4e 69	ld	s2, 208(sp)
ffffffc080202992: ae 69	ld	s3, 200(sp)
ffffffc080202994: 0e 6a	ld	s4, 192(sp)
ffffffc080202996: ea 7a	ld	s5, 184(sp)
ffffffc080202998: 4a 7b	ld	s6, 176(sp)
ffffffc08020299a: aa 7b	ld	s7, 168(sp)
ffffffc08020299c: 6d 61	addi	sp, sp, 240
ffffffc08020299e: 82 80	ret

ffffffc0802029a0 <.LBB40_35>:
ffffffc0802029a0: 17 15 00 00  	auipc	a0, 1
ffffffc0802029a4: 13 05 05 d6  	addi	a0, a0, -672

ffffffc0802029a8 <.LBB40_36>:
ffffffc0802029a8: 17 16 00 00  	auipc	a2, 1
ffffffc0802029ac: 13 06 86 d8  	addi	a2, a2, -632

ffffffc0802029b0 <.LBB40_37>:
ffffffc0802029b0: 97 16 00 00  	auipc	a3, 1
ffffffc0802029b4: 93 86 06 dc  	addi	a3, a3, -576
ffffffc0802029b8: 91 a0	j	0xffffffc0802029fc <.LBB40_40+0x8>
ffffffc0802029ba: 63 95 a5 02  	bne	a1, a0, 0xffffffc0802029e4 <.LBB40_38>
ffffffc0802029be: 0f 00 30 03  	fence	rw, rw
ffffffc0802029c2: 83 35 09 00  	ld	a1, 0(s2)
ffffffc0802029c6: 05 45	li	a0, 1
ffffffc0802029c8: 0f 00 30 02  	fence	r, rw
ffffffc0802029cc: 63 9c a5 00  	bne	a1, a0, 0xffffffc0802029e4 <.LBB40_38>
ffffffc0802029d0: 0f 00 00 01  	fence	w, 0
ffffffc0802029d4: 0f 00 30 03  	fence	rw, rw
ffffffc0802029d8: 83 35 09 00  	ld	a1, 0(s2)
ffffffc0802029dc: 0f 00 30 02  	fence	r, rw
ffffffc0802029e0: e3 88 a5 fe  	beq	a1, a0, 0xffffffc0802029d0 <.LBB40_37+0x20>

ffffffc0802029e4 <.LBB40_38>:
ffffffc0802029e4: 17 15 00 00  	auipc	a0, 1
ffffffc0802029e8: 13 05 c5 d1  	addi	a0, a0, -740

ffffffc0802029ec <.LBB40_39>:
ffffffc0802029ec: 17 16 00 00  	auipc	a2, 1
ffffffc0802029f0: 13 06 c6 ca  	addi	a2, a2, -852

ffffffc0802029f4 <.LBB40_40>:
ffffffc0802029f4: 97 16 00 00  	auipc	a3, 1
ffffffc0802029f8: 93 86 46 cc  	addi	a3, a3, -828
ffffffc0802029fc: 93 05 04 fb  	addi	a1, s0, -80
ffffffc080202a00: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080202a04: e7 80 c0 68  	jalr	1676(ra)
ffffffc080202a08: 00 00	unimp	

Disassembly of section .plt:

ffffffc080202a10 <.plt>:
ffffffc080202a10: 97 23 00 00  	auipc	t2, 2
ffffffc080202a14: 33 03 c3 41  	sub	t1, t1, t3
ffffffc080202a18: 03 be 03 63  	ld	t3, 1584(t2)
ffffffc080202a1c: 13 03 43 fd  	addi	t1, t1, -44
ffffffc080202a20: 93 82 03 63  	addi	t0, t2, 1584
ffffffc080202a24: 13 53 13 00  	srli	t1, t1, 1
ffffffc080202a28: 83 b2 82 00  	ld	t0, 8(t0)
ffffffc080202a2c: 67 00 0e 00  	jr	t3
ffffffc080202a30: 17 2e 00 00  	auipc	t3, 2
ffffffc080202a34: 03 3e 0e 62  	ld	t3, 1568(t3)
ffffffc080202a38: 67 03 0e 00  	jalr	t1, t3
ffffffc080202a3c: 13 00 00 00  	nop
ffffffc080202a40: 17 2e 00 00  	auipc	t3, 2
ffffffc080202a44: 03 3e 8e 61  	ld	t3, 1560(t3)
ffffffc080202a48: 67 03 0e 00  	jalr	t1, t3
ffffffc080202a4c: 13 00 00 00  	nop
ffffffc080202a50: 17 2e 00 00  	auipc	t3, 2
ffffffc080202a54: 03 3e 0e 61  	ld	t3, 1552(t3)
ffffffc080202a58: 67 03 0e 00  	jalr	t1, t3
ffffffc080202a5c: 13 00 00 00  	nop
ffffffc080202a60: 17 2e 00 00  	auipc	t3, 2
ffffffc080202a64: 03 3e 8e 60  	ld	t3, 1544(t3)
ffffffc080202a68: 67 03 0e 00  	jalr	t1, t3
ffffffc080202a6c: 13 00 00 00  	nop
ffffffc080202a70: 17 2e 00 00  	auipc	t3, 2
ffffffc080202a74: 03 3e 0e 60  	ld	t3, 1536(t3)
ffffffc080202a78: 67 03 0e 00  	jalr	t1, t3
ffffffc080202a7c: 13 00 00 00  	nop
ffffffc080202a80: 17 2e 00 00  	auipc	t3, 2
ffffffc080202a84: 03 3e 8e 5f  	ld	t3, 1528(t3)
ffffffc080202a88: 67 03 0e 00  	jalr	t1, t3
ffffffc080202a8c: 13 00 00 00  	nop
ffffffc080202a90: 17 2e 00 00  	auipc	t3, 2
ffffffc080202a94: 03 3e 0e 5f  	ld	t3, 1520(t3)
ffffffc080202a98: 67 03 0e 00  	jalr	t1, t3
ffffffc080202a9c: 13 00 00 00  	nop
ffffffc080202aa0: 17 2e 00 00  	auipc	t3, 2
ffffffc080202aa4: 03 3e 8e 5e  	ld	t3, 1512(t3)
ffffffc080202aa8: 67 03 0e 00  	jalr	t1, t3
ffffffc080202aac: 13 00 00 00  	nop
ffffffc080202ab0: 17 2e 00 00  	auipc	t3, 2
ffffffc080202ab4: 03 3e 0e 5e  	ld	t3, 1504(t3)
ffffffc080202ab8: 67 03 0e 00  	jalr	t1, t3
ffffffc080202abc: 13 00 00 00  	nop
ffffffc080202ac0: 17 2e 00 00  	auipc	t3, 2
ffffffc080202ac4: 03 3e 8e 5d  	ld	t3, 1496(t3)
ffffffc080202ac8: 67 03 0e 00  	jalr	t1, t3
ffffffc080202acc: 13 00 00 00  	nop
ffffffc080202ad0: 17 2e 00 00  	auipc	t3, 2
ffffffc080202ad4: 03 3e 0e 5d  	ld	t3, 1488(t3)
ffffffc080202ad8: 67 03 0e 00  	jalr	t1, t3
ffffffc080202adc: 13 00 00 00  	nop
ffffffc080202ae0: 17 2e 00 00  	auipc	t3, 2
ffffffc080202ae4: 03 3e 8e 5c  	ld	t3, 1480(t3)
ffffffc080202ae8: 67 03 0e 00  	jalr	t1, t3
ffffffc080202aec: 13 00 00 00  	nop
ffffffc080202af0: 17 2e 00 00  	auipc	t3, 2
ffffffc080202af4: 03 3e 0e 5c  	ld	t3, 1472(t3)
ffffffc080202af8: 67 03 0e 00  	jalr	t1, t3
ffffffc080202afc: 13 00 00 00  	nop
ffffffc080202b00: 17 2e 00 00  	auipc	t3, 2
ffffffc080202b04: 03 3e 8e 5b  	ld	t3, 1464(t3)
ffffffc080202b08: 67 03 0e 00  	jalr	t1, t3
ffffffc080202b0c: 13 00 00 00  	nop
ffffffc080202b10: 17 2e 00 00  	auipc	t3, 2
ffffffc080202b14: 03 3e 0e 5b  	ld	t3, 1456(t3)
ffffffc080202b18: 67 03 0e 00  	jalr	t1, t3
ffffffc080202b1c: 13 00 00 00  	nop
ffffffc080202b20: 17 2e 00 00  	auipc	t3, 2
ffffffc080202b24: 03 3e 8e 5a  	ld	t3, 1448(t3)
ffffffc080202b28: 67 03 0e 00  	jalr	t1, t3
ffffffc080202b2c: 13 00 00 00  	nop
ffffffc080202b30: 17 2e 00 00  	auipc	t3, 2
ffffffc080202b34: 03 3e 0e 5a  	ld	t3, 1440(t3)
ffffffc080202b38: 67 03 0e 00  	jalr	t1, t3
ffffffc080202b3c: 13 00 00 00  	nop
ffffffc080202b40: 17 2e 00 00  	auipc	t3, 2
ffffffc080202b44: 03 3e 8e 59  	ld	t3, 1432(t3)
ffffffc080202b48: 67 03 0e 00  	jalr	t1, t3
ffffffc080202b4c: 13 00 00 00  	nop
ffffffc080202b50: 17 2e 00 00  	auipc	t3, 2
ffffffc080202b54: 03 3e 0e 59  	ld	t3, 1424(t3)
ffffffc080202b58: 67 03 0e 00  	jalr	t1, t3
ffffffc080202b5c: 13 00 00 00  	nop
