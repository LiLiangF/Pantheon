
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
ffffffc080200036: e7 80 20 77  	jalr	1906(ra)
		...
ffffffc080200ffe: 00 00	unimp	

ffffffc080201000 <strampoline>:
ffffffc080201000: 31 71	addi	sp, sp, -192
ffffffc080201002: 06 fd	sd	ra, 184(sp)
ffffffc080201004: 22 f9	sd	s0, 176(sp)
ffffffc080201006: 80 01	addi	s0, sp, 192
ffffffc080201008: 0c 6d	ld	a1, 24(a0)
ffffffc08020100a: 12 86	mv	a2, tp
ffffffc08020100c: 23 34 c4 f8  	sd	a2, -120(s0)
ffffffc080201010: 90 61	ld	a2, 0(a1)
ffffffc080201012: 94 65	ld	a3, 8(a1)
ffffffc080201014: 23 38 c4 f8  	sd	a2, -112(s0)
ffffffc080201018: 23 3c d4 f8  	sd	a3, -104(s0)
ffffffc08020101c: 8c 49	lw	a1, 16(a1)
ffffffc08020101e: 08 69	ld	a0, 16(a0)
ffffffc080201020: 23 22 b4 fa  	sw	a1, -92(s0)
ffffffc080201024: 11 ed	bnez	a0, 0xffffffc080201040 <.LBB0_6+0x12>

ffffffc080201026 <.LBB0_5>:
ffffffc080201026: 17 25 00 00  	auipc	a0, 2
ffffffc08020102a: 13 05 25 53  	addi	a0, a0, 1330

ffffffc08020102e <.LBB0_6>:
ffffffc08020102e: 97 25 00 00  	auipc	a1, 2
ffffffc080201032: 93 85 a5 05  	addi	a1, a1, 90
ffffffc080201036: 97 10 00 00  	auipc	ra, 1
ffffffc08020103a: e7 80 00 ff  	jalr	-16(ra)
ffffffc08020103e: 00 00	unimp	
ffffffc080201040: 23 34 a4 fa  	sd	a0, -88(s0)
ffffffc080201044: 13 05 84 f8  	addi	a0, s0, -120
ffffffc080201048: 23 34 a4 f4  	sd	a0, -184(s0)

ffffffc08020104c <.LBB0_7>:
ffffffc08020104c: 17 15 00 00  	auipc	a0, 1
ffffffc080201050: 13 05 a5 8a  	addi	a0, a0, -1878
ffffffc080201054: 23 38 a4 f4  	sd	a0, -176(s0)
ffffffc080201058: 13 05 04 f9  	addi	a0, s0, -112
ffffffc08020105c: 23 3c a4 f4  	sd	a0, -168(s0)

ffffffc080201060 <.LBB0_8>:
ffffffc080201060: 17 15 00 00  	auipc	a0, 1
ffffffc080201064: 13 05 85 fa  	addi	a0, a0, -88
ffffffc080201068: 23 30 a4 f6  	sd	a0, -160(s0)
ffffffc08020106c: 13 05 44 fa  	addi	a0, s0, -92
ffffffc080201070: 23 34 a4 f6  	sd	a0, -152(s0)

ffffffc080201074 <.LBB0_9>:
ffffffc080201074: 17 15 00 00  	auipc	a0, 1
ffffffc080201078: 13 05 45 86  	addi	a0, a0, -1948
ffffffc08020107c: 23 38 a4 f6  	sd	a0, -144(s0)
ffffffc080201080: 13 05 84 fa  	addi	a0, s0, -88
ffffffc080201084: 23 3c a4 f6  	sd	a0, -136(s0)

ffffffc080201088 <.LBB0_10>:
ffffffc080201088: 17 15 00 00  	auipc	a0, 1
ffffffc08020108c: 13 05 25 32  	addi	a0, a0, 802
ffffffc080201090: 23 30 a4 f8  	sd	a0, -128(s0)
ffffffc080201094: 13 05 84 fe  	addi	a0, s0, -24
ffffffc080201098: 23 38 a4 fa  	sd	a0, -80(s0)

ffffffc08020109c <.LBB0_11>:
ffffffc08020109c: 17 25 00 00  	auipc	a0, 2
ffffffc0802010a0: 13 05 c5 f9  	addi	a0, a0, -100
ffffffc0802010a4: 23 3c a4 fa  	sd	a0, -72(s0)
ffffffc0802010a8: 15 45	li	a0, 5
ffffffc0802010aa: 23 30 a4 fc  	sd	a0, -64(s0)
ffffffc0802010ae: 23 34 04 fc  	sd	zero, -56(s0)
ffffffc0802010b2: 13 05 84 f4  	addi	a0, s0, -184
ffffffc0802010b6: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc0802010ba: 11 45	li	a0, 4
ffffffc0802010bc: 23 30 a4 fe  	sd	a0, -32(s0)

ffffffc0802010c0 <.LBB0_12>:
ffffffc0802010c0: 97 25 00 00  	auipc	a1, 2
ffffffc0802010c4: 93 85 85 62  	addi	a1, a1, 1576
ffffffc0802010c8: 13 05 04 fb  	addi	a0, s0, -80
ffffffc0802010cc: 13 06 84 fb  	addi	a2, s0, -72
ffffffc0802010d0: 97 10 00 00  	auipc	ra, 1
ffffffc0802010d4: e7 80 80 8c  	jalr	-1848(ra)
ffffffc0802010d8: 05 c5	beqz	a0, 0xffffffc080201100 <.LBB0_15+0x16>

ffffffc0802010da <.LBB0_13>:
ffffffc0802010da: 17 25 00 00  	auipc	a0, 2
ffffffc0802010de: 13 05 e5 63  	addi	a0, a0, 1598

ffffffc0802010e2 <.LBB0_14>:
ffffffc0802010e2: 17 26 00 00  	auipc	a2, 2
ffffffc0802010e6: 13 06 66 66  	addi	a2, a2, 1638

ffffffc0802010ea <.LBB0_15>:
ffffffc0802010ea: 97 26 00 00  	auipc	a3, 2
ffffffc0802010ee: 93 86 e6 69  	addi	a3, a3, 1694
ffffffc0802010f2: 93 05 84 fe  	addi	a1, s0, -24
ffffffc0802010f6: 97 10 00 00  	auipc	ra, 1
ffffffc0802010fa: e7 80 00 fb  	jalr	-80(ra)
ffffffc0802010fe: 00 00	unimp	
ffffffc080201100: 97 10 00 00  	auipc	ra, 1
ffffffc080201104: e7 80 c0 01  	jalr	28(ra)
ffffffc080201108: 00 00	unimp	
ffffffc08020110a: 15 71	addi	sp, sp, -224
ffffffc08020110c: 86 ed	sd	ra, 216(sp)
ffffffc08020110e: a2 e9	sd	s0, 208(sp)
ffffffc080201110: a6 e5	sd	s1, 200(sp)
ffffffc080201112: ca e1	sd	s2, 192(sp)
ffffffc080201114: 4e fd	sd	s3, 184(sp)
ffffffc080201116: 52 f9	sd	s4, 176(sp)
ffffffc080201118: 56 f5	sd	s5, 168(sp)
ffffffc08020111a: 5a f1	sd	s6, 160(sp)
ffffffc08020111c: 5e ed	sd	s7, 152(sp)
ffffffc08020111e: 62 e9	sd	s8, 144(sp)
ffffffc080201120: 66 e5	sd	s9, 136(sp)
ffffffc080201122: 6a e1	sd	s10, 128(sp)
ffffffc080201124: ee fc	sd	s11, 120(sp)
ffffffc080201126: 80 11	addi	s0, sp, 224
ffffffc080201128: 32 8c	mv	s8, a2
ffffffc08020112a: ae 84	mv	s1, a1
ffffffc08020112c: 01 4d	li	s10, 0
ffffffc08020112e: 23 34 04 f4  	sd	zero, -184(s0)
ffffffc080201132: 01 49	li	s2, 0
ffffffc080201134: 81 49	li	s3, 0

ffffffc080201136 <.LBB1_42>:
ffffffc080201136: 97 45 00 00  	auipc	a1, 4
ffffffc08020113a: 93 85 a5 ec  	addi	a1, a1, -310
ffffffc08020113e: 03 bb 05 00  	ld	s6, 0(a1)

ffffffc080201142 <.LBB1_43>:
ffffffc080201142: 97 45 00 00  	auipc	a1, 4
ffffffc080201146: 93 85 65 ec  	addi	a1, a1, -314
ffffffc08020114a: 83 bb 05 00  	ld	s7, 0(a1)

ffffffc08020114e <.LBB1_44>:
ffffffc08020114e: 97 45 00 00  	auipc	a1, 4
ffffffc080201152: 93 85 25 ec  	addi	a1, a1, -318
ffffffc080201156: 83 bc 05 00  	ld	s9, 0(a1)
ffffffc08020115a: 23 38 04 f4  	sd	zero, -176(s0)
ffffffc08020115e: 23 3c c4 f4  	sd	a2, -168(s0)
ffffffc080201162: 23 30 94 f6  	sd	s1, -160(s0)
ffffffc080201166: 23 34 c4 f6  	sd	a2, -152(s0)
ffffffc08020116a: 23 38 04 f6  	sd	zero, -144(s0)
ffffffc08020116e: 23 3c c4 f6  	sd	a2, -136(s0)
ffffffc080201172: 85 45	li	a1, 1
ffffffc080201174: 23 30 b4 f8  	sd	a1, -128(s0)
ffffffc080201178: 95 45	li	a1, 5
ffffffc08020117a: 86 15	slli	a1, a1, 33
ffffffc08020117c: a9 05	addi	a1, a1, 10
ffffffc08020117e: 23 34 b4 f8  	sd	a1, -120(s0)
ffffffc080201182: 0c 69	ld	a1, 16(a0)
ffffffc080201184: 23 30 b4 f4  	sd	a1, -192(s0)
ffffffc080201188: 0c 61	ld	a1, 0(a0)
ffffffc08020118a: 23 3c b4 f2  	sd	a1, -200(s0)
ffffffc08020118e: 08 65	ld	a0, 8(a0)
ffffffc080201190: 23 38 a4 f2  	sd	a0, -208(s0)

ffffffc080201194 <.LBB1_45>:
ffffffc080201194: 17 25 00 00  	auipc	a0, 2
ffffffc080201198: 13 05 45 fd  	addi	a0, a0, -44
ffffffc08020119c: 23 34 a4 f2  	sd	a0, -216(s0)
ffffffc0802011a0: 29 4a	li	s4, 10
ffffffc0802011a2: 2d a0	j	0xffffffc0802011cc <.LBB1_45+0x38>
ffffffc0802011a4: 33 05 b6 00  	add	a0, a2, a1
ffffffc0802011a8: 03 45 f5 ff  	lbu	a0, -1(a0)
ffffffc0802011ac: 59 15	addi	a0, a0, -10
ffffffc0802011ae: 13 35 15 00  	seqz	a0, a0
ffffffc0802011b2: 83 36 04 f4  	ld	a3, -192(s0)
ffffffc0802011b6: 23 80 a6 00  	sb	a0, 0(a3)
ffffffc0802011ba: 03 35 04 f3  	ld	a0, -208(s0)
ffffffc0802011be: 14 6d	ld	a3, 24(a0)
ffffffc0802011c0: 03 35 84 f3  	ld	a0, -200(s0)
ffffffc0802011c4: 82 96	jalr	a3
ffffffc0802011c6: 6e 8d	mv	s10, s11
ffffffc0802011c8: 63 13 05 14  	bnez	a0, 0xffffffc08020130e <.LBB1_45+0x17a>
ffffffc0802011cc: 13 f5 f9 0f  	andi	a0, s3, 255
ffffffc0802011d0: 63 1d 05 12  	bnez	a0, 0xffffffc08020130a <.LBB1_45+0x176>
ffffffc0802011d4: 63 75 2c 01  	bgeu	s8, s2, 0xffffffc0802011de <.LBB1_45+0x4a>
ffffffc0802011d8: d5 a0	j	0xffffffc0802012bc <.LBB1_45+0x128>
ffffffc0802011da: 63 61 2c 0f  	bltu	s8, s2, 0xffffffc0802012bc <.LBB1_45+0x128>
ffffffc0802011de: b3 05 2c 41  	sub	a1, s8, s2
ffffffc0802011e2: 33 86 24 01  	add	a2, s1, s2
ffffffc0802011e6: 41 45	li	a0, 16
ffffffc0802011e8: 63 ff a5 00  	bgeu	a1, a0, 0xffffffc080201206 <.LBB1_45+0x72>
ffffffc0802011ec: 63 07 89 0d  	beq	s2, s8, 0xffffffc0802012ba <.LBB1_45+0x126>
ffffffc0802011f0: 81 46	li	a3, 0
ffffffc0802011f2: 33 05 d6 00  	add	a0, a2, a3
ffffffc0802011f6: 03 45 05 00  	lbu	a0, 0(a0)
ffffffc0802011fa: 63 0b 45 09  	beq	a0, s4, 0xffffffc080201290 <.LBB1_45+0xfc>
ffffffc0802011fe: 85 06	addi	a3, a3, 1
ffffffc080201200: e3 99 d5 fe  	bne	a1, a3, 0xffffffc0802011f2 <.LBB1_45+0x5e>
ffffffc080201204: 5d a8	j	0xffffffc0802012ba <.LBB1_45+0x126>
ffffffc080201206: 13 05 76 00  	addi	a0, a2, 7
ffffffc08020120a: 61 99	andi	a0, a0, -8
ffffffc08020120c: 63 1e c5 04  	bne	a0, a2, 0xffffffc080201268 <.LBB1_45+0xd4>
ffffffc080201210: 01 45	li	a0, 0
ffffffc080201212: 93 86 05 ff  	addi	a3, a1, -16
ffffffc080201216: 26 88	mv	a6, s1
ffffffc080201218: 33 07 a6 00  	add	a4, a2, a0
ffffffc08020121c: 1c 63	ld	a5, 0(a4)
ffffffc08020121e: 93 c4 f7 ff  	not	s1, a5
ffffffc080201222: b3 c7 97 01  	xor	a5, a5, s9
ffffffc080201226: da 97	add	a5, a5, s6
ffffffc080201228: b3 f4 74 01  	and	s1, s1, s7
ffffffc08020122c: e5 8f	and	a5, a5, s1
ffffffc08020122e: 91 ef	bnez	a5, 0xffffffc08020124a <.LBB1_45+0xb6>
ffffffc080201230: 18 67	ld	a4, 8(a4)
ffffffc080201232: 93 47 f7 ff  	not	a5, a4
ffffffc080201236: 33 47 97 01  	xor	a4, a4, s9
ffffffc08020123a: 5a 97	add	a4, a4, s6
ffffffc08020123c: b3 f7 77 01  	and	a5, a5, s7
ffffffc080201240: 7d 8f	and	a4, a4, a5
ffffffc080201242: 01 e7	bnez	a4, 0xffffffc08020124a <.LBB1_45+0xb6>
ffffffc080201244: 41 05	addi	a0, a0, 16
ffffffc080201246: e3 f9 a6 fc  	bgeu	a3, a0, 0xffffffc080201218 <.LBB1_45+0x84>
ffffffc08020124a: 63 e2 a5 0e  	bltu	a1, a0, 0xffffffc08020132e <.LBB1_45+0x19a>
ffffffc08020124e: c2 84	mv	s1, a6
ffffffc080201250: 63 85 a5 06  	beq	a1, a0, 0xffffffc0802012ba <.LBB1_45+0x126>
ffffffc080201254: b3 06 a6 00  	add	a3, a2, a0
ffffffc080201258: 83 c6 06 00  	lbu	a3, 0(a3)
ffffffc08020125c: 63 89 46 03  	beq	a3, s4, 0xffffffc08020128e <.LBB1_45+0xfa>
ffffffc080201260: 05 05	addi	a0, a0, 1
ffffffc080201262: e3 99 a5 fe  	bne	a1, a0, 0xffffffc080201254 <.LBB1_45+0xc0>
ffffffc080201266: 91 a8	j	0xffffffc0802012ba <.LBB1_45+0x126>
ffffffc080201268: 11 8d	sub	a0, a0, a2
ffffffc08020126a: 63 63 b5 00  	bltu	a0, a1, 0xffffffc080201270 <.LBB1_45+0xdc>
ffffffc08020126e: 2e 85	mv	a0, a1
ffffffc080201270: 81 46	li	a3, 0
ffffffc080201272: 33 07 d6 00  	add	a4, a2, a3
ffffffc080201276: 03 47 07 00  	lbu	a4, 0(a4)
ffffffc08020127a: 63 0b 47 01  	beq	a4, s4, 0xffffffc080201290 <.LBB1_45+0xfc>
ffffffc08020127e: 85 06	addi	a3, a3, 1
ffffffc080201280: e3 19 d5 fe  	bne	a0, a3, 0xffffffc080201272 <.LBB1_45+0xde>
ffffffc080201284: 93 86 05 ff  	addi	a3, a1, -16
ffffffc080201288: e3 f7 a6 f8  	bgeu	a3, a0, 0xffffffc080201216 <.LBB1_45+0x82>
ffffffc08020128c: d1 b7	j	0xffffffc080201250 <.LBB1_45+0xbc>
ffffffc08020128e: aa 86	mv	a3, a0
ffffffc080201290: 33 85 26 01  	add	a0, a3, s2
ffffffc080201294: 13 09 15 00  	addi	s2, a0, 1
ffffffc080201298: 93 35 19 00  	seqz	a1, s2
ffffffc08020129c: 33 36 2c 01  	sltu	a2, s8, s2
ffffffc0802012a0: d1 8d	or	a1, a1, a2
ffffffc0802012a2: 85 fd	bnez	a1, 0xffffffc0802011da <.LBB1_45+0x46>
ffffffc0802012a4: 26 95	add	a0, a0, s1
ffffffc0802012a6: 03 45 05 00  	lbu	a0, 0(a0)
ffffffc0802012aa: 83 45 c4 f8  	lbu	a1, -116(s0)
ffffffc0802012ae: e3 16 b5 f2  	bne	a0, a1, 0xffffffc0802011da <.LBB1_45+0x46>
ffffffc0802012b2: 81 49	li	s3, 0
ffffffc0802012b4: ca 8d	mv	s11, s2
ffffffc0802012b6: ca 8a	mv	s5, s2
ffffffc0802012b8: 15 a0	j	0xffffffc0802012dc <.LBB1_45+0x148>
ffffffc0802012ba: 62 89	mv	s2, s8
ffffffc0802012bc: 03 45 84 f4  	lbu	a0, -184(s0)
ffffffc0802012c0: 33 35 a0 00  	snez	a0, a0
ffffffc0802012c4: b3 45 8d 01  	xor	a1, s10, s8
ffffffc0802012c8: 93 b5 15 00  	seqz	a1, a1
ffffffc0802012cc: 4d 8d	or	a0, a0, a1
ffffffc0802012ce: 85 45	li	a1, 1
ffffffc0802012d0: 23 34 b4 f4  	sd	a1, -184(s0)
ffffffc0802012d4: ea 8d	mv	s11, s10
ffffffc0802012d6: 85 49	li	s3, 1
ffffffc0802012d8: e2 8a	mv	s5, s8
ffffffc0802012da: 05 e9	bnez	a0, 0xffffffc08020130a <.LBB1_45+0x176>
ffffffc0802012dc: 03 35 04 f4  	ld	a0, -192(s0)
ffffffc0802012e0: 03 45 05 00  	lbu	a0, 0(a0)
ffffffc0802012e4: 19 c9	beqz	a0, 0xffffffc0802012fa <.LBB1_45+0x166>
ffffffc0802012e6: 03 35 04 f3  	ld	a0, -208(s0)
ffffffc0802012ea: 14 6d	ld	a3, 24(a0)
ffffffc0802012ec: 11 46	li	a2, 4
ffffffc0802012ee: 03 35 84 f3  	ld	a0, -200(s0)
ffffffc0802012f2: 83 35 84 f2  	ld	a1, -216(s0)
ffffffc0802012f6: 82 96	jalr	a3
ffffffc0802012f8: 19 e9	bnez	a0, 0xffffffc08020130e <.LBB1_45+0x17a>
ffffffc0802012fa: b3 85 a4 01  	add	a1, s1, s10
ffffffc0802012fe: 33 86 aa 41  	sub	a2, s5, s10
ffffffc080201302: e3 91 aa eb  	bne	s5, s10, 0xffffffc0802011a4 <.LBB1_45+0x10>
ffffffc080201306: 01 45	li	a0, 0
ffffffc080201308: 6d b5	j	0xffffffc0802011b2 <.LBB1_45+0x1e>
ffffffc08020130a: 01 45	li	a0, 0
ffffffc08020130c: 11 a0	j	0xffffffc080201310 <.LBB1_45+0x17c>
ffffffc08020130e: 05 45	li	a0, 1
ffffffc080201310: ee 60	ld	ra, 216(sp)
ffffffc080201312: 4e 64	ld	s0, 208(sp)
ffffffc080201314: ae 64	ld	s1, 200(sp)
ffffffc080201316: 0e 69	ld	s2, 192(sp)
ffffffc080201318: ea 79	ld	s3, 184(sp)
ffffffc08020131a: 4a 7a	ld	s4, 176(sp)
ffffffc08020131c: aa 7a	ld	s5, 168(sp)
ffffffc08020131e: 0a 7b	ld	s6, 160(sp)
ffffffc080201320: ea 6b	ld	s7, 152(sp)
ffffffc080201322: 4a 6c	ld	s8, 144(sp)
ffffffc080201324: aa 6c	ld	s9, 136(sp)
ffffffc080201326: 0a 6d	ld	s10, 128(sp)
ffffffc080201328: e6 7d	ld	s11, 120(sp)
ffffffc08020132a: 2d 61	addi	sp, sp, 224
ffffffc08020132c: 82 80	ret
ffffffc08020132e: 97 00 00 00  	auipc	ra, 0
ffffffc080201332: e7 80 40 5e  	jalr	1508(ra)
ffffffc080201336: 00 00	unimp	
ffffffc080201338: 01 11	addi	sp, sp, -32
ffffffc08020133a: 06 ec	sd	ra, 24(sp)
ffffffc08020133c: 22 e8	sd	s0, 16(sp)
ffffffc08020133e: 00 10	addi	s0, sp, 32
ffffffc080201340: 1b 86 05 00  	sext.w	a2, a1
ffffffc080201344: 93 06 00 08  	li	a3, 128
ffffffc080201348: 23 26 04 fe  	sw	zero, -20(s0)
ffffffc08020134c: 63 76 d6 00  	bgeu	a2, a3, 0xffffffc080201358 <.LBB1_45+0x1c4>
ffffffc080201350: 23 06 b4 fe  	sb	a1, -20(s0)
ffffffc080201354: 05 46	li	a2, 1
ffffffc080201356: 51 a8	j	0xffffffc0802013ea <.LBB1_45+0x256>
ffffffc080201358: 1b d6 b5 00  	srliw	a2, a1, 11
ffffffc08020135c: 19 ee	bnez	a2, 0xffffffc08020137a <.LBB1_45+0x1e6>
ffffffc08020135e: 13 d6 65 00  	srli	a2, a1, 6
ffffffc080201362: 13 66 06 0c  	ori	a2, a2, 192
ffffffc080201366: 23 06 c4 fe  	sb	a2, -20(s0)
ffffffc08020136a: 93 f5 f5 03  	andi	a1, a1, 63
ffffffc08020136e: 93 e5 05 08  	ori	a1, a1, 128
ffffffc080201372: a3 06 b4 fe  	sb	a1, -19(s0)
ffffffc080201376: 09 46	li	a2, 2
ffffffc080201378: 8d a8	j	0xffffffc0802013ea <.LBB1_45+0x256>
ffffffc08020137a: 1b d6 05 01  	srliw	a2, a1, 16
ffffffc08020137e: 05 ea	bnez	a2, 0xffffffc0802013ae <.LBB1_45+0x21a>
ffffffc080201380: 13 96 05 02  	slli	a2, a1, 32
ffffffc080201384: 01 92	srli	a2, a2, 32
ffffffc080201386: 9b d6 c5 00  	srliw	a3, a1, 12
ffffffc08020138a: 93 e6 06 0e  	ori	a3, a3, 224
ffffffc08020138e: 23 06 d4 fe  	sb	a3, -20(s0)
ffffffc080201392: 52 16	slli	a2, a2, 52
ffffffc080201394: 69 92	srli	a2, a2, 58
ffffffc080201396: 13 66 06 08  	ori	a2, a2, 128
ffffffc08020139a: a3 06 c4 fe  	sb	a2, -19(s0)
ffffffc08020139e: 93 f5 f5 03  	andi	a1, a1, 63
ffffffc0802013a2: 93 e5 05 08  	ori	a1, a1, 128
ffffffc0802013a6: 23 07 b4 fe  	sb	a1, -18(s0)
ffffffc0802013aa: 0d 46	li	a2, 3
ffffffc0802013ac: 3d a8	j	0xffffffc0802013ea <.LBB1_45+0x256>
ffffffc0802013ae: 13 96 05 02  	slli	a2, a1, 32
ffffffc0802013b2: 01 92	srli	a2, a2, 32
ffffffc0802013b4: 93 16 b6 02  	slli	a3, a2, 43
ffffffc0802013b8: f5 92	srli	a3, a3, 61
ffffffc0802013ba: 93 e6 06 0f  	ori	a3, a3, 240
ffffffc0802013be: 23 06 d4 fe  	sb	a3, -20(s0)
ffffffc0802013c2: 93 16 e6 02  	slli	a3, a2, 46
ffffffc0802013c6: e9 92	srli	a3, a3, 58
ffffffc0802013c8: 93 e6 06 08  	ori	a3, a3, 128
ffffffc0802013cc: a3 06 d4 fe  	sb	a3, -19(s0)
ffffffc0802013d0: 52 16	slli	a2, a2, 52
ffffffc0802013d2: 69 92	srli	a2, a2, 58
ffffffc0802013d4: 13 66 06 08  	ori	a2, a2, 128
ffffffc0802013d8: 23 07 c4 fe  	sb	a2, -18(s0)
ffffffc0802013dc: 93 f5 f5 03  	andi	a1, a1, 63
ffffffc0802013e0: 93 e5 05 08  	ori	a1, a1, 128
ffffffc0802013e4: a3 07 b4 fe  	sb	a1, -17(s0)
ffffffc0802013e8: 11 46	li	a2, 4
ffffffc0802013ea: 93 05 c4 fe  	addi	a1, s0, -20
ffffffc0802013ee: 97 00 00 00  	auipc	ra, 0
ffffffc0802013f2: e7 80 c0 d1  	jalr	-740(ra)
ffffffc0802013f6: e2 60	ld	ra, 24(sp)
ffffffc0802013f8: 42 64	ld	s0, 16(sp)
ffffffc0802013fa: 05 61	addi	sp, sp, 32
ffffffc0802013fc: 82 80	ret
ffffffc0802013fe: 5d 71	addi	sp, sp, -80
ffffffc080201400: 86 e4	sd	ra, 72(sp)
ffffffc080201402: a2 e0	sd	s0, 64(sp)
ffffffc080201404: 80 08	addi	s0, sp, 80
ffffffc080201406: 90 75	ld	a2, 40(a1)
ffffffc080201408: 94 71	ld	a3, 32(a1)
ffffffc08020140a: 23 3c a4 fa  	sd	a0, -72(s0)
ffffffc08020140e: 23 34 c4 fe  	sd	a2, -24(s0)
ffffffc080201412: 23 30 d4 fe  	sd	a3, -32(s0)
ffffffc080201416: 88 6d	ld	a0, 24(a1)
ffffffc080201418: 90 69	ld	a2, 16(a1)
ffffffc08020141a: 94 65	ld	a3, 8(a1)
ffffffc08020141c: 8c 61	ld	a1, 0(a1)
ffffffc08020141e: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc080201422: 23 38 c4 fc  	sd	a2, -48(s0)
ffffffc080201426: 23 34 d4 fc  	sd	a3, -56(s0)
ffffffc08020142a: 23 30 b4 fc  	sd	a1, -64(s0)

ffffffc08020142e <.LBB3_1>:
ffffffc08020142e: 97 25 00 00  	auipc	a1, 2
ffffffc080201432: 93 85 25 d5  	addi	a1, a1, -686
ffffffc080201436: 13 05 84 fb  	addi	a0, s0, -72
ffffffc08020143a: 13 06 04 fc  	addi	a2, s0, -64
ffffffc08020143e: 97 00 00 00  	auipc	ra, 0
ffffffc080201442: e7 80 a0 55  	jalr	1370(ra)
ffffffc080201446: a6 60	ld	ra, 72(sp)
ffffffc080201448: 06 64	ld	s0, 64(sp)
ffffffc08020144a: 61 61	addi	sp, sp, 80
ffffffc08020144c: 82 80	ret
ffffffc08020144e: 41 11	addi	sp, sp, -16
ffffffc080201450: 06 e4	sd	ra, 8(sp)
ffffffc080201452: 22 e0	sd	s0, 0(sp)
ffffffc080201454: 00 08	addi	s0, sp, 16
ffffffc080201456: 08 61	ld	a0, 0(a0)
ffffffc080201458: a2 60	ld	ra, 8(sp)
ffffffc08020145a: 02 64	ld	s0, 0(sp)
ffffffc08020145c: 41 01	addi	sp, sp, 16
ffffffc08020145e: 17 03 00 00  	auipc	t1, 0
ffffffc080201462: 67 00 c3 ca  	jr	-852(t1)
ffffffc080201466: 01 11	addi	sp, sp, -32
ffffffc080201468: 06 ec	sd	ra, 24(sp)
ffffffc08020146a: 22 e8	sd	s0, 16(sp)
ffffffc08020146c: 00 10	addi	s0, sp, 32
ffffffc08020146e: 08 61	ld	a0, 0(a0)
ffffffc080201470: 1b 86 05 00  	sext.w	a2, a1
ffffffc080201474: 93 06 00 08  	li	a3, 128
ffffffc080201478: 23 26 04 fe  	sw	zero, -20(s0)
ffffffc08020147c: 63 76 d6 00  	bgeu	a2, a3, 0xffffffc080201488 <.LBB3_1+0x5a>
ffffffc080201480: 23 06 b4 fe  	sb	a1, -20(s0)
ffffffc080201484: 05 46	li	a2, 1
ffffffc080201486: 51 a8	j	0xffffffc08020151a <.LBB3_1+0xec>
ffffffc080201488: 1b d6 b5 00  	srliw	a2, a1, 11
ffffffc08020148c: 19 ee	bnez	a2, 0xffffffc0802014aa <.LBB3_1+0x7c>
ffffffc08020148e: 13 d6 65 00  	srli	a2, a1, 6
ffffffc080201492: 13 66 06 0c  	ori	a2, a2, 192
ffffffc080201496: 23 06 c4 fe  	sb	a2, -20(s0)
ffffffc08020149a: 93 f5 f5 03  	andi	a1, a1, 63
ffffffc08020149e: 93 e5 05 08  	ori	a1, a1, 128
ffffffc0802014a2: a3 06 b4 fe  	sb	a1, -19(s0)
ffffffc0802014a6: 09 46	li	a2, 2
ffffffc0802014a8: 8d a8	j	0xffffffc08020151a <.LBB3_1+0xec>
ffffffc0802014aa: 1b d6 05 01  	srliw	a2, a1, 16
ffffffc0802014ae: 05 ea	bnez	a2, 0xffffffc0802014de <.LBB3_1+0xb0>
ffffffc0802014b0: 13 96 05 02  	slli	a2, a1, 32
ffffffc0802014b4: 01 92	srli	a2, a2, 32
ffffffc0802014b6: 9b d6 c5 00  	srliw	a3, a1, 12
ffffffc0802014ba: 93 e6 06 0e  	ori	a3, a3, 224
ffffffc0802014be: 23 06 d4 fe  	sb	a3, -20(s0)
ffffffc0802014c2: 52 16	slli	a2, a2, 52
ffffffc0802014c4: 69 92	srli	a2, a2, 58
ffffffc0802014c6: 13 66 06 08  	ori	a2, a2, 128
ffffffc0802014ca: a3 06 c4 fe  	sb	a2, -19(s0)
ffffffc0802014ce: 93 f5 f5 03  	andi	a1, a1, 63
ffffffc0802014d2: 93 e5 05 08  	ori	a1, a1, 128
ffffffc0802014d6: 23 07 b4 fe  	sb	a1, -18(s0)
ffffffc0802014da: 0d 46	li	a2, 3
ffffffc0802014dc: 3d a8	j	0xffffffc08020151a <.LBB3_1+0xec>
ffffffc0802014de: 13 96 05 02  	slli	a2, a1, 32
ffffffc0802014e2: 01 92	srli	a2, a2, 32
ffffffc0802014e4: 93 16 b6 02  	slli	a3, a2, 43
ffffffc0802014e8: f5 92	srli	a3, a3, 61
ffffffc0802014ea: 93 e6 06 0f  	ori	a3, a3, 240
ffffffc0802014ee: 23 06 d4 fe  	sb	a3, -20(s0)
ffffffc0802014f2: 93 16 e6 02  	slli	a3, a2, 46
ffffffc0802014f6: e9 92	srli	a3, a3, 58
ffffffc0802014f8: 93 e6 06 08  	ori	a3, a3, 128
ffffffc0802014fc: a3 06 d4 fe  	sb	a3, -19(s0)
ffffffc080201500: 52 16	slli	a2, a2, 52
ffffffc080201502: 69 92	srli	a2, a2, 58
ffffffc080201504: 13 66 06 08  	ori	a2, a2, 128
ffffffc080201508: 23 07 c4 fe  	sb	a2, -18(s0)
ffffffc08020150c: 93 f5 f5 03  	andi	a1, a1, 63
ffffffc080201510: 93 e5 05 08  	ori	a1, a1, 128
ffffffc080201514: a3 07 b4 fe  	sb	a1, -17(s0)
ffffffc080201518: 11 46	li	a2, 4
ffffffc08020151a: 93 05 c4 fe  	addi	a1, s0, -20
ffffffc08020151e: 97 00 00 00  	auipc	ra, 0
ffffffc080201522: e7 80 c0 be  	jalr	-1044(ra)
ffffffc080201526: e2 60	ld	ra, 24(sp)
ffffffc080201528: 42 64	ld	s0, 16(sp)
ffffffc08020152a: 05 61	addi	sp, sp, 32
ffffffc08020152c: 82 80	ret
ffffffc08020152e: 5d 71	addi	sp, sp, -80
ffffffc080201530: 86 e4	sd	ra, 72(sp)
ffffffc080201532: a2 e0	sd	s0, 64(sp)
ffffffc080201534: 80 08	addi	s0, sp, 80
ffffffc080201536: 08 61	ld	a0, 0(a0)
ffffffc080201538: 90 75	ld	a2, 40(a1)
ffffffc08020153a: 94 71	ld	a3, 32(a1)
ffffffc08020153c: 23 3c a4 fa  	sd	a0, -72(s0)
ffffffc080201540: 23 34 c4 fe  	sd	a2, -24(s0)
ffffffc080201544: 23 30 d4 fe  	sd	a3, -32(s0)
ffffffc080201548: 88 6d	ld	a0, 24(a1)
ffffffc08020154a: 90 69	ld	a2, 16(a1)
ffffffc08020154c: 94 65	ld	a3, 8(a1)
ffffffc08020154e: 8c 61	ld	a1, 0(a1)
ffffffc080201550: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc080201554: 23 38 c4 fc  	sd	a2, -48(s0)
ffffffc080201558: 23 34 d4 fc  	sd	a3, -56(s0)
ffffffc08020155c: 23 30 b4 fc  	sd	a1, -64(s0)

ffffffc080201560 <.LBB6_1>:
ffffffc080201560: 97 25 00 00  	auipc	a1, 2
ffffffc080201564: 93 85 05 c2  	addi	a1, a1, -992
ffffffc080201568: 13 05 84 fb  	addi	a0, s0, -72
ffffffc08020156c: 13 06 04 fc  	addi	a2, s0, -64
ffffffc080201570: 97 00 00 00  	auipc	ra, 0
ffffffc080201574: e7 80 80 42  	jalr	1064(ra)
ffffffc080201578: a6 60	ld	ra, 72(sp)
ffffffc08020157a: 06 64	ld	s0, 64(sp)
ffffffc08020157c: 61 61	addi	sp, sp, 80
ffffffc08020157e: 82 80	ret
ffffffc080201580: 41 11	addi	sp, sp, -16
ffffffc080201582: 06 e4	sd	ra, 8(sp)
ffffffc080201584: 22 e0	sd	s0, 0(sp)
ffffffc080201586: 00 08	addi	s0, sp, 16

ffffffc080201588 <.LBB7_1>:
ffffffc080201588: 17 45 00 00  	auipc	a0, 4
ffffffc08020158c: 13 05 05 a9  	addi	a0, a0, -1392
ffffffc080201590: 08 61	ld	a0, 0(a0)
ffffffc080201592: a2 60	ld	ra, 8(sp)
ffffffc080201594: 02 64	ld	s0, 0(sp)
ffffffc080201596: 41 01	addi	sp, sp, 16
ffffffc080201598: 82 80	ret

ffffffc08020159a <core::fmt::num::imp::fmt_u64::h7d364eecd25b6e87>:
ffffffc08020159a: 35 71	addi	sp, sp, -160
ffffffc08020159c: 06 ed	sd	ra, 152(sp)
ffffffc08020159e: 22 e9	sd	s0, 144(sp)
ffffffc0802015a0: 26 e5	sd	s1, 136(sp)
ffffffc0802015a2: 4a e1	sd	s2, 128(sp)
ffffffc0802015a4: ce fc	sd	s3, 120(sp)
ffffffc0802015a6: d2 f8	sd	s4, 112(sp)
ffffffc0802015a8: d6 f4	sd	s5, 104(sp)
ffffffc0802015aa: da f0	sd	s6, 96(sp)
ffffffc0802015ac: de ec	sd	s7, 88(sp)
ffffffc0802015ae: e2 e8	sd	s8, 80(sp)
ffffffc0802015b0: e6 e4	sd	s9, 72(sp)
ffffffc0802015b2: ea e0	sd	s10, 64(sp)
ffffffc0802015b4: 6e fc	sd	s11, 56(sp)
ffffffc0802015b6: 00 11	addi	s0, sp, 160
ffffffc0802015b8: b2 8b	mv	s7, a2
ffffffc0802015ba: 13 57 45 00  	srli	a4, a0, 4
ffffffc0802015be: 93 06 70 02  	li	a3, 39
ffffffc0802015c2: 93 07 10 27  	li	a5, 625

ffffffc0802015c6 <.LBB8_45>:
ffffffc0802015c6: 97 23 00 00  	auipc	t2, 2
ffffffc0802015ca: 93 83 a3 ad  	addi	t2, t2, -1318
ffffffc0802015ce: 63 72 f7 04  	bgeu	a4, a5, 0xffffffc080201612 <.LBB8_45+0x4c>
ffffffc0802015d2: 13 07 30 06  	li	a4, 99
ffffffc0802015d6: 63 65 a7 0c  	bltu	a4, a0, 0xffffffc0802016a0 <.LBB8_46+0x8c>
ffffffc0802015da: 29 46	li	a2, 10
ffffffc0802015dc: 63 73 c5 10  	bgeu	a0, a2, 0xffffffc0802016e2 <.LBB8_46+0xce>
ffffffc0802015e0: fd 16	addi	a3, a3, -1
ffffffc0802015e2: 13 06 14 f7  	addi	a2, s0, -143
ffffffc0802015e6: 36 96	add	a2, a2, a3
ffffffc0802015e8: 1b 05 05 03  	addiw	a0, a0, 48
ffffffc0802015ec: 23 00 a6 00  	sb	a0, 0(a2)
ffffffc0802015f0: 13 06 14 f7  	addi	a2, s0, -143
ffffffc0802015f4: 13 05 70 02  	li	a0, 39
ffffffc0802015f8: 33 09 d5 40  	sub	s2, a0, a3
ffffffc0802015fc: 63 99 05 10  	bnez	a1, 0xffffffc08020170e <.LBB8_46+0xfa>
ffffffc080201600: 03 a5 0b 03  	lw	a0, 48(s7)
ffffffc080201604: 93 05 80 02  	li	a1, 40
ffffffc080201608: b3 8c d5 40  	sub	s9, a1, a3
ffffffc08020160c: 13 0a d0 02  	li	s4, 45
ffffffc080201610: 11 aa	j	0xffffffc080201724 <.LBB8_46+0x110>
ffffffc080201612: 81 46	li	a3, 0

ffffffc080201614 <.LBB8_46>:
ffffffc080201614: 17 47 00 00  	auipc	a4, 4
ffffffc080201618: 13 07 c7 a0  	addi	a4, a4, -1524
ffffffc08020161c: 83 32 07 00  	ld	t0, 0(a4)
ffffffc080201620: 09 67	lui	a4, 2
ffffffc080201622: 1b 03 07 71  	addiw	t1, a4, 1808
ffffffc080201626: 05 67	lui	a4, 1
ffffffc080201628: 1b 0e b7 47  	addiw	t3, a4, 1147
ffffffc08020162c: 13 08 40 06  	li	a6, 100
ffffffc080201630: 93 08 14 f7  	addi	a7, s0, -143
ffffffc080201634: 37 e7 f5 05  	lui	a4, 24414
ffffffc080201638: 9b 0e f7 0f  	addiw	t4, a4, 255
ffffffc08020163c: aa 87	mv	a5, a0
ffffffc08020163e: 33 35 55 02  	mulhu	a0, a0, t0
ffffffc080201642: 2d 81	srli	a0, a0, 11
ffffffc080201644: 3b 06 65 02  	mulw	a2, a0, t1
ffffffc080201648: 3b 86 c7 40  	subw	a2, a5, a2
ffffffc08020164c: 93 14 06 03  	slli	s1, a2, 48
ffffffc080201650: c9 90	srli	s1, s1, 50
ffffffc080201652: b3 84 c4 03  	mul	s1, s1, t3
ffffffc080201656: c5 80	srli	s1, s1, 17
ffffffc080201658: 13 97 14 00  	slli	a4, s1, 1
ffffffc08020165c: bb 84 04 03  	mulw	s1, s1, a6
ffffffc080201660: 05 9e	subw	a2, a2, s1
ffffffc080201662: 46 16	slli	a2, a2, 49
ffffffc080201664: 41 92	srli	a2, a2, 48
ffffffc080201666: 1e 97	add	a4, a4, t2
ffffffc080201668: b3 84 d8 00  	add	s1, a7, a3
ffffffc08020166c: 03 4f 07 00  	lbu	t5, 0(a4)
ffffffc080201670: 83 0f 17 00  	lb	t6, 1(a4)
ffffffc080201674: 1e 96	add	a2, a2, t2
ffffffc080201676: 03 07 16 00  	lb	a4, 1(a2)
ffffffc08020167a: 03 46 06 00  	lbu	a2, 0(a2)
ffffffc08020167e: 23 82 f4 03  	sb	t6, 36(s1)
ffffffc080201682: a3 81 e4 03  	sb	t5, 35(s1)
ffffffc080201686: 23 83 e4 02  	sb	a4, 38(s1)
ffffffc08020168a: a3 82 c4 02  	sb	a2, 37(s1)
ffffffc08020168e: f1 16	addi	a3, a3, -4
ffffffc080201690: e3 e6 fe fa  	bltu	t4, a5, 0xffffffc08020163c <.LBB8_46+0x28>
ffffffc080201694: 93 86 76 02  	addi	a3, a3, 39
ffffffc080201698: 13 07 30 06  	li	a4, 99
ffffffc08020169c: e3 7f a7 f2  	bgeu	a4, a0, 0xffffffc0802015da <.LBB8_45+0x14>
ffffffc0802016a0: 13 16 05 03  	slli	a2, a0, 48
ffffffc0802016a4: 49 92	srli	a2, a2, 50
ffffffc0802016a6: 05 67	lui	a4, 1
ffffffc0802016a8: 1b 07 b7 47  	addiw	a4, a4, 1147
ffffffc0802016ac: 33 06 e6 02  	mul	a2, a2, a4
ffffffc0802016b0: 45 82	srli	a2, a2, 17
ffffffc0802016b2: 13 07 40 06  	li	a4, 100
ffffffc0802016b6: 3b 07 e6 02  	mulw	a4, a2, a4
ffffffc0802016ba: 19 9d	subw	a0, a0, a4
ffffffc0802016bc: 46 15	slli	a0, a0, 49
ffffffc0802016be: 41 91	srli	a0, a0, 48
ffffffc0802016c0: f9 16	addi	a3, a3, -2
ffffffc0802016c2: 1e 95	add	a0, a0, t2
ffffffc0802016c4: 03 07 15 00  	lb	a4, 1(a0)
ffffffc0802016c8: 03 45 05 00  	lbu	a0, 0(a0)
ffffffc0802016cc: 93 07 14 f7  	addi	a5, s0, -143
ffffffc0802016d0: b6 97	add	a5, a5, a3
ffffffc0802016d2: a3 80 e7 00  	sb	a4, 1(a5)
ffffffc0802016d6: 23 80 a7 00  	sb	a0, 0(a5)
ffffffc0802016da: 32 85	mv	a0, a2
ffffffc0802016dc: 29 46	li	a2, 10
ffffffc0802016de: e3 61 c5 f0  	bltu	a0, a2, 0xffffffc0802015e0 <.LBB8_45+0x1a>
ffffffc0802016e2: 06 05	slli	a0, a0, 1
ffffffc0802016e4: f9 16	addi	a3, a3, -2
ffffffc0802016e6: 1e 95	add	a0, a0, t2
ffffffc0802016e8: 03 06 15 00  	lb	a2, 1(a0)
ffffffc0802016ec: 03 45 05 00  	lbu	a0, 0(a0)
ffffffc0802016f0: 13 07 14 f7  	addi	a4, s0, -143
ffffffc0802016f4: 36 97	add	a4, a4, a3
ffffffc0802016f6: a3 00 c7 00  	sb	a2, 1(a4)
ffffffc0802016fa: 23 00 a7 00  	sb	a0, 0(a4)
ffffffc0802016fe: 13 06 14 f7  	addi	a2, s0, -143
ffffffc080201702: 13 05 70 02  	li	a0, 39
ffffffc080201706: 33 09 d5 40  	sub	s2, a0, a3
ffffffc08020170a: e3 8b 05 ee  	beqz	a1, 0xffffffc080201600 <.LBB8_45+0x3a>
ffffffc08020170e: 03 e5 0b 03  	lwu	a0, 48(s7)
ffffffc080201712: 93 75 15 00  	andi	a1, a0, 1
ffffffc080201716: 37 0a 11 00  	lui	s4, 272
ffffffc08020171a: 99 c1	beqz	a1, 0xffffffc080201720 <.LBB8_46+0x10c>
ffffffc08020171c: 13 0a b0 02  	li	s4, 43
ffffffc080201720: b3 0c b9 00  	add	s9, s2, a1
ffffffc080201724: b3 09 d6 00  	add	s3, a2, a3
ffffffc080201728: 83 b5 0b 00  	ld	a1, 0(s7)
ffffffc08020172c: 13 16 d5 03  	slli	a2, a0, 61
ffffffc080201730: 7d 96	srai	a2, a2, 63

ffffffc080201732 <.LBB8_47>:
ffffffc080201732: 97 26 00 00  	auipc	a3, 2
ffffffc080201736: 93 86 66 14  	addi	a3, a3, 326
ffffffc08020173a: 33 7b d6 00  	and	s6, a2, a3
ffffffc08020173e: 85 c9	beqz	a1, 0xffffffc08020176e <.LBB8_47+0x3c>
ffffffc080201740: 03 bd 8b 00  	ld	s10, 8(s7)
ffffffc080201744: 63 f5 ac 03  	bgeu	s9, s10, 0xffffffc08020176e <.LBB8_47+0x3c>
ffffffc080201748: 21 89	andi	a0, a0, 8
ffffffc08020174a: 35 e5	bnez	a0, 0xffffffc0802017b6 <.LBB8_47+0x84>
ffffffc08020174c: 83 c5 8b 03  	lbu	a1, 56(s7)
ffffffc080201750: 0d 46	li	a2, 3
ffffffc080201752: 05 45	li	a0, 1
ffffffc080201754: 63 83 c5 00  	beq	a1, a2, 0xffffffc08020175a <.LBB8_47+0x28>
ffffffc080201758: 2e 85	mv	a0, a1
ffffffc08020175a: 93 75 35 00  	andi	a1, a0, 3
ffffffc08020175e: 33 05 9d 41  	sub	a0, s10, s9
ffffffc080201762: dd c1	beqz	a1, 0xffffffc080201808 <.LBB8_47+0xd6>
ffffffc080201764: 05 46	li	a2, 1
ffffffc080201766: 63 94 c5 0a  	bne	a1, a2, 0xffffffc08020180e <.LBB8_47+0xdc>
ffffffc08020176a: 01 4d	li	s10, 0
ffffffc08020176c: 75 a0	j	0xffffffc080201818 <.LBB8_47+0xe6>
ffffffc08020176e: 03 bc 0b 02  	ld	s8, 32(s7)
ffffffc080201772: 83 b4 8b 02  	ld	s1, 40(s7)
ffffffc080201776: 62 85	mv	a0, s8
ffffffc080201778: a6 85	mv	a1, s1
ffffffc08020177a: 52 86	mv	a2, s4
ffffffc08020177c: da 86	mv	a3, s6
ffffffc08020177e: 97 00 00 00  	auipc	ra, 0
ffffffc080201782: e7 80 00 42  	jalr	1056(ra)
ffffffc080201786: 85 4a	li	s5, 1
ffffffc080201788: 19 e5	bnez	a0, 0xffffffc080201796 <.LBB8_47+0x64>
ffffffc08020178a: 94 6c	ld	a3, 24(s1)
ffffffc08020178c: 62 85	mv	a0, s8
ffffffc08020178e: ce 85	mv	a1, s3
ffffffc080201790: 4a 86	mv	a2, s2
ffffffc080201792: 82 96	jalr	a3
ffffffc080201794: aa 8a	mv	s5, a0
ffffffc080201796: 56 85	mv	a0, s5
ffffffc080201798: ea 60	ld	ra, 152(sp)
ffffffc08020179a: 4a 64	ld	s0, 144(sp)
ffffffc08020179c: aa 64	ld	s1, 136(sp)
ffffffc08020179e: 0a 69	ld	s2, 128(sp)
ffffffc0802017a0: e6 79	ld	s3, 120(sp)
ffffffc0802017a2: 46 7a	ld	s4, 112(sp)
ffffffc0802017a4: a6 7a	ld	s5, 104(sp)
ffffffc0802017a6: 06 7b	ld	s6, 96(sp)
ffffffc0802017a8: e6 6b	ld	s7, 88(sp)
ffffffc0802017aa: 46 6c	ld	s8, 80(sp)
ffffffc0802017ac: a6 6c	ld	s9, 72(sp)
ffffffc0802017ae: 06 6d	ld	s10, 64(sp)
ffffffc0802017b0: e2 7d	ld	s11, 56(sp)
ffffffc0802017b2: 0d 61	addi	sp, sp, 160
ffffffc0802017b4: 82 80	ret
ffffffc0802017b6: 83 a4 4b 03  	lw	s1, 52(s7)
ffffffc0802017ba: 13 05 00 03  	li	a0, 48
ffffffc0802017be: 83 c5 8b 03  	lbu	a1, 56(s7)
ffffffc0802017c2: 23 34 b4 f6  	sd	a1, -152(s0)
ffffffc0802017c6: 03 bc 0b 02  	ld	s8, 32(s7)
ffffffc0802017ca: 83 bd 8b 02  	ld	s11, 40(s7)
ffffffc0802017ce: 23 aa ab 02  	sw	a0, 52(s7)
ffffffc0802017d2: 85 4a	li	s5, 1
ffffffc0802017d4: 23 8c 5b 03  	sb	s5, 56(s7)
ffffffc0802017d8: 62 85	mv	a0, s8
ffffffc0802017da: ee 85	mv	a1, s11
ffffffc0802017dc: 52 86	mv	a2, s4
ffffffc0802017de: da 86	mv	a3, s6
ffffffc0802017e0: 97 00 00 00  	auipc	ra, 0
ffffffc0802017e4: e7 80 e0 3b  	jalr	958(ra)
ffffffc0802017e8: 5d f5	bnez	a0, 0xffffffc080201796 <.LBB8_47+0x64>
ffffffc0802017ea: 26 8a	mv	s4, s1
ffffffc0802017ec: 33 05 9d 41  	sub	a0, s10, s9
ffffffc0802017f0: 93 04 15 00  	addi	s1, a0, 1
ffffffc0802017f4: fd 14	addi	s1, s1, -1
ffffffc0802017f6: c9 c4	beqz	s1, 0xffffffc080201880 <.LBB8_47+0x14e>
ffffffc0802017f8: 03 b6 0d 02  	ld	a2, 32(s11)
ffffffc0802017fc: 93 05 00 03  	li	a1, 48
ffffffc080201800: 62 85	mv	a0, s8
ffffffc080201802: 02 96	jalr	a2
ffffffc080201804: 65 d9	beqz	a0, 0xffffffc0802017f4 <.LBB8_47+0xc2>
ffffffc080201806: 41 bf	j	0xffffffc080201796 <.LBB8_47+0x64>
ffffffc080201808: 2a 8d	mv	s10, a0
ffffffc08020180a: 2e 85	mv	a0, a1
ffffffc08020180c: 31 a0	j	0xffffffc080201818 <.LBB8_47+0xe6>
ffffffc08020180e: 93 05 15 00  	addi	a1, a0, 1
ffffffc080201812: 05 81	srli	a0, a0, 1
ffffffc080201814: 13 dd 15 00  	srli	s10, a1, 1
ffffffc080201818: 03 bc 0b 02  	ld	s8, 32(s7)
ffffffc08020181c: 83 bc 8b 02  	ld	s9, 40(s7)
ffffffc080201820: 83 ab 4b 03  	lw	s7, 52(s7)
ffffffc080201824: 93 04 15 00  	addi	s1, a0, 1
ffffffc080201828: fd 14	addi	s1, s1, -1
ffffffc08020182a: 89 c8	beqz	s1, 0xffffffc08020183c <.LBB8_47+0x10a>
ffffffc08020182c: 03 b6 0c 02  	ld	a2, 32(s9)
ffffffc080201830: 62 85	mv	a0, s8
ffffffc080201832: de 85	mv	a1, s7
ffffffc080201834: 02 96	jalr	a2
ffffffc080201836: 6d d9	beqz	a0, 0xffffffc080201828 <.LBB8_47+0xf6>
ffffffc080201838: 85 4a	li	s5, 1
ffffffc08020183a: b1 bf	j	0xffffffc080201796 <.LBB8_47+0x64>
ffffffc08020183c: 37 05 11 00  	lui	a0, 272
ffffffc080201840: 85 4a	li	s5, 1
ffffffc080201842: e3 8a ab f4  	beq	s7, a0, 0xffffffc080201796 <.LBB8_47+0x64>
ffffffc080201846: 62 85	mv	a0, s8
ffffffc080201848: e6 85	mv	a1, s9
ffffffc08020184a: 52 86	mv	a2, s4
ffffffc08020184c: da 86	mv	a3, s6
ffffffc08020184e: 97 00 00 00  	auipc	ra, 0
ffffffc080201852: e7 80 00 35  	jalr	848(ra)
ffffffc080201856: 21 f1	bnez	a0, 0xffffffc080201796 <.LBB8_47+0x64>
ffffffc080201858: 83 b6 8c 01  	ld	a3, 24(s9)
ffffffc08020185c: 62 85	mv	a0, s8
ffffffc08020185e: ce 85	mv	a1, s3
ffffffc080201860: 4a 86	mv	a2, s2
ffffffc080201862: 82 96	jalr	a3
ffffffc080201864: 0d f9	bnez	a0, 0xffffffc080201796 <.LBB8_47+0x64>
ffffffc080201866: 81 44	li	s1, 0
ffffffc080201868: 63 0b 9d 02  	beq	s10, s1, 0xffffffc08020189e <.LBB8_47+0x16c>
ffffffc08020186c: 03 b6 0c 02  	ld	a2, 32(s9)
ffffffc080201870: 85 04	addi	s1, s1, 1
ffffffc080201872: 62 85	mv	a0, s8
ffffffc080201874: de 85	mv	a1, s7
ffffffc080201876: 02 96	jalr	a2
ffffffc080201878: 65 d9	beqz	a0, 0xffffffc080201868 <.LBB8_47+0x136>
ffffffc08020187a: 13 85 f4 ff  	addi	a0, s1, -1
ffffffc08020187e: 0d a0	j	0xffffffc0802018a0 <.LBB8_47+0x16e>
ffffffc080201880: 83 b6 8d 01  	ld	a3, 24(s11)
ffffffc080201884: 62 85	mv	a0, s8
ffffffc080201886: ce 85	mv	a1, s3
ffffffc080201888: 4a 86	mv	a2, s2
ffffffc08020188a: 82 96	jalr	a3
ffffffc08020188c: 09 f5	bnez	a0, 0xffffffc080201796 <.LBB8_47+0x64>
ffffffc08020188e: 81 4a	li	s5, 0
ffffffc080201890: 23 aa 4b 03  	sw	s4, 52(s7)
ffffffc080201894: 03 35 84 f6  	ld	a0, -152(s0)
ffffffc080201898: 23 8c ab 02  	sb	a0, 56(s7)
ffffffc08020189c: ed bd	j	0xffffffc080201796 <.LBB8_47+0x64>
ffffffc08020189e: 6a 85	mv	a0, s10
ffffffc0802018a0: b3 3a a5 01  	sltu	s5, a0, s10
ffffffc0802018a4: cd bd	j	0xffffffc080201796 <.LBB8_47+0x64>

ffffffc0802018a6 <core::fmt::num::imp::_$LT$impl$u20$core..fmt..Display$u20$for$u20$i32$GT$::fmt::h8ec2644a07ba279b>:
ffffffc0802018a6: 41 11	addi	sp, sp, -16
ffffffc0802018a8: 06 e4	sd	ra, 8(sp)
ffffffc0802018aa: 22 e0	sd	s0, 0(sp)
ffffffc0802018ac: 00 08	addi	s0, sp, 16
ffffffc0802018ae: 08 41	lw	a0, 0(a0)
ffffffc0802018b0: 13 26 05 00  	slti	a2, a0, 0
ffffffc0802018b4: 13 46 16 00  	xori	a2, a2, 1
ffffffc0802018b8: 9b 56 f5 41  	sraiw	a3, a0, 31
ffffffc0802018bc: 35 8d	xor	a0, a0, a3
ffffffc0802018be: 15 9d	subw	a0, a0, a3
ffffffc0802018c0: 02 15	slli	a0, a0, 32
ffffffc0802018c2: 01 91	srli	a0, a0, 32
ffffffc0802018c4: ae 86	mv	a3, a1
ffffffc0802018c6: b2 85	mv	a1, a2
ffffffc0802018c8: 36 86	mv	a2, a3
ffffffc0802018ca: a2 60	ld	ra, 8(sp)
ffffffc0802018cc: 02 64	ld	s0, 0(sp)
ffffffc0802018ce: 41 01	addi	sp, sp, 16
ffffffc0802018d0: 17 03 00 00  	auipc	t1, 0
ffffffc0802018d4: 67 00 a3 cc  	jr	-822(t1)

ffffffc0802018d8 <core::fmt::num::imp::_$LT$impl$u20$core..fmt..Display$u20$for$u20$u32$GT$::fmt::h6a3c50fa003e5343>:
ffffffc0802018d8: 41 11	addi	sp, sp, -16
ffffffc0802018da: 06 e4	sd	ra, 8(sp)
ffffffc0802018dc: 22 e0	sd	s0, 0(sp)
ffffffc0802018de: 00 08	addi	s0, sp, 16
ffffffc0802018e0: 03 65 05 00  	lwu	a0, 0(a0)
ffffffc0802018e4: 2e 86	mv	a2, a1
ffffffc0802018e6: 85 45	li	a1, 1
ffffffc0802018e8: a2 60	ld	ra, 8(sp)
ffffffc0802018ea: 02 64	ld	s0, 0(sp)
ffffffc0802018ec: 41 01	addi	sp, sp, 16
ffffffc0802018ee: 17 03 00 00  	auipc	t1, 0
ffffffc0802018f2: 67 00 c3 ca  	jr	-852(t1)

ffffffc0802018f6 <core::fmt::num::imp::_$LT$impl$u20$core..fmt..Display$u20$for$u20$usize$GT$::fmt::h348bc1358fb0ba2d>:
ffffffc0802018f6: 41 11	addi	sp, sp, -16
ffffffc0802018f8: 06 e4	sd	ra, 8(sp)
ffffffc0802018fa: 22 e0	sd	s0, 0(sp)
ffffffc0802018fc: 00 08	addi	s0, sp, 16
ffffffc0802018fe: 08 61	ld	a0, 0(a0)
ffffffc080201900: 2e 86	mv	a2, a1
ffffffc080201902: 85 45	li	a1, 1
ffffffc080201904: a2 60	ld	ra, 8(sp)
ffffffc080201906: 02 64	ld	s0, 0(sp)
ffffffc080201908: 41 01	addi	sp, sp, 16
ffffffc08020190a: 17 03 00 00  	auipc	t1, 0
ffffffc08020190e: 67 00 03 c9  	jr	-880(t1)

ffffffc080201912 <core::slice::index::slice_start_index_len_fail::hfc3e7a9468c23c18>:
ffffffc080201912: 41 11	addi	sp, sp, -16
ffffffc080201914: 06 e4	sd	ra, 8(sp)
ffffffc080201916: 22 e0	sd	s0, 0(sp)
ffffffc080201918: 00 08	addi	s0, sp, 16
ffffffc08020191a: 97 00 00 00  	auipc	ra, 0
ffffffc08020191e: e7 80 a0 00  	jalr	10(ra)
ffffffc080201922: 00 00	unimp	

ffffffc080201924 <core::slice::index::slice_start_index_len_fail_rt::h9ca40b0f1c1d8693>:
ffffffc080201924: 59 71	addi	sp, sp, -112
ffffffc080201926: 86 f4	sd	ra, 104(sp)
ffffffc080201928: a2 f0	sd	s0, 96(sp)
ffffffc08020192a: 80 18	addi	s0, sp, 112
ffffffc08020192c: 23 38 a4 f8  	sd	a0, -112(s0)
ffffffc080201930: 23 3c b4 f8  	sd	a1, -104(s0)
ffffffc080201934: 13 05 04 f9  	addi	a0, s0, -112
ffffffc080201938: 23 38 a4 fc  	sd	a0, -48(s0)

ffffffc08020193c <.LBB13_1>:
ffffffc08020193c: 17 05 00 00  	auipc	a0, 0
ffffffc080201940: 13 05 a5 fb  	addi	a0, a0, -70
ffffffc080201944: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc080201948: 93 05 84 f9  	addi	a1, s0, -104
ffffffc08020194c: 23 30 b4 fe  	sd	a1, -32(s0)
ffffffc080201950: 23 34 a4 fe  	sd	a0, -24(s0)

ffffffc080201954 <.LBB13_2>:
ffffffc080201954: 17 25 00 00  	auipc	a0, 2
ffffffc080201958: 13 05 45 93  	addi	a0, a0, -1740
ffffffc08020195c: 23 30 a4 fa  	sd	a0, -96(s0)
ffffffc080201960: 09 45	li	a0, 2
ffffffc080201962: 23 34 a4 fa  	sd	a0, -88(s0)
ffffffc080201966: 23 38 04 fa  	sd	zero, -80(s0)
ffffffc08020196a: 93 05 04 fd  	addi	a1, s0, -48
ffffffc08020196e: 23 30 b4 fc  	sd	a1, -64(s0)
ffffffc080201972: 23 34 a4 fc  	sd	a0, -56(s0)

ffffffc080201976 <.LBB13_3>:
ffffffc080201976: 97 25 00 00  	auipc	a1, 2
ffffffc08020197a: 93 85 25 8c  	addi	a1, a1, -1854
ffffffc08020197e: 13 05 04 fa  	addi	a0, s0, -96
ffffffc080201982: 97 00 00 00  	auipc	ra, 0
ffffffc080201986: e7 80 80 6e  	jalr	1768(ra)
ffffffc08020198a: 00 00	unimp	

ffffffc08020198c <core::ops::function::FnOnce::call_once::h2b598354d344480a>:
ffffffc08020198c: 41 11	addi	sp, sp, -16
ffffffc08020198e: 06 e4	sd	ra, 8(sp)
ffffffc080201990: 22 e0	sd	s0, 0(sp)
ffffffc080201992: 00 08	addi	s0, sp, 16
ffffffc080201994: 08 61	ld	a0, 0(a0)
ffffffc080201996: 01 a0	j	0xffffffc080201996 <core::ops::function::FnOnce::call_once::h2b598354d344480a+0xa>

ffffffc080201998 <core::fmt::write::h5f20ddc3cea1147d>:
ffffffc080201998: 75 71	addi	sp, sp, -144
ffffffc08020199a: 06 e5	sd	ra, 136(sp)
ffffffc08020199c: 22 e1	sd	s0, 128(sp)
ffffffc08020199e: a6 fc	sd	s1, 120(sp)
ffffffc0802019a0: ca f8	sd	s2, 112(sp)
ffffffc0802019a2: ce f4	sd	s3, 104(sp)
ffffffc0802019a4: d2 f0	sd	s4, 96(sp)
ffffffc0802019a6: d6 ec	sd	s5, 88(sp)
ffffffc0802019a8: da e8	sd	s6, 80(sp)
ffffffc0802019aa: de e4	sd	s7, 72(sp)
ffffffc0802019ac: 00 09	addi	s0, sp, 144
ffffffc0802019ae: b2 89	mv	s3, a2
ffffffc0802019b0: 05 46	li	a2, 1
ffffffc0802019b2: 16 16	slli	a2, a2, 37
ffffffc0802019b4: 23 34 c4 fa  	sd	a2, -88(s0)
ffffffc0802019b8: 0d 46	li	a2, 3
ffffffc0802019ba: 23 08 c4 fa  	sb	a2, -80(s0)
ffffffc0802019be: 03 b6 09 01  	ld	a2, 16(s3)
ffffffc0802019c2: 23 3c 04 f6  	sd	zero, -136(s0)
ffffffc0802019c6: 23 34 04 f8  	sd	zero, -120(s0)
ffffffc0802019ca: 23 3c a4 f8  	sd	a0, -104(s0)
ffffffc0802019ce: 23 30 b4 fa  	sd	a1, -96(s0)
ffffffc0802019d2: 79 ce	beqz	a2, 0xffffffc080201ab0 <.LBB15_32+0xb2>
ffffffc0802019d4: 03 b5 89 01  	ld	a0, 24(s3)
ffffffc0802019d8: 63 08 05 12  	beqz	a0, 0xffffffc080201b08 <.LBB15_32+0x10a>
ffffffc0802019dc: 83 b5 09 00  	ld	a1, 0(s3)
ffffffc0802019e0: 93 06 f5 ff  	addi	a3, a0, -1
ffffffc0802019e4: 8e 06	slli	a3, a3, 3
ffffffc0802019e6: 8d 82	srli	a3, a3, 3
ffffffc0802019e8: 13 89 16 00  	addi	s2, a3, 1
ffffffc0802019ec: 93 8a 85 00  	addi	s5, a1, 8
ffffffc0802019f0: 93 05 80 03  	li	a1, 56
ffffffc0802019f4: 33 0a b5 02  	mul	s4, a0, a1
ffffffc0802019f8: 93 04 86 01  	addi	s1, a2, 24
ffffffc0802019fc: 05 4b	li	s6, 1

ffffffc0802019fe <.LBB15_32>:
ffffffc0802019fe: 97 0b 00 00  	auipc	s7, 0
ffffffc080201a02: 93 8b eb f8  	addi	s7, s7, -114
ffffffc080201a06: 03 b6 0a 00  	ld	a2, 0(s5)
ffffffc080201a0a: 19 ca	beqz	a2, 0xffffffc080201a20 <.LBB15_32+0x22>
ffffffc080201a0c: 83 36 04 fa  	ld	a3, -96(s0)
ffffffc080201a10: 03 35 84 f9  	ld	a0, -104(s0)
ffffffc080201a14: 83 b5 8a ff  	ld	a1, -8(s5)
ffffffc080201a18: 94 6e	ld	a3, 24(a3)
ffffffc080201a1a: 82 96	jalr	a3
ffffffc080201a1c: 63 10 05 12  	bnez	a0, 0xffffffc080201b3c <.LBB15_32+0x13e>
ffffffc080201a20: 88 48	lw	a0, 16(s1)
ffffffc080201a22: 23 26 a4 fa  	sw	a0, -84(s0)
ffffffc080201a26: 03 85 84 01  	lb	a0, 24(s1)
ffffffc080201a2a: 23 08 a4 fa  	sb	a0, -80(s0)
ffffffc080201a2e: cc 48	lw	a1, 20(s1)
ffffffc080201a30: 03 b5 09 02  	ld	a0, 32(s3)
ffffffc080201a34: 23 24 b4 fa  	sw	a1, -88(s0)
ffffffc080201a38: 94 60	ld	a3, 0(s1)
ffffffc080201a3a: 8c 64	ld	a1, 8(s1)
ffffffc080201a3c: 89 ce	beqz	a3, 0xffffffc080201a56 <.LBB15_32+0x58>
ffffffc080201a3e: 01 46	li	a2, 0
ffffffc080201a40: 63 9c 66 01  	bne	a3, s6, 0xffffffc080201a58 <.LBB15_32+0x5a>
ffffffc080201a44: 92 05	slli	a1, a1, 4
ffffffc080201a46: aa 95	add	a1, a1, a0
ffffffc080201a48: 90 65	ld	a2, 8(a1)
ffffffc080201a4a: 63 04 76 01  	beq	a2, s7, 0xffffffc080201a52 <.LBB15_32+0x54>
ffffffc080201a4e: 01 46	li	a2, 0
ffffffc080201a50: 21 a0	j	0xffffffc080201a58 <.LBB15_32+0x5a>
ffffffc080201a52: 8c 61	ld	a1, 0(a1)
ffffffc080201a54: 8c 61	ld	a1, 0(a1)
ffffffc080201a56: 05 46	li	a2, 1
ffffffc080201a58: 23 3c c4 f6  	sd	a2, -136(s0)
ffffffc080201a5c: 23 30 b4 f8  	sd	a1, -128(s0)
ffffffc080201a60: 83 b6 04 ff  	ld	a3, -16(s1)
ffffffc080201a64: 83 b5 84 ff  	ld	a1, -8(s1)
ffffffc080201a68: 89 ce	beqz	a3, 0xffffffc080201a82 <.LBB15_32+0x84>
ffffffc080201a6a: 01 46	li	a2, 0
ffffffc080201a6c: 63 9c 66 01  	bne	a3, s6, 0xffffffc080201a84 <.LBB15_32+0x86>
ffffffc080201a70: 92 05	slli	a1, a1, 4
ffffffc080201a72: aa 95	add	a1, a1, a0
ffffffc080201a74: 90 65	ld	a2, 8(a1)
ffffffc080201a76: 63 04 76 01  	beq	a2, s7, 0xffffffc080201a7e <.LBB15_32+0x80>
ffffffc080201a7a: 01 46	li	a2, 0
ffffffc080201a7c: 21 a0	j	0xffffffc080201a84 <.LBB15_32+0x86>
ffffffc080201a7e: 8c 61	ld	a1, 0(a1)
ffffffc080201a80: 8c 61	ld	a1, 0(a1)
ffffffc080201a82: 05 46	li	a2, 1
ffffffc080201a84: 23 34 c4 f8  	sd	a2, -120(s0)
ffffffc080201a88: 23 38 b4 f8  	sd	a1, -112(s0)
ffffffc080201a8c: 83 b5 84 fe  	ld	a1, -24(s1)
ffffffc080201a90: 92 05	slli	a1, a1, 4
ffffffc080201a92: 2e 95	add	a0, a0, a1
ffffffc080201a94: 10 65	ld	a2, 8(a0)
ffffffc080201a96: 08 61	ld	a0, 0(a0)
ffffffc080201a98: 93 05 84 f7  	addi	a1, s0, -136
ffffffc080201a9c: 02 96	jalr	a2
ffffffc080201a9e: 59 ed	bnez	a0, 0xffffffc080201b3c <.LBB15_32+0x13e>
ffffffc080201aa0: c1 0a	addi	s5, s5, 16
ffffffc080201aa2: 13 0a 8a fc  	addi	s4, s4, -56
ffffffc080201aa6: 93 84 84 03  	addi	s1, s1, 56
ffffffc080201aaa: e3 1e 0a f4  	bnez	s4, 0xffffffc080201a06 <.LBB15_32+0x8>
ffffffc080201aae: b1 a8	j	0xffffffc080201b0a <.LBB15_32+0x10c>
ffffffc080201ab0: 03 b5 89 02  	ld	a0, 40(s3)
ffffffc080201ab4: 25 c1	beqz	a0, 0xffffffc080201b14 <.LBB15_32+0x116>
ffffffc080201ab6: 83 b5 09 02  	ld	a1, 32(s3)
ffffffc080201aba: 03 b6 09 00  	ld	a2, 0(s3)
ffffffc080201abe: 93 06 f5 ff  	addi	a3, a0, -1
ffffffc080201ac2: 92 06	slli	a3, a3, 4
ffffffc080201ac4: 91 82	srli	a3, a3, 4
ffffffc080201ac6: 13 89 16 00  	addi	s2, a3, 1
ffffffc080201aca: 13 0a 86 00  	addi	s4, a2, 8
ffffffc080201ace: 93 84 85 00  	addi	s1, a1, 8
ffffffc080201ad2: 93 1a 45 00  	slli	s5, a0, 4
ffffffc080201ad6: 03 36 0a 00  	ld	a2, 0(s4)
ffffffc080201ada: 11 ca	beqz	a2, 0xffffffc080201aee <.LBB15_32+0xf0>
ffffffc080201adc: 83 36 04 fa  	ld	a3, -96(s0)
ffffffc080201ae0: 03 35 84 f9  	ld	a0, -104(s0)
ffffffc080201ae4: 83 35 8a ff  	ld	a1, -8(s4)
ffffffc080201ae8: 94 6e	ld	a3, 24(a3)
ffffffc080201aea: 82 96	jalr	a3
ffffffc080201aec: 21 e9	bnez	a0, 0xffffffc080201b3c <.LBB15_32+0x13e>
ffffffc080201aee: 90 60	ld	a2, 0(s1)
ffffffc080201af0: 03 b5 84 ff  	ld	a0, -8(s1)
ffffffc080201af4: 93 05 84 f7  	addi	a1, s0, -136
ffffffc080201af8: 02 96	jalr	a2
ffffffc080201afa: 29 e1	bnez	a0, 0xffffffc080201b3c <.LBB15_32+0x13e>
ffffffc080201afc: 41 0a	addi	s4, s4, 16
ffffffc080201afe: c1 1a	addi	s5, s5, -16
ffffffc080201b00: c1 04	addi	s1, s1, 16
ffffffc080201b02: e3 9a 0a fc  	bnez	s5, 0xffffffc080201ad6 <.LBB15_32+0xd8>
ffffffc080201b06: 11 a0	j	0xffffffc080201b0a <.LBB15_32+0x10c>
ffffffc080201b08: 01 49	li	s2, 0
ffffffc080201b0a: 03 b5 89 00  	ld	a0, 8(s3)
ffffffc080201b0e: 63 68 a9 00  	bltu	s2, a0, 0xffffffc080201b1e <.LBB15_32+0x120>
ffffffc080201b12: 3d a0	j	0xffffffc080201b40 <.LBB15_32+0x142>
ffffffc080201b14: 01 49	li	s2, 0
ffffffc080201b16: 03 b5 89 00  	ld	a0, 8(s3)
ffffffc080201b1a: 63 73 a9 02  	bgeu	s2, a0, 0xffffffc080201b40 <.LBB15_32+0x142>
ffffffc080201b1e: 03 b5 09 00  	ld	a0, 0(s3)
ffffffc080201b22: 93 15 49 00  	slli	a1, s2, 4
ffffffc080201b26: 33 06 b5 00  	add	a2, a0, a1
ffffffc080201b2a: 83 36 04 fa  	ld	a3, -96(s0)
ffffffc080201b2e: 03 35 84 f9  	ld	a0, -104(s0)
ffffffc080201b32: 0c 62	ld	a1, 0(a2)
ffffffc080201b34: 10 66	ld	a2, 8(a2)
ffffffc080201b36: 94 6e	ld	a3, 24(a3)
ffffffc080201b38: 82 96	jalr	a3
ffffffc080201b3a: 19 c1	beqz	a0, 0xffffffc080201b40 <.LBB15_32+0x142>
ffffffc080201b3c: 05 45	li	a0, 1
ffffffc080201b3e: 11 a0	j	0xffffffc080201b42 <.LBB15_32+0x144>
ffffffc080201b40: 01 45	li	a0, 0
ffffffc080201b42: aa 60	ld	ra, 136(sp)
ffffffc080201b44: 0a 64	ld	s0, 128(sp)
ffffffc080201b46: e6 74	ld	s1, 120(sp)
ffffffc080201b48: 46 79	ld	s2, 112(sp)
ffffffc080201b4a: a6 79	ld	s3, 104(sp)
ffffffc080201b4c: 06 7a	ld	s4, 96(sp)
ffffffc080201b4e: e6 6a	ld	s5, 88(sp)
ffffffc080201b50: 46 6b	ld	s6, 80(sp)
ffffffc080201b52: a6 6b	ld	s7, 72(sp)
ffffffc080201b54: 49 61	addi	sp, sp, 144
ffffffc080201b56: 82 80	ret

ffffffc080201b58 <_$LT$core..fmt..Arguments$u20$as$u20$core..fmt..Display$GT$::fmt::hbc49178a34fae159>:
ffffffc080201b58: 39 71	addi	sp, sp, -64
ffffffc080201b5a: 06 fc	sd	ra, 56(sp)
ffffffc080201b5c: 22 f8	sd	s0, 48(sp)
ffffffc080201b5e: 80 00	addi	s0, sp, 64
ffffffc080201b60: 10 75	ld	a2, 40(a0)
ffffffc080201b62: 18 71	ld	a4, 32(a0)
ffffffc080201b64: 1c 6d	ld	a5, 24(a0)
ffffffc080201b66: 23 34 c4 fe  	sd	a2, -24(s0)
ffffffc080201b6a: 94 71	ld	a3, 32(a1)
ffffffc080201b6c: 23 30 e4 fe  	sd	a4, -32(s0)
ffffffc080201b70: 23 3c f4 fc  	sd	a5, -40(s0)
ffffffc080201b74: 10 69	ld	a2, 16(a0)
ffffffc080201b76: 18 65	ld	a4, 8(a0)
ffffffc080201b78: 08 61	ld	a0, 0(a0)
ffffffc080201b7a: 8c 75	ld	a1, 40(a1)
ffffffc080201b7c: 23 38 c4 fc  	sd	a2, -48(s0)
ffffffc080201b80: 23 34 e4 fc  	sd	a4, -56(s0)
ffffffc080201b84: 23 30 a4 fc  	sd	a0, -64(s0)
ffffffc080201b88: 13 06 04 fc  	addi	a2, s0, -64
ffffffc080201b8c: 36 85	mv	a0, a3
ffffffc080201b8e: 97 00 00 00  	auipc	ra, 0
ffffffc080201b92: e7 80 a0 e0  	jalr	-502(ra)
ffffffc080201b96: e2 70	ld	ra, 56(sp)
ffffffc080201b98: 42 74	ld	s0, 48(sp)
ffffffc080201b9a: 21 61	addi	sp, sp, 64
ffffffc080201b9c: 82 80	ret

ffffffc080201b9e <core::fmt::Formatter::pad_integral::write_prefix::h22b9269c3da895e1>:
ffffffc080201b9e: 79 71	addi	sp, sp, -48
ffffffc080201ba0: 06 f4	sd	ra, 40(sp)
ffffffc080201ba2: 22 f0	sd	s0, 32(sp)
ffffffc080201ba4: 26 ec	sd	s1, 24(sp)
ffffffc080201ba6: 4a e8	sd	s2, 16(sp)
ffffffc080201ba8: 4e e4	sd	s3, 8(sp)
ffffffc080201baa: 00 18	addi	s0, sp, 48
ffffffc080201bac: 1b 07 06 00  	sext.w	a4, a2
ffffffc080201bb0: b7 07 11 00  	lui	a5, 272
ffffffc080201bb4: b6 84	mv	s1, a3
ffffffc080201bb6: ae 89	mv	s3, a1
ffffffc080201bb8: 2a 89	mv	s2, a0
ffffffc080201bba: 63 0a f7 00  	beq	a4, a5, 0xffffffc080201bce <core::fmt::Formatter::pad_integral::write_prefix::h22b9269c3da895e1+0x30>
ffffffc080201bbe: 83 b6 09 02  	ld	a3, 32(s3)
ffffffc080201bc2: 4a 85	mv	a0, s2
ffffffc080201bc4: b2 85	mv	a1, a2
ffffffc080201bc6: 82 96	jalr	a3
ffffffc080201bc8: aa 85	mv	a1, a0
ffffffc080201bca: 05 45	li	a0, 1
ffffffc080201bcc: 99 ed	bnez	a1, 0xffffffc080201bea <core::fmt::Formatter::pad_integral::write_prefix::h22b9269c3da895e1+0x4c>
ffffffc080201bce: 89 cc	beqz	s1, 0xffffffc080201be8 <core::fmt::Formatter::pad_integral::write_prefix::h22b9269c3da895e1+0x4a>
ffffffc080201bd0: 83 b7 89 01  	ld	a5, 24(s3)
ffffffc080201bd4: 4a 85	mv	a0, s2
ffffffc080201bd6: a6 85	mv	a1, s1
ffffffc080201bd8: 01 46	li	a2, 0
ffffffc080201bda: a2 70	ld	ra, 40(sp)
ffffffc080201bdc: 02 74	ld	s0, 32(sp)
ffffffc080201bde: e2 64	ld	s1, 24(sp)
ffffffc080201be0: 42 69	ld	s2, 16(sp)
ffffffc080201be2: a2 69	ld	s3, 8(sp)
ffffffc080201be4: 45 61	addi	sp, sp, 48
ffffffc080201be6: 82 87	jr	a5
ffffffc080201be8: 01 45	li	a0, 0
ffffffc080201bea: a2 70	ld	ra, 40(sp)
ffffffc080201bec: 02 74	ld	s0, 32(sp)
ffffffc080201bee: e2 64	ld	s1, 24(sp)
ffffffc080201bf0: 42 69	ld	s2, 16(sp)
ffffffc080201bf2: a2 69	ld	s3, 8(sp)
ffffffc080201bf4: 45 61	addi	sp, sp, 48
ffffffc080201bf6: 82 80	ret

ffffffc080201bf8 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3>:
ffffffc080201bf8: 5d 71	addi	sp, sp, -80
ffffffc080201bfa: 86 e4	sd	ra, 72(sp)
ffffffc080201bfc: a2 e0	sd	s0, 64(sp)
ffffffc080201bfe: 26 fc	sd	s1, 56(sp)
ffffffc080201c00: 4a f8	sd	s2, 48(sp)
ffffffc080201c02: 4e f4	sd	s3, 40(sp)
ffffffc080201c04: 52 f0	sd	s4, 32(sp)
ffffffc080201c06: 56 ec	sd	s5, 24(sp)
ffffffc080201c08: 5a e8	sd	s6, 16(sp)
ffffffc080201c0a: 5e e4	sd	s7, 8(sp)
ffffffc080201c0c: 62 e0	sd	s8, 0(sp)
ffffffc080201c0e: 80 08	addi	s0, sp, 80
ffffffc080201c10: 83 32 05 00  	ld	t0, 0(a0)
ffffffc080201c14: 14 69	ld	a3, 16(a0)
ffffffc080201c16: 13 87 f2 ff  	addi	a4, t0, -1
ffffffc080201c1a: 33 37 e0 00  	snez	a4, a4
ffffffc080201c1e: 93 87 f6 ff  	addi	a5, a3, -1
ffffffc080201c22: b3 37 f0 00  	snez	a5, a5
ffffffc080201c26: 7d 8f	and	a4, a4, a5
ffffffc080201c28: b2 89	mv	s3, a2
ffffffc080201c2a: 2e 89	mv	s2, a1
ffffffc080201c2c: 63 18 07 1a  	bnez	a4, 0xffffffc080201ddc <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1e4>
ffffffc080201c30: 85 45	li	a1, 1
ffffffc080201c32: 63 9a b6 10  	bne	a3, a1, 0xffffffc080201d46 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc080201c36: 10 6d	ld	a2, 24(a0)
ffffffc080201c38: 81 45	li	a1, 0
ffffffc080201c3a: b3 03 39 01  	add	t2, s2, s3
ffffffc080201c3e: 93 07 16 00  	addi	a5, a2, 1
ffffffc080201c42: 37 03 11 00  	lui	t1, 272
ffffffc080201c46: 13 08 f0 0d  	li	a6, 223
ffffffc080201c4a: 93 08 00 0f  	li	a7, 240
ffffffc080201c4e: 4a 86	mv	a2, s2
ffffffc080201c50: 01 a8	j	0xffffffc080201c60 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x68>
ffffffc080201c52: 93 04 16 00  	addi	s1, a2, 1
ffffffc080201c56: 91 8d	sub	a1, a1, a2
ffffffc080201c58: a6 95	add	a1, a1, s1
ffffffc080201c5a: 26 86	mv	a2, s1
ffffffc080201c5c: 63 85 66 0e  	beq	a3, t1, 0xffffffc080201d46 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc080201c60: fd 17	addi	a5, a5, -1
ffffffc080201c62: bd c7	beqz	a5, 0xffffffc080201cd0 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0xd8>
ffffffc080201c64: 63 01 76 0e  	beq	a2, t2, 0xffffffc080201d46 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc080201c68: 03 07 06 00  	lb	a4, 0(a2)
ffffffc080201c6c: 93 76 f7 0f  	andi	a3, a4, 255
ffffffc080201c70: e3 51 07 fe  	bgez	a4, 0xffffffc080201c52 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x5a>
ffffffc080201c74: 03 47 16 00  	lbu	a4, 1(a2)
ffffffc080201c78: 93 fe f6 01  	andi	t4, a3, 31
ffffffc080201c7c: 13 77 f7 03  	andi	a4, a4, 63
ffffffc080201c80: 63 7b d8 02  	bgeu	a6, a3, 0xffffffc080201cb6 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0xbe>
ffffffc080201c84: 83 44 26 00  	lbu	s1, 2(a2)
ffffffc080201c88: 1a 07	slli	a4, a4, 6
ffffffc080201c8a: 93 f4 f4 03  	andi	s1, s1, 63
ffffffc080201c8e: 33 6e 97 00  	or	t3, a4, s1
ffffffc080201c92: 63 e8 16 03  	bltu	a3, a7, 0xffffffc080201cc2 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0xca>
ffffffc080201c96: 83 46 36 00  	lbu	a3, 3(a2)
ffffffc080201c9a: 13 97 de 03  	slli	a4, t4, 61
ffffffc080201c9e: 2d 93	srli	a4, a4, 43
ffffffc080201ca0: 93 14 6e 00  	slli	s1, t3, 6
ffffffc080201ca4: 93 f6 f6 03  	andi	a3, a3, 63
ffffffc080201ca8: c5 8e	or	a3, a3, s1
ffffffc080201caa: d9 8e	or	a3, a3, a4
ffffffc080201cac: 63 8d 66 08  	beq	a3, t1, 0xffffffc080201d46 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc080201cb0: 93 04 46 00  	addi	s1, a2, 4
ffffffc080201cb4: 4d b7	j	0xffffffc080201c56 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x5e>
ffffffc080201cb6: 93 04 26 00  	addi	s1, a2, 2
ffffffc080201cba: 93 96 6e 00  	slli	a3, t4, 6
ffffffc080201cbe: d9 8e	or	a3, a3, a4
ffffffc080201cc0: 59 bf	j	0xffffffc080201c56 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x5e>
ffffffc080201cc2: 93 04 36 00  	addi	s1, a2, 3
ffffffc080201cc6: 93 96 ce 00  	slli	a3, t4, 12
ffffffc080201cca: b3 66 de 00  	or	a3, t3, a3
ffffffc080201cce: 61 b7	j	0xffffffc080201c56 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x5e>
ffffffc080201cd0: 63 0b 76 06  	beq	a2, t2, 0xffffffc080201d46 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc080201cd4: 83 06 06 00  	lb	a3, 0(a2)
ffffffc080201cd8: 63 d3 06 04  	bgez	a3, 0xffffffc080201d1e <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x126>
ffffffc080201cdc: 93 f6 f6 0f  	andi	a3, a3, 255
ffffffc080201ce0: 13 07 00 0e  	li	a4, 224
ffffffc080201ce4: 63 ed e6 02  	bltu	a3, a4, 0xffffffc080201d1e <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x126>
ffffffc080201ce8: 13 07 00 0f  	li	a4, 240
ffffffc080201cec: 63 e9 e6 02  	bltu	a3, a4, 0xffffffc080201d1e <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x126>
ffffffc080201cf0: 03 47 16 00  	lbu	a4, 1(a2)
ffffffc080201cf4: 83 47 26 00  	lbu	a5, 2(a2)
ffffffc080201cf8: 13 77 f7 03  	andi	a4, a4, 63
ffffffc080201cfc: 93 f7 f7 03  	andi	a5, a5, 63
ffffffc080201d00: 03 46 36 00  	lbu	a2, 3(a2)
ffffffc080201d04: f6 16	slli	a3, a3, 61
ffffffc080201d06: ad 92	srli	a3, a3, 43
ffffffc080201d08: 32 07	slli	a4, a4, 12
ffffffc080201d0a: 9a 07	slli	a5, a5, 6
ffffffc080201d0c: 5d 8f	or	a4, a4, a5
ffffffc080201d0e: 13 76 f6 03  	andi	a2, a2, 63
ffffffc080201d12: 59 8e	or	a2, a2, a4
ffffffc080201d14: 55 8e	or	a2, a2, a3
ffffffc080201d16: b7 06 11 00  	lui	a3, 272
ffffffc080201d1a: 63 06 d6 02  	beq	a2, a3, 0xffffffc080201d46 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc080201d1e: 85 c1	beqz	a1, 0xffffffc080201d3e <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x146>
ffffffc080201d20: 63 fd 35 01  	bgeu	a1, s3, 0xffffffc080201d3a <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x142>
ffffffc080201d24: 33 06 b9 00  	add	a2, s2, a1
ffffffc080201d28: 03 06 06 00  	lb	a2, 0(a2)
ffffffc080201d2c: 93 06 00 fc  	li	a3, -64
ffffffc080201d30: 63 57 d6 00  	bge	a2, a3, 0xffffffc080201d3e <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x146>
ffffffc080201d34: 01 46	li	a2, 0
ffffffc080201d36: 11 e6	bnez	a2, 0xffffffc080201d42 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14a>
ffffffc080201d38: 39 a0	j	0xffffffc080201d46 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc080201d3a: e3 9d 35 ff  	bne	a1, s3, 0xffffffc080201d34 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x13c>
ffffffc080201d3e: 4a 86	mv	a2, s2
ffffffc080201d40: 19 c2	beqz	a2, 0xffffffc080201d46 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc080201d42: ae 89	mv	s3, a1
ffffffc080201d44: 32 89	mv	s2, a2
ffffffc080201d46: 63 8b 02 08  	beqz	t0, 0xffffffc080201ddc <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1e4>
ffffffc080201d4a: 03 38 85 00  	ld	a6, 8(a0)
ffffffc080201d4e: 93 05 00 02  	li	a1, 32
ffffffc080201d52: 63 f2 b9 02  	bgeu	s3, a1, 0xffffffc080201d76 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x17e>
ffffffc080201d56: 81 4f	li	t6, 0
ffffffc080201d58: 63 80 09 06  	beqz	s3, 0xffffffc080201db8 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1c0>
ffffffc080201d5c: ce 85	mv	a1, s3
ffffffc080201d5e: ca 86	mv	a3, s2
ffffffc080201d60: 03 86 06 00  	lb	a2, 0(a3)
ffffffc080201d64: 85 06	addi	a3, a3, 1
ffffffc080201d66: 13 26 06 fc  	slti	a2, a2, -64
ffffffc080201d6a: 13 46 16 00  	xori	a2, a2, 1
ffffffc080201d6e: fd 15	addi	a1, a1, -1
ffffffc080201d70: b2 9f	add	t6, t6, a2
ffffffc080201d72: fd f5	bnez	a1, 0xffffffc080201d60 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x168>
ffffffc080201d74: 91 a0	j	0xffffffc080201db8 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1c0>
ffffffc080201d76: 93 05 79 00  	addi	a1, s2, 7
ffffffc080201d7a: 93 f7 85 ff  	andi	a5, a1, -8
ffffffc080201d7e: 33 87 27 41  	sub	a4, a5, s2
ffffffc080201d82: 63 ee e9 00  	bltu	s3, a4, 0xffffffc080201d9e <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1a6>
ffffffc080201d86: b3 88 e9 40  	sub	a7, s3, a4
ffffffc080201d8a: 13 d3 38 00  	srli	t1, a7, 3
ffffffc080201d8e: 93 35 13 00  	seqz	a1, t1
ffffffc080201d92: 13 36 97 00  	sltiu	a2, a4, 9
ffffffc080201d96: 13 46 16 00  	xori	a2, a2, 1
ffffffc080201d9a: d1 8d	or	a1, a1, a2
ffffffc080201d9c: e9 c5	beqz	a1, 0xffffffc080201e66 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x26e>
ffffffc080201d9e: 81 4f	li	t6, 0
ffffffc080201da0: ce 85	mv	a1, s3
ffffffc080201da2: ca 86	mv	a3, s2
ffffffc080201da4: 03 87 06 00  	lb	a4, 0(a3)
ffffffc080201da8: 85 06	addi	a3, a3, 1
ffffffc080201daa: 13 27 07 fc  	slti	a4, a4, -64
ffffffc080201dae: 13 47 17 00  	xori	a4, a4, 1
ffffffc080201db2: fd 15	addi	a1, a1, -1
ffffffc080201db4: ba 9f	add	t6, t6, a4
ffffffc080201db6: fd f5	bnez	a1, 0xffffffc080201da4 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1ac>
ffffffc080201db8: 63 f2 0f 03  	bgeu	t6, a6, 0xffffffc080201ddc <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1e4>
ffffffc080201dbc: 83 45 85 03  	lbu	a1, 56(a0)
ffffffc080201dc0: 0d 46	li	a2, 3
ffffffc080201dc2: 81 46	li	a3, 0
ffffffc080201dc4: 63 83 c5 00  	beq	a1, a2, 0xffffffc080201dca <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1d2>
ffffffc080201dc8: ae 86	mv	a3, a1
ffffffc080201dca: 8d 8a	andi	a3, a3, 3
ffffffc080201dcc: b3 05 f8 41  	sub	a1, a6, t6
ffffffc080201dd0: 9d c6	beqz	a3, 0xffffffc080201dfe <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x206>
ffffffc080201dd2: 05 46	li	a2, 1
ffffffc080201dd4: 63 98 c6 02  	bne	a3, a2, 0xffffffc080201e04 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x20c>
ffffffc080201dd8: 01 4b	li	s6, 0
ffffffc080201dda: 15 a8	j	0xffffffc080201e0e <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x216>
ffffffc080201ddc: 0c 75	ld	a1, 40(a0)
ffffffc080201dde: 08 71	ld	a0, 32(a0)
ffffffc080201de0: 9c 6d	ld	a5, 24(a1)
ffffffc080201de2: ca 85	mv	a1, s2
ffffffc080201de4: 4e 86	mv	a2, s3
ffffffc080201de6: a6 60	ld	ra, 72(sp)
ffffffc080201de8: 06 64	ld	s0, 64(sp)
ffffffc080201dea: e2 74	ld	s1, 56(sp)
ffffffc080201dec: 42 79	ld	s2, 48(sp)
ffffffc080201dee: a2 79	ld	s3, 40(sp)
ffffffc080201df0: 02 7a	ld	s4, 32(sp)
ffffffc080201df2: e2 6a	ld	s5, 24(sp)
ffffffc080201df4: 42 6b	ld	s6, 16(sp)
ffffffc080201df6: a2 6b	ld	s7, 8(sp)
ffffffc080201df8: 02 6c	ld	s8, 0(sp)
ffffffc080201dfa: 61 61	addi	sp, sp, 80
ffffffc080201dfc: 82 87	jr	a5
ffffffc080201dfe: 2e 8b	mv	s6, a1
ffffffc080201e00: b6 85	mv	a1, a3
ffffffc080201e02: 31 a0	j	0xffffffc080201e0e <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x216>
ffffffc080201e04: 13 86 15 00  	addi	a2, a1, 1
ffffffc080201e08: 85 81	srli	a1, a1, 1
ffffffc080201e0a: 13 5b 16 00  	srli	s6, a2, 1
ffffffc080201e0e: 03 3a 05 02  	ld	s4, 32(a0)
ffffffc080201e12: 83 3b 85 02  	ld	s7, 40(a0)
ffffffc080201e16: 03 2c 45 03  	lw	s8, 52(a0)
ffffffc080201e1a: 93 84 15 00  	addi	s1, a1, 1
ffffffc080201e1e: fd 14	addi	s1, s1, -1
ffffffc080201e20: 89 c8	beqz	s1, 0xffffffc080201e32 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x23a>
ffffffc080201e22: 03 b6 0b 02  	ld	a2, 32(s7)
ffffffc080201e26: 52 85	mv	a0, s4
ffffffc080201e28: e2 85	mv	a1, s8
ffffffc080201e2a: 02 96	jalr	a2
ffffffc080201e2c: 6d d9	beqz	a0, 0xffffffc080201e1e <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x226>
ffffffc080201e2e: 85 4a	li	s5, 1
ffffffc080201e30: 61 a2	j	0xffffffc080201fb8 <.LBB18_77+0x104>
ffffffc080201e32: 37 05 11 00  	lui	a0, 272
ffffffc080201e36: 85 4a	li	s5, 1
ffffffc080201e38: 63 00 ac 18  	beq	s8, a0, 0xffffffc080201fb8 <.LBB18_77+0x104>
ffffffc080201e3c: 83 b6 8b 01  	ld	a3, 24(s7)
ffffffc080201e40: 52 85	mv	a0, s4
ffffffc080201e42: ca 85	mv	a1, s2
ffffffc080201e44: 4e 86	mv	a2, s3
ffffffc080201e46: 82 96	jalr	a3
ffffffc080201e48: 63 18 05 16  	bnez	a0, 0xffffffc080201fb8 <.LBB18_77+0x104>
ffffffc080201e4c: 81 44	li	s1, 0
ffffffc080201e4e: 63 02 9b 16  	beq	s6, s1, 0xffffffc080201fb2 <.LBB18_77+0xfe>
ffffffc080201e52: 03 b6 0b 02  	ld	a2, 32(s7)
ffffffc080201e56: 85 04	addi	s1, s1, 1
ffffffc080201e58: 52 85	mv	a0, s4
ffffffc080201e5a: e2 85	mv	a1, s8
ffffffc080201e5c: 02 96	jalr	a2
ffffffc080201e5e: 65 d9	beqz	a0, 0xffffffc080201e4e <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x256>
ffffffc080201e60: 13 85 f4 ff  	addi	a0, s1, -1
ffffffc080201e64: 81 aa	j	0xffffffc080201fb4 <.LBB18_77+0x100>
ffffffc080201e66: 13 f6 78 00  	andi	a2, a7, 7
ffffffc080201e6a: 81 45	li	a1, 0
ffffffc080201e6c: 11 cf	beqz	a4, 0xffffffc080201e88 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x290>
ffffffc080201e6e: b3 07 f9 40  	sub	a5, s2, a5
ffffffc080201e72: ca 84	mv	s1, s2
ffffffc080201e74: 83 86 04 00  	lb	a3, 0(s1)
ffffffc080201e78: 85 04	addi	s1, s1, 1
ffffffc080201e7a: 93 a6 06 fc  	slti	a3, a3, -64
ffffffc080201e7e: 93 c6 16 00  	xori	a3, a3, 1
ffffffc080201e82: 85 07	addi	a5, a5, 1
ffffffc080201e84: b6 95	add	a1, a1, a3
ffffffc080201e86: fd f7	bnez	a5, 0xffffffc080201e74 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x27c>
ffffffc080201e88: b3 03 e9 00  	add	t2, s2, a4
ffffffc080201e8c: 81 47	li	a5, 0
ffffffc080201e8e: 11 ce	beqz	a2, 0xffffffc080201eaa <.LBB18_76>
ffffffc080201e90: 93 f6 88 ff  	andi	a3, a7, -8
ffffffc080201e94: 9e 96	add	a3, a3, t2
ffffffc080201e96: 03 87 06 00  	lb	a4, 0(a3)
ffffffc080201e9a: 85 06	addi	a3, a3, 1
ffffffc080201e9c: 13 27 07 fc  	slti	a4, a4, -64
ffffffc080201ea0: 13 47 17 00  	xori	a4, a4, 1
ffffffc080201ea4: 7d 16	addi	a2, a2, -1
ffffffc080201ea6: ba 97	add	a5, a5, a4
ffffffc080201ea8: 7d f6	bnez	a2, 0xffffffc080201e96 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x29e>

ffffffc080201eaa <.LBB18_76>:
ffffffc080201eaa: 17 36 00 00  	auipc	a2, 3
ffffffc080201eae: 13 06 e6 17  	addi	a2, a2, 382
ffffffc080201eb2: 18 62	ld	a4, 0(a2)

ffffffc080201eb4 <.LBB18_77>:
ffffffc080201eb4: 17 36 00 00  	auipc	a2, 3
ffffffc080201eb8: 13 06 c6 17  	addi	a2, a2, 380
ffffffc080201ebc: 83 32 06 00  	ld	t0, 0(a2)
ffffffc080201ec0: 37 16 00 10  	lui	a2, 65537
ffffffc080201ec4: 12 06	slli	a2, a2, 4
ffffffc080201ec6: 05 06	addi	a2, a2, 1
ffffffc080201ec8: 42 06	slli	a2, a2, 16
ffffffc080201eca: 93 08 16 00  	addi	a7, a2, 1
ffffffc080201ece: b3 8f b7 00  	add	t6, a5, a1
ffffffc080201ed2: 1d a0	j	0xffffffc080201ef8 <.LBB18_77+0x44>
ffffffc080201ed4: 93 97 3e 00  	slli	a5, t4, 3
ffffffc080201ed8: be 93	add	t2, t2, a5
ffffffc080201eda: 33 03 de 41  	sub	t1, t3, t4
ffffffc080201ede: 93 f5 3e 00  	andi	a1, t4, 3
ffffffc080201ee2: b3 f7 54 00  	and	a5, s1, t0
ffffffc080201ee6: a1 80	srli	s1, s1, 8
ffffffc080201ee8: b3 f4 54 00  	and	s1, s1, t0
ffffffc080201eec: a6 97	add	a5, a5, s1
ffffffc080201eee: b3 87 17 03  	mul	a5, a5, a7
ffffffc080201ef2: c1 93	srli	a5, a5, 48
ffffffc080201ef4: be 9f	add	t6, t6, a5
ffffffc080201ef6: a5 ed	bnez	a1, 0xffffffc080201f6e <.LBB18_77+0xba>
ffffffc080201ef8: e3 00 03 ec  	beqz	t1, 0xffffffc080201db8 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1c0>
ffffffc080201efc: 1a 8e	mv	t3, t1
ffffffc080201efe: 93 06 00 0c  	li	a3, 192
ffffffc080201f02: 9a 8e	mv	t4, t1
ffffffc080201f04: 63 64 d3 00  	bltu	t1, a3, 0xffffffc080201f0c <.LBB18_77+0x58>
ffffffc080201f08: 93 0e 00 0c  	li	t4, 192
ffffffc080201f0c: 93 f7 ce 0f  	andi	a5, t4, 252
ffffffc080201f10: 93 96 37 00  	slli	a3, a5, 3
ffffffc080201f14: 33 8f d3 00  	add	t5, t2, a3
ffffffc080201f18: 81 44	li	s1, 0
ffffffc080201f1a: cd df	beqz	a5, 0xffffffc080201ed4 <.LBB18_77+0x20>
ffffffc080201f1c: 9e 87	mv	a5, t2
ffffffc080201f1e: 8c 63	ld	a1, 0(a5)
ffffffc080201f20: 93 c6 f5 ff  	not	a3, a1
ffffffc080201f24: 9d 82	srli	a3, a3, 7
ffffffc080201f26: 99 81	srli	a1, a1, 6
ffffffc080201f28: 90 67	ld	a2, 8(a5)
ffffffc080201f2a: d5 8d	or	a1, a1, a3
ffffffc080201f2c: f9 8d	and	a1, a1, a4
ffffffc080201f2e: a6 95	add	a1, a1, s1
ffffffc080201f30: 93 46 f6 ff  	not	a3, a2
ffffffc080201f34: 9d 82	srli	a3, a3, 7
ffffffc080201f36: 19 82	srli	a2, a2, 6
ffffffc080201f38: 84 6b	ld	s1, 16(a5)
ffffffc080201f3a: 55 8e	or	a2, a2, a3
ffffffc080201f3c: 79 8e	and	a2, a2, a4
ffffffc080201f3e: b2 95	add	a1, a1, a2
ffffffc080201f40: 13 c6 f4 ff  	not	a2, s1
ffffffc080201f44: 1d 82	srli	a2, a2, 7
ffffffc080201f46: 93 d6 64 00  	srli	a3, s1, 6
ffffffc080201f4a: 84 6f	ld	s1, 24(a5)
ffffffc080201f4c: 55 8e	or	a2, a2, a3
ffffffc080201f4e: 79 8e	and	a2, a2, a4
ffffffc080201f50: b2 95	add	a1, a1, a2
ffffffc080201f52: 13 c6 f4 ff  	not	a2, s1
ffffffc080201f56: 1d 82	srli	a2, a2, 7
ffffffc080201f58: 93 d6 64 00  	srli	a3, s1, 6
ffffffc080201f5c: 55 8e	or	a2, a2, a3
ffffffc080201f5e: 79 8e	and	a2, a2, a4
ffffffc080201f60: 93 87 07 02  	addi	a5, a5, 32
ffffffc080201f64: b3 04 b6 00  	add	s1, a2, a1
ffffffc080201f68: e3 9b e7 fb  	bne	a5, t5, 0xffffffc080201f1e <.LBB18_77+0x6a>
ffffffc080201f6c: a5 b7	j	0xffffffc080201ed4 <.LBB18_77+0x20>
ffffffc080201f6e: 93 05 00 0c  	li	a1, 192
ffffffc080201f72: 63 64 be 00  	bltu	t3, a1, 0xffffffc080201f7a <.LBB18_77+0xc6>
ffffffc080201f76: 13 0e 00 0c  	li	t3, 192
ffffffc080201f7a: 81 45	li	a1, 0
ffffffc080201f7c: 13 76 3e 00  	andi	a2, t3, 3
ffffffc080201f80: 93 17 36 00  	slli	a5, a2, 3
ffffffc080201f84: 03 36 0f 00  	ld	a2, 0(t5)
ffffffc080201f88: 21 0f	addi	t5, t5, 8
ffffffc080201f8a: 93 46 f6 ff  	not	a3, a2
ffffffc080201f8e: 9d 82	srli	a3, a3, 7
ffffffc080201f90: 19 82	srli	a2, a2, 6
ffffffc080201f92: 55 8e	or	a2, a2, a3
ffffffc080201f94: 79 8e	and	a2, a2, a4
ffffffc080201f96: e1 17	addi	a5, a5, -8
ffffffc080201f98: b2 95	add	a1, a1, a2
ffffffc080201f9a: ed f7	bnez	a5, 0xffffffc080201f84 <.LBB18_77+0xd0>
ffffffc080201f9c: 33 f6 55 00  	and	a2, a1, t0
ffffffc080201fa0: a1 81	srli	a1, a1, 8
ffffffc080201fa2: b3 f5 55 00  	and	a1, a1, t0
ffffffc080201fa6: b2 95	add	a1, a1, a2
ffffffc080201fa8: b3 85 15 03  	mul	a1, a1, a7
ffffffc080201fac: c1 91	srli	a1, a1, 48
ffffffc080201fae: ae 9f	add	t6, t6, a1
ffffffc080201fb0: 21 b5	j	0xffffffc080201db8 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1c0>
ffffffc080201fb2: 5a 85	mv	a0, s6
ffffffc080201fb4: b3 3a 65 01  	sltu	s5, a0, s6
ffffffc080201fb8: 56 85	mv	a0, s5
ffffffc080201fba: a6 60	ld	ra, 72(sp)
ffffffc080201fbc: 06 64	ld	s0, 64(sp)
ffffffc080201fbe: e2 74	ld	s1, 56(sp)
ffffffc080201fc0: 42 79	ld	s2, 48(sp)
ffffffc080201fc2: a2 79	ld	s3, 40(sp)
ffffffc080201fc4: 02 7a	ld	s4, 32(sp)
ffffffc080201fc6: e2 6a	ld	s5, 24(sp)
ffffffc080201fc8: 42 6b	ld	s6, 16(sp)
ffffffc080201fca: a2 6b	ld	s7, 8(sp)
ffffffc080201fcc: 02 6c	ld	s8, 0(sp)
ffffffc080201fce: 61 61	addi	sp, sp, 80
ffffffc080201fd0: 82 80	ret

ffffffc080201fd2 <_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$::fmt::h26af117cb2cfde4a>:
ffffffc080201fd2: 41 11	addi	sp, sp, -16
ffffffc080201fd4: 06 e4	sd	ra, 8(sp)
ffffffc080201fd6: 22 e0	sd	s0, 0(sp)
ffffffc080201fd8: 00 08	addi	s0, sp, 16
ffffffc080201fda: 10 65	ld	a2, 8(a0)
ffffffc080201fdc: 08 61	ld	a0, 0(a0)
ffffffc080201fde: 1c 6e	ld	a5, 24(a2)
ffffffc080201fe0: a2 60	ld	ra, 8(sp)
ffffffc080201fe2: 02 64	ld	s0, 0(sp)
ffffffc080201fe4: 41 01	addi	sp, sp, 16
ffffffc080201fe6: 82 87	jr	a5
ffffffc080201fe8: 41 11	addi	sp, sp, -16
ffffffc080201fea: 06 e4	sd	ra, 8(sp)
ffffffc080201fec: 22 e0	sd	s0, 0(sp)
ffffffc080201fee: 00 08	addi	s0, sp, 16
ffffffc080201ff0: 90 75	ld	a2, 40(a1)
ffffffc080201ff2: 88 71	ld	a0, 32(a1)
ffffffc080201ff4: 1c 6e	ld	a5, 24(a2)

ffffffc080201ff6 <.LBB20_1>:
ffffffc080201ff6: 97 15 00 00  	auipc	a1, 1
ffffffc080201ffa: 93 85 25 2e  	addi	a1, a1, 738
ffffffc080201ffe: 15 46	li	a2, 5
ffffffc080202000: a2 60	ld	ra, 8(sp)
ffffffc080202002: 02 64	ld	s0, 0(sp)
ffffffc080202004: 41 01	addi	sp, sp, 16
ffffffc080202006: 82 87	jr	a5

ffffffc080202008 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::h1d24ea26744595e7>:
ffffffc080202008: 41 11	addi	sp, sp, -16
ffffffc08020200a: 06 e4	sd	ra, 8(sp)
ffffffc08020200c: 22 e0	sd	s0, 0(sp)
ffffffc08020200e: 00 08	addi	s0, sp, 16
ffffffc080202010: 14 61	ld	a3, 0(a0)
ffffffc080202012: 10 65	ld	a2, 8(a0)
ffffffc080202014: 2e 85	mv	a0, a1
ffffffc080202016: b6 85	mv	a1, a3
ffffffc080202018: a2 60	ld	ra, 8(sp)
ffffffc08020201a: 02 64	ld	s0, 0(sp)
ffffffc08020201c: 41 01	addi	sp, sp, 16
ffffffc08020201e: 17 03 00 00  	auipc	t1, 0
ffffffc080202022: 67 00 a3 bd  	jr	-1062(t1)

ffffffc080202026 <core::panicking::panic::h2fcd3526658087dd>:
ffffffc080202026: 5d 71	addi	sp, sp, -80
ffffffc080202028: 86 e4	sd	ra, 72(sp)
ffffffc08020202a: a2 e0	sd	s0, 64(sp)
ffffffc08020202c: 80 08	addi	s0, sp, 80
ffffffc08020202e: 23 30 a4 fe  	sd	a0, -32(s0)
ffffffc080202032: 13 05 b0 02  	li	a0, 43
ffffffc080202036: 23 34 a4 fe  	sd	a0, -24(s0)
ffffffc08020203a: 13 05 04 fe  	addi	a0, s0, -32
ffffffc08020203e: 23 38 a4 fa  	sd	a0, -80(s0)
ffffffc080202042: 05 45	li	a0, 1
ffffffc080202044: 23 3c a4 fa  	sd	a0, -72(s0)
ffffffc080202048: 23 30 04 fc  	sd	zero, -64(s0)

ffffffc08020204c <.LBB22_1>:
ffffffc08020204c: 17 25 00 00  	auipc	a0, 2
ffffffc080202050: 13 05 c5 82  	addi	a0, a0, -2004
ffffffc080202054: 23 38 a4 fc  	sd	a0, -48(s0)
ffffffc080202058: 23 3c 04 fc  	sd	zero, -40(s0)
ffffffc08020205c: 13 05 04 fb  	addi	a0, s0, -80
ffffffc080202060: 97 00 00 00  	auipc	ra, 0
ffffffc080202064: e7 80 a0 00  	jalr	10(ra)
ffffffc080202068: 00 00	unimp	

ffffffc08020206a <core::panicking::panic_fmt::hb3aa97d7c990d54f>:
ffffffc08020206a: 39 71	addi	sp, sp, -64
ffffffc08020206c: 06 fc	sd	ra, 56(sp)
ffffffc08020206e: 22 f8	sd	s0, 48(sp)
ffffffc080202070: 80 00	addi	s0, sp, 64

ffffffc080202072 <.LBB23_1>:
ffffffc080202072: 17 26 00 00  	auipc	a2, 2
ffffffc080202076: 13 06 66 80  	addi	a2, a2, -2042
ffffffc08020207a: 23 34 c4 fc  	sd	a2, -56(s0)

ffffffc08020207e <.LBB23_2>:
ffffffc08020207e: 17 16 00 00  	auipc	a2, 1
ffffffc080202082: 13 06 26 26  	addi	a2, a2, 610
ffffffc080202086: 23 38 c4 fc  	sd	a2, -48(s0)
ffffffc08020208a: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc08020208e: 23 30 b4 fe  	sd	a1, -32(s0)
ffffffc080202092: 05 45	li	a0, 1
ffffffc080202094: 23 04 a4 fe  	sb	a0, -24(s0)
ffffffc080202098: 13 05 84 fc  	addi	a0, s0, -56
ffffffc08020209c: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc0802020a0: e7 80 40 f6  	jalr	-156(ra)
ffffffc0802020a4: 00 00	unimp	

ffffffc0802020a6 <core::result::unwrap_failed::h88e925ce5db4cc37>:
ffffffc0802020a6: 19 71	addi	sp, sp, -128
ffffffc0802020a8: 86 fc	sd	ra, 120(sp)
ffffffc0802020aa: a2 f8	sd	s0, 112(sp)
ffffffc0802020ac: 00 01	addi	s0, sp, 128
ffffffc0802020ae: 23 30 a4 f8  	sd	a0, -128(s0)
ffffffc0802020b2: 13 05 b0 02  	li	a0, 43
ffffffc0802020b6: 23 34 a4 f8  	sd	a0, -120(s0)
ffffffc0802020ba: 23 38 b4 f8  	sd	a1, -112(s0)
ffffffc0802020be: 23 3c c4 f8  	sd	a2, -104(s0)
ffffffc0802020c2: 13 05 04 f8  	addi	a0, s0, -128
ffffffc0802020c6: 23 38 a4 fc  	sd	a0, -48(s0)

ffffffc0802020ca <.LBB24_1>:
ffffffc0802020ca: 17 05 00 00  	auipc	a0, 0
ffffffc0802020ce: 13 05 e5 f3  	addi	a0, a0, -194
ffffffc0802020d2: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc0802020d6: 13 05 04 f9  	addi	a0, s0, -112
ffffffc0802020da: 23 30 a4 fe  	sd	a0, -32(s0)

ffffffc0802020de <.LBB24_2>:
ffffffc0802020de: 17 05 00 00  	auipc	a0, 0
ffffffc0802020e2: 13 05 45 ef  	addi	a0, a0, -268
ffffffc0802020e6: 23 34 a4 fe  	sd	a0, -24(s0)

ffffffc0802020ea <.LBB24_3>:
ffffffc0802020ea: 17 15 00 00  	auipc	a0, 1
ffffffc0802020ee: 13 05 e5 21  	addi	a0, a0, 542
ffffffc0802020f2: 23 30 a4 fa  	sd	a0, -96(s0)
ffffffc0802020f6: 09 45	li	a0, 2
ffffffc0802020f8: 23 34 a4 fa  	sd	a0, -88(s0)
ffffffc0802020fc: 23 38 04 fa  	sd	zero, -80(s0)
ffffffc080202100: 93 05 04 fd  	addi	a1, s0, -48
ffffffc080202104: 23 30 b4 fc  	sd	a1, -64(s0)
ffffffc080202108: 23 34 a4 fc  	sd	a0, -56(s0)
ffffffc08020210c: 13 05 04 fa  	addi	a0, s0, -96
ffffffc080202110: b6 85	mv	a1, a3
ffffffc080202112: 97 00 00 00  	auipc	ra, 0
ffffffc080202116: e7 80 80 f5  	jalr	-168(ra)
ffffffc08020211a: 00 00	unimp	

ffffffc08020211c <klog::sbi::shutdown::hc8a1e6990b5d7543>:
ffffffc08020211c: 19 71	addi	sp, sp, -128
ffffffc08020211e: 86 fc	sd	ra, 120(sp)
ffffffc080202120: a2 f8	sd	s0, 112(sp)
ffffffc080202122: 00 01	addi	s0, sp, 128
ffffffc080202124: a1 48	li	a7, 8
ffffffc080202126: 81 45	li	a1, 0
ffffffc080202128: 01 46	li	a2, 0
ffffffc08020212a: 01 45	li	a0, 0
ffffffc08020212c: 73 00 00 00  	ecall	

ffffffc080202130 <.LBB25_1>:
ffffffc080202130: 17 15 00 00  	auipc	a0, 1
ffffffc080202134: 13 05 85 25  	addi	a0, a0, 600
ffffffc080202138: 23 30 a4 fc  	sd	a0, -64(s0)
ffffffc08020213c: 05 45	li	a0, 1
ffffffc08020213e: 23 34 a4 fc  	sd	a0, -56(s0)
ffffffc080202142: 23 38 04 fc  	sd	zero, -48(s0)

ffffffc080202146 <.LBB25_2>:
ffffffc080202146: 97 15 00 00  	auipc	a1, 1
ffffffc08020214a: 93 85 25 73  	addi	a1, a1, 1842
ffffffc08020214e: 23 30 b4 fe  	sd	a1, -32(s0)
ffffffc080202152: 23 34 04 fe  	sd	zero, -24(s0)
ffffffc080202156: 93 05 04 fc  	addi	a1, s0, -64
ffffffc08020215a: 23 38 b4 fa  	sd	a1, -80(s0)

ffffffc08020215e <.LBB25_3>:
ffffffc08020215e: 97 05 00 00  	auipc	a1, 0
ffffffc080202162: 93 85 a5 9f  	addi	a1, a1, -1542
ffffffc080202166: 23 3c b4 fa  	sd	a1, -72(s0)

ffffffc08020216a <.LBB25_4>:
ffffffc08020216a: 97 15 00 00  	auipc	a1, 1
ffffffc08020216e: 93 85 e5 1e  	addi	a1, a1, 494
ffffffc080202172: 23 30 b4 f8  	sd	a1, -128(s0)
ffffffc080202176: 23 34 a4 f8  	sd	a0, -120(s0)
ffffffc08020217a: 23 38 04 f8  	sd	zero, -112(s0)
ffffffc08020217e: 93 05 04 fb  	addi	a1, s0, -80
ffffffc080202182: 23 30 b4 fa  	sd	a1, -96(s0)
ffffffc080202186: 23 34 a4 fa  	sd	a0, -88(s0)

ffffffc08020218a <.LBB25_5>:
ffffffc08020218a: 97 15 00 00  	auipc	a1, 1
ffffffc08020218e: 93 85 e5 22  	addi	a1, a1, 558
ffffffc080202192: 13 05 04 f8  	addi	a0, s0, -128
ffffffc080202196: 97 00 00 00  	auipc	ra, 0
ffffffc08020219a: e7 80 40 ed  	jalr	-300(ra)
ffffffc08020219e: 00 00	unimp	
ffffffc0802021a0: 41 11	addi	sp, sp, -16
ffffffc0802021a2: 06 e4	sd	ra, 8(sp)
ffffffc0802021a4: 22 e0	sd	s0, 0(sp)
ffffffc0802021a6: 00 08	addi	s0, sp, 16
ffffffc0802021a8: 88 61	ld	a0, 0(a1)
ffffffc0802021aa: 13 35 55 00  	sltiu	a0, a0, 5
ffffffc0802021ae: a2 60	ld	ra, 8(sp)
ffffffc0802021b0: 02 64	ld	s0, 0(sp)
ffffffc0802021b2: 41 01	addi	sp, sp, 16
ffffffc0802021b4: 82 80	ret
ffffffc0802021b6: 55 71	addi	sp, sp, -208
ffffffc0802021b8: 86 e5	sd	ra, 200(sp)
ffffffc0802021ba: a2 e1	sd	s0, 192(sp)
ffffffc0802021bc: 80 09	addi	s0, sp, 208
ffffffc0802021be: 88 61	ld	a0, 0(a1)
ffffffc0802021c0: 11 46	li	a2, 4
ffffffc0802021c2: 63 67 a6 10  	bltu	a2, a0, 0xffffffc0802022d0 <.LBB27_22+0x1a>
ffffffc0802021c6: 09 46	li	a2, 2
ffffffc0802021c8: 63 47 a6 00  	blt	a2, a0, 0xffffffc0802021d6 <.LBB25_5+0x4c>
ffffffc0802021cc: 05 46	li	a2, 1
ffffffc0802021ce: 63 1a c5 00  	bne	a0, a2, 0xffffffc0802021e2 <.LBB25_5+0x58>
ffffffc0802021d2: 7d 46	li	a2, 31
ffffffc0802021d4: 21 a8	j	0xffffffc0802021ec <.LBB25_5+0x62>
ffffffc0802021d6: 0d 46	li	a2, 3
ffffffc0802021d8: 63 18 c5 00  	bne	a0, a2, 0xffffffc0802021e8 <.LBB25_5+0x5e>
ffffffc0802021dc: 13 06 20 02  	li	a2, 34
ffffffc0802021e0: 31 a0	j	0xffffffc0802021ec <.LBB25_5+0x62>
ffffffc0802021e2: 13 06 d0 05  	li	a2, 93
ffffffc0802021e6: 19 a0	j	0xffffffc0802021ec <.LBB25_5+0x62>
ffffffc0802021e8: 13 06 00 02  	li	a2, 32
ffffffc0802021ec: 23 2a c4 f2  	sw	a2, -204(s0)
ffffffc0802021f0: b0 71	ld	a2, 96(a1)
ffffffc0802021f2: 89 46	li	a3, 2
ffffffc0802021f4: 23 34 a4 f8  	sd	a0, -120(s0)
ffffffc0802021f8: 63 00 d6 0e  	beq	a2, a3, 0xffffffc0802022d8 <.LBB27_23>
ffffffc0802021fc: a8 79	ld	a0, 112(a1)
ffffffc0802021fe: b0 75	ld	a2, 104(a1)
ffffffc080202200: b4 5d	lw	a3, 120(a1)
ffffffc080202202: 23 38 c4 f8  	sd	a2, -112(s0)
ffffffc080202206: 23 3c a4 f8  	sd	a0, -104(s0)
ffffffc08020220a: e5 c6	beqz	a3, 0xffffffc0802022f2 <.LBB27_25>
ffffffc08020220c: e8 5d	lw	a0, 124(a1)
ffffffc08020220e: 23 22 a4 fa  	sw	a0, -92(s0)
ffffffc080202212: 13 85 85 01  	addi	a0, a1, 24
ffffffc080202216: 23 34 a4 fa  	sd	a0, -88(s0)
ffffffc08020221a: 13 05 44 f3  	addi	a0, s0, -204
ffffffc08020221e: 23 3c a4 f2  	sd	a0, -200(s0)

ffffffc080202222 <.LBB27_15>:
ffffffc080202222: 17 f5 ff ff  	auipc	a0, 1048575
ffffffc080202226: 13 05 45 68  	addi	a0, a0, 1668
ffffffc08020222a: 23 30 a4 f4  	sd	a0, -192(s0)
ffffffc08020222e: 13 05 84 f8  	addi	a0, s0, -120
ffffffc080202232: 23 34 a4 f4  	sd	a0, -184(s0)

ffffffc080202236 <.LBB27_16>:
ffffffc080202236: 17 05 00 00  	auipc	a0, 0
ffffffc08020223a: 13 05 a5 3d  	addi	a0, a0, 986
ffffffc08020223e: 23 38 a4 f4  	sd	a0, -176(s0)
ffffffc080202242: 13 05 04 f9  	addi	a0, s0, -112
ffffffc080202246: 23 3c a4 f4  	sd	a0, -168(s0)

ffffffc08020224a <.LBB27_17>:
ffffffc08020224a: 17 05 00 00  	auipc	a0, 0
ffffffc08020224e: 13 05 e5 db  	addi	a0, a0, -578
ffffffc080202252: 23 30 a4 f6  	sd	a0, -160(s0)
ffffffc080202256: 13 05 44 fa  	addi	a0, s0, -92
ffffffc08020225a: 23 34 a4 f6  	sd	a0, -152(s0)

ffffffc08020225e <.LBB27_18>:
ffffffc08020225e: 17 f5 ff ff  	auipc	a0, 1048575
ffffffc080202262: 13 05 a5 67  	addi	a0, a0, 1658
ffffffc080202266: 23 38 a4 f6  	sd	a0, -144(s0)
ffffffc08020226a: 13 05 84 fa  	addi	a0, s0, -88
ffffffc08020226e: 23 3c a4 f6  	sd	a0, -136(s0)

ffffffc080202272 <.LBB27_19>:
ffffffc080202272: 17 05 00 00  	auipc	a0, 0
ffffffc080202276: 13 05 85 13  	addi	a0, a0, 312
ffffffc08020227a: 23 30 a4 f8  	sd	a0, -128(s0)
ffffffc08020227e: 13 05 84 fe  	addi	a0, s0, -24
ffffffc080202282: 23 38 a4 fa  	sd	a0, -80(s0)

ffffffc080202286 <.LBB27_20>:
ffffffc080202286: 17 15 00 00  	auipc	a0, 1
ffffffc08020228a: 13 05 a5 15  	addi	a0, a0, 346
ffffffc08020228e: 23 3c a4 fa  	sd	a0, -72(s0)
ffffffc080202292: 19 45	li	a0, 6
ffffffc080202294: 23 30 a4 fc  	sd	a0, -64(s0)

ffffffc080202298 <.LBB27_21>:
ffffffc080202298: 17 15 00 00  	auipc	a0, 1
ffffffc08020229c: 13 05 85 1a  	addi	a0, a0, 424
ffffffc0802022a0: 23 34 a4 fc  	sd	a0, -56(s0)
ffffffc0802022a4: 15 45	li	a0, 5
ffffffc0802022a6: 23 38 a4 fc  	sd	a0, -48(s0)
ffffffc0802022aa: 93 05 84 f3  	addi	a1, s0, -200
ffffffc0802022ae: 23 3c b4 fc  	sd	a1, -40(s0)
ffffffc0802022b2: 23 30 a4 fe  	sd	a0, -32(s0)

ffffffc0802022b6 <.LBB27_22>:
ffffffc0802022b6: 97 15 00 00  	auipc	a1, 1
ffffffc0802022ba: 93 85 25 43  	addi	a1, a1, 1074
ffffffc0802022be: 13 05 04 fb  	addi	a0, s0, -80
ffffffc0802022c2: 13 06 84 fb  	addi	a2, s0, -72
ffffffc0802022c6: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc0802022ca: e7 80 20 6d  	jalr	1746(ra)
ffffffc0802022ce: 1d ed	bnez	a0, 0xffffffc08020230c <.LBB27_27>
ffffffc0802022d0: ae 60	ld	ra, 200(sp)
ffffffc0802022d2: 0e 64	ld	s0, 192(sp)
ffffffc0802022d4: 69 61	addi	sp, sp, 208
ffffffc0802022d6: 82 80	ret

ffffffc0802022d8 <.LBB27_23>:
ffffffc0802022d8: 17 15 00 00  	auipc	a0, 1
ffffffc0802022dc: 13 05 05 28  	addi	a0, a0, 640

ffffffc0802022e0 <.LBB27_24>:
ffffffc0802022e0: 97 15 00 00  	auipc	a1, 1
ffffffc0802022e4: 93 85 05 2e  	addi	a1, a1, 736
ffffffc0802022e8: 97 00 00 00  	auipc	ra, 0
ffffffc0802022ec: e7 80 e0 d3  	jalr	-706(ra)
ffffffc0802022f0: 00 00	unimp	

ffffffc0802022f2 <.LBB27_25>:
ffffffc0802022f2: 17 15 00 00  	auipc	a0, 1
ffffffc0802022f6: 13 05 65 26  	addi	a0, a0, 614

ffffffc0802022fa <.LBB27_26>:
ffffffc0802022fa: 97 15 00 00  	auipc	a1, 1
ffffffc0802022fe: 93 85 e5 2a  	addi	a1, a1, 686
ffffffc080202302: 97 00 00 00  	auipc	ra, 0
ffffffc080202306: e7 80 40 d2  	jalr	-732(ra)
ffffffc08020230a: 00 00	unimp	

ffffffc08020230c <.LBB27_27>:
ffffffc08020230c: 17 15 00 00  	auipc	a0, 1
ffffffc080202310: 13 05 c5 40  	addi	a0, a0, 1036

ffffffc080202314 <.LBB27_28>:
ffffffc080202314: 17 16 00 00  	auipc	a2, 1
ffffffc080202318: 13 06 46 43  	addi	a2, a2, 1076

ffffffc08020231c <.LBB27_29>:
ffffffc08020231c: 97 16 00 00  	auipc	a3, 1
ffffffc080202320: 93 86 c6 46  	addi	a3, a3, 1132
ffffffc080202324: 93 05 84 fe  	addi	a1, s0, -24
ffffffc080202328: 97 00 00 00  	auipc	ra, 0
ffffffc08020232c: e7 80 e0 d7  	jalr	-642(ra)
ffffffc080202330: 00 00	unimp	
ffffffc080202332: 19 71	addi	sp, sp, -128
ffffffc080202334: 86 fc	sd	ra, 120(sp)
ffffffc080202336: a2 f8	sd	s0, 112(sp)
ffffffc080202338: 00 01	addi	s0, sp, 128

ffffffc08020233a <.LBB28_1>:
ffffffc08020233a: 17 15 00 00  	auipc	a0, 1
ffffffc08020233e: 13 05 e5 2f  	addi	a0, a0, 766
ffffffc080202342: 23 30 a4 fc  	sd	a0, -64(s0)
ffffffc080202346: 05 45	li	a0, 1
ffffffc080202348: 23 34 a4 fc  	sd	a0, -56(s0)
ffffffc08020234c: 23 38 04 fc  	sd	zero, -48(s0)

ffffffc080202350 <.LBB28_2>:
ffffffc080202350: 97 15 00 00  	auipc	a1, 1
ffffffc080202354: 93 85 85 52  	addi	a1, a1, 1320
ffffffc080202358: 23 30 b4 fe  	sd	a1, -32(s0)
ffffffc08020235c: 23 34 04 fe  	sd	zero, -24(s0)
ffffffc080202360: 93 05 04 fc  	addi	a1, s0, -64
ffffffc080202364: 23 38 b4 fa  	sd	a1, -80(s0)

ffffffc080202368 <.LBB28_3>:
ffffffc080202368: 97 f5 ff ff  	auipc	a1, 1048575
ffffffc08020236c: 93 85 05 7f  	addi	a1, a1, 2032
ffffffc080202370: 23 3c b4 fa  	sd	a1, -72(s0)

ffffffc080202374 <.LBB28_4>:
ffffffc080202374: 97 15 00 00  	auipc	a1, 1
ffffffc080202378: 93 85 c5 27  	addi	a1, a1, 636
ffffffc08020237c: 23 30 b4 f8  	sd	a1, -128(s0)
ffffffc080202380: 23 34 a4 f8  	sd	a0, -120(s0)
ffffffc080202384: 23 38 04 f8  	sd	zero, -112(s0)
ffffffc080202388: 93 05 04 fb  	addi	a1, s0, -80
ffffffc08020238c: 23 30 b4 fa  	sd	a1, -96(s0)
ffffffc080202390: 23 34 a4 fa  	sd	a0, -88(s0)

ffffffc080202394 <.LBB28_5>:
ffffffc080202394: 97 15 00 00  	auipc	a1, 1
ffffffc080202398: 93 85 45 2b  	addi	a1, a1, 692
ffffffc08020239c: 13 05 04 f8  	addi	a0, s0, -128
ffffffc0802023a0: 97 00 00 00  	auipc	ra, 0
ffffffc0802023a4: e7 80 a0 cc  	jalr	-822(ra)
ffffffc0802023a8: 00 00	unimp	

ffffffc0802023aa <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc>:
ffffffc0802023aa: 39 71	addi	sp, sp, -64
ffffffc0802023ac: 06 fc	sd	ra, 56(sp)
ffffffc0802023ae: 22 f8	sd	s0, 48(sp)
ffffffc0802023b0: 80 00	addi	s0, sp, 64
ffffffc0802023b2: 10 61	ld	a2, 0(a0)
ffffffc0802023b4: 08 76	ld	a0, 40(a2)
ffffffc0802023b6: 23 34 a4 fe  	sd	a0, -24(s0)
ffffffc0802023ba: 08 72	ld	a0, 32(a2)
ffffffc0802023bc: 23 30 a4 fe  	sd	a0, -32(s0)
ffffffc0802023c0: 08 6e	ld	a0, 24(a2)
ffffffc0802023c2: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc0802023c6: 08 6a	ld	a0, 16(a2)
ffffffc0802023c8: 23 38 a4 fc  	sd	a0, -48(s0)
ffffffc0802023cc: 14 66	ld	a3, 8(a2)
ffffffc0802023ce: 88 71	ld	a0, 32(a1)
ffffffc0802023d0: 23 34 d4 fc  	sd	a3, -56(s0)
ffffffc0802023d4: 10 62	ld	a2, 0(a2)
ffffffc0802023d6: 8c 75	ld	a1, 40(a1)
ffffffc0802023d8: 23 30 c4 fc  	sd	a2, -64(s0)
ffffffc0802023dc: 13 06 04 fc  	addi	a2, s0, -64
ffffffc0802023e0: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc0802023e4: e7 80 80 5b  	jalr	1464(ra)
ffffffc0802023e8: e2 70	ld	ra, 56(sp)
ffffffc0802023ea: 42 74	ld	s0, 48(sp)
ffffffc0802023ec: 21 61	addi	sp, sp, 64
ffffffc0802023ee: 82 80	ret
ffffffc0802023f0: 41 11	addi	sp, sp, -16
ffffffc0802023f2: 06 e4	sd	ra, 8(sp)
ffffffc0802023f4: 22 e0	sd	s0, 0(sp)
ffffffc0802023f6: 00 08	addi	s0, sp, 16
ffffffc0802023f8: 41 c2	beqz	a2, 0xffffffc080202478 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0xce>
ffffffc0802023fa: ae 86	mv	a3, a1
ffffffc0802023fc: 33 87 c5 00  	add	a4, a1, a2
ffffffc080202400: 13 03 f0 0d  	li	t1, 223
ffffffc080202404: 13 08 00 0f  	li	a6, 240
ffffffc080202408: b7 02 11 00  	lui	t0, 272
ffffffc08020240c: 85 48	li	a7, 1
ffffffc08020240e: 01 a8	j	0xffffffc08020241e <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x74>
ffffffc080202410: 85 06	addi	a3, a3, 1
ffffffc080202412: 81 45	li	a1, 0
ffffffc080202414: 01 46	li	a2, 0
ffffffc080202416: 73 00 00 00  	ecall	
ffffffc08020241a: 63 8f e6 04  	beq	a3, a4, 0xffffffc080202478 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0xce>
ffffffc08020241e: 83 85 06 00  	lb	a1, 0(a3)
ffffffc080202422: 13 f5 f5 0f  	andi	a0, a1, 255
ffffffc080202426: e3 d5 05 fe  	bgez	a1, 0xffffffc080202410 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x66>
ffffffc08020242a: 03 c6 16 00  	lbu	a2, 1(a3)
ffffffc08020242e: 93 75 f5 01  	andi	a1, a0, 31
ffffffc080202432: 13 76 f6 03  	andi	a2, a2, 63
ffffffc080202436: 63 77 a3 02  	bgeu	t1, a0, 0xffffffc080202464 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0xba>
ffffffc08020243a: 83 c7 26 00  	lbu	a5, 2(a3)
ffffffc08020243e: 1a 06	slli	a2, a2, 6
ffffffc080202440: 93 f7 f7 03  	andi	a5, a5, 63
ffffffc080202444: 5d 8e	or	a2, a2, a5
ffffffc080202446: 63 64 05 03  	bltu	a0, a6, 0xffffffc08020246e <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0xc4>
ffffffc08020244a: 03 c5 36 00  	lbu	a0, 3(a3)
ffffffc08020244e: f6 15	slli	a1, a1, 61
ffffffc080202450: ad 91	srli	a1, a1, 43
ffffffc080202452: 1a 06	slli	a2, a2, 6
ffffffc080202454: 13 75 f5 03  	andi	a0, a0, 63
ffffffc080202458: 51 8d	or	a0, a0, a2
ffffffc08020245a: 4d 8d	or	a0, a0, a1
ffffffc08020245c: 63 0e 55 00  	beq	a0, t0, 0xffffffc080202478 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0xce>
ffffffc080202460: 91 06	addi	a3, a3, 4
ffffffc080202462: 45 bf	j	0xffffffc080202412 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x68>
ffffffc080202464: 89 06	addi	a3, a3, 2
ffffffc080202466: 13 95 65 00  	slli	a0, a1, 6
ffffffc08020246a: 51 8d	or	a0, a0, a2
ffffffc08020246c: 5d b7	j	0xffffffc080202412 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x68>
ffffffc08020246e: 8d 06	addi	a3, a3, 3
ffffffc080202470: 13 95 c5 00  	slli	a0, a1, 12
ffffffc080202474: 51 8d	or	a0, a0, a2
ffffffc080202476: 71 bf	j	0xffffffc080202412 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x68>
ffffffc080202478: 01 45	li	a0, 0
ffffffc08020247a: a2 60	ld	ra, 8(sp)
ffffffc08020247c: 02 64	ld	s0, 0(sp)
ffffffc08020247e: 41 01	addi	sp, sp, 16
ffffffc080202480: 82 80	ret
ffffffc080202482: 01 11	addi	sp, sp, -32
ffffffc080202484: 06 ec	sd	ra, 24(sp)
ffffffc080202486: 22 e8	sd	s0, 16(sp)
ffffffc080202488: 00 10	addi	s0, sp, 32
ffffffc08020248a: 1b 85 05 00  	sext.w	a0, a1
ffffffc08020248e: 13 06 00 08  	li	a2, 128
ffffffc080202492: 23 26 04 fe  	sw	zero, -20(s0)
ffffffc080202496: 63 76 c5 00  	bgeu	a0, a2, 0xffffffc0802024a2 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0xf8>
ffffffc08020249a: 23 06 b4 fe  	sb	a1, -20(s0)
ffffffc08020249e: 05 45	li	a0, 1
ffffffc0802024a0: 51 a8	j	0xffffffc080202534 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x18a>
ffffffc0802024a2: 1b d5 b5 00  	srliw	a0, a1, 11
ffffffc0802024a6: 19 ed	bnez	a0, 0xffffffc0802024c4 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x11a>
ffffffc0802024a8: 13 d5 65 00  	srli	a0, a1, 6
ffffffc0802024ac: 13 65 05 0c  	ori	a0, a0, 192
ffffffc0802024b0: 23 06 a4 fe  	sb	a0, -20(s0)
ffffffc0802024b4: 13 f5 f5 03  	andi	a0, a1, 63
ffffffc0802024b8: 13 65 05 08  	ori	a0, a0, 128
ffffffc0802024bc: a3 06 a4 fe  	sb	a0, -19(s0)
ffffffc0802024c0: 09 45	li	a0, 2
ffffffc0802024c2: 8d a8	j	0xffffffc080202534 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x18a>
ffffffc0802024c4: 1b d5 05 01  	srliw	a0, a1, 16
ffffffc0802024c8: 05 e9	bnez	a0, 0xffffffc0802024f8 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x14e>
ffffffc0802024ca: 13 95 05 02  	slli	a0, a1, 32
ffffffc0802024ce: 01 91	srli	a0, a0, 32
ffffffc0802024d0: 1b d6 c5 00  	srliw	a2, a1, 12
ffffffc0802024d4: 13 66 06 0e  	ori	a2, a2, 224
ffffffc0802024d8: 23 06 c4 fe  	sb	a2, -20(s0)
ffffffc0802024dc: 52 15	slli	a0, a0, 52
ffffffc0802024de: 69 91	srli	a0, a0, 58
ffffffc0802024e0: 13 65 05 08  	ori	a0, a0, 128
ffffffc0802024e4: a3 06 a4 fe  	sb	a0, -19(s0)
ffffffc0802024e8: 13 f5 f5 03  	andi	a0, a1, 63
ffffffc0802024ec: 13 65 05 08  	ori	a0, a0, 128
ffffffc0802024f0: 23 07 a4 fe  	sb	a0, -18(s0)
ffffffc0802024f4: 0d 45	li	a0, 3
ffffffc0802024f6: 3d a8	j	0xffffffc080202534 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x18a>
ffffffc0802024f8: 13 95 05 02  	slli	a0, a1, 32
ffffffc0802024fc: 01 91	srli	a0, a0, 32
ffffffc0802024fe: 13 16 b5 02  	slli	a2, a0, 43
ffffffc080202502: 75 92	srli	a2, a2, 61
ffffffc080202504: 13 66 06 0f  	ori	a2, a2, 240
ffffffc080202508: 23 06 c4 fe  	sb	a2, -20(s0)
ffffffc08020250c: 13 16 e5 02  	slli	a2, a0, 46
ffffffc080202510: 69 92	srli	a2, a2, 58
ffffffc080202512: 13 66 06 08  	ori	a2, a2, 128
ffffffc080202516: a3 06 c4 fe  	sb	a2, -19(s0)
ffffffc08020251a: 52 15	slli	a0, a0, 52
ffffffc08020251c: 69 91	srli	a0, a0, 58
ffffffc08020251e: 13 65 05 08  	ori	a0, a0, 128
ffffffc080202522: 23 07 a4 fe  	sb	a0, -18(s0)
ffffffc080202526: 13 f5 f5 03  	andi	a0, a1, 63
ffffffc08020252a: 13 65 05 08  	ori	a0, a0, 128
ffffffc08020252e: a3 07 a4 fe  	sb	a0, -17(s0)
ffffffc080202532: 11 45	li	a0, 4
ffffffc080202534: 93 06 c4 fe  	addi	a3, s0, -20
ffffffc080202538: 33 87 a6 00  	add	a4, a3, a0
ffffffc08020253c: 13 03 f0 0d  	li	t1, 223
ffffffc080202540: 13 08 00 0f  	li	a6, 240
ffffffc080202544: b7 02 11 00  	lui	t0, 272
ffffffc080202548: 85 48	li	a7, 1
ffffffc08020254a: 01 a8	j	0xffffffc08020255a <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x1b0>
ffffffc08020254c: 85 06	addi	a3, a3, 1
ffffffc08020254e: 81 45	li	a1, 0
ffffffc080202550: 01 46	li	a2, 0
ffffffc080202552: 73 00 00 00  	ecall	
ffffffc080202556: 63 8f e6 04  	beq	a3, a4, 0xffffffc0802025b4 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x20a>
ffffffc08020255a: 83 85 06 00  	lb	a1, 0(a3)
ffffffc08020255e: 13 f5 f5 0f  	andi	a0, a1, 255
ffffffc080202562: e3 d5 05 fe  	bgez	a1, 0xffffffc08020254c <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x1a2>
ffffffc080202566: 03 c6 16 00  	lbu	a2, 1(a3)
ffffffc08020256a: 93 75 f5 01  	andi	a1, a0, 31
ffffffc08020256e: 13 76 f6 03  	andi	a2, a2, 63
ffffffc080202572: 63 77 a3 02  	bgeu	t1, a0, 0xffffffc0802025a0 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x1f6>
ffffffc080202576: 83 c7 26 00  	lbu	a5, 2(a3)
ffffffc08020257a: 1a 06	slli	a2, a2, 6
ffffffc08020257c: 93 f7 f7 03  	andi	a5, a5, 63
ffffffc080202580: 5d 8e	or	a2, a2, a5
ffffffc080202582: 63 64 05 03  	bltu	a0, a6, 0xffffffc0802025aa <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x200>
ffffffc080202586: 03 c5 36 00  	lbu	a0, 3(a3)
ffffffc08020258a: f6 15	slli	a1, a1, 61
ffffffc08020258c: ad 91	srli	a1, a1, 43
ffffffc08020258e: 1a 06	slli	a2, a2, 6
ffffffc080202590: 13 75 f5 03  	andi	a0, a0, 63
ffffffc080202594: 51 8d	or	a0, a0, a2
ffffffc080202596: 4d 8d	or	a0, a0, a1
ffffffc080202598: 63 0e 55 00  	beq	a0, t0, 0xffffffc0802025b4 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x20a>
ffffffc08020259c: 91 06	addi	a3, a3, 4
ffffffc08020259e: 45 bf	j	0xffffffc08020254e <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x1a4>
ffffffc0802025a0: 89 06	addi	a3, a3, 2
ffffffc0802025a2: 13 95 65 00  	slli	a0, a1, 6
ffffffc0802025a6: 51 8d	or	a0, a0, a2
ffffffc0802025a8: 5d b7	j	0xffffffc08020254e <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x1a4>
ffffffc0802025aa: 8d 06	addi	a3, a3, 3
ffffffc0802025ac: 13 95 c5 00  	slli	a0, a1, 12
ffffffc0802025b0: 51 8d	or	a0, a0, a2
ffffffc0802025b2: 71 bf	j	0xffffffc08020254e <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x1a4>
ffffffc0802025b4: 01 45	li	a0, 0
ffffffc0802025b6: e2 60	ld	ra, 24(sp)
ffffffc0802025b8: 42 64	ld	s0, 16(sp)
ffffffc0802025ba: 05 61	addi	sp, sp, 32
ffffffc0802025bc: 82 80	ret
ffffffc0802025be: 5d 71	addi	sp, sp, -80
ffffffc0802025c0: 86 e4	sd	ra, 72(sp)
ffffffc0802025c2: a2 e0	sd	s0, 64(sp)
ffffffc0802025c4: 80 08	addi	s0, sp, 80
ffffffc0802025c6: 08 61	ld	a0, 0(a0)
ffffffc0802025c8: 90 75	ld	a2, 40(a1)
ffffffc0802025ca: 94 71	ld	a3, 32(a1)
ffffffc0802025cc: 23 3c a4 fa  	sd	a0, -72(s0)
ffffffc0802025d0: 23 34 c4 fe  	sd	a2, -24(s0)
ffffffc0802025d4: 23 30 d4 fe  	sd	a3, -32(s0)
ffffffc0802025d8: 88 6d	ld	a0, 24(a1)
ffffffc0802025da: 90 69	ld	a2, 16(a1)
ffffffc0802025dc: 94 65	ld	a3, 8(a1)
ffffffc0802025de: 8c 61	ld	a1, 0(a1)
ffffffc0802025e0: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc0802025e4: 23 38 c4 fc  	sd	a2, -48(s0)
ffffffc0802025e8: 23 34 d4 fc  	sd	a3, -56(s0)
ffffffc0802025ec: 23 30 b4 fc  	sd	a1, -64(s0)

ffffffc0802025f0 <.LBB32_1>:
ffffffc0802025f0: 97 15 00 00  	auipc	a1, 1
ffffffc0802025f4: 93 85 85 0f  	addi	a1, a1, 248
ffffffc0802025f8: 13 05 84 fb  	addi	a0, s0, -72
ffffffc0802025fc: 13 06 04 fc  	addi	a2, s0, -64
ffffffc080202600: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080202604: e7 80 80 39  	jalr	920(ra)
ffffffc080202608: a6 60	ld	ra, 72(sp)
ffffffc08020260a: 06 64	ld	s0, 64(sp)
ffffffc08020260c: 61 61	addi	sp, sp, 80
ffffffc08020260e: 82 80	ret

ffffffc080202610 <_$LT$log..Level$u20$as$u20$core..fmt..Display$GT$::fmt::hdcd570d8b8ea9bad>:
ffffffc080202610: 41 11	addi	sp, sp, -16
ffffffc080202612: 06 e4	sd	ra, 8(sp)
ffffffc080202614: 22 e0	sd	s0, 0(sp)
ffffffc080202616: 00 08	addi	s0, sp, 16
ffffffc080202618: 08 61	ld	a0, 0(a0)
ffffffc08020261a: 12 05	slli	a0, a0, 4

ffffffc08020261c <.LBB33_1>:
ffffffc08020261c: 17 16 00 00  	auipc	a2, 1
ffffffc080202620: 13 06 c6 1e  	addi	a2, a2, 492
ffffffc080202624: 32 95	add	a0, a0, a2
ffffffc080202626: 14 61	ld	a3, 0(a0)
ffffffc080202628: 10 65	ld	a2, 8(a0)
ffffffc08020262a: 2e 85	mv	a0, a1
ffffffc08020262c: b6 85	mv	a1, a3
ffffffc08020262e: a2 60	ld	ra, 8(sp)
ffffffc080202630: 02 64	ld	s0, 0(sp)
ffffffc080202632: 41 01	addi	sp, sp, 16
ffffffc080202634: 17 f3 ff ff  	auipc	t1, 1048575
ffffffc080202638: 67 00 43 5c  	jr	1476(t1)
ffffffc08020263c: 41 11	addi	sp, sp, -16
ffffffc08020263e: 06 e4	sd	ra, 8(sp)
ffffffc080202640: 22 e0	sd	s0, 0(sp)
ffffffc080202642: 00 08	addi	s0, sp, 16
ffffffc080202644: 01 45	li	a0, 0
ffffffc080202646: a2 60	ld	ra, 8(sp)
ffffffc080202648: 02 64	ld	s0, 0(sp)
ffffffc08020264a: 41 01	addi	sp, sp, 16
ffffffc08020264c: 82 80	ret
ffffffc08020264e: 41 11	addi	sp, sp, -16
ffffffc080202650: 06 e4	sd	ra, 8(sp)
ffffffc080202652: 22 e0	sd	s0, 0(sp)
ffffffc080202654: 00 08	addi	s0, sp, 16
ffffffc080202656: a2 60	ld	ra, 8(sp)
ffffffc080202658: 02 64	ld	s0, 0(sp)
ffffffc08020265a: 41 01	addi	sp, sp, 16
ffffffc08020265c: 82 80	ret
ffffffc08020265e: 41 11	addi	sp, sp, -16
ffffffc080202660: 06 e4	sd	ra, 8(sp)
ffffffc080202662: 22 e0	sd	s0, 0(sp)
ffffffc080202664: 00 08	addi	s0, sp, 16
ffffffc080202666: a2 60	ld	ra, 8(sp)
ffffffc080202668: 02 64	ld	s0, 0(sp)
ffffffc08020266a: 41 01	addi	sp, sp, 16
ffffffc08020266c: 82 80	ret
ffffffc08020266e: 41 11	addi	sp, sp, -16
ffffffc080202670: 06 e4	sd	ra, 8(sp)
ffffffc080202672: 22 e0	sd	s0, 0(sp)
ffffffc080202674: 00 08	addi	s0, sp, 16
ffffffc080202676: a2 60	ld	ra, 8(sp)
ffffffc080202678: 02 64	ld	s0, 0(sp)
ffffffc08020267a: 41 01	addi	sp, sp, 16
ffffffc08020267c: 82 80	ret
ffffffc08020267e: 35 71	addi	sp, sp, -160
ffffffc080202680: 06 ed	sd	ra, 152(sp)
ffffffc080202682: 22 e9	sd	s0, 144(sp)
ffffffc080202684: 26 e5	sd	s1, 136(sp)
ffffffc080202686: 4a e1	sd	s2, 128(sp)
ffffffc080202688: ce fc	sd	s3, 120(sp)
ffffffc08020268a: d2 f8	sd	s4, 112(sp)
ffffffc08020268c: d6 f4	sd	s5, 104(sp)
ffffffc08020268e: da f0	sd	s6, 96(sp)
ffffffc080202690: 00 11	addi	s0, sp, 160
ffffffc080202692: ae 84	mv	s1, a1
ffffffc080202694: 83 ba 85 02  	ld	s5, 40(a1)
ffffffc080202698: 03 b9 05 02  	ld	s2, 32(a1)
ffffffc08020269c: 03 ba 8a 01  	ld	s4, 24(s5)

ffffffc0802026a0 <.LBB38_9>:
ffffffc0802026a0: 97 15 00 00  	auipc	a1, 1
ffffffc0802026a4: 93 85 85 1c  	addi	a1, a1, 456
ffffffc0802026a8: 39 46	li	a2, 14
ffffffc0802026aa: 4a 85	mv	a0, s2
ffffffc0802026ac: 02 9a	jalr	s4
ffffffc0802026ae: 85 49	li	s3, 1
ffffffc0802026b0: 79 ed	bnez	a0, 0xffffffc08020278e <.LBB38_16+0x10>
ffffffc0802026b2: 03 eb 04 03  	lwu	s6, 48(s1)
ffffffc0802026b6: 13 75 4b 00  	andi	a0, s6, 4
ffffffc0802026ba: 1d e5	bnez	a0, 0xffffffc0802026e8 <.LBB38_12>

ffffffc0802026bc <.LBB38_10>:
ffffffc0802026bc: 97 15 00 00  	auipc	a1, 1
ffffffc0802026c0: 93 85 c5 ab  	addi	a1, a1, -1348
ffffffc0802026c4: 05 46	li	a2, 1
ffffffc0802026c6: 85 49	li	s3, 1
ffffffc0802026c8: 4a 85	mv	a0, s2
ffffffc0802026ca: 02 9a	jalr	s4
ffffffc0802026cc: 69 e1	bnez	a0, 0xffffffc08020278e <.LBB38_16+0x10>

ffffffc0802026ce <.LBB38_11>:
ffffffc0802026ce: 97 15 00 00  	auipc	a1, 1
ffffffc0802026d2: 93 85 85 1a  	addi	a1, a1, 424
ffffffc0802026d6: 09 46	li	a2, 2
ffffffc0802026d8: 26 85	mv	a0, s1
ffffffc0802026da: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc0802026de: e7 80 e0 51  	jalr	1310(ra)
ffffffc0802026e2: 85 49	li	s3, 1
ffffffc0802026e4: 49 cd	beqz	a0, 0xffffffc08020277e <.LBB38_16>
ffffffc0802026e6: 65 a0	j	0xffffffc08020278e <.LBB38_16+0x10>

ffffffc0802026e8 <.LBB38_12>:
ffffffc0802026e8: 97 15 00 00  	auipc	a1, 1
ffffffc0802026ec: 93 85 e5 a8  	addi	a1, a1, -1394
ffffffc0802026f0: 09 46	li	a2, 2
ffffffc0802026f2: 4a 85	mv	a0, s2
ffffffc0802026f4: 02 9a	jalr	s4
ffffffc0802026f6: 41 ed	bnez	a0, 0xffffffc08020278e <.LBB38_16+0x10>
ffffffc0802026f8: 85 49	li	s3, 1
ffffffc0802026fa: a3 0f 34 f7  	sb	s3, -129(s0)
ffffffc0802026fe: 23 30 24 f7  	sd	s2, -160(s0)
ffffffc080202702: 23 34 54 f7  	sd	s5, -152(s0)
ffffffc080202706: 13 05 f4 f7  	addi	a0, s0, -129
ffffffc08020270a: 23 38 a4 f6  	sd	a0, -144(s0)
ffffffc08020270e: c8 58	lw	a0, 52(s1)
ffffffc080202710: 83 85 84 03  	lb	a1, 56(s1)
ffffffc080202714: 90 60	ld	a2, 0(s1)
ffffffc080202716: 94 64	ld	a3, 8(s1)
ffffffc080202718: 98 68	ld	a4, 16(s1)
ffffffc08020271a: 9c 6c	ld	a5, 24(s1)
ffffffc08020271c: 23 28 64 fb  	sw	s6, -80(s0)
ffffffc080202720: 23 2a a4 fa  	sw	a0, -76(s0)
ffffffc080202724: 23 0c b4 fa  	sb	a1, -72(s0)
ffffffc080202728: 23 30 c4 f8  	sd	a2, -128(s0)
ffffffc08020272c: 23 34 d4 f8  	sd	a3, -120(s0)
ffffffc080202730: 23 38 e4 f8  	sd	a4, -112(s0)
ffffffc080202734: 23 3c f4 f8  	sd	a5, -104(s0)
ffffffc080202738: 13 05 04 f6  	addi	a0, s0, -160
ffffffc08020273c: 23 30 a4 fa  	sd	a0, -96(s0)

ffffffc080202740 <.LBB38_13>:
ffffffc080202740: 17 15 00 00  	auipc	a0, 1
ffffffc080202744: 13 05 85 b6  	addi	a0, a0, -1176
ffffffc080202748: 23 34 a4 fa  	sd	a0, -88(s0)

ffffffc08020274c <.LBB38_14>:
ffffffc08020274c: 97 15 00 00  	auipc	a1, 1
ffffffc080202750: 93 85 a5 12  	addi	a1, a1, 298
ffffffc080202754: 13 05 04 f8  	addi	a0, s0, -128
ffffffc080202758: 09 46	li	a2, 2
ffffffc08020275a: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc08020275e: e7 80 e0 49  	jalr	1182(ra)
ffffffc080202762: 15 e5	bnez	a0, 0xffffffc08020278e <.LBB38_16+0x10>

ffffffc080202764 <.LBB38_15>:
ffffffc080202764: 97 15 00 00  	auipc	a1, 1
ffffffc080202768: 93 85 05 a1  	addi	a1, a1, -1520
ffffffc08020276c: 13 05 04 f6  	addi	a0, s0, -160
ffffffc080202770: 09 46	li	a2, 2
ffffffc080202772: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080202776: e7 80 80 99  	jalr	-1640(ra)
ffffffc08020277a: 85 49	li	s3, 1
ffffffc08020277c: 09 e9	bnez	a0, 0xffffffc08020278e <.LBB38_16+0x10>

ffffffc08020277e <.LBB38_16>:
ffffffc08020277e: 97 15 00 00  	auipc	a1, 1
ffffffc080202782: 93 85 b5 9f  	addi	a1, a1, -1541
ffffffc080202786: 05 46	li	a2, 1
ffffffc080202788: 4a 85	mv	a0, s2
ffffffc08020278a: 02 9a	jalr	s4
ffffffc08020278c: aa 89	mv	s3, a0
ffffffc08020278e: 4e 85	mv	a0, s3
ffffffc080202790: ea 60	ld	ra, 152(sp)
ffffffc080202792: 4a 64	ld	s0, 144(sp)
ffffffc080202794: aa 64	ld	s1, 136(sp)
ffffffc080202796: 0a 69	ld	s2, 128(sp)
ffffffc080202798: e6 79	ld	s3, 120(sp)
ffffffc08020279a: 46 7a	ld	s4, 112(sp)
ffffffc08020279c: a6 7a	ld	s5, 104(sp)
ffffffc08020279e: 06 7b	ld	s6, 96(sp)
ffffffc0802027a0: 0d 61	addi	sp, sp, 160
ffffffc0802027a2: 82 80	ret

ffffffc0802027a4 <fake_main>:
ffffffc0802027a4: 41 11	addi	sp, sp, -16
ffffffc0802027a6: 06 e4	sd	ra, 8(sp)
ffffffc0802027a8: 22 e0	sd	s0, 0(sp)
ffffffc0802027aa: 00 08	addi	s0, sp, 16
ffffffc0802027ac: 7d 55	li	a0, -1
ffffffc0802027ae: 1a 15	slli	a0, a0, 38
ffffffc0802027b0: 2a 91	add	sp, sp, a0

ffffffc0802027b2 <.Lpcrel_hi2>:
ffffffc0802027b2: 97 02 00 00  	auipc	t0, 0
ffffffc0802027b6: 93 82 42 01  	addi	t0, t0, 20
ffffffc0802027ba: aa 92	add	t0, t0, a0
ffffffc0802027bc: 82 82	jr	t0
ffffffc0802027be: a2 60	ld	ra, 8(sp)
ffffffc0802027c0: 02 64	ld	s0, 0(sp)
ffffffc0802027c2: 41 01	addi	sp, sp, 16
ffffffc0802027c4: 82 80	ret

ffffffc0802027c6 <rust_main>:
ffffffc0802027c6: 51 71	addi	sp, sp, -240
ffffffc0802027c8: 86 f5	sd	ra, 232(sp)
ffffffc0802027ca: a2 f1	sd	s0, 224(sp)
ffffffc0802027cc: a6 ed	sd	s1, 216(sp)
ffffffc0802027ce: ca e9	sd	s2, 208(sp)
ffffffc0802027d0: ce e5	sd	s3, 200(sp)
ffffffc0802027d2: d2 e1	sd	s4, 192(sp)
ffffffc0802027d4: 56 fd	sd	s5, 184(sp)
ffffffc0802027d6: 5a f9	sd	s6, 176(sp)
ffffffc0802027d8: 5e f5	sd	s7, 168(sp)
ffffffc0802027da: 80 19	addi	s0, sp, 240

ffffffc0802027dc <.LBB40_18>:
ffffffc0802027dc: 17 45 02 00  	auipc	a0, 36
ffffffc0802027e0: 13 05 45 82  	addi	a0, a0, -2012

ffffffc0802027e4 <.LBB40_19>:
ffffffc0802027e4: 97 55 02 00  	auipc	a1, 37
ffffffc0802027e8: 93 85 c5 81  	addi	a1, a1, -2020
ffffffc0802027ec: 33 86 a5 40  	sub	a2, a1, a0
ffffffc0802027f0: 11 c6	beqz	a2, 0xffffffc0802027fc <.LBB40_20>
ffffffc0802027f2: 81 45	li	a1, 0
ffffffc0802027f4: 97 00 00 00  	auipc	ra, 0
ffffffc0802027f8: e7 80 60 26  	jalr	614(ra)

ffffffc0802027fc <.LBB40_20>:
ffffffc0802027fc: 17 4b 02 00  	auipc	s6, 36
ffffffc080202800: 13 0b 4b 80  	addi	s6, s6, -2044
ffffffc080202804: 05 45	li	a0, 1
ffffffc080202806: af 35 0b 16  	lr.d.aqrl	a1, (s6)
ffffffc08020280a: 81 e5	bnez	a1, 0xffffffc080202812 <.LBB40_20+0x16>
ffffffc08020280c: 2f 36 ab 1e  	sc.d.aqrl	a2, a0, (s6)
ffffffc080202810: 7d fa	bnez	a2, 0xffffffc080202806 <.LBB40_20+0xa>
ffffffc080202812: 63 9c 05 1e  	bnez	a1, 0xffffffc080202a0a <.LBB40_41+0xa>

ffffffc080202816 <.LBB40_21>:
ffffffc080202816: 17 39 00 00  	auipc	s2, 3
ffffffc08020281a: 13 09 29 82  	addi	s2, s2, -2014

ffffffc08020281e <.LBB40_22>:
ffffffc08020281e: 97 15 00 00  	auipc	a1, 1
ffffffc080202822: 93 85 a5 e5  	addi	a1, a1, -422
ffffffc080202826: 23 30 b9 00  	sd	a1, 0(s2)
ffffffc08020282a: 0f 00 10 03  	fence	rw, w
ffffffc08020282e: 89 45	li	a1, 2
ffffffc080202830: 23 30 bb 00  	sd	a1, 0(s6)

ffffffc080202834 <.LBB40_23>:
ffffffc080202834: 97 39 02 00  	auipc	s3, 35
ffffffc080202838: 93 89 49 7d  	addi	s3, s3, 2004
ffffffc08020283c: 0d 46	li	a2, 3
ffffffc08020283e: 23 b0 c9 00  	sd	a2, 0(s3)

ffffffc080202842 <.LBB40_24>:
ffffffc080202842: 17 16 00 00  	auipc	a2, 1
ffffffc080202846: 13 06 66 1a  	addi	a2, a2, 422
ffffffc08020284a: 23 38 c4 f0  	sd	a2, -240(s0)

ffffffc08020284e <.LBB40_25>:
ffffffc08020284e: 17 f6 ff ff  	auipc	a2, 1048575
ffffffc080202852: 13 06 a6 7b  	addi	a2, a2, 1978
ffffffc080202856: 23 3c c4 f0  	sd	a2, -232(s0)
ffffffc08020285a: 93 04 04 fb  	addi	s1, s0, -80
ffffffc08020285e: 23 34 94 f2  	sd	s1, -216(s0)

ffffffc080202862 <.LBB40_26>:
ffffffc080202862: 17 16 00 00  	auipc	a2, 1
ffffffc080202866: 13 06 e6 01  	addi	a2, a2, 30
ffffffc08020286a: 23 38 c4 f2  	sd	a2, -208(s0)
ffffffc08020286e: 23 3c b4 f2  	sd	a1, -200(s0)
ffffffc080202872: 23 30 04 f4  	sd	zero, -192(s0)
ffffffc080202876: 93 05 04 f1  	addi	a1, s0, -240
ffffffc08020287a: 23 38 b4 f4  	sd	a1, -176(s0)
ffffffc08020287e: 23 3c a4 f4  	sd	a0, -168(s0)

ffffffc080202882 <.LBB40_27>:
ffffffc080202882: 97 15 00 00  	auipc	a1, 1
ffffffc080202886: 93 85 65 e6  	addi	a1, a1, -410
ffffffc08020288a: 13 05 84 f2  	addi	a0, s0, -216
ffffffc08020288e: 13 06 04 f3  	addi	a2, s0, -208
ffffffc080202892: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080202896: e7 80 60 10  	jalr	262(ra)
ffffffc08020289a: 63 1b 05 14  	bnez	a0, 0xffffffc0802029f0 <.LBB40_39>
ffffffc08020289e: 23 38 94 f0  	sd	s1, -240(s0)

ffffffc0802028a2 <.LBB40_28>:
ffffffc0802028a2: 17 15 00 00  	auipc	a0, 1
ffffffc0802028a6: 13 05 e5 16  	addi	a0, a0, 366
ffffffc0802028aa: 23 38 a4 f2  	sd	a0, -208(s0)
ffffffc0802028ae: 85 4a	li	s5, 1
ffffffc0802028b0: 23 3c 54 f3  	sd	s5, -200(s0)
ffffffc0802028b4: 23 30 04 f4  	sd	zero, -192(s0)

ffffffc0802028b8 <.LBB40_29>:
ffffffc0802028b8: 17 1a 00 00  	auipc	s4, 1
ffffffc0802028bc: 13 0a 0a fc  	addi	s4, s4, -64
ffffffc0802028c0: 23 38 44 f5  	sd	s4, -176(s0)
ffffffc0802028c4: 23 3c 04 f4  	sd	zero, -168(s0)

ffffffc0802028c8 <.LBB40_30>:
ffffffc0802028c8: 97 15 00 00  	auipc	a1, 1
ffffffc0802028cc: 93 85 05 e2  	addi	a1, a1, -480
ffffffc0802028d0: 13 05 04 f1  	addi	a0, s0, -240
ffffffc0802028d4: 13 06 04 f3  	addi	a2, s0, -208
ffffffc0802028d8: 93 0b 04 f1  	addi	s7, s0, -240
ffffffc0802028dc: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc0802028e0: e7 80 c0 0b  	jalr	188(ra)
ffffffc0802028e4: 63 16 05 10  	bnez	a0, 0xffffffc0802029f0 <.LBB40_39>
ffffffc0802028e8: 12 85	mv	a0, tp
ffffffc0802028ea: 23 30 a4 f2  	sd	a0, -224(s0)
ffffffc0802028ee: 13 05 04 f2  	addi	a0, s0, -224
ffffffc0802028f2: 23 38 a4 f0  	sd	a0, -240(s0)

ffffffc0802028f6 <.LBB40_31>:
ffffffc0802028f6: 17 f5 ff ff  	auipc	a0, 1048575
ffffffc0802028fa: 13 05 05 00  	mv	a0, a0
ffffffc0802028fe: 23 3c a4 f0  	sd	a0, -232(s0)
ffffffc080202902: 13 05 04 fb  	addi	a0, s0, -80
ffffffc080202906: 23 34 a4 f2  	sd	a0, -216(s0)

ffffffc08020290a <.LBB40_32>:
ffffffc08020290a: 17 15 00 00  	auipc	a0, 1
ffffffc08020290e: 13 05 e5 13  	addi	a0, a0, 318
ffffffc080202912: 23 38 a4 f2  	sd	a0, -208(s0)
ffffffc080202916: 89 44	li	s1, 2
ffffffc080202918: 23 3c 94 f2  	sd	s1, -200(s0)
ffffffc08020291c: 23 30 04 f4  	sd	zero, -192(s0)
ffffffc080202920: 23 38 74 f5  	sd	s7, -176(s0)
ffffffc080202924: 23 3c 54 f5  	sd	s5, -168(s0)

ffffffc080202928 <.LBB40_33>:
ffffffc080202928: 97 15 00 00  	auipc	a1, 1
ffffffc08020292c: 93 85 05 dc  	addi	a1, a1, -576
ffffffc080202930: 13 05 84 f2  	addi	a0, s0, -216
ffffffc080202934: 13 06 04 f3  	addi	a2, s0, -208
ffffffc080202938: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc08020293c: e7 80 00 06  	jalr	96(ra)
ffffffc080202940: 45 e9	bnez	a0, 0xffffffc0802029f0 <.LBB40_39>
ffffffc080202942: 03 b5 09 00  	ld	a0, 0(s3)
ffffffc080202946: 63 fa a4 08  	bgeu	s1, a0, 0xffffffc0802029da <.LBB40_38+0x24>
ffffffc08020294a: 03 35 0b 00  	ld	a0, 0(s6)
ffffffc08020294e: 89 45	li	a1, 2
ffffffc080202950: 0f 00 30 02  	fence	r, rw
ffffffc080202954: 63 0b b5 00  	beq	a0, a1, 0xffffffc08020296a <.LBB40_35+0xa>

ffffffc080202958 <.LBB40_34>:
ffffffc080202958: 97 15 00 00  	auipc	a1, 1
ffffffc08020295c: 93 85 05 e6  	addi	a1, a1, -416

ffffffc080202960 <.LBB40_35>:
ffffffc080202960: 17 15 00 00  	auipc	a0, 1
ffffffc080202964: 13 05 85 f0  	addi	a0, a0, -248
ffffffc080202968: 21 a0	j	0xffffffc080202970 <.LBB40_35+0x10>
ffffffc08020296a: 83 35 09 00  	ld	a1, 0(s2)
ffffffc08020296e: 52 85	mv	a0, s4
ffffffc080202970: 0d 46	li	a2, 3
ffffffc080202972: 23 38 c4 f2  	sd	a2, -208(s0)

ffffffc080202976 <.LBB40_36>:
ffffffc080202976: 17 16 00 00  	auipc	a2, 1
ffffffc08020297a: 13 06 a6 10  	addi	a2, a2, 266
ffffffc08020297e: 23 3c c4 f2  	sd	a2, -200(s0)
ffffffc080202982: a1 46	li	a3, 8
ffffffc080202984: 23 30 d4 f4  	sd	a3, -192(s0)

ffffffc080202988 <.LBB40_37>:
ffffffc080202988: 17 17 00 00  	auipc	a4, 1
ffffffc08020298c: 13 07 87 0e  	addi	a4, a4, 232
ffffffc080202990: 23 34 e4 f4  	sd	a4, -184(s0)
ffffffc080202994: 05 47	li	a4, 1
ffffffc080202996: 23 38 e4 f4  	sd	a4, -176(s0)
ffffffc08020299a: 23 3c 04 f4  	sd	zero, -168(s0)
ffffffc08020299e: 23 34 44 f7  	sd	s4, -152(s0)
ffffffc0802029a2: 23 38 04 f6  	sd	zero, -144(s0)
ffffffc0802029a6: 23 3c 04 f6  	sd	zero, -136(s0)
ffffffc0802029aa: 23 30 c4 f8  	sd	a2, -128(s0)
ffffffc0802029ae: 23 34 d4 f8  	sd	a3, -120(s0)
ffffffc0802029b2: 23 38 04 f8  	sd	zero, -112(s0)

ffffffc0802029b6 <.LBB40_38>:
ffffffc0802029b6: 17 16 00 00  	auipc	a2, 1
ffffffc0802029ba: 13 06 26 0d  	addi	a2, a2, 210
ffffffc0802029be: 23 3c c4 f8  	sd	a2, -104(s0)
ffffffc0802029c2: 6d 46	li	a2, 27
ffffffc0802029c4: 23 30 c4 fa  	sd	a2, -96(s0)
ffffffc0802029c8: 75 46	li	a2, 29
ffffffc0802029ca: 06 16	slli	a2, a2, 33
ffffffc0802029cc: 05 06	addi	a2, a2, 1
ffffffc0802029ce: 23 34 c4 fa  	sd	a2, -88(s0)
ffffffc0802029d2: 90 75	ld	a2, 40(a1)
ffffffc0802029d4: 93 05 04 f3  	addi	a1, s0, -208
ffffffc0802029d8: 02 96	jalr	a2
ffffffc0802029da: ae 70	ld	ra, 232(sp)
ffffffc0802029dc: 0e 74	ld	s0, 224(sp)
ffffffc0802029de: ee 64	ld	s1, 216(sp)
ffffffc0802029e0: 4e 69	ld	s2, 208(sp)
ffffffc0802029e2: ae 69	ld	s3, 200(sp)
ffffffc0802029e4: 0e 6a	ld	s4, 192(sp)
ffffffc0802029e6: ea 7a	ld	s5, 184(sp)
ffffffc0802029e8: 4a 7b	ld	s6, 176(sp)
ffffffc0802029ea: aa 7b	ld	s7, 168(sp)
ffffffc0802029ec: 6d 61	addi	sp, sp, 240
ffffffc0802029ee: 82 80	ret

ffffffc0802029f0 <.LBB40_39>:
ffffffc0802029f0: 17 15 00 00  	auipc	a0, 1
ffffffc0802029f4: 13 05 85 d2  	addi	a0, a0, -728

ffffffc0802029f8 <.LBB40_40>:
ffffffc0802029f8: 17 16 00 00  	auipc	a2, 1
ffffffc0802029fc: 13 06 06 d5  	addi	a2, a2, -688

ffffffc080202a00 <.LBB40_41>:
ffffffc080202a00: 97 16 00 00  	auipc	a3, 1
ffffffc080202a04: 93 86 86 d8  	addi	a3, a3, -632
ffffffc080202a08: 91 a0	j	0xffffffc080202a4c <.LBB40_44+0x8>
ffffffc080202a0a: 63 95 a5 02  	bne	a1, a0, 0xffffffc080202a34 <.LBB40_42>
ffffffc080202a0e: 0f 00 30 03  	fence	rw, rw
ffffffc080202a12: 83 35 0b 00  	ld	a1, 0(s6)
ffffffc080202a16: 05 45	li	a0, 1
ffffffc080202a18: 0f 00 30 02  	fence	r, rw
ffffffc080202a1c: 63 9c a5 00  	bne	a1, a0, 0xffffffc080202a34 <.LBB40_42>
ffffffc080202a20: 0f 00 00 01  	fence	w, 0
ffffffc080202a24: 0f 00 30 03  	fence	rw, rw
ffffffc080202a28: 83 35 0b 00  	ld	a1, 0(s6)
ffffffc080202a2c: 0f 00 30 02  	fence	r, rw
ffffffc080202a30: e3 88 a5 fe  	beq	a1, a0, 0xffffffc080202a20 <.LBB40_41+0x20>

ffffffc080202a34 <.LBB40_42>:
ffffffc080202a34: 17 15 00 00  	auipc	a0, 1
ffffffc080202a38: 13 05 45 ce  	addi	a0, a0, -796

ffffffc080202a3c <.LBB40_43>:
ffffffc080202a3c: 17 16 00 00  	auipc	a2, 1
ffffffc080202a40: 13 06 46 c7  	addi	a2, a2, -908

ffffffc080202a44 <.LBB40_44>:
ffffffc080202a44: 97 16 00 00  	auipc	a3, 1
ffffffc080202a48: 93 86 c6 c8  	addi	a3, a3, -884
ffffffc080202a4c: 93 05 04 fb  	addi	a1, s0, -80
ffffffc080202a50: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080202a54: e7 80 60 65  	jalr	1622(ra)
ffffffc080202a58: 00 00	unimp	

ffffffc080202a5a <memset>:
ffffffc080202a5a: 41 11	addi	sp, sp, -16
ffffffc080202a5c: 06 e4	sd	ra, 8(sp)
ffffffc080202a5e: 22 e0	sd	s0, 0(sp)
ffffffc080202a60: 00 08	addi	s0, sp, 16
ffffffc080202a62: a2 60	ld	ra, 8(sp)
ffffffc080202a64: 02 64	ld	s0, 0(sp)
ffffffc080202a66: 41 01	addi	sp, sp, 16
ffffffc080202a68: 17 03 00 00  	auipc	t1, 0
ffffffc080202a6c: 67 00 83 00  	jr	8(t1)

ffffffc080202a70 <compiler_builtins::mem::memset::hc92ef8a82d73d4d9>:
ffffffc080202a70: 41 11	addi	sp, sp, -16
ffffffc080202a72: 06 e4	sd	ra, 8(sp)
ffffffc080202a74: 22 e0	sd	s0, 0(sp)
ffffffc080202a76: 00 08	addi	s0, sp, 16
ffffffc080202a78: bd 46	li	a3, 15
ffffffc080202a7a: 63 f9 c6 04  	bgeu	a3, a2, 0xffffffc080202acc <compiler_builtins::mem::memset::hc92ef8a82d73d4d9+0x5c>
ffffffc080202a7e: bb 06 a0 40  	negw	a3, a0
ffffffc080202a82: 9d 8a	andi	a3, a3, 7
ffffffc080202a84: 33 07 d5 00  	add	a4, a0, a3
ffffffc080202a88: 99 c6	beqz	a3, 0xffffffc080202a96 <compiler_builtins::mem::memset::hc92ef8a82d73d4d9+0x26>
ffffffc080202a8a: aa 87	mv	a5, a0
ffffffc080202a8c: 23 80 b7 00  	sb	a1, 0(a5)
ffffffc080202a90: 85 07	addi	a5, a5, 1
ffffffc080202a92: e3 ed e7 fe  	bltu	a5, a4, 0xffffffc080202a8c <compiler_builtins::mem::memset::hc92ef8a82d73d4d9+0x1c>
ffffffc080202a96: 33 08 d6 40  	sub	a6, a2, a3
ffffffc080202a9a: 93 77 88 ff  	andi	a5, a6, -8
ffffffc080202a9e: b3 06 f7 00  	add	a3, a4, a5
ffffffc080202aa2: 63 51 f0 02  	blez	a5, 0xffffffc080202ac4 <compiler_builtins::mem::memset::hc92ef8a82d73d4d9+0x54>
ffffffc080202aa6: 93 f7 f5 0f  	andi	a5, a1, 255
ffffffc080202aaa: 13 96 87 00  	slli	a2, a5, 8
ffffffc080202aae: 5d 8e	or	a2, a2, a5
ffffffc080202ab0: 93 17 06 01  	slli	a5, a2, 16
ffffffc080202ab4: 5d 8e	or	a2, a2, a5
ffffffc080202ab6: 93 17 06 02  	slli	a5, a2, 32
ffffffc080202aba: d1 8f	or	a5, a5, a2
ffffffc080202abc: 1c e3	sd	a5, 0(a4)
ffffffc080202abe: 21 07	addi	a4, a4, 8
ffffffc080202ac0: e3 6e d7 fe  	bltu	a4, a3, 0xffffffc080202abc <compiler_builtins::mem::memset::hc92ef8a82d73d4d9+0x4c>
ffffffc080202ac4: 13 76 78 00  	andi	a2, a6, 7
ffffffc080202ac8: 01 e6	bnez	a2, 0xffffffc080202ad0 <compiler_builtins::mem::memset::hc92ef8a82d73d4d9+0x60>
ffffffc080202aca: 09 a8	j	0xffffffc080202adc <compiler_builtins::mem::memset::hc92ef8a82d73d4d9+0x6c>
ffffffc080202acc: aa 86	mv	a3, a0
ffffffc080202ace: 19 c6	beqz	a2, 0xffffffc080202adc <compiler_builtins::mem::memset::hc92ef8a82d73d4d9+0x6c>
ffffffc080202ad0: 36 96	add	a2, a2, a3
ffffffc080202ad2: 23 80 b6 00  	sb	a1, 0(a3)
ffffffc080202ad6: 85 06	addi	a3, a3, 1
ffffffc080202ad8: e3 ed c6 fe  	bltu	a3, a2, 0xffffffc080202ad2 <compiler_builtins::mem::memset::hc92ef8a82d73d4d9+0x62>
ffffffc080202adc: a2 60	ld	ra, 8(sp)
ffffffc080202ade: 02 64	ld	s0, 0(sp)
ffffffc080202ae0: 41 01	addi	sp, sp, 16
ffffffc080202ae2: 82 80	ret

Disassembly of section .plt:

ffffffc080202af0 <.plt>:
ffffffc080202af0: 97 23 00 00  	auipc	t2, 2
ffffffc080202af4: 33 03 c3 41  	sub	t1, t1, t3
ffffffc080202af8: 03 be 03 55  	ld	t3, 1360(t2)
ffffffc080202afc: 13 03 43 fd  	addi	t1, t1, -44
ffffffc080202b00: 93 82 03 55  	addi	t0, t2, 1360
ffffffc080202b04: 13 53 13 00  	srli	t1, t1, 1
ffffffc080202b08: 83 b2 82 00  	ld	t0, 8(t0)
ffffffc080202b0c: 67 00 0e 00  	jr	t3
ffffffc080202b10: 17 2e 00 00  	auipc	t3, 2
ffffffc080202b14: 03 3e 0e 54  	ld	t3, 1344(t3)
ffffffc080202b18: 67 03 0e 00  	jalr	t1, t3
ffffffc080202b1c: 13 00 00 00  	nop
ffffffc080202b20: 17 2e 00 00  	auipc	t3, 2
ffffffc080202b24: 03 3e 8e 53  	ld	t3, 1336(t3)
ffffffc080202b28: 67 03 0e 00  	jalr	t1, t3
ffffffc080202b2c: 13 00 00 00  	nop
ffffffc080202b30: 17 2e 00 00  	auipc	t3, 2
ffffffc080202b34: 03 3e 0e 53  	ld	t3, 1328(t3)
ffffffc080202b38: 67 03 0e 00  	jalr	t1, t3
ffffffc080202b3c: 13 00 00 00  	nop
ffffffc080202b40: 17 2e 00 00  	auipc	t3, 2
ffffffc080202b44: 03 3e 8e 52  	ld	t3, 1320(t3)
ffffffc080202b48: 67 03 0e 00  	jalr	t1, t3
ffffffc080202b4c: 13 00 00 00  	nop
ffffffc080202b50: 17 2e 00 00  	auipc	t3, 2
ffffffc080202b54: 03 3e 0e 52  	ld	t3, 1312(t3)
ffffffc080202b58: 67 03 0e 00  	jalr	t1, t3
ffffffc080202b5c: 13 00 00 00  	nop
ffffffc080202b60: 17 2e 00 00  	auipc	t3, 2
ffffffc080202b64: 03 3e 8e 51  	ld	t3, 1304(t3)
ffffffc080202b68: 67 03 0e 00  	jalr	t1, t3
ffffffc080202b6c: 13 00 00 00  	nop
ffffffc080202b70: 17 2e 00 00  	auipc	t3, 2
ffffffc080202b74: 03 3e 0e 51  	ld	t3, 1296(t3)
ffffffc080202b78: 67 03 0e 00  	jalr	t1, t3
ffffffc080202b7c: 13 00 00 00  	nop
ffffffc080202b80: 17 2e 00 00  	auipc	t3, 2
ffffffc080202b84: 03 3e 8e 50  	ld	t3, 1288(t3)
ffffffc080202b88: 67 03 0e 00  	jalr	t1, t3
ffffffc080202b8c: 13 00 00 00  	nop
ffffffc080202b90: 17 2e 00 00  	auipc	t3, 2
ffffffc080202b94: 03 3e 0e 50  	ld	t3, 1280(t3)
ffffffc080202b98: 67 03 0e 00  	jalr	t1, t3
ffffffc080202b9c: 13 00 00 00  	nop
ffffffc080202ba0: 17 2e 00 00  	auipc	t3, 2
ffffffc080202ba4: 03 3e 8e 4f  	ld	t3, 1272(t3)
ffffffc080202ba8: 67 03 0e 00  	jalr	t1, t3
ffffffc080202bac: 13 00 00 00  	nop
ffffffc080202bb0: 17 2e 00 00  	auipc	t3, 2
ffffffc080202bb4: 03 3e 0e 4f  	ld	t3, 1264(t3)
ffffffc080202bb8: 67 03 0e 00  	jalr	t1, t3
ffffffc080202bbc: 13 00 00 00  	nop
ffffffc080202bc0: 17 2e 00 00  	auipc	t3, 2
ffffffc080202bc4: 03 3e 8e 4e  	ld	t3, 1256(t3)
ffffffc080202bc8: 67 03 0e 00  	jalr	t1, t3
ffffffc080202bcc: 13 00 00 00  	nop
ffffffc080202bd0: 17 2e 00 00  	auipc	t3, 2
ffffffc080202bd4: 03 3e 0e 4e  	ld	t3, 1248(t3)
ffffffc080202bd8: 67 03 0e 00  	jalr	t1, t3
ffffffc080202bdc: 13 00 00 00  	nop
ffffffc080202be0: 17 2e 00 00  	auipc	t3, 2
ffffffc080202be4: 03 3e 8e 4d  	ld	t3, 1240(t3)
ffffffc080202be8: 67 03 0e 00  	jalr	t1, t3
ffffffc080202bec: 13 00 00 00  	nop
ffffffc080202bf0: 17 2e 00 00  	auipc	t3, 2
ffffffc080202bf4: 03 3e 0e 4d  	ld	t3, 1232(t3)
ffffffc080202bf8: 67 03 0e 00  	jalr	t1, t3
ffffffc080202bfc: 13 00 00 00  	nop
ffffffc080202c00: 17 2e 00 00  	auipc	t3, 2
ffffffc080202c04: 03 3e 8e 4c  	ld	t3, 1224(t3)
ffffffc080202c08: 67 03 0e 00  	jalr	t1, t3
ffffffc080202c0c: 13 00 00 00  	nop
ffffffc080202c10: 17 2e 00 00  	auipc	t3, 2
ffffffc080202c14: 03 3e 0e 4c  	ld	t3, 1216(t3)
ffffffc080202c18: 67 03 0e 00  	jalr	t1, t3
ffffffc080202c1c: 13 00 00 00  	nop
ffffffc080202c20: 17 2e 00 00  	auipc	t3, 2
ffffffc080202c24: 03 3e 8e 4b  	ld	t3, 1208(t3)
ffffffc080202c28: 67 03 0e 00  	jalr	t1, t3
ffffffc080202c2c: 13 00 00 00  	nop
ffffffc080202c30: 17 2e 00 00  	auipc	t3, 2
ffffffc080202c34: 03 3e 0e 4b  	ld	t3, 1200(t3)
ffffffc080202c38: 67 03 0e 00  	jalr	t1, t3
ffffffc080202c3c: 13 00 00 00  	nop
