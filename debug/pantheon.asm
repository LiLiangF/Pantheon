
/home/kawaii/WorkSpace/Pantheon/kernel-qemu:	file format elf64-littleriscv

Disassembly of section .text:

ffffffc080200000 <stext>:
ffffffc080200000: 2a 82	mv	tp, a0

ffffffc080200002 <.Lpcrel_hi0>:
ffffffc080200002: 17 91 00 00  	auipc	sp, 9
ffffffc080200006: 13 01 e1 ff  	addi	sp, sp, -2
ffffffc08020000a: 41 65	lui	a0, 16
ffffffc08020000c: 93 05 12 00  	addi	a1, tp, 1
ffffffc080200010: 33 05 b5 02  	mul	a0, a0, a1
ffffffc080200014: 2a 91	add	sp, sp, a0

ffffffc080200016 <.Lpcrel_hi1>:
ffffffc080200016: 97 72 00 00  	auipc	t0, 7
ffffffc08020001a: 93 82 a2 fe  	addi	t0, t0, -22
ffffffc08020001e: 93 d2 c2 00  	srli	t0, t0, 12
ffffffc080200022: 7d 53	li	t1, -1
ffffffc080200024: 7e 13	slli	t1, t1, 63
ffffffc080200026: b3 e2 62 00  	or	t0, t0, t1
ffffffc08020002a: 73 90 02 18  	csrw	satp, t0
ffffffc08020002e: 73 00 00 12  	sfence.vma
ffffffc080200032: 97 10 00 00  	auipc	ra, 1
ffffffc080200036: e7 80 e0 fc  	jalr	-50(ra)
		...
ffffffc080200ffe: 00 00	unimp	

ffffffc080201000 <strampoline>:
ffffffc080201000: 41 11	addi	sp, sp, -16
ffffffc080201002: 06 e4	sd	ra, 8(sp)
ffffffc080201004: 22 e0	sd	s0, 0(sp)
ffffffc080201006: 00 08	addi	s0, sp, 16
ffffffc080201008: 7d 55	li	a0, -1
ffffffc08020100a: 1a 15	slli	a0, a0, 38
ffffffc08020100c: 2a 91	add	sp, sp, a0

ffffffc08020100e <.Lpcrel_hi2>:
ffffffc08020100e: 97 02 00 00  	auipc	t0, 0
ffffffc080201012: 93 82 42 01  	addi	t0, t0, 20
ffffffc080201016: aa 92	add	t0, t0, a0
ffffffc080201018: 82 82	jr	t0
ffffffc08020101a: a2 60	ld	ra, 8(sp)
ffffffc08020101c: 02 64	ld	s0, 0(sp)
ffffffc08020101e: 41 01	addi	sp, sp, 16
ffffffc080201020: 82 80	ret

ffffffc080201022 <rust_main>:
ffffffc080201022: 11 71	addi	sp, sp, -256
ffffffc080201024: 86 fd	sd	ra, 248(sp)
ffffffc080201026: a2 f9	sd	s0, 240(sp)
ffffffc080201028: a6 f5	sd	s1, 232(sp)
ffffffc08020102a: ca f1	sd	s2, 224(sp)
ffffffc08020102c: ce ed	sd	s3, 216(sp)
ffffffc08020102e: d2 e9	sd	s4, 208(sp)
ffffffc080201030: d6 e5	sd	s5, 200(sp)
ffffffc080201032: da e1	sd	s6, 192(sp)
ffffffc080201034: 5e fd	sd	s7, 184(sp)
ffffffc080201036: 62 f9	sd	s8, 176(sp)
ffffffc080201038: 00 02	addi	s0, sp, 256

ffffffc08020103a <.LBB1_65>:
ffffffc08020103a: 17 85 02 00  	auipc	a0, 40
ffffffc08020103e: 13 05 65 fc  	addi	a0, a0, -58

ffffffc080201042 <.LBB1_66>:
ffffffc080201042: 17 9b 12 00  	auipc	s6, 297
ffffffc080201046: 13 0b eb fb  	addi	s6, s6, -66
ffffffc08020104a: 33 06 ab 40  	sub	a2, s6, a0
ffffffc08020104e: 11 c6	beqz	a2, 0xffffffc08020105a <.LBB1_67>
ffffffc080201050: 81 45	li	a1, 0
ffffffc080201052: 97 30 00 00  	auipc	ra, 3
ffffffc080201056: e7 80 20 f2  	jalr	-222(ra)

ffffffc08020105a <.LBB1_67>:
ffffffc08020105a: 97 89 12 00  	auipc	s3, 296
ffffffc08020105e: 93 89 69 0c  	addi	s3, s3, 198
ffffffc080201062: 85 46	li	a3, 1
ffffffc080201064: 2f b5 09 16  	lr.d.aqrl	a0, (s3)
ffffffc080201068: 01 e5	bnez	a0, 0xffffffc080201070 <.LBB1_67+0x16>
ffffffc08020106a: af b5 d9 1e  	sc.d.aqrl	a1, a3, (s3)
ffffffc08020106e: fd f9	bnez	a1, 0xffffffc080201064 <.LBB1_67+0xa>
ffffffc080201070: 63 10 05 5e  	bnez	a0, 0xffffffc080201650 <.LBB1_108+0xa>

ffffffc080201074 <.LBB1_68>:
ffffffc080201074: 17 79 00 00  	auipc	s2, 7
ffffffc080201078: 13 09 49 04  	addi	s2, s2, 68

ffffffc08020107c <.LBB1_69>:
ffffffc08020107c: 17 55 00 00  	auipc	a0, 5
ffffffc080201080: 13 05 45 d2  	addi	a0, a0, -732
ffffffc080201084: 23 30 a9 00  	sd	a0, 0(s2)
ffffffc080201088: 0f 00 10 03  	fence	rw, w
ffffffc08020108c: 09 45	li	a0, 2
ffffffc08020108e: 23 b0 a9 00  	sd	a0, 0(s3)

ffffffc080201092 <.LBB1_70>:
ffffffc080201092: 17 8a 12 00  	auipc	s4, 296
ffffffc080201096: 13 0a 6a 09  	addi	s4, s4, 150
ffffffc08020109a: 0d 45	li	a0, 3
ffffffc08020109c: 23 30 aa 00  	sd	a0, 0(s4)

ffffffc0802010a0 <.LBB1_71>:
ffffffc0802010a0: 97 85 12 00  	auipc	a1, 296
ffffffc0802010a4: 93 85 05 f6  	addi	a1, a1, -160
ffffffc0802010a8: 13 f5 c5 ff  	andi	a0, a1, -4
ffffffc0802010ac: 13 06 f0 0f  	li	a2, 255
ffffffc0802010b0: 2f 27 05 14  	lr.w.aq	a4, (a0)
ffffffc0802010b4: b3 77 c7 00  	and	a5, a4, a2
ffffffc0802010b8: 81 eb	bnez	a5, 0xffffffc0802010c8 <.LBB1_71+0x28>
ffffffc0802010ba: b3 47 d7 00  	xor	a5, a4, a3
ffffffc0802010be: f1 8f	and	a5, a5, a2
ffffffc0802010c0: b9 8f	xor	a5, a5, a4
ffffffc0802010c2: af 27 f5 18  	sc.w	a5, a5, (a0)
ffffffc0802010c6: ed f7	bnez	a5, 0xffffffc0802010b0 <.LBB1_71+0x10>
ffffffc0802010c8: 93 76 f7 0f  	andi	a3, a4, 255
ffffffc0802010cc: 9d c6	beqz	a3, 0xffffffc0802010fa <.LBB1_72>
ffffffc0802010ce: 85 46	li	a3, 1
ffffffc0802010d0: 19 a0	j	0xffffffc0802010d6 <.LBB1_71+0x36>
ffffffc0802010d2: 0f 00 00 01  	fence	w, 0
ffffffc0802010d6: 03 87 05 00  	lb	a4, 0(a1)
ffffffc0802010da: 65 ff	bnez	a4, 0xffffffc0802010d2 <.LBB1_71+0x32>
ffffffc0802010dc: 2f 27 05 14  	lr.w.aq	a4, (a0)
ffffffc0802010e0: b3 77 c7 00  	and	a5, a4, a2
ffffffc0802010e4: 81 eb	bnez	a5, 0xffffffc0802010f4 <.LBB1_71+0x54>
ffffffc0802010e6: b3 47 d7 00  	xor	a5, a4, a3
ffffffc0802010ea: f1 8f	and	a5, a5, a2
ffffffc0802010ec: b9 8f	xor	a5, a5, a4
ffffffc0802010ee: af 27 f5 18  	sc.w	a5, a5, (a0)
ffffffc0802010f2: ed f7	bnez	a5, 0xffffffc0802010dc <.LBB1_71+0x3c>
ffffffc0802010f4: 13 77 f7 0f  	andi	a4, a4, 255
ffffffc0802010f8: 79 ff	bnez	a4, 0xffffffc0802010d6 <.LBB1_71+0x36>

ffffffc0802010fa <.LBB1_72>:
ffffffc0802010fa: 17 85 02 00  	auipc	a0, 40
ffffffc0802010fe: 13 05 65 f0  	addi	a0, a0, -250
ffffffc080201102: 37 06 10 00  	lui	a2, 256
ffffffc080201106: 2a 96	add	a2, a2, a0
ffffffc080201108: 93 76 86 ff  	andi	a3, a2, -8
ffffffc08020110c: 13 06 75 00  	addi	a2, a0, 7
ffffffc080201110: 61 9a	andi	a2, a2, -8
ffffffc080201112: 63 e7 c6 58  	bltu	a3, a2, 0xffffffc0802016a0 <.LBB1_112>
ffffffc080201116: 13 07 86 00  	addi	a4, a2, 8
ffffffc08020111a: 63 f4 e6 00  	bgeu	a3, a4, 0xffffffc080201122 <.LBB1_72+0x28>
ffffffc08020111e: 81 46	li	a3, 0
ffffffc080201120: 11 a2	j	0xffffffc080201224 <.LBB1_76+0xd4>
ffffffc080201122: 81 46	li	a3, 0
ffffffc080201124: 37 07 10 00  	lui	a4, 256
ffffffc080201128: 3a 95	add	a0, a0, a4
ffffffc08020112a: 93 7e 85 ff  	andi	t4, a0, -8

ffffffc08020112e <.LBB1_73>:
ffffffc08020112e: 17 75 00 00  	auipc	a0, 7
ffffffc080201132: 13 05 25 ed  	addi	a0, a0, -302
ffffffc080201136: 03 38 05 00  	ld	a6, 0(a0)

ffffffc08020113a <.LBB1_74>:
ffffffc08020113a: 17 75 00 00  	auipc	a0, 7
ffffffc08020113e: 13 05 e5 ec  	addi	a0, a0, -306
ffffffc080201142: 04 61	ld	s1, 0(a0)

ffffffc080201144 <.LBB1_75>:
ffffffc080201144: 17 75 00 00  	auipc	a0, 7
ffffffc080201148: 13 05 c5 ec  	addi	a0, a0, -308
ffffffc08020114c: 83 38 05 00  	ld	a7, 0(a0)

ffffffc080201150 <.LBB1_76>:
ffffffc080201150: 17 75 00 00  	auipc	a0, 7
ffffffc080201154: 13 05 85 ec  	addi	a0, a0, -312
ffffffc080201158: 03 3e 05 00  	ld	t3, 0(a0)
ffffffc08020115c: 93 02 f0 03  	li	t0, 63
ffffffc080201160: 05 43	li	t1, 1
ffffffc080201162: fd 43	li	t2, 31
ffffffc080201164: 33 85 ce 40  	sub	a0, t4, a2
ffffffc080201168: 21 c9	beqz	a0, 0xffffffc0802011b8 <.LBB1_76+0x68>
ffffffc08020116a: 93 57 15 00  	srli	a5, a0, 1
ffffffc08020116e: 5d 8d	or	a0, a0, a5
ffffffc080201170: 93 57 25 00  	srli	a5, a0, 2
ffffffc080201174: 5d 8d	or	a0, a0, a5
ffffffc080201176: 93 57 45 00  	srli	a5, a0, 4
ffffffc08020117a: 5d 8d	or	a0, a0, a5
ffffffc08020117c: 93 57 85 00  	srli	a5, a0, 8
ffffffc080201180: 5d 8d	or	a0, a0, a5
ffffffc080201182: 93 57 05 01  	srli	a5, a0, 16
ffffffc080201186: 5d 8d	or	a0, a0, a5
ffffffc080201188: 93 57 05 02  	srli	a5, a0, 32
ffffffc08020118c: 5d 8d	or	a0, a0, a5
ffffffc08020118e: 13 45 f5 ff  	not	a0, a0
ffffffc080201192: 93 57 15 00  	srli	a5, a0, 1
ffffffc080201196: b3 f7 07 01  	and	a5, a5, a6
ffffffc08020119a: 1d 8d	sub	a0, a0, a5
ffffffc08020119c: b3 77 95 00  	and	a5, a0, s1
ffffffc0802011a0: 09 81	srli	a0, a0, 2
ffffffc0802011a2: 65 8d	and	a0, a0, s1
ffffffc0802011a4: 3e 95	add	a0, a0, a5
ffffffc0802011a6: 93 57 45 00  	srli	a5, a0, 4
ffffffc0802011aa: 3e 95	add	a0, a0, a5
ffffffc0802011ac: 33 75 15 01  	and	a0, a0, a7
ffffffc0802011b0: 33 05 c5 03  	mul	a0, a0, t3
ffffffc0802011b4: 61 91	srli	a0, a0, 56
ffffffc0802011b6: 19 a0	j	0xffffffc0802011bc <.LBB1_76+0x6c>
ffffffc0802011b8: 13 05 00 04  	li	a0, 64
ffffffc0802011bc: b3 07 c0 40  	neg	a5, a2
ffffffc0802011c0: f1 8f	and	a5, a5, a2
ffffffc0802011c2: 33 85 a2 40  	sub	a0, t0, a0
ffffffc0802011c6: 33 15 a3 00  	sll	a0, t1, a0
ffffffc0802011ca: 63 e3 a7 00  	bltu	a5, a0, 0xffffffc0802011d0 <.LBB1_76+0x80>
ffffffc0802011ce: aa 87	mv	a5, a0
ffffffc0802011d0: 9d cb	beqz	a5, 0xffffffc080201206 <.LBB1_76+0xb6>
ffffffc0802011d2: 13 85 f7 ff  	addi	a0, a5, -1
ffffffc0802011d6: 13 c7 f7 ff  	not	a4, a5
ffffffc0802011da: 79 8d	and	a0, a0, a4
ffffffc0802011dc: 13 57 15 00  	srli	a4, a0, 1
ffffffc0802011e0: 33 77 07 01  	and	a4, a4, a6
ffffffc0802011e4: 19 8d	sub	a0, a0, a4
ffffffc0802011e6: 33 77 95 00  	and	a4, a0, s1
ffffffc0802011ea: 09 81	srli	a0, a0, 2
ffffffc0802011ec: 65 8d	and	a0, a0, s1
ffffffc0802011ee: 3a 95	add	a0, a0, a4
ffffffc0802011f0: 13 57 45 00  	srli	a4, a0, 4
ffffffc0802011f4: 3a 95	add	a0, a0, a4
ffffffc0802011f6: 33 75 15 01  	and	a0, a0, a7
ffffffc0802011fa: 33 05 c5 03  	mul	a0, a0, t3
ffffffc0802011fe: 61 91	srli	a0, a0, 56
ffffffc080201200: 63 f7 a3 00  	bgeu	t2, a0, 0xffffffc08020120e <.LBB1_76+0xbe>
ffffffc080201204: 21 a1	j	0xffffffc08020160c <.LBB1_105>
ffffffc080201206: 13 05 00 04  	li	a0, 64
ffffffc08020120a: 63 e1 a3 40  	bltu	t2, a0, 0xffffffc08020160c <.LBB1_105>
ffffffc08020120e: 0e 05	slli	a0, a0, 3
ffffffc080201210: 2e 95	add	a0, a0, a1
ffffffc080201212: 18 65	ld	a4, 8(a0)
ffffffc080201214: 18 e2	sd	a4, 0(a2)
ffffffc080201216: 10 e5	sd	a2, 8(a0)
ffffffc080201218: 3e 96	add	a2, a2, a5
ffffffc08020121a: 13 05 86 00  	addi	a0, a2, 8
ffffffc08020121e: be 96	add	a3, a3, a5
ffffffc080201220: e3 f2 ae f4  	bgeu	t4, a0, 0xffffffc080201164 <.LBB1_76+0x14>
ffffffc080201224: 03 b5 85 11  	ld	a0, 280(a1)
ffffffc080201228: 36 95	add	a0, a0, a3
ffffffc08020122a: 23 bc a5 10  	sd	a0, 280(a1)
ffffffc08020122e: 0f 00 10 03  	fence	rw, w
ffffffc080201232: 23 80 05 00  	sb	zero, 0(a1)
ffffffc080201236: 83 35 0a 00  	ld	a1, 0(s4)
ffffffc08020123a: 09 45	li	a0, 2
ffffffc08020123c: 63 7e b5 08  	bgeu	a0, a1, 0xffffffc0802012d8 <.LBB1_82+0x26>
ffffffc080201240: 83 b5 09 00  	ld	a1, 0(s3)
ffffffc080201244: 0f 00 30 02  	fence	r, rw

ffffffc080201248 <.LBB1_77>:
ffffffc080201248: 17 56 00 00  	auipc	a2, 5
ffffffc08020124c: 13 06 06 c8  	addi	a2, a2, -896
ffffffc080201250: 63 8b a5 00  	beq	a1, a0, 0xffffffc080201266 <.LBB1_79+0xa>

ffffffc080201254 <.LBB1_78>:
ffffffc080201254: 97 55 00 00  	auipc	a1, 5
ffffffc080201258: 93 85 c5 c8  	addi	a1, a1, -884

ffffffc08020125c <.LBB1_79>:
ffffffc08020125c: 17 55 00 00  	auipc	a0, 5
ffffffc080201260: 13 05 45 d3  	addi	a0, a0, -716
ffffffc080201264: 21 a0	j	0xffffffc08020126c <.LBB1_79+0x10>
ffffffc080201266: 83 35 09 00  	ld	a1, 0(s2)
ffffffc08020126a: 32 85	mv	a0, a2
ffffffc08020126c: 8d 46	li	a3, 3
ffffffc08020126e: 23 34 d4 f2  	sd	a3, -216(s0)

ffffffc080201272 <.LBB1_80>:
ffffffc080201272: 97 46 00 00  	auipc	a3, 4
ffffffc080201276: 93 86 e6 f8  	addi	a3, a3, -114
ffffffc08020127a: 23 38 d4 f2  	sd	a3, -208(s0)
ffffffc08020127e: 21 47	li	a4, 8
ffffffc080201280: 23 3c e4 f2  	sd	a4, -200(s0)

ffffffc080201284 <.LBB1_81>:
ffffffc080201284: 97 47 00 00  	auipc	a5, 4
ffffffc080201288: 93 87 47 fb  	addi	a5, a5, -76
ffffffc08020128c: 23 30 f4 f4  	sd	a5, -192(s0)
ffffffc080201290: 85 47	li	a5, 1
ffffffc080201292: 23 34 f4 f4  	sd	a5, -184(s0)
ffffffc080201296: 23 38 04 f4  	sd	zero, -176(s0)
ffffffc08020129a: 23 30 c4 f6  	sd	a2, -160(s0)
ffffffc08020129e: 23 34 04 f6  	sd	zero, -152(s0)
ffffffc0802012a2: 23 38 04 f6  	sd	zero, -144(s0)
ffffffc0802012a6: 23 3c d4 f6  	sd	a3, -136(s0)
ffffffc0802012aa: 23 30 e4 f8  	sd	a4, -128(s0)
ffffffc0802012ae: 23 34 04 f8  	sd	zero, -120(s0)

ffffffc0802012b2 <.LBB1_82>:
ffffffc0802012b2: 17 46 00 00  	auipc	a2, 4
ffffffc0802012b6: 13 06 66 f5  	addi	a2, a2, -170
ffffffc0802012ba: 23 38 c4 f8  	sd	a2, -112(s0)
ffffffc0802012be: 6d 46	li	a2, 27
ffffffc0802012c0: 23 3c c4 f8  	sd	a2, -104(s0)
ffffffc0802012c4: 13 06 b0 04  	li	a2, 75
ffffffc0802012c8: 02 16	slli	a2, a2, 32
ffffffc0802012ca: 05 06	addi	a2, a2, 1
ffffffc0802012cc: 23 30 c4 fa  	sd	a2, -96(s0)
ffffffc0802012d0: 90 75	ld	a2, 40(a1)
ffffffc0802012d2: 93 05 84 f2  	addi	a1, s0, -216
ffffffc0802012d6: 02 96	jalr	a2
ffffffc0802012d8: 11 45	li	a0, 4
ffffffc0802012da: 91 45	li	a1, 4
ffffffc0802012dc: 97 00 00 00  	auipc	ra, 0
ffffffc0802012e0: e7 80 a0 42  	jalr	1066(ra)
ffffffc0802012e4: 63 0c 05 3c  	beqz	a0, 0xffffffc0802016bc <.LBB1_113+0x14>

ffffffc0802012e8 <.LBB1_83>:
ffffffc0802012e8: 97 8b 00 00  	auipc	s7, 8
ffffffc0802012ec: 93 8b 8b d1  	addi	s7, s7, -744
ffffffc0802012f0: b3 35 75 01  	sltu	a1, a0, s7
ffffffc0802012f4: 33 36 65 01  	sltu	a2, a0, s6
ffffffc0802012f8: 13 46 16 00  	xori	a2, a2, 1
ffffffc0802012fc: d1 8d	or	a1, a1, a2
ffffffc0802012fe: 15 46	li	a2, 5
ffffffc080201300: 10 c1	sw	a2, 0(a0)
ffffffc080201302: 63 94 05 3c  	bnez	a1, 0xffffffc0802016ca <.LBB1_114>

ffffffc080201306 <.LBB1_84>:
ffffffc080201306: 97 5a 00 00  	auipc	s5, 5
ffffffc08020130a: 93 8a 2a bc  	addi	s5, s5, -1086
ffffffc08020130e: 91 45	li	a1, 4
ffffffc080201310: 11 46	li	a2, 4
ffffffc080201312: 97 00 00 00  	auipc	ra, 0
ffffffc080201316: e7 80 c0 3f  	jalr	1020(ra)
ffffffc08020131a: 81 45	li	a1, 0
ffffffc08020131c: 81 44	li	s1, 0
ffffffc08020131e: 21 45	li	a0, 8
ffffffc080201320: 23 34 a4 f0  	sd	a0, -248(s0)
ffffffc080201324: 23 38 04 f0  	sd	zero, -240(s0)
ffffffc080201328: 23 3c 04 f0  	sd	zero, -232(s0)
ffffffc08020132c: 13 0c 40 1f  	li	s8, 500
ffffffc080201330: 39 a8	j	0xffffffc08020134e <.LBB1_84+0x48>
ffffffc080201332: 8e 05	slli	a1, a1, 3
ffffffc080201334: aa 95	add	a1, a1, a0
ffffffc080201336: 84 e1	sd	s1, 0(a1)
ffffffc080201338: 83 36 84 f1  	ld	a3, -232(s0)
ffffffc08020133c: 13 86 14 00  	addi	a2, s1, 1
ffffffc080201340: 93 85 16 00  	addi	a1, a3, 1
ffffffc080201344: 23 3c b4 f0  	sd	a1, -232(s0)
ffffffc080201348: b2 84	mv	s1, a2
ffffffc08020134a: 63 01 86 03  	beq	a2, s8, 0xffffffc08020136c <.LBB1_84+0x66>
ffffffc08020134e: 03 36 04 f1  	ld	a2, -240(s0)
ffffffc080201352: e3 90 c5 fe  	bne	a1, a2, 0xffffffc080201332 <.LBB1_84+0x2c>
ffffffc080201356: 13 05 84 f0  	addi	a0, s0, -248
ffffffc08020135a: 97 30 00 00  	auipc	ra, 3
ffffffc08020135e: e7 80 80 89  	jalr	-1896(ra)
ffffffc080201362: 83 35 84 f1  	ld	a1, -232(s0)
ffffffc080201366: 03 35 84 f0  	ld	a0, -248(s0)
ffffffc08020136a: e1 b7	j	0xffffffc080201332 <.LBB1_84+0x2c>
ffffffc08020136c: 81 45	li	a1, 0
ffffffc08020136e: 01 46	li	a2, 0
ffffffc080201370: 03 35 84 f0  	ld	a0, -248(s0)
ffffffc080201374: 8e 06	slli	a3, a3, 3
ffffffc080201376: 13 87 86 00  	addi	a4, a3, 8
ffffffc08020137a: 93 07 40 1f  	li	a5, 500
ffffffc08020137e: 63 0d b7 00  	beq	a4, a1, 0xffffffc080201398 <.LBB1_84+0x92>
ffffffc080201382: b3 06 b5 00  	add	a3, a0, a1
ffffffc080201386: 23 30 c4 f2  	sd	a2, -224(s0)
ffffffc08020138a: 84 62	ld	s1, 0(a3)
ffffffc08020138c: 63 19 96 28  	bne	a2, s1, 0xffffffc08020161e <.LBB1_105+0x12>
ffffffc080201390: 05 06	addi	a2, a2, 1
ffffffc080201392: a1 05	addi	a1, a1, 8
ffffffc080201394: e3 15 f6 fe  	bne	a2, a5, 0xffffffc08020137e <.LBB1_84+0x78>
ffffffc080201398: b3 35 75 01  	sltu	a1, a0, s7
ffffffc08020139c: 93 c5 15 00  	xori	a1, a1, 1
ffffffc0802013a0: 33 36 65 01  	sltu	a2, a0, s6
ffffffc0802013a4: f1 8d	and	a1, a1, a2
ffffffc0802013a6: 63 81 05 34  	beqz	a1, 0xffffffc0802016e8 <.LBB1_116>
ffffffc0802013aa: 83 35 04 f1  	ld	a1, -240(s0)
ffffffc0802013ae: 99 c5	beqz	a1, 0xffffffc0802013bc <.LBB1_84+0xb6>
ffffffc0802013b0: 8e 05	slli	a1, a1, 3
ffffffc0802013b2: 21 46	li	a2, 8
ffffffc0802013b4: 97 00 00 00  	auipc	ra, 0
ffffffc0802013b8: e7 80 a0 35  	jalr	858(ra)
ffffffc0802013bc: 03 35 0a 00  	ld	a0, 0(s4)
ffffffc0802013c0: 8d 45	li	a1, 3
ffffffc0802013c2: 63 6f b5 08  	bltu	a0, a1, 0xffffffc080201460 <.LBB1_91>
ffffffc0802013c6: 03 b5 09 00  	ld	a0, 0(s3)
ffffffc0802013ca: 0f 00 30 02  	fence	r, rw
ffffffc0802013ce: 89 45	li	a1, 2

ffffffc0802013d0 <.LBB1_85>:
ffffffc0802013d0: 17 56 00 00  	auipc	a2, 5
ffffffc0802013d4: 13 06 86 af  	addi	a2, a2, -1288
ffffffc0802013d8: 63 0b b5 00  	beq	a0, a1, 0xffffffc0802013ee <.LBB1_87+0xa>

ffffffc0802013dc <.LBB1_86>:
ffffffc0802013dc: 97 55 00 00  	auipc	a1, 5
ffffffc0802013e0: 93 85 45 b0  	addi	a1, a1, -1276

ffffffc0802013e4 <.LBB1_87>:
ffffffc0802013e4: 17 55 00 00  	auipc	a0, 5
ffffffc0802013e8: 13 05 c5 ba  	addi	a0, a0, -1108
ffffffc0802013ec: 21 a0	j	0xffffffc0802013f4 <.LBB1_87+0x10>
ffffffc0802013ee: 83 35 09 00  	ld	a1, 0(s2)
ffffffc0802013f2: 32 85	mv	a0, a2
ffffffc0802013f4: 8d 46	li	a3, 3
ffffffc0802013f6: 23 34 d4 f2  	sd	a3, -216(s0)

ffffffc0802013fa <.LBB1_88>:
ffffffc0802013fa: 97 46 00 00  	auipc	a3, 4
ffffffc0802013fe: 93 86 66 e0  	addi	a3, a3, -506
ffffffc080201402: 23 38 d4 f2  	sd	a3, -208(s0)
ffffffc080201406: 21 47	li	a4, 8
ffffffc080201408: 23 3c e4 f2  	sd	a4, -200(s0)

ffffffc08020140c <.LBB1_89>:
ffffffc08020140c: 97 47 00 00  	auipc	a5, 4
ffffffc080201410: 93 87 47 f2  	addi	a5, a5, -220
ffffffc080201414: 23 30 f4 f4  	sd	a5, -192(s0)
ffffffc080201418: 85 47	li	a5, 1
ffffffc08020141a: 23 34 f4 f4  	sd	a5, -184(s0)
ffffffc08020141e: 23 38 04 f4  	sd	zero, -176(s0)
ffffffc080201422: 23 30 c4 f6  	sd	a2, -160(s0)
ffffffc080201426: 23 34 04 f6  	sd	zero, -152(s0)
ffffffc08020142a: 23 38 04 f6  	sd	zero, -144(s0)
ffffffc08020142e: 23 3c d4 f6  	sd	a3, -136(s0)
ffffffc080201432: 23 30 e4 f8  	sd	a4, -128(s0)
ffffffc080201436: 23 34 04 f8  	sd	zero, -120(s0)

ffffffc08020143a <.LBB1_90>:
ffffffc08020143a: 17 46 00 00  	auipc	a2, 4
ffffffc08020143e: 13 06 e6 dc  	addi	a2, a2, -562
ffffffc080201442: 23 38 c4 f8  	sd	a2, -112(s0)
ffffffc080201446: 6d 46	li	a2, 27
ffffffc080201448: 23 3c c4 f8  	sd	a2, -104(s0)
ffffffc08020144c: 13 06 10 03  	li	a2, 49
ffffffc080201450: 06 16	slli	a2, a2, 33
ffffffc080201452: 05 06	addi	a2, a2, 1
ffffffc080201454: 23 30 c4 fa  	sd	a2, -96(s0)
ffffffc080201458: 90 75	ld	a2, 40(a1)
ffffffc08020145a: 93 05 84 f2  	addi	a1, s0, -216
ffffffc08020145e: 02 96	jalr	a2

ffffffc080201460 <.LBB1_91>:
ffffffc080201460: 17 45 00 00  	auipc	a0, 4
ffffffc080201464: 13 05 85 d0  	addi	a0, a0, -760
ffffffc080201468: 23 34 a4 f0  	sd	a0, -248(s0)

ffffffc08020146c <.LBB1_92>:
ffffffc08020146c: 17 15 00 00  	auipc	a0, 1
ffffffc080201470: 13 05 65 76  	addi	a0, a0, 1894
ffffffc080201474: 23 38 a4 f0  	sd	a0, -240(s0)
ffffffc080201478: 13 0b 84 fa  	addi	s6, s0, -88
ffffffc08020147c: 23 30 64 f3  	sd	s6, -224(s0)

ffffffc080201480 <.LBB1_93>:
ffffffc080201480: 17 45 00 00  	auipc	a0, 4
ffffffc080201484: 13 05 05 b8  	addi	a0, a0, -1152
ffffffc080201488: 23 34 a4 f2  	sd	a0, -216(s0)
ffffffc08020148c: 09 45	li	a0, 2
ffffffc08020148e: 23 38 a4 f2  	sd	a0, -208(s0)
ffffffc080201492: 23 3c 04 f2  	sd	zero, -200(s0)
ffffffc080201496: 13 05 84 f0  	addi	a0, s0, -248
ffffffc08020149a: 23 34 a4 f4  	sd	a0, -184(s0)
ffffffc08020149e: 85 44	li	s1, 1
ffffffc0802014a0: 23 38 94 f4  	sd	s1, -176(s0)

ffffffc0802014a4 <.LBB1_94>:
ffffffc0802014a4: 97 55 00 00  	auipc	a1, 5
ffffffc0802014a8: 93 85 c5 96  	addi	a1, a1, -1684
ffffffc0802014ac: 13 05 04 f2  	addi	a0, s0, -224
ffffffc0802014b0: 13 06 84 f2  	addi	a2, s0, -216
ffffffc0802014b4: 97 10 00 00  	auipc	ra, 1
ffffffc0802014b8: e7 80 e0 e8  	jalr	-370(ra)
ffffffc0802014bc: 63 1d 05 16  	bnez	a0, 0xffffffc080201636 <.LBB1_106>
ffffffc0802014c0: 23 34 64 f1  	sd	s6, -248(s0)

ffffffc0802014c4 <.LBB1_95>:
ffffffc0802014c4: 17 45 00 00  	auipc	a0, 4
ffffffc0802014c8: 13 05 c5 cc  	addi	a0, a0, -820
ffffffc0802014cc: 23 34 a4 f2  	sd	a0, -216(s0)
ffffffc0802014d0: 23 38 94 f2  	sd	s1, -208(s0)
ffffffc0802014d4: 23 3c 04 f2  	sd	zero, -200(s0)
ffffffc0802014d8: 23 34 54 f5  	sd	s5, -184(s0)
ffffffc0802014dc: 23 38 04 f4  	sd	zero, -176(s0)

ffffffc0802014e0 <.LBB1_96>:
ffffffc0802014e0: 97 55 00 00  	auipc	a1, 5
ffffffc0802014e4: 93 85 05 93  	addi	a1, a1, -1744
ffffffc0802014e8: 13 05 84 f0  	addi	a0, s0, -248
ffffffc0802014ec: 13 06 84 f2  	addi	a2, s0, -216
ffffffc0802014f0: 13 0b 84 f0  	addi	s6, s0, -248
ffffffc0802014f4: 97 10 00 00  	auipc	ra, 1
ffffffc0802014f8: e7 80 e0 e4  	jalr	-434(ra)
ffffffc0802014fc: 63 1d 05 12  	bnez	a0, 0xffffffc080201636 <.LBB1_106>
ffffffc080201500: 12 85	mv	a0, tp
ffffffc080201502: 23 30 a4 f0  	sd	a0, -256(s0)
ffffffc080201506: 13 05 04 f0  	addi	a0, s0, -256
ffffffc08020150a: 23 34 a4 f0  	sd	a0, -248(s0)

ffffffc08020150e <.LBB1_97>:
ffffffc08020150e: 17 15 00 00  	auipc	a0, 1
ffffffc080201512: 13 05 05 b0  	addi	a0, a0, -1280
ffffffc080201516: 23 38 a4 f0  	sd	a0, -240(s0)
ffffffc08020151a: 13 05 84 fa  	addi	a0, s0, -88
ffffffc08020151e: 23 30 a4 f2  	sd	a0, -224(s0)

ffffffc080201522 <.LBB1_98>:
ffffffc080201522: 17 45 00 00  	auipc	a0, 4
ffffffc080201526: 13 05 65 ca  	addi	a0, a0, -858
ffffffc08020152a: 23 34 a4 f2  	sd	a0, -216(s0)
ffffffc08020152e: 89 44	li	s1, 2
ffffffc080201530: 23 38 94 f2  	sd	s1, -208(s0)
ffffffc080201534: 23 3c 04 f2  	sd	zero, -200(s0)
ffffffc080201538: 23 34 64 f5  	sd	s6, -184(s0)
ffffffc08020153c: 05 45	li	a0, 1
ffffffc08020153e: 23 38 a4 f4  	sd	a0, -176(s0)

ffffffc080201542 <.LBB1_99>:
ffffffc080201542: 97 55 00 00  	auipc	a1, 5
ffffffc080201546: 93 85 e5 8c  	addi	a1, a1, -1842
ffffffc08020154a: 13 05 04 f2  	addi	a0, s0, -224
ffffffc08020154e: 13 06 84 f2  	addi	a2, s0, -216
ffffffc080201552: 97 10 00 00  	auipc	ra, 1
ffffffc080201556: e7 80 00 df  	jalr	-528(ra)
ffffffc08020155a: 71 ed	bnez	a0, 0xffffffc080201636 <.LBB1_106>
ffffffc08020155c: 03 35 0a 00  	ld	a0, 0(s4)
ffffffc080201560: 63 fa a4 08  	bgeu	s1, a0, 0xffffffc0802015f4 <.LBB1_104+0x24>
ffffffc080201564: 03 b5 09 00  	ld	a0, 0(s3)
ffffffc080201568: 89 45	li	a1, 2
ffffffc08020156a: 0f 00 30 02  	fence	r, rw
ffffffc08020156e: 63 0b b5 00  	beq	a0, a1, 0xffffffc080201584 <.LBB1_101+0xa>

ffffffc080201572 <.LBB1_100>:
ffffffc080201572: 97 55 00 00  	auipc	a1, 5
ffffffc080201576: 93 85 e5 96  	addi	a1, a1, -1682

ffffffc08020157a <.LBB1_101>:
ffffffc08020157a: 17 55 00 00  	auipc	a0, 5
ffffffc08020157e: 13 05 65 a1  	addi	a0, a0, -1514
ffffffc080201582: 21 a0	j	0xffffffc08020158a <.LBB1_101+0x10>
ffffffc080201584: 83 35 09 00  	ld	a1, 0(s2)
ffffffc080201588: 56 85	mv	a0, s5
ffffffc08020158a: 0d 46	li	a2, 3
ffffffc08020158c: 23 34 c4 f2  	sd	a2, -216(s0)

ffffffc080201590 <.LBB1_102>:
ffffffc080201590: 17 46 00 00  	auipc	a2, 4
ffffffc080201594: 13 06 06 c7  	addi	a2, a2, -912
ffffffc080201598: 23 38 c4 f2  	sd	a2, -208(s0)
ffffffc08020159c: a1 46	li	a3, 8
ffffffc08020159e: 23 3c d4 f2  	sd	a3, -200(s0)

ffffffc0802015a2 <.LBB1_103>:
ffffffc0802015a2: 17 47 00 00  	auipc	a4, 4
ffffffc0802015a6: 13 07 e7 c4  	addi	a4, a4, -946
ffffffc0802015aa: 23 30 e4 f4  	sd	a4, -192(s0)
ffffffc0802015ae: 05 47	li	a4, 1
ffffffc0802015b0: 23 34 e4 f4  	sd	a4, -184(s0)
ffffffc0802015b4: 23 38 04 f4  	sd	zero, -176(s0)
ffffffc0802015b8: 23 30 54 f7  	sd	s5, -160(s0)
ffffffc0802015bc: 23 34 04 f6  	sd	zero, -152(s0)
ffffffc0802015c0: 23 38 04 f6  	sd	zero, -144(s0)
ffffffc0802015c4: 23 3c c4 f6  	sd	a2, -136(s0)
ffffffc0802015c8: 23 30 d4 f8  	sd	a3, -128(s0)
ffffffc0802015cc: 23 34 04 f8  	sd	zero, -120(s0)

ffffffc0802015d0 <.LBB1_104>:
ffffffc0802015d0: 17 46 00 00  	auipc	a2, 4
ffffffc0802015d4: 13 06 86 c3  	addi	a2, a2, -968
ffffffc0802015d8: 23 38 c4 f8  	sd	a2, -112(s0)
ffffffc0802015dc: 6d 46	li	a2, 27
ffffffc0802015de: 23 3c c4 f8  	sd	a2, -104(s0)
ffffffc0802015e2: 45 46	li	a2, 17
ffffffc0802015e4: 0a 16	slli	a2, a2, 34
ffffffc0802015e6: 05 06	addi	a2, a2, 1
ffffffc0802015e8: 23 30 c4 fa  	sd	a2, -96(s0)
ffffffc0802015ec: 90 75	ld	a2, 40(a1)
ffffffc0802015ee: 93 05 84 f2  	addi	a1, s0, -216
ffffffc0802015f2: 02 96	jalr	a2
ffffffc0802015f4: ee 70	ld	ra, 248(sp)
ffffffc0802015f6: 4e 74	ld	s0, 240(sp)
ffffffc0802015f8: ae 74	ld	s1, 232(sp)
ffffffc0802015fa: 0e 79	ld	s2, 224(sp)
ffffffc0802015fc: ee 69	ld	s3, 216(sp)
ffffffc0802015fe: 4e 6a	ld	s4, 208(sp)
ffffffc080201600: ae 6a	ld	s5, 200(sp)
ffffffc080201602: 0e 6b	ld	s6, 192(sp)
ffffffc080201604: ea 7b	ld	s7, 184(sp)
ffffffc080201606: 4a 7c	ld	s8, 176(sp)
ffffffc080201608: 11 61	addi	sp, sp, 256
ffffffc08020160a: 82 80	ret

ffffffc08020160c <.LBB1_105>:
ffffffc08020160c: 97 45 00 00  	auipc	a1, 4
ffffffc080201610: 93 85 45 3d  	addi	a1, a1, 980
ffffffc080201614: 97 10 00 00  	auipc	ra, 1
ffffffc080201618: e7 80 e0 61  	jalr	1566(ra)
ffffffc08020161c: 00 00	unimp	
ffffffc08020161e: 23 34 04 f2  	sd	zero, -216(s0)
ffffffc080201622: 93 05 04 f2  	addi	a1, s0, -224
ffffffc080201626: 13 06 84 f2  	addi	a2, s0, -216
ffffffc08020162a: 36 85	mv	a0, a3
ffffffc08020162c: 97 20 00 00  	auipc	ra, 2
ffffffc080201630: e7 80 00 6f  	jalr	1776(ra)
ffffffc080201634: 00 00	unimp	

ffffffc080201636 <.LBB1_106>:
ffffffc080201636: 17 55 00 00  	auipc	a0, 5
ffffffc08020163a: 13 05 a5 80  	addi	a0, a0, -2038

ffffffc08020163e <.LBB1_107>:
ffffffc08020163e: 17 56 00 00  	auipc	a2, 5
ffffffc080201642: 13 06 26 83  	addi	a2, a2, -1998

ffffffc080201646 <.LBB1_108>:
ffffffc080201646: 97 56 00 00  	auipc	a3, 5
ffffffc08020164a: 93 86 a6 86  	addi	a3, a3, -1942
ffffffc08020164e: 91 a0	j	0xffffffc080201692 <.LBB1_111+0x8>
ffffffc080201650: 63 15 d5 02  	bne	a0, a3, 0xffffffc08020167a <.LBB1_109>
ffffffc080201654: 0f 00 30 03  	fence	rw, rw
ffffffc080201658: 83 b5 09 00  	ld	a1, 0(s3)
ffffffc08020165c: 05 45	li	a0, 1
ffffffc08020165e: 0f 00 30 02  	fence	r, rw
ffffffc080201662: 63 9c a5 00  	bne	a1, a0, 0xffffffc08020167a <.LBB1_109>
ffffffc080201666: 0f 00 00 01  	fence	w, 0
ffffffc08020166a: 0f 00 30 03  	fence	rw, rw
ffffffc08020166e: 83 b5 09 00  	ld	a1, 0(s3)
ffffffc080201672: 0f 00 30 02  	fence	r, rw
ffffffc080201676: e3 88 a5 fe  	beq	a1, a0, 0xffffffc080201666 <.LBB1_108+0x20>

ffffffc08020167a <.LBB1_109>:
ffffffc08020167a: 17 45 00 00  	auipc	a0, 4
ffffffc08020167e: 13 05 65 7c  	addi	a0, a0, 1990

ffffffc080201682 <.LBB1_110>:
ffffffc080201682: 17 46 00 00  	auipc	a2, 4
ffffffc080201686: 13 06 66 75  	addi	a2, a2, 1878

ffffffc08020168a <.LBB1_111>:
ffffffc08020168a: 97 46 00 00  	auipc	a3, 4
ffffffc08020168e: 93 86 e6 76  	addi	a3, a3, 1902
ffffffc080201692: 93 05 84 fa  	addi	a1, s0, -88
ffffffc080201696: 97 10 00 00  	auipc	ra, 1
ffffffc08020169a: e7 80 c0 76  	jalr	1900(ra)
ffffffc08020169e: 00 00	unimp	

ffffffc0802016a0 <.LBB1_112>:
ffffffc0802016a0: 17 45 00 00  	auipc	a0, 4
ffffffc0802016a4: 13 05 05 2a  	addi	a0, a0, 672

ffffffc0802016a8 <.LBB1_113>:
ffffffc0802016a8: 17 46 00 00  	auipc	a2, 4
ffffffc0802016ac: 13 06 06 32  	addi	a2, a2, 800
ffffffc0802016b0: f9 45	li	a1, 30
ffffffc0802016b2: 97 10 00 00  	auipc	ra, 1
ffffffc0802016b6: e7 80 e0 53  	jalr	1342(ra)
ffffffc0802016ba: 00 00	unimp	
ffffffc0802016bc: 11 45	li	a0, 4
ffffffc0802016be: 91 45	li	a1, 4
ffffffc0802016c0: 97 00 00 00  	auipc	ra, 0
ffffffc0802016c4: e7 80 c0 0a  	jalr	172(ra)
ffffffc0802016c8: 00 00	unimp	

ffffffc0802016ca <.LBB1_114>:
ffffffc0802016ca: 17 45 00 00  	auipc	a0, 4
ffffffc0802016ce: 13 05 e5 b7  	addi	a0, a0, -1154

ffffffc0802016d2 <.LBB1_115>:
ffffffc0802016d2: 17 46 00 00  	auipc	a2, 4
ffffffc0802016d6: 13 06 e6 bb  	addi	a2, a2, -1090
ffffffc0802016da: 93 05 80 04  	li	a1, 72
ffffffc0802016de: 97 10 00 00  	auipc	ra, 1
ffffffc0802016e2: e7 80 20 51  	jalr	1298(ra)
ffffffc0802016e6: 00 00	unimp	

ffffffc0802016e8 <.LBB1_116>:
ffffffc0802016e8: 17 45 00 00  	auipc	a0, 4
ffffffc0802016ec: 13 05 85 bd  	addi	a0, a0, -1064

ffffffc0802016f0 <.LBB1_117>:
ffffffc0802016f0: 17 46 00 00  	auipc	a2, 4
ffffffc0802016f4: 13 06 06 c1  	addi	a2, a2, -1008
ffffffc0802016f8: 93 05 c0 03  	li	a1, 60
ffffffc0802016fc: 97 10 00 00  	auipc	ra, 1
ffffffc080201700: e7 80 40 4f  	jalr	1268(ra)
ffffffc080201704: 00 00	unimp	

ffffffc080201706 <__rust_alloc>:
ffffffc080201706: 17 23 00 00  	auipc	t1, 2
ffffffc08020170a: 67 00 23 8b  	jr	-1870(t1)

ffffffc08020170e <__rust_dealloc>:
ffffffc08020170e: 17 23 00 00  	auipc	t1, 2
ffffffc080201712: 67 00 43 93  	jr	-1740(t1)

ffffffc080201716 <__rust_realloc>:
ffffffc080201716: 17 23 00 00  	auipc	t1, 2
ffffffc08020171a: 67 00 a3 9b  	jr	-1606(t1)

ffffffc08020171e <__rust_alloc_error_handler>:
ffffffc08020171e: 97 20 00 00  	auipc	ra, 2
ffffffc080201722: e7 80 00 82  	jalr	-2016(ra)
ffffffc080201726: 00 00	unimp	

ffffffc080201728 <alloc::raw_vec::capacity_overflow::h022c3ec82e229eab>:
ffffffc080201728: 39 71	addi	sp, sp, -64
ffffffc08020172a: 06 fc	sd	ra, 56(sp)
ffffffc08020172c: 22 f8	sd	s0, 48(sp)
ffffffc08020172e: 80 00	addi	s0, sp, 64

ffffffc080201730 <.LBB6_1>:
ffffffc080201730: 17 45 00 00  	auipc	a0, 4
ffffffc080201734: 13 05 05 ca  	addi	a0, a0, -864
ffffffc080201738: 23 30 a4 fc  	sd	a0, -64(s0)
ffffffc08020173c: 05 45	li	a0, 1
ffffffc08020173e: 23 34 a4 fc  	sd	a0, -56(s0)
ffffffc080201742: 23 38 04 fc  	sd	zero, -48(s0)

ffffffc080201746 <.LBB6_2>:
ffffffc080201746: 17 45 00 00  	auipc	a0, 4
ffffffc08020174a: 13 05 25 78  	addi	a0, a0, 1922
ffffffc08020174e: 23 30 a4 fe  	sd	a0, -32(s0)
ffffffc080201752: 23 34 04 fe  	sd	zero, -24(s0)

ffffffc080201756 <.LBB6_3>:
ffffffc080201756: 97 45 00 00  	auipc	a1, 4
ffffffc08020175a: 93 85 a5 c8  	addi	a1, a1, -886
ffffffc08020175e: 13 05 04 fc  	addi	a0, s0, -64
ffffffc080201762: 97 10 00 00  	auipc	ra, 1
ffffffc080201766: e7 80 40 53  	jalr	1332(ra)
ffffffc08020176a: 00 00	unimp	

ffffffc08020176c <alloc::alloc::handle_alloc_error::h0dadce3b390e1b27>:
ffffffc08020176c: 41 11	addi	sp, sp, -16
ffffffc08020176e: 06 e4	sd	ra, 8(sp)
ffffffc080201770: 22 e0	sd	s0, 0(sp)
ffffffc080201772: 00 08	addi	s0, sp, 16
ffffffc080201774: 97 00 00 00  	auipc	ra, 0
ffffffc080201778: e7 80 a0 00  	jalr	10(ra)
ffffffc08020177c: 00 00	unimp	

ffffffc08020177e <alloc::alloc::handle_alloc_error::rt_error::h68e78178659d1d0d>:
ffffffc08020177e: 41 11	addi	sp, sp, -16
ffffffc080201780: 06 e4	sd	ra, 8(sp)
ffffffc080201782: 22 e0	sd	s0, 0(sp)
ffffffc080201784: 00 08	addi	s0, sp, 16
ffffffc080201786: 97 00 00 00  	auipc	ra, 0
ffffffc08020178a: e7 80 80 f9  	jalr	-104(ra)
ffffffc08020178e: 00 00	unimp	
ffffffc080201790: 15 71	addi	sp, sp, -224
ffffffc080201792: 86 ed	sd	ra, 216(sp)
ffffffc080201794: a2 e9	sd	s0, 208(sp)
ffffffc080201796: a6 e5	sd	s1, 200(sp)
ffffffc080201798: ca e1	sd	s2, 192(sp)
ffffffc08020179a: 4e fd	sd	s3, 184(sp)
ffffffc08020179c: 52 f9	sd	s4, 176(sp)
ffffffc08020179e: 56 f5	sd	s5, 168(sp)
ffffffc0802017a0: 5a f1	sd	s6, 160(sp)
ffffffc0802017a2: 5e ed	sd	s7, 152(sp)
ffffffc0802017a4: 62 e9	sd	s8, 144(sp)
ffffffc0802017a6: 66 e5	sd	s9, 136(sp)
ffffffc0802017a8: 6a e1	sd	s10, 128(sp)
ffffffc0802017aa: ee fc	sd	s11, 120(sp)
ffffffc0802017ac: 80 11	addi	s0, sp, 224
ffffffc0802017ae: 32 8c	mv	s8, a2
ffffffc0802017b0: ae 84	mv	s1, a1
ffffffc0802017b2: 01 4d	li	s10, 0
ffffffc0802017b4: 23 34 04 f4  	sd	zero, -184(s0)
ffffffc0802017b8: 01 49	li	s2, 0
ffffffc0802017ba: 81 49	li	s3, 0

ffffffc0802017bc <.LBB9_42>:
ffffffc0802017bc: 97 75 00 00  	auipc	a1, 7
ffffffc0802017c0: 93 85 45 86  	addi	a1, a1, -1948
ffffffc0802017c4: 03 bb 05 00  	ld	s6, 0(a1)

ffffffc0802017c8 <.LBB9_43>:
ffffffc0802017c8: 97 75 00 00  	auipc	a1, 7
ffffffc0802017cc: 93 85 05 86  	addi	a1, a1, -1952
ffffffc0802017d0: 83 bb 05 00  	ld	s7, 0(a1)

ffffffc0802017d4 <.LBB9_44>:
ffffffc0802017d4: 97 75 00 00  	auipc	a1, 7
ffffffc0802017d8: 93 85 c5 85  	addi	a1, a1, -1956
ffffffc0802017dc: 83 bc 05 00  	ld	s9, 0(a1)
ffffffc0802017e0: 23 38 04 f4  	sd	zero, -176(s0)
ffffffc0802017e4: 23 3c c4 f4  	sd	a2, -168(s0)
ffffffc0802017e8: 23 30 94 f6  	sd	s1, -160(s0)
ffffffc0802017ec: 23 34 c4 f6  	sd	a2, -152(s0)
ffffffc0802017f0: 23 38 04 f6  	sd	zero, -144(s0)
ffffffc0802017f4: 23 3c c4 f6  	sd	a2, -136(s0)
ffffffc0802017f8: 85 45	li	a1, 1
ffffffc0802017fa: 23 30 b4 f8  	sd	a1, -128(s0)
ffffffc0802017fe: 95 45	li	a1, 5
ffffffc080201800: 86 15	slli	a1, a1, 33
ffffffc080201802: a9 05	addi	a1, a1, 10
ffffffc080201804: 23 34 b4 f8  	sd	a1, -120(s0)
ffffffc080201808: 0c 69	ld	a1, 16(a0)
ffffffc08020180a: 23 30 b4 f4  	sd	a1, -192(s0)
ffffffc08020180e: 0c 61	ld	a1, 0(a0)
ffffffc080201810: 23 3c b4 f2  	sd	a1, -200(s0)
ffffffc080201814: 08 65	ld	a0, 8(a0)
ffffffc080201816: 23 38 a4 f2  	sd	a0, -208(s0)

ffffffc08020181a <.LBB9_45>:
ffffffc08020181a: 17 45 00 00  	auipc	a0, 4
ffffffc08020181e: 13 05 05 d4  	addi	a0, a0, -704
ffffffc080201822: 23 34 a4 f2  	sd	a0, -216(s0)
ffffffc080201826: 29 4a	li	s4, 10
ffffffc080201828: 2d a0	j	0xffffffc080201852 <.LBB9_45+0x38>
ffffffc08020182a: 33 05 b6 00  	add	a0, a2, a1
ffffffc08020182e: 03 45 f5 ff  	lbu	a0, -1(a0)
ffffffc080201832: 59 15	addi	a0, a0, -10
ffffffc080201834: 13 35 15 00  	seqz	a0, a0
ffffffc080201838: 83 36 04 f4  	ld	a3, -192(s0)
ffffffc08020183c: 23 80 a6 00  	sb	a0, 0(a3)
ffffffc080201840: 03 35 04 f3  	ld	a0, -208(s0)
ffffffc080201844: 14 6d	ld	a3, 24(a0)
ffffffc080201846: 03 35 84 f3  	ld	a0, -200(s0)
ffffffc08020184a: 82 96	jalr	a3
ffffffc08020184c: 6e 8d	mv	s10, s11
ffffffc08020184e: 63 13 05 14  	bnez	a0, 0xffffffc080201994 <.LBB9_45+0x17a>
ffffffc080201852: 13 f5 f9 0f  	andi	a0, s3, 255
ffffffc080201856: 63 1d 05 12  	bnez	a0, 0xffffffc080201990 <.LBB9_45+0x176>
ffffffc08020185a: 63 75 2c 01  	bgeu	s8, s2, 0xffffffc080201864 <.LBB9_45+0x4a>
ffffffc08020185e: d5 a0	j	0xffffffc080201942 <.LBB9_45+0x128>
ffffffc080201860: 63 61 2c 0f  	bltu	s8, s2, 0xffffffc080201942 <.LBB9_45+0x128>
ffffffc080201864: b3 05 2c 41  	sub	a1, s8, s2
ffffffc080201868: 33 86 24 01  	add	a2, s1, s2
ffffffc08020186c: 41 45	li	a0, 16
ffffffc08020186e: 63 ff a5 00  	bgeu	a1, a0, 0xffffffc08020188c <.LBB9_45+0x72>
ffffffc080201872: 63 07 89 0d  	beq	s2, s8, 0xffffffc080201940 <.LBB9_45+0x126>
ffffffc080201876: 81 46	li	a3, 0
ffffffc080201878: 33 05 d6 00  	add	a0, a2, a3
ffffffc08020187c: 03 45 05 00  	lbu	a0, 0(a0)
ffffffc080201880: 63 0b 45 09  	beq	a0, s4, 0xffffffc080201916 <.LBB9_45+0xfc>
ffffffc080201884: 85 06	addi	a3, a3, 1
ffffffc080201886: e3 99 d5 fe  	bne	a1, a3, 0xffffffc080201878 <.LBB9_45+0x5e>
ffffffc08020188a: 5d a8	j	0xffffffc080201940 <.LBB9_45+0x126>
ffffffc08020188c: 13 05 76 00  	addi	a0, a2, 7
ffffffc080201890: 61 99	andi	a0, a0, -8
ffffffc080201892: 63 1e c5 04  	bne	a0, a2, 0xffffffc0802018ee <.LBB9_45+0xd4>
ffffffc080201896: 01 45	li	a0, 0
ffffffc080201898: 93 86 05 ff  	addi	a3, a1, -16
ffffffc08020189c: 26 88	mv	a6, s1
ffffffc08020189e: 33 07 a6 00  	add	a4, a2, a0
ffffffc0802018a2: 1c 63	ld	a5, 0(a4)
ffffffc0802018a4: 93 c4 f7 ff  	not	s1, a5
ffffffc0802018a8: b3 c7 97 01  	xor	a5, a5, s9
ffffffc0802018ac: da 97	add	a5, a5, s6
ffffffc0802018ae: b3 f4 74 01  	and	s1, s1, s7
ffffffc0802018b2: e5 8f	and	a5, a5, s1
ffffffc0802018b4: 91 ef	bnez	a5, 0xffffffc0802018d0 <.LBB9_45+0xb6>
ffffffc0802018b6: 18 67	ld	a4, 8(a4)
ffffffc0802018b8: 93 47 f7 ff  	not	a5, a4
ffffffc0802018bc: 33 47 97 01  	xor	a4, a4, s9
ffffffc0802018c0: 5a 97	add	a4, a4, s6
ffffffc0802018c2: b3 f7 77 01  	and	a5, a5, s7
ffffffc0802018c6: 7d 8f	and	a4, a4, a5
ffffffc0802018c8: 01 e7	bnez	a4, 0xffffffc0802018d0 <.LBB9_45+0xb6>
ffffffc0802018ca: 41 05	addi	a0, a0, 16
ffffffc0802018cc: e3 f9 a6 fc  	bgeu	a3, a0, 0xffffffc08020189e <.LBB9_45+0x84>
ffffffc0802018d0: 63 e2 a5 0e  	bltu	a1, a0, 0xffffffc0802019b4 <.LBB9_46>
ffffffc0802018d4: c2 84	mv	s1, a6
ffffffc0802018d6: 63 85 a5 06  	beq	a1, a0, 0xffffffc080201940 <.LBB9_45+0x126>
ffffffc0802018da: b3 06 a6 00  	add	a3, a2, a0
ffffffc0802018de: 83 c6 06 00  	lbu	a3, 0(a3)
ffffffc0802018e2: 63 89 46 03  	beq	a3, s4, 0xffffffc080201914 <.LBB9_45+0xfa>
ffffffc0802018e6: 05 05	addi	a0, a0, 1
ffffffc0802018e8: e3 99 a5 fe  	bne	a1, a0, 0xffffffc0802018da <.LBB9_45+0xc0>
ffffffc0802018ec: 91 a8	j	0xffffffc080201940 <.LBB9_45+0x126>
ffffffc0802018ee: 11 8d	sub	a0, a0, a2
ffffffc0802018f0: 63 63 b5 00  	bltu	a0, a1, 0xffffffc0802018f6 <.LBB9_45+0xdc>
ffffffc0802018f4: 2e 85	mv	a0, a1
ffffffc0802018f6: 81 46	li	a3, 0
ffffffc0802018f8: 33 07 d6 00  	add	a4, a2, a3
ffffffc0802018fc: 03 47 07 00  	lbu	a4, 0(a4)
ffffffc080201900: 63 0b 47 01  	beq	a4, s4, 0xffffffc080201916 <.LBB9_45+0xfc>
ffffffc080201904: 85 06	addi	a3, a3, 1
ffffffc080201906: e3 19 d5 fe  	bne	a0, a3, 0xffffffc0802018f8 <.LBB9_45+0xde>
ffffffc08020190a: 93 86 05 ff  	addi	a3, a1, -16
ffffffc08020190e: e3 f7 a6 f8  	bgeu	a3, a0, 0xffffffc08020189c <.LBB9_45+0x82>
ffffffc080201912: d1 b7	j	0xffffffc0802018d6 <.LBB9_45+0xbc>
ffffffc080201914: aa 86	mv	a3, a0
ffffffc080201916: 33 85 26 01  	add	a0, a3, s2
ffffffc08020191a: 13 09 15 00  	addi	s2, a0, 1
ffffffc08020191e: 93 35 19 00  	seqz	a1, s2
ffffffc080201922: 33 36 2c 01  	sltu	a2, s8, s2
ffffffc080201926: d1 8d	or	a1, a1, a2
ffffffc080201928: 85 fd	bnez	a1, 0xffffffc080201860 <.LBB9_45+0x46>
ffffffc08020192a: 26 95	add	a0, a0, s1
ffffffc08020192c: 03 45 05 00  	lbu	a0, 0(a0)
ffffffc080201930: 83 45 c4 f8  	lbu	a1, -116(s0)
ffffffc080201934: e3 16 b5 f2  	bne	a0, a1, 0xffffffc080201860 <.LBB9_45+0x46>
ffffffc080201938: 81 49	li	s3, 0
ffffffc08020193a: ca 8d	mv	s11, s2
ffffffc08020193c: ca 8a	mv	s5, s2
ffffffc08020193e: 15 a0	j	0xffffffc080201962 <.LBB9_45+0x148>
ffffffc080201940: 62 89	mv	s2, s8
ffffffc080201942: 03 45 84 f4  	lbu	a0, -184(s0)
ffffffc080201946: 33 35 a0 00  	snez	a0, a0
ffffffc08020194a: b3 45 8d 01  	xor	a1, s10, s8
ffffffc08020194e: 93 b5 15 00  	seqz	a1, a1
ffffffc080201952: 4d 8d	or	a0, a0, a1
ffffffc080201954: 85 45	li	a1, 1
ffffffc080201956: 23 34 b4 f4  	sd	a1, -184(s0)
ffffffc08020195a: ea 8d	mv	s11, s10
ffffffc08020195c: 85 49	li	s3, 1
ffffffc08020195e: e2 8a	mv	s5, s8
ffffffc080201960: 05 e9	bnez	a0, 0xffffffc080201990 <.LBB9_45+0x176>
ffffffc080201962: 03 35 04 f4  	ld	a0, -192(s0)
ffffffc080201966: 03 45 05 00  	lbu	a0, 0(a0)
ffffffc08020196a: 19 c9	beqz	a0, 0xffffffc080201980 <.LBB9_45+0x166>
ffffffc08020196c: 03 35 04 f3  	ld	a0, -208(s0)
ffffffc080201970: 14 6d	ld	a3, 24(a0)
ffffffc080201972: 11 46	li	a2, 4
ffffffc080201974: 03 35 84 f3  	ld	a0, -200(s0)
ffffffc080201978: 83 35 84 f2  	ld	a1, -216(s0)
ffffffc08020197c: 82 96	jalr	a3
ffffffc08020197e: 19 e9	bnez	a0, 0xffffffc080201994 <.LBB9_45+0x17a>
ffffffc080201980: b3 85 a4 01  	add	a1, s1, s10
ffffffc080201984: 33 86 aa 41  	sub	a2, s5, s10
ffffffc080201988: e3 91 aa eb  	bne	s5, s10, 0xffffffc08020182a <.LBB9_45+0x10>
ffffffc08020198c: 01 45	li	a0, 0
ffffffc08020198e: 6d b5	j	0xffffffc080201838 <.LBB9_45+0x1e>
ffffffc080201990: 01 45	li	a0, 0
ffffffc080201992: 11 a0	j	0xffffffc080201996 <.LBB9_45+0x17c>
ffffffc080201994: 05 45	li	a0, 1
ffffffc080201996: ee 60	ld	ra, 216(sp)
ffffffc080201998: 4e 64	ld	s0, 208(sp)
ffffffc08020199a: ae 64	ld	s1, 200(sp)
ffffffc08020199c: 0e 69	ld	s2, 192(sp)
ffffffc08020199e: ea 79	ld	s3, 184(sp)
ffffffc0802019a0: 4a 7a	ld	s4, 176(sp)
ffffffc0802019a2: aa 7a	ld	s5, 168(sp)
ffffffc0802019a4: 0a 7b	ld	s6, 160(sp)
ffffffc0802019a6: ea 6b	ld	s7, 152(sp)
ffffffc0802019a8: 4a 6c	ld	s8, 144(sp)
ffffffc0802019aa: aa 6c	ld	s9, 136(sp)
ffffffc0802019ac: 0a 6d	ld	s10, 128(sp)
ffffffc0802019ae: e6 7d	ld	s11, 120(sp)
ffffffc0802019b0: 2d 61	addi	sp, sp, 224
ffffffc0802019b2: 82 80	ret

ffffffc0802019b4 <.LBB9_46>:
ffffffc0802019b4: 17 46 00 00  	auipc	a2, 4
ffffffc0802019b8: 13 06 46 c9  	addi	a2, a2, -876
ffffffc0802019bc: 97 10 00 00  	auipc	ra, 1
ffffffc0802019c0: e7 80 c0 83  	jalr	-1988(ra)
ffffffc0802019c4: 00 00	unimp	

ffffffc0802019c6 <core::fmt::builders::DebugStruct::field::h4b63ebd77d9ca677>:
ffffffc0802019c6: 71 71	addi	sp, sp, -176
ffffffc0802019c8: 06 f5	sd	ra, 168(sp)
ffffffc0802019ca: 22 f1	sd	s0, 160(sp)
ffffffc0802019cc: 26 ed	sd	s1, 152(sp)
ffffffc0802019ce: 4a e9	sd	s2, 144(sp)
ffffffc0802019d0: 4e e5	sd	s3, 136(sp)
ffffffc0802019d2: 52 e1	sd	s4, 128(sp)
ffffffc0802019d4: d6 fc	sd	s5, 120(sp)
ffffffc0802019d6: da f8	sd	s6, 112(sp)
ffffffc0802019d8: de f4	sd	s7, 104(sp)
ffffffc0802019da: e2 f0	sd	s8, 96(sp)
ffffffc0802019dc: 00 19	addi	s0, sp, 176
ffffffc0802019de: aa 84	mv	s1, a0
ffffffc0802019e0: 03 45 85 00  	lbu	a0, 8(a0)
ffffffc0802019e4: 05 4c	li	s8, 1
ffffffc0802019e6: 85 4b	li	s7, 1
ffffffc0802019e8: 15 c1	beqz	a0, 0xffffffc080201a0c <core::fmt::builders::DebugStruct::field::h4b63ebd77d9ca677+0x46>
ffffffc0802019ea: 23 84 74 01  	sb	s7, 8(s1)
ffffffc0802019ee: a3 84 84 01  	sb	s8, 9(s1)
ffffffc0802019f2: 26 85	mv	a0, s1
ffffffc0802019f4: aa 70	ld	ra, 168(sp)
ffffffc0802019f6: 0a 74	ld	s0, 160(sp)
ffffffc0802019f8: ea 64	ld	s1, 152(sp)
ffffffc0802019fa: 4a 69	ld	s2, 144(sp)
ffffffc0802019fc: aa 69	ld	s3, 136(sp)
ffffffc0802019fe: 0a 6a	ld	s4, 128(sp)
ffffffc080201a00: e6 7a	ld	s5, 120(sp)
ffffffc080201a02: 46 7b	ld	s6, 112(sp)
ffffffc080201a04: a6 7b	ld	s7, 104(sp)
ffffffc080201a06: 06 7c	ld	s8, 96(sp)
ffffffc080201a08: 4d 61	addi	sp, sp, 176
ffffffc080201a0a: 82 80	ret
ffffffc080201a0c: 3a 89	mv	s2, a4
ffffffc080201a0e: b6 89	mv	s3, a3
ffffffc080201a10: b2 8a	mv	s5, a2
ffffffc080201a12: 2e 8b	mv	s6, a1
ffffffc080201a14: 03 ba 04 00  	ld	s4, 0(s1)
ffffffc080201a18: 03 65 0a 03  	lwu	a0, 48(s4)
ffffffc080201a1c: 83 c5 94 00  	lbu	a1, 9(s1)
ffffffc080201a20: 13 76 45 00  	andi	a2, a0, 4
ffffffc080201a24: 09 ea	bnez	a2, 0xffffffc080201a36 <.LBB10_18+0xa>
ffffffc080201a26: 13 b6 15 00  	seqz	a2, a1
ffffffc080201a2a: e5 c1	beqz	a1, 0xffffffc080201b0a <.LBB10_23>

ffffffc080201a2c <.LBB10_18>:
ffffffc080201a2c: 97 45 00 00  	auipc	a1, 4
ffffffc080201a30: 93 85 35 b4  	addi	a1, a1, -1213
ffffffc080201a34: f9 a8	j	0xffffffc080201b12 <.LBB10_23+0x8>
ffffffc080201a36: 85 e1	bnez	a1, 0xffffffc080201a56 <.LBB10_19+0x14>
ffffffc080201a38: 83 35 8a 02  	ld	a1, 40(s4)
ffffffc080201a3c: 03 35 0a 02  	ld	a0, 32(s4)
ffffffc080201a40: 94 6d	ld	a3, 24(a1)

ffffffc080201a42 <.LBB10_19>:
ffffffc080201a42: 97 45 00 00  	auipc	a1, 4
ffffffc080201a46: 93 85 85 b2  	addi	a1, a1, -1240
ffffffc080201a4a: 0d 46	li	a2, 3
ffffffc080201a4c: 82 96	jalr	a3
ffffffc080201a4e: 85 4b	li	s7, 1
ffffffc080201a50: 49 fd	bnez	a0, 0xffffffc0802019ea <core::fmt::builders::DebugStruct::field::h4b63ebd77d9ca677+0x24>
ffffffc080201a52: 03 25 0a 03  	lw	a0, 48(s4)
ffffffc080201a56: 85 4b	li	s7, 1
ffffffc080201a58: a3 07 74 f7  	sb	s7, -145(s0)
ffffffc080201a5c: 83 35 0a 02  	ld	a1, 32(s4)
ffffffc080201a60: 03 36 8a 02  	ld	a2, 40(s4)
ffffffc080201a64: 23 38 b4 f4  	sd	a1, -176(s0)
ffffffc080201a68: 23 3c c4 f4  	sd	a2, -168(s0)
ffffffc080201a6c: 93 05 f4 f6  	addi	a1, s0, -145
ffffffc080201a70: 23 30 b4 f6  	sd	a1, -160(s0)
ffffffc080201a74: 83 25 4a 03  	lw	a1, 52(s4)
ffffffc080201a78: 03 06 8a 03  	lb	a2, 56(s4)
ffffffc080201a7c: 83 36 0a 00  	ld	a3, 0(s4)
ffffffc080201a80: 03 37 8a 00  	ld	a4, 8(s4)
ffffffc080201a84: 83 37 0a 01  	ld	a5, 16(s4)
ffffffc080201a88: 03 38 8a 01  	ld	a6, 24(s4)
ffffffc080201a8c: 23 20 a4 fa  	sw	a0, -96(s0)
ffffffc080201a90: 23 22 b4 fa  	sw	a1, -92(s0)
ffffffc080201a94: 23 04 c4 fa  	sb	a2, -88(s0)
ffffffc080201a98: 23 38 d4 f6  	sd	a3, -144(s0)
ffffffc080201a9c: 23 3c e4 f6  	sd	a4, -136(s0)
ffffffc080201aa0: 23 30 f4 f8  	sd	a5, -128(s0)
ffffffc080201aa4: 23 34 04 f9  	sd	a6, -120(s0)
ffffffc080201aa8: 13 05 04 f5  	addi	a0, s0, -176
ffffffc080201aac: 23 38 a4 f8  	sd	a0, -112(s0)

ffffffc080201ab0 <.LBB10_20>:
ffffffc080201ab0: 17 45 00 00  	auipc	a0, 4
ffffffc080201ab4: 13 05 05 c4  	addi	a0, a0, -960
ffffffc080201ab8: 23 3c a4 f8  	sd	a0, -104(s0)
ffffffc080201abc: 13 05 04 f5  	addi	a0, s0, -176
ffffffc080201ac0: da 85	mv	a1, s6
ffffffc080201ac2: 56 86	mv	a2, s5
ffffffc080201ac4: 97 00 00 00  	auipc	ra, 0
ffffffc080201ac8: e7 80 c0 cc  	jalr	-820(ra)
ffffffc080201acc: 19 fd	bnez	a0, 0xffffffc0802019ea <core::fmt::builders::DebugStruct::field::h4b63ebd77d9ca677+0x24>

ffffffc080201ace <.LBB10_21>:
ffffffc080201ace: 97 45 00 00  	auipc	a1, 4
ffffffc080201ad2: 93 85 a5 db  	addi	a1, a1, -582
ffffffc080201ad6: 13 05 04 f5  	addi	a0, s0, -176
ffffffc080201ada: 09 46	li	a2, 2
ffffffc080201adc: 97 00 00 00  	auipc	ra, 0
ffffffc080201ae0: e7 80 40 cb  	jalr	-844(ra)
ffffffc080201ae4: 19 f1	bnez	a0, 0xffffffc0802019ea <core::fmt::builders::DebugStruct::field::h4b63ebd77d9ca677+0x24>
ffffffc080201ae6: 93 05 04 f7  	addi	a1, s0, -144
ffffffc080201aea: 4e 85	mv	a0, s3
ffffffc080201aec: 02 99	jalr	s2
ffffffc080201aee: e3 1e 05 ee  	bnez	a0, 0xffffffc0802019ea <core::fmt::builders::DebugStruct::field::h4b63ebd77d9ca677+0x24>
ffffffc080201af2: 83 35 84 f9  	ld	a1, -104(s0)
ffffffc080201af6: 03 35 04 f9  	ld	a0, -112(s0)
ffffffc080201afa: 94 6d	ld	a3, 24(a1)

ffffffc080201afc <.LBB10_22>:
ffffffc080201afc: 97 45 00 00  	auipc	a1, 4
ffffffc080201b00: 93 85 15 a7  	addi	a1, a1, -1423
ffffffc080201b04: 09 46	li	a2, 2
ffffffc080201b06: 82 96	jalr	a3
ffffffc080201b08: a1 a8	j	0xffffffc080201b60 <.LBB10_24+0x18>

ffffffc080201b0a <.LBB10_23>:
ffffffc080201b0a: 97 45 00 00  	auipc	a1, 4
ffffffc080201b0e: 93 85 75 a6  	addi	a1, a1, -1433
ffffffc080201b12: 83 36 8a 02  	ld	a3, 40(s4)
ffffffc080201b16: 03 35 0a 02  	ld	a0, 32(s4)
ffffffc080201b1a: 94 6e	ld	a3, 24(a3)
ffffffc080201b1c: 13 66 26 00  	ori	a2, a2, 2
ffffffc080201b20: 82 96	jalr	a3
ffffffc080201b22: 85 4b	li	s7, 1
ffffffc080201b24: e3 13 05 ec  	bnez	a0, 0xffffffc0802019ea <core::fmt::builders::DebugStruct::field::h4b63ebd77d9ca677+0x24>
ffffffc080201b28: 83 35 8a 02  	ld	a1, 40(s4)
ffffffc080201b2c: 03 35 0a 02  	ld	a0, 32(s4)
ffffffc080201b30: 94 6d	ld	a3, 24(a1)
ffffffc080201b32: da 85	mv	a1, s6
ffffffc080201b34: 56 86	mv	a2, s5
ffffffc080201b36: 82 96	jalr	a3
ffffffc080201b38: 85 4b	li	s7, 1
ffffffc080201b3a: e3 18 05 ea  	bnez	a0, 0xffffffc0802019ea <core::fmt::builders::DebugStruct::field::h4b63ebd77d9ca677+0x24>
ffffffc080201b3e: 83 35 8a 02  	ld	a1, 40(s4)
ffffffc080201b42: 03 35 0a 02  	ld	a0, 32(s4)
ffffffc080201b46: 94 6d	ld	a3, 24(a1)

ffffffc080201b48 <.LBB10_24>:
ffffffc080201b48: 97 45 00 00  	auipc	a1, 4
ffffffc080201b4c: 93 85 05 d4  	addi	a1, a1, -704
ffffffc080201b50: 09 46	li	a2, 2
ffffffc080201b52: 82 96	jalr	a3
ffffffc080201b54: 85 4b	li	s7, 1
ffffffc080201b56: e3 1a 05 e8  	bnez	a0, 0xffffffc0802019ea <core::fmt::builders::DebugStruct::field::h4b63ebd77d9ca677+0x24>
ffffffc080201b5a: 4e 85	mv	a0, s3
ffffffc080201b5c: d2 85	mv	a1, s4
ffffffc080201b5e: 02 99	jalr	s2
ffffffc080201b60: aa 8b	mv	s7, a0
ffffffc080201b62: 61 b5	j	0xffffffc0802019ea <core::fmt::builders::DebugStruct::field::h4b63ebd77d9ca677+0x24>
ffffffc080201b64: 01 11	addi	sp, sp, -32
ffffffc080201b66: 06 ec	sd	ra, 24(sp)
ffffffc080201b68: 22 e8	sd	s0, 16(sp)
ffffffc080201b6a: 00 10	addi	s0, sp, 32
ffffffc080201b6c: 1b 86 05 00  	sext.w	a2, a1
ffffffc080201b70: 93 06 00 08  	li	a3, 128
ffffffc080201b74: 23 26 04 fe  	sw	zero, -20(s0)
ffffffc080201b78: 63 76 d6 00  	bgeu	a2, a3, 0xffffffc080201b84 <.LBB10_24+0x3c>
ffffffc080201b7c: 23 06 b4 fe  	sb	a1, -20(s0)
ffffffc080201b80: 05 46	li	a2, 1
ffffffc080201b82: 51 a8	j	0xffffffc080201c16 <.LBB10_24+0xce>
ffffffc080201b84: 1b d6 b5 00  	srliw	a2, a1, 11
ffffffc080201b88: 19 ee	bnez	a2, 0xffffffc080201ba6 <.LBB10_24+0x5e>
ffffffc080201b8a: 13 d6 65 00  	srli	a2, a1, 6
ffffffc080201b8e: 13 66 06 0c  	ori	a2, a2, 192
ffffffc080201b92: 23 06 c4 fe  	sb	a2, -20(s0)
ffffffc080201b96: 93 f5 f5 03  	andi	a1, a1, 63
ffffffc080201b9a: 93 e5 05 08  	ori	a1, a1, 128
ffffffc080201b9e: a3 06 b4 fe  	sb	a1, -19(s0)
ffffffc080201ba2: 09 46	li	a2, 2
ffffffc080201ba4: 8d a8	j	0xffffffc080201c16 <.LBB10_24+0xce>
ffffffc080201ba6: 1b d6 05 01  	srliw	a2, a1, 16
ffffffc080201baa: 05 ea	bnez	a2, 0xffffffc080201bda <.LBB10_24+0x92>
ffffffc080201bac: 13 96 05 02  	slli	a2, a1, 32
ffffffc080201bb0: 01 92	srli	a2, a2, 32
ffffffc080201bb2: 9b d6 c5 00  	srliw	a3, a1, 12
ffffffc080201bb6: 93 e6 06 0e  	ori	a3, a3, 224
ffffffc080201bba: 23 06 d4 fe  	sb	a3, -20(s0)
ffffffc080201bbe: 52 16	slli	a2, a2, 52
ffffffc080201bc0: 69 92	srli	a2, a2, 58
ffffffc080201bc2: 13 66 06 08  	ori	a2, a2, 128
ffffffc080201bc6: a3 06 c4 fe  	sb	a2, -19(s0)
ffffffc080201bca: 93 f5 f5 03  	andi	a1, a1, 63
ffffffc080201bce: 93 e5 05 08  	ori	a1, a1, 128
ffffffc080201bd2: 23 07 b4 fe  	sb	a1, -18(s0)
ffffffc080201bd6: 0d 46	li	a2, 3
ffffffc080201bd8: 3d a8	j	0xffffffc080201c16 <.LBB10_24+0xce>
ffffffc080201bda: 13 96 05 02  	slli	a2, a1, 32
ffffffc080201bde: 01 92	srli	a2, a2, 32
ffffffc080201be0: 93 16 b6 02  	slli	a3, a2, 43
ffffffc080201be4: f5 92	srli	a3, a3, 61
ffffffc080201be6: 93 e6 06 0f  	ori	a3, a3, 240
ffffffc080201bea: 23 06 d4 fe  	sb	a3, -20(s0)
ffffffc080201bee: 93 16 e6 02  	slli	a3, a2, 46
ffffffc080201bf2: e9 92	srli	a3, a3, 58
ffffffc080201bf4: 93 e6 06 08  	ori	a3, a3, 128
ffffffc080201bf8: a3 06 d4 fe  	sb	a3, -19(s0)
ffffffc080201bfc: 52 16	slli	a2, a2, 52
ffffffc080201bfe: 69 92	srli	a2, a2, 58
ffffffc080201c00: 13 66 06 08  	ori	a2, a2, 128
ffffffc080201c04: 23 07 c4 fe  	sb	a2, -18(s0)
ffffffc080201c08: 93 f5 f5 03  	andi	a1, a1, 63
ffffffc080201c0c: 93 e5 05 08  	ori	a1, a1, 128
ffffffc080201c10: a3 07 b4 fe  	sb	a1, -17(s0)
ffffffc080201c14: 11 46	li	a2, 4
ffffffc080201c16: 93 05 c4 fe  	addi	a1, s0, -20
ffffffc080201c1a: 97 00 00 00  	auipc	ra, 0
ffffffc080201c1e: e7 80 60 b7  	jalr	-1162(ra)
ffffffc080201c22: e2 60	ld	ra, 24(sp)
ffffffc080201c24: 42 64	ld	s0, 16(sp)
ffffffc080201c26: 05 61	addi	sp, sp, 32
ffffffc080201c28: 82 80	ret
ffffffc080201c2a: 5d 71	addi	sp, sp, -80
ffffffc080201c2c: 86 e4	sd	ra, 72(sp)
ffffffc080201c2e: a2 e0	sd	s0, 64(sp)
ffffffc080201c30: 80 08	addi	s0, sp, 80
ffffffc080201c32: 90 75	ld	a2, 40(a1)
ffffffc080201c34: 94 71	ld	a3, 32(a1)
ffffffc080201c36: 23 3c a4 fa  	sd	a0, -72(s0)
ffffffc080201c3a: 23 34 c4 fe  	sd	a2, -24(s0)
ffffffc080201c3e: 23 30 d4 fe  	sd	a3, -32(s0)
ffffffc080201c42: 88 6d	ld	a0, 24(a1)
ffffffc080201c44: 90 69	ld	a2, 16(a1)
ffffffc080201c46: 94 65	ld	a3, 8(a1)
ffffffc080201c48: 8c 61	ld	a1, 0(a1)
ffffffc080201c4a: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc080201c4e: 23 38 c4 fc  	sd	a2, -48(s0)
ffffffc080201c52: 23 34 d4 fc  	sd	a3, -56(s0)
ffffffc080201c56: 23 30 b4 fc  	sd	a1, -64(s0)

ffffffc080201c5a <.LBB12_1>:
ffffffc080201c5a: 97 45 00 00  	auipc	a1, 4
ffffffc080201c5e: 93 85 65 92  	addi	a1, a1, -1754
ffffffc080201c62: 13 05 84 fb  	addi	a0, s0, -72
ffffffc080201c66: 13 06 04 fc  	addi	a2, s0, -64
ffffffc080201c6a: 97 00 00 00  	auipc	ra, 0
ffffffc080201c6e: e7 80 80 6d  	jalr	1752(ra)
ffffffc080201c72: a6 60	ld	ra, 72(sp)
ffffffc080201c74: 06 64	ld	s0, 64(sp)
ffffffc080201c76: 61 61	addi	sp, sp, 80
ffffffc080201c78: 82 80	ret
ffffffc080201c7a: 41 11	addi	sp, sp, -16
ffffffc080201c7c: 06 e4	sd	ra, 8(sp)
ffffffc080201c7e: 22 e0	sd	s0, 0(sp)
ffffffc080201c80: 00 08	addi	s0, sp, 16
ffffffc080201c82: 08 61	ld	a0, 0(a0)
ffffffc080201c84: a2 60	ld	ra, 8(sp)
ffffffc080201c86: 02 64	ld	s0, 0(sp)
ffffffc080201c88: 41 01	addi	sp, sp, 16
ffffffc080201c8a: 17 03 00 00  	auipc	t1, 0
ffffffc080201c8e: 67 00 63 b0  	jr	-1274(t1)
ffffffc080201c92: 01 11	addi	sp, sp, -32
ffffffc080201c94: 06 ec	sd	ra, 24(sp)
ffffffc080201c96: 22 e8	sd	s0, 16(sp)
ffffffc080201c98: 00 10	addi	s0, sp, 32
ffffffc080201c9a: 08 61	ld	a0, 0(a0)
ffffffc080201c9c: 1b 86 05 00  	sext.w	a2, a1
ffffffc080201ca0: 93 06 00 08  	li	a3, 128
ffffffc080201ca4: 23 26 04 fe  	sw	zero, -20(s0)
ffffffc080201ca8: 63 76 d6 00  	bgeu	a2, a3, 0xffffffc080201cb4 <.LBB12_1+0x5a>
ffffffc080201cac: 23 06 b4 fe  	sb	a1, -20(s0)
ffffffc080201cb0: 05 46	li	a2, 1
ffffffc080201cb2: 51 a8	j	0xffffffc080201d46 <.LBB12_1+0xec>
ffffffc080201cb4: 1b d6 b5 00  	srliw	a2, a1, 11
ffffffc080201cb8: 19 ee	bnez	a2, 0xffffffc080201cd6 <.LBB12_1+0x7c>
ffffffc080201cba: 13 d6 65 00  	srli	a2, a1, 6
ffffffc080201cbe: 13 66 06 0c  	ori	a2, a2, 192
ffffffc080201cc2: 23 06 c4 fe  	sb	a2, -20(s0)
ffffffc080201cc6: 93 f5 f5 03  	andi	a1, a1, 63
ffffffc080201cca: 93 e5 05 08  	ori	a1, a1, 128
ffffffc080201cce: a3 06 b4 fe  	sb	a1, -19(s0)
ffffffc080201cd2: 09 46	li	a2, 2
ffffffc080201cd4: 8d a8	j	0xffffffc080201d46 <.LBB12_1+0xec>
ffffffc080201cd6: 1b d6 05 01  	srliw	a2, a1, 16
ffffffc080201cda: 05 ea	bnez	a2, 0xffffffc080201d0a <.LBB12_1+0xb0>
ffffffc080201cdc: 13 96 05 02  	slli	a2, a1, 32
ffffffc080201ce0: 01 92	srli	a2, a2, 32
ffffffc080201ce2: 9b d6 c5 00  	srliw	a3, a1, 12
ffffffc080201ce6: 93 e6 06 0e  	ori	a3, a3, 224
ffffffc080201cea: 23 06 d4 fe  	sb	a3, -20(s0)
ffffffc080201cee: 52 16	slli	a2, a2, 52
ffffffc080201cf0: 69 92	srli	a2, a2, 58
ffffffc080201cf2: 13 66 06 08  	ori	a2, a2, 128
ffffffc080201cf6: a3 06 c4 fe  	sb	a2, -19(s0)
ffffffc080201cfa: 93 f5 f5 03  	andi	a1, a1, 63
ffffffc080201cfe: 93 e5 05 08  	ori	a1, a1, 128
ffffffc080201d02: 23 07 b4 fe  	sb	a1, -18(s0)
ffffffc080201d06: 0d 46	li	a2, 3
ffffffc080201d08: 3d a8	j	0xffffffc080201d46 <.LBB12_1+0xec>
ffffffc080201d0a: 13 96 05 02  	slli	a2, a1, 32
ffffffc080201d0e: 01 92	srli	a2, a2, 32
ffffffc080201d10: 93 16 b6 02  	slli	a3, a2, 43
ffffffc080201d14: f5 92	srli	a3, a3, 61
ffffffc080201d16: 93 e6 06 0f  	ori	a3, a3, 240
ffffffc080201d1a: 23 06 d4 fe  	sb	a3, -20(s0)
ffffffc080201d1e: 93 16 e6 02  	slli	a3, a2, 46
ffffffc080201d22: e9 92	srli	a3, a3, 58
ffffffc080201d24: 93 e6 06 08  	ori	a3, a3, 128
ffffffc080201d28: a3 06 d4 fe  	sb	a3, -19(s0)
ffffffc080201d2c: 52 16	slli	a2, a2, 52
ffffffc080201d2e: 69 92	srli	a2, a2, 58
ffffffc080201d30: 13 66 06 08  	ori	a2, a2, 128
ffffffc080201d34: 23 07 c4 fe  	sb	a2, -18(s0)
ffffffc080201d38: 93 f5 f5 03  	andi	a1, a1, 63
ffffffc080201d3c: 93 e5 05 08  	ori	a1, a1, 128
ffffffc080201d40: a3 07 b4 fe  	sb	a1, -17(s0)
ffffffc080201d44: 11 46	li	a2, 4
ffffffc080201d46: 93 05 c4 fe  	addi	a1, s0, -20
ffffffc080201d4a: 97 00 00 00  	auipc	ra, 0
ffffffc080201d4e: e7 80 60 a4  	jalr	-1466(ra)
ffffffc080201d52: e2 60	ld	ra, 24(sp)
ffffffc080201d54: 42 64	ld	s0, 16(sp)
ffffffc080201d56: 05 61	addi	sp, sp, 32
ffffffc080201d58: 82 80	ret
ffffffc080201d5a: 5d 71	addi	sp, sp, -80
ffffffc080201d5c: 86 e4	sd	ra, 72(sp)
ffffffc080201d5e: a2 e0	sd	s0, 64(sp)
ffffffc080201d60: 80 08	addi	s0, sp, 80
ffffffc080201d62: 08 61	ld	a0, 0(a0)
ffffffc080201d64: 90 75	ld	a2, 40(a1)
ffffffc080201d66: 94 71	ld	a3, 32(a1)
ffffffc080201d68: 23 3c a4 fa  	sd	a0, -72(s0)
ffffffc080201d6c: 23 34 c4 fe  	sd	a2, -24(s0)
ffffffc080201d70: 23 30 d4 fe  	sd	a3, -32(s0)
ffffffc080201d74: 88 6d	ld	a0, 24(a1)
ffffffc080201d76: 90 69	ld	a2, 16(a1)
ffffffc080201d78: 94 65	ld	a3, 8(a1)
ffffffc080201d7a: 8c 61	ld	a1, 0(a1)
ffffffc080201d7c: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc080201d80: 23 38 c4 fc  	sd	a2, -48(s0)
ffffffc080201d84: 23 34 d4 fc  	sd	a3, -56(s0)
ffffffc080201d88: 23 30 b4 fc  	sd	a1, -64(s0)

ffffffc080201d8c <.LBB15_1>:
ffffffc080201d8c: 97 35 00 00  	auipc	a1, 3
ffffffc080201d90: 93 85 45 7f  	addi	a1, a1, 2036
ffffffc080201d94: 13 05 84 fb  	addi	a0, s0, -72
ffffffc080201d98: 13 06 04 fc  	addi	a2, s0, -64
ffffffc080201d9c: 97 00 00 00  	auipc	ra, 0
ffffffc080201da0: e7 80 60 5a  	jalr	1446(ra)
ffffffc080201da4: a6 60	ld	ra, 72(sp)
ffffffc080201da6: 06 64	ld	s0, 64(sp)
ffffffc080201da8: 61 61	addi	sp, sp, 80
ffffffc080201daa: 82 80	ret
ffffffc080201dac: 41 11	addi	sp, sp, -16
ffffffc080201dae: 06 e4	sd	ra, 8(sp)
ffffffc080201db0: 22 e0	sd	s0, 0(sp)
ffffffc080201db2: 00 08	addi	s0, sp, 16

ffffffc080201db4 <.LBB16_1>:
ffffffc080201db4: 17 65 00 00  	auipc	a0, 6
ffffffc080201db8: 13 05 45 28  	addi	a0, a0, 644
ffffffc080201dbc: 08 61	ld	a0, 0(a0)
ffffffc080201dbe: a2 60	ld	ra, 8(sp)
ffffffc080201dc0: 02 64	ld	s0, 0(sp)
ffffffc080201dc2: 41 01	addi	sp, sp, 16
ffffffc080201dc4: 82 80	ret

ffffffc080201dc6 <core::option::expect_failed::h03eb993a12768656>:
ffffffc080201dc6: 41 11	addi	sp, sp, -16
ffffffc080201dc8: 06 e4	sd	ra, 8(sp)
ffffffc080201dca: 22 e0	sd	s0, 0(sp)
ffffffc080201dcc: 00 08	addi	s0, sp, 16
ffffffc080201dce: 97 00 00 00  	auipc	ra, 0
ffffffc080201dd2: e7 80 a0 00  	jalr	10(ra)
ffffffc080201dd6: 00 00	unimp	

ffffffc080201dd8 <core::panicking::panic_str::haf1e1dc8364bf612>:
ffffffc080201dd8: 01 11	addi	sp, sp, -32
ffffffc080201dda: 06 ec	sd	ra, 24(sp)
ffffffc080201ddc: 22 e8	sd	s0, 16(sp)
ffffffc080201dde: 00 10	addi	s0, sp, 32

ffffffc080201de0 <.LBB18_1>:
ffffffc080201de0: 17 45 00 00  	auipc	a0, 4
ffffffc080201de4: 13 05 05 c6  	addi	a0, a0, -928
ffffffc080201de8: 23 30 a4 fe  	sd	a0, -32(s0)
ffffffc080201dec: 13 05 80 02  	li	a0, 40
ffffffc080201df0: 23 34 a4 fe  	sd	a0, -24(s0)
ffffffc080201df4: 13 05 04 fe  	addi	a0, s0, -32
ffffffc080201df8: 97 00 00 00  	auipc	ra, 0
ffffffc080201dfc: e7 80 a0 00  	jalr	10(ra)
ffffffc080201e00: 00 00	unimp	

ffffffc080201e02 <core::panicking::panic_display::hc845f801bbc00175>:
ffffffc080201e02: 5d 71	addi	sp, sp, -80
ffffffc080201e04: 86 e4	sd	ra, 72(sp)
ffffffc080201e06: a2 e0	sd	s0, 64(sp)
ffffffc080201e08: 80 08	addi	s0, sp, 80
ffffffc080201e0a: 23 30 a4 fe  	sd	a0, -32(s0)

ffffffc080201e0e <.LBB19_1>:
ffffffc080201e0e: 17 15 00 00  	auipc	a0, 1
ffffffc080201e12: 13 05 45 dc  	addi	a0, a0, -572
ffffffc080201e16: 23 34 a4 fe  	sd	a0, -24(s0)

ffffffc080201e1a <.LBB19_2>:
ffffffc080201e1a: 17 35 00 00  	auipc	a0, 3
ffffffc080201e1e: 13 05 65 79  	addi	a0, a0, 1942
ffffffc080201e22: 23 38 a4 fa  	sd	a0, -80(s0)
ffffffc080201e26: 05 45	li	a0, 1
ffffffc080201e28: 23 3c a4 fa  	sd	a0, -72(s0)
ffffffc080201e2c: 23 30 04 fc  	sd	zero, -64(s0)
ffffffc080201e30: 93 05 04 fe  	addi	a1, s0, -32
ffffffc080201e34: 23 38 b4 fc  	sd	a1, -48(s0)
ffffffc080201e38: 23 3c a4 fc  	sd	a0, -40(s0)

ffffffc080201e3c <.LBB19_3>:
ffffffc080201e3c: 97 45 00 00  	auipc	a1, 4
ffffffc080201e40: 93 85 c5 be  	addi	a1, a1, -1044
ffffffc080201e44: 13 05 04 fb  	addi	a0, s0, -80
ffffffc080201e48: 97 10 00 00  	auipc	ra, 1
ffffffc080201e4c: e7 80 e0 e4  	jalr	-434(ra)
ffffffc080201e50: 00 00	unimp	

ffffffc080201e52 <core::fmt::num::imp::fmt_u64::h7d364eecd25b6e87>:
ffffffc080201e52: 5d 71	addi	sp, sp, -80
ffffffc080201e54: 86 e4	sd	ra, 72(sp)
ffffffc080201e56: a2 e0	sd	s0, 64(sp)
ffffffc080201e58: 26 fc	sd	s1, 56(sp)
ffffffc080201e5a: 4a f8	sd	s2, 48(sp)
ffffffc080201e5c: 80 08	addi	s0, sp, 80
ffffffc080201e5e: 32 88	mv	a6, a2
ffffffc080201e60: 93 56 45 00  	srli	a3, a0, 4
ffffffc080201e64: 13 07 70 02  	li	a4, 39
ffffffc080201e68: 93 07 10 27  	li	a5, 625

ffffffc080201e6c <.LBB20_10>:
ffffffc080201e6c: 17 3e 00 00  	auipc	t3, 3
ffffffc080201e70: 13 0e 6e 62  	addi	t3, t3, 1574
ffffffc080201e74: 63 f3 f6 02  	bgeu	a3, a5, 0xffffffc080201e9a <.LBB20_10+0x2e>
ffffffc080201e78: 93 06 30 06  	li	a3, 99
ffffffc080201e7c: 63 e9 a6 0a  	bltu	a3, a0, 0xffffffc080201f2e <.LBB20_11+0x92>
ffffffc080201e80: 29 46	li	a2, 10
ffffffc080201e82: 63 77 c5 0e  	bgeu	a0, a2, 0xffffffc080201f70 <.LBB20_11+0xd4>
ffffffc080201e86: 93 06 f7 ff  	addi	a3, a4, -1
ffffffc080201e8a: 13 06 94 fb  	addi	a2, s0, -71
ffffffc080201e8e: 36 96	add	a2, a2, a3
ffffffc080201e90: 1b 05 05 03  	addiw	a0, a0, 48
ffffffc080201e94: 23 00 a6 00  	sb	a0, 0(a2)
ffffffc080201e98: dd a8	j	0xffffffc080201f8e <.LBB20_11+0xf2>
ffffffc080201e9a: 01 47	li	a4, 0

ffffffc080201e9c <.LBB20_11>:
ffffffc080201e9c: 97 66 00 00  	auipc	a3, 6
ffffffc080201ea0: 93 86 46 1a  	addi	a3, a3, 420
ffffffc080201ea4: 83 b8 06 00  	ld	a7, 0(a3)
ffffffc080201ea8: 89 66	lui	a3, 2
ffffffc080201eaa: 9b 83 06 71  	addiw	t2, a3, 1808
ffffffc080201eae: 85 66	lui	a3, 1
ffffffc080201eb0: 9b 8e b6 47  	addiw	t4, a3, 1147
ffffffc080201eb4: 93 02 40 06  	li	t0, 100
ffffffc080201eb8: 13 03 94 fb  	addi	t1, s0, -71
ffffffc080201ebc: b7 e6 f5 05  	lui	a3, 24414
ffffffc080201ec0: 1b 8f f6 0f  	addiw	t5, a3, 255
ffffffc080201ec4: 2a 86	mv	a2, a0
ffffffc080201ec6: 33 35 15 03  	mulhu	a0, a0, a7
ffffffc080201eca: 2d 81	srli	a0, a0, 11
ffffffc080201ecc: bb 07 75 02  	mulw	a5, a0, t2
ffffffc080201ed0: bb 07 f6 40  	subw	a5, a2, a5
ffffffc080201ed4: 93 96 07 03  	slli	a3, a5, 48
ffffffc080201ed8: c9 92	srli	a3, a3, 50
ffffffc080201eda: b3 86 d6 03  	mul	a3, a3, t4
ffffffc080201ede: c5 82	srli	a3, a3, 17
ffffffc080201ee0: 93 9f 16 00  	slli	t6, a3, 1
ffffffc080201ee4: bb 86 56 02  	mulw	a3, a3, t0
ffffffc080201ee8: bb 86 d7 40  	subw	a3, a5, a3
ffffffc080201eec: c6 16	slli	a3, a3, 49
ffffffc080201eee: 93 d4 06 03  	srli	s1, a3, 48
ffffffc080201ef2: b3 07 fe 01  	add	a5, t3, t6
ffffffc080201ef6: b3 06 e3 00  	add	a3, t1, a4
ffffffc080201efa: 83 cf 07 00  	lbu	t6, 0(a5)
ffffffc080201efe: 03 89 17 00  	lb	s2, 1(a5)
ffffffc080201f02: f2 94	add	s1, s1, t3
ffffffc080201f04: 83 87 14 00  	lb	a5, 1(s1)
ffffffc080201f08: 83 c4 04 00  	lbu	s1, 0(s1)
ffffffc080201f0c: 23 82 26 03  	sb	s2, 36(a3)
ffffffc080201f10: a3 81 f6 03  	sb	t6, 35(a3)
ffffffc080201f14: 23 83 f6 02  	sb	a5, 38(a3)
ffffffc080201f18: a3 82 96 02  	sb	s1, 37(a3)
ffffffc080201f1c: 71 17	addi	a4, a4, -4
ffffffc080201f1e: e3 63 cf fa  	bltu	t5, a2, 0xffffffc080201ec4 <.LBB20_11+0x28>
ffffffc080201f22: 13 07 77 02  	addi	a4, a4, 39
ffffffc080201f26: 93 06 30 06  	li	a3, 99
ffffffc080201f2a: e3 fb a6 f4  	bgeu	a3, a0, 0xffffffc080201e80 <.LBB20_10+0x14>
ffffffc080201f2e: 13 16 05 03  	slli	a2, a0, 48
ffffffc080201f32: 49 92	srli	a2, a2, 50
ffffffc080201f34: 85 66	lui	a3, 1
ffffffc080201f36: 9b 86 b6 47  	addiw	a3, a3, 1147
ffffffc080201f3a: 33 06 d6 02  	mul	a2, a2, a3
ffffffc080201f3e: 45 82	srli	a2, a2, 17
ffffffc080201f40: 93 06 40 06  	li	a3, 100
ffffffc080201f44: bb 06 d6 02  	mulw	a3, a2, a3
ffffffc080201f48: 15 9d	subw	a0, a0, a3
ffffffc080201f4a: 46 15	slli	a0, a0, 49
ffffffc080201f4c: 41 91	srli	a0, a0, 48
ffffffc080201f4e: 79 17	addi	a4, a4, -2
ffffffc080201f50: 72 95	add	a0, a0, t3
ffffffc080201f52: 83 06 15 00  	lb	a3, 1(a0)
ffffffc080201f56: 03 45 05 00  	lbu	a0, 0(a0)
ffffffc080201f5a: 93 07 94 fb  	addi	a5, s0, -71
ffffffc080201f5e: ba 97	add	a5, a5, a4
ffffffc080201f60: a3 80 d7 00  	sb	a3, 1(a5)
ffffffc080201f64: 23 80 a7 00  	sb	a0, 0(a5)
ffffffc080201f68: 32 85	mv	a0, a2
ffffffc080201f6a: 29 46	li	a2, 10
ffffffc080201f6c: e3 6d c5 f0  	bltu	a0, a2, 0xffffffc080201e86 <.LBB20_10+0x1a>
ffffffc080201f70: 06 05	slli	a0, a0, 1
ffffffc080201f72: 93 06 e7 ff  	addi	a3, a4, -2
ffffffc080201f76: 72 95	add	a0, a0, t3
ffffffc080201f78: 03 06 15 00  	lb	a2, 1(a0)
ffffffc080201f7c: 03 45 05 00  	lbu	a0, 0(a0)
ffffffc080201f80: 13 07 94 fb  	addi	a4, s0, -71
ffffffc080201f84: 36 97	add	a4, a4, a3
ffffffc080201f86: a3 00 c7 00  	sb	a2, 1(a4)
ffffffc080201f8a: 23 00 a7 00  	sb	a0, 0(a4)
ffffffc080201f8e: 13 05 94 fb  	addi	a0, s0, -71
ffffffc080201f92: 33 07 d5 00  	add	a4, a0, a3
ffffffc080201f96: 13 05 70 02  	li	a0, 39
ffffffc080201f9a: b3 07 d5 40  	sub	a5, a0, a3

ffffffc080201f9e <.LBB20_12>:
ffffffc080201f9e: 17 46 00 00  	auipc	a2, 4
ffffffc080201fa2: 13 06 a6 f2  	addi	a2, a2, -214
ffffffc080201fa6: 42 85	mv	a0, a6
ffffffc080201fa8: 81 46	li	a3, 0
ffffffc080201faa: 97 00 00 00  	auipc	ra, 0
ffffffc080201fae: e7 80 e0 59  	jalr	1438(ra)
ffffffc080201fb2: a6 60	ld	ra, 72(sp)
ffffffc080201fb4: 06 64	ld	s0, 64(sp)
ffffffc080201fb6: e2 74	ld	s1, 56(sp)
ffffffc080201fb8: 42 79	ld	s2, 48(sp)
ffffffc080201fba: 61 61	addi	sp, sp, 80
ffffffc080201fbc: 82 80	ret

ffffffc080201fbe <core::fmt::num::imp::_$LT$impl$u20$core..fmt..Display$u20$for$u20$i32$GT$::fmt::h8ec2644a07ba279b>:
ffffffc080201fbe: 41 11	addi	sp, sp, -16
ffffffc080201fc0: 06 e4	sd	ra, 8(sp)
ffffffc080201fc2: 22 e0	sd	s0, 0(sp)
ffffffc080201fc4: 00 08	addi	s0, sp, 16
ffffffc080201fc6: 08 41	lw	a0, 0(a0)
ffffffc080201fc8: 13 26 05 00  	slti	a2, a0, 0
ffffffc080201fcc: 13 46 16 00  	xori	a2, a2, 1
ffffffc080201fd0: 9b 56 f5 41  	sraiw	a3, a0, 31
ffffffc080201fd4: 35 8d	xor	a0, a0, a3
ffffffc080201fd6: 15 9d	subw	a0, a0, a3
ffffffc080201fd8: 02 15	slli	a0, a0, 32
ffffffc080201fda: 01 91	srli	a0, a0, 32
ffffffc080201fdc: ae 86	mv	a3, a1
ffffffc080201fde: b2 85	mv	a1, a2
ffffffc080201fe0: 36 86	mv	a2, a3
ffffffc080201fe2: a2 60	ld	ra, 8(sp)
ffffffc080201fe4: 02 64	ld	s0, 0(sp)
ffffffc080201fe6: 41 01	addi	sp, sp, 16
ffffffc080201fe8: 17 03 00 00  	auipc	t1, 0
ffffffc080201fec: 67 00 a3 e6  	jr	-406(t1)

ffffffc080201ff0 <core::fmt::num::imp::_$LT$impl$u20$core..fmt..Display$u20$for$u20$u32$GT$::fmt::h6a3c50fa003e5343>:
ffffffc080201ff0: 41 11	addi	sp, sp, -16
ffffffc080201ff2: 06 e4	sd	ra, 8(sp)
ffffffc080201ff4: 22 e0	sd	s0, 0(sp)
ffffffc080201ff6: 00 08	addi	s0, sp, 16
ffffffc080201ff8: 03 65 05 00  	lwu	a0, 0(a0)
ffffffc080201ffc: 2e 86	mv	a2, a1
ffffffc080201ffe: 85 45	li	a1, 1
ffffffc080202000: a2 60	ld	ra, 8(sp)
ffffffc080202002: 02 64	ld	s0, 0(sp)
ffffffc080202004: 41 01	addi	sp, sp, 16
ffffffc080202006: 17 03 00 00  	auipc	t1, 0
ffffffc08020200a: 67 00 c3 e4  	jr	-436(t1)

ffffffc08020200e <core::fmt::num::imp::_$LT$impl$u20$core..fmt..Display$u20$for$u20$usize$GT$::fmt::h348bc1358fb0ba2d>:
ffffffc08020200e: 41 11	addi	sp, sp, -16
ffffffc080202010: 06 e4	sd	ra, 8(sp)
ffffffc080202012: 22 e0	sd	s0, 0(sp)
ffffffc080202014: 00 08	addi	s0, sp, 16
ffffffc080202016: 08 61	ld	a0, 0(a0)
ffffffc080202018: 2e 86	mv	a2, a1
ffffffc08020201a: 85 45	li	a1, 1
ffffffc08020201c: a2 60	ld	ra, 8(sp)
ffffffc08020201e: 02 64	ld	s0, 0(sp)
ffffffc080202020: 41 01	addi	sp, sp, 16
ffffffc080202022: 17 03 00 00  	auipc	t1, 0
ffffffc080202026: 67 00 03 e3  	jr	-464(t1)

ffffffc08020202a <_$LT$core..num..nonzero..NonZeroUsize$u20$as$u20$core..fmt..Debug$GT$::fmt::h67d7daa70affdb27>:
ffffffc08020202a: 75 71	addi	sp, sp, -144
ffffffc08020202c: 06 e5	sd	ra, 136(sp)
ffffffc08020202e: 22 e1	sd	s0, 128(sp)
ffffffc080202030: 00 09	addi	s0, sp, 144
ffffffc080202032: 2e 88	mv	a6, a1
ffffffc080202034: 83 e5 05 03  	lwu	a1, 48(a1)
ffffffc080202038: 08 61	ld	a0, 0(a0)
ffffffc08020203a: 13 f6 05 01  	andi	a2, a1, 16
ffffffc08020203e: 09 ee	bnez	a2, 0xffffffc080202058 <_$LT$core..num..nonzero..NonZeroUsize$u20$as$u20$core..fmt..Debug$GT$::fmt::h67d7daa70affdb27+0x2e>
ffffffc080202040: 93 f5 05 02  	andi	a1, a1, 32
ffffffc080202044: a1 e5	bnez	a1, 0xffffffc08020208c <_$LT$core..num..nonzero..NonZeroUsize$u20$as$u20$core..fmt..Debug$GT$::fmt::h67d7daa70affdb27+0x62>
ffffffc080202046: 85 45	li	a1, 1
ffffffc080202048: 42 86	mv	a2, a6
ffffffc08020204a: aa 60	ld	ra, 136(sp)
ffffffc08020204c: 0a 64	ld	s0, 128(sp)
ffffffc08020204e: 49 61	addi	sp, sp, 144
ffffffc080202050: 17 03 00 00  	auipc	t1, 0
ffffffc080202054: 67 00 23 e0  	jr	-510(t1)
ffffffc080202058: 81 45	li	a1, 0
ffffffc08020205a: 93 08 04 f7  	addi	a7, s0, -144
ffffffc08020205e: a9 42	li	t0, 10
ffffffc080202060: 3d 43	li	t1, 15
ffffffc080202062: 19 a8	j	0xffffffc080202078 <_$LT$core..num..nonzero..NonZeroUsize$u20$as$u20$core..fmt..Debug$GT$::fmt::h67d7daa70affdb27+0x4e>
ffffffc080202064: 33 87 b8 00  	add	a4, a7, a1
ffffffc080202068: 13 d5 47 00  	srli	a0, a5, 4
ffffffc08020206c: 35 9e	addw	a2, a2, a3
ffffffc08020206e: a3 0f c7 06  	sb	a2, 127(a4)
ffffffc080202072: fd 15	addi	a1, a1, -1
ffffffc080202074: 63 76 f3 04  	bgeu	t1, a5, 0xffffffc0802020c0 <_$LT$core..num..nonzero..NonZeroUsize$u20$as$u20$core..fmt..Debug$GT$::fmt::h67d7daa70affdb27+0x96>
ffffffc080202078: aa 87	mv	a5, a0
ffffffc08020207a: 13 76 f5 00  	andi	a2, a0, 15
ffffffc08020207e: 93 06 00 03  	li	a3, 48
ffffffc080202082: e3 61 56 fe  	bltu	a2, t0, 0xffffffc080202064 <_$LT$core..num..nonzero..NonZeroUsize$u20$as$u20$core..fmt..Debug$GT$::fmt::h67d7daa70affdb27+0x3a>
ffffffc080202086: 93 06 70 05  	li	a3, 87
ffffffc08020208a: e9 bf	j	0xffffffc080202064 <_$LT$core..num..nonzero..NonZeroUsize$u20$as$u20$core..fmt..Debug$GT$::fmt::h67d7daa70affdb27+0x3a>
ffffffc08020208c: 81 45	li	a1, 0
ffffffc08020208e: 93 08 04 f7  	addi	a7, s0, -144
ffffffc080202092: a9 42	li	t0, 10
ffffffc080202094: 3d 43	li	t1, 15
ffffffc080202096: 19 a8	j	0xffffffc0802020ac <_$LT$core..num..nonzero..NonZeroUsize$u20$as$u20$core..fmt..Debug$GT$::fmt::h67d7daa70affdb27+0x82>
ffffffc080202098: 33 87 b8 00  	add	a4, a7, a1
ffffffc08020209c: 13 d5 47 00  	srli	a0, a5, 4
ffffffc0802020a0: 35 9e	addw	a2, a2, a3
ffffffc0802020a2: a3 0f c7 06  	sb	a2, 127(a4)
ffffffc0802020a6: fd 15	addi	a1, a1, -1
ffffffc0802020a8: 63 7c f3 00  	bgeu	t1, a5, 0xffffffc0802020c0 <_$LT$core..num..nonzero..NonZeroUsize$u20$as$u20$core..fmt..Debug$GT$::fmt::h67d7daa70affdb27+0x96>
ffffffc0802020ac: aa 87	mv	a5, a0
ffffffc0802020ae: 13 76 f5 00  	andi	a2, a0, 15
ffffffc0802020b2: 93 06 00 03  	li	a3, 48
ffffffc0802020b6: e3 61 56 fe  	bltu	a2, t0, 0xffffffc080202098 <_$LT$core..num..nonzero..NonZeroUsize$u20$as$u20$core..fmt..Debug$GT$::fmt::h67d7daa70affdb27+0x6e>
ffffffc0802020ba: 93 06 70 03  	li	a3, 55
ffffffc0802020be: e9 bf	j	0xffffffc080202098 <_$LT$core..num..nonzero..NonZeroUsize$u20$as$u20$core..fmt..Debug$GT$::fmt::h67d7daa70affdb27+0x6e>
ffffffc0802020c0: 13 85 05 08  	addi	a0, a1, 128
ffffffc0802020c4: 13 06 10 08  	li	a2, 129
ffffffc0802020c8: 63 78 c5 02  	bgeu	a0, a2, 0xffffffc0802020f8 <.LBB24_15>
ffffffc0802020cc: 13 05 04 f7  	addi	a0, s0, -144
ffffffc0802020d0: 2e 95	add	a0, a0, a1
ffffffc0802020d2: 13 07 05 08  	addi	a4, a0, 128
ffffffc0802020d6: b3 07 b0 40  	neg	a5, a1

ffffffc0802020da <.LBB24_14>:
ffffffc0802020da: 17 36 00 00  	auipc	a2, 3
ffffffc0802020de: 13 06 66 3b  	addi	a2, a2, 950
ffffffc0802020e2: 85 45	li	a1, 1
ffffffc0802020e4: 89 46	li	a3, 2
ffffffc0802020e6: 42 85	mv	a0, a6
ffffffc0802020e8: 97 00 00 00  	auipc	ra, 0
ffffffc0802020ec: e7 80 00 46  	jalr	1120(ra)
ffffffc0802020f0: aa 60	ld	ra, 136(sp)
ffffffc0802020f2: 0a 64	ld	s0, 128(sp)
ffffffc0802020f4: 49 61	addi	sp, sp, 144
ffffffc0802020f6: 82 80	ret

ffffffc0802020f8 <.LBB24_15>:
ffffffc0802020f8: 17 36 00 00  	auipc	a2, 3
ffffffc0802020fc: 13 06 06 38  	addi	a2, a2, 896
ffffffc080202100: 93 05 00 08  	li	a1, 128
ffffffc080202104: 97 00 00 00  	auipc	ra, 0
ffffffc080202108: e7 80 40 0f  	jalr	244(ra)
ffffffc08020210c: 00 00	unimp	

ffffffc08020210e <core::fmt::num::_$LT$impl$u20$core..fmt..Debug$u20$for$u20$u32$GT$::fmt::h9052fc742c63c952>:
ffffffc08020210e: 75 71	addi	sp, sp, -144
ffffffc080202110: 06 e5	sd	ra, 136(sp)
ffffffc080202112: 22 e1	sd	s0, 128(sp)
ffffffc080202114: 00 09	addi	s0, sp, 144
ffffffc080202116: 2e 88	mv	a6, a1
ffffffc080202118: 83 e5 05 03  	lwu	a1, 48(a1)
ffffffc08020211c: 13 f6 05 01  	andi	a2, a1, 16
ffffffc080202120: 19 ee	bnez	a2, 0xffffffc08020213e <core::fmt::num::_$LT$impl$u20$core..fmt..Debug$u20$for$u20$u32$GT$::fmt::h9052fc742c63c952+0x30>
ffffffc080202122: 93 f5 05 02  	andi	a1, a1, 32
ffffffc080202126: b9 e5	bnez	a1, 0xffffffc080202174 <core::fmt::num::_$LT$impl$u20$core..fmt..Debug$u20$for$u20$u32$GT$::fmt::h9052fc742c63c952+0x66>
ffffffc080202128: 03 65 05 00  	lwu	a0, 0(a0)
ffffffc08020212c: 85 45	li	a1, 1
ffffffc08020212e: 42 86	mv	a2, a6
ffffffc080202130: aa 60	ld	ra, 136(sp)
ffffffc080202132: 0a 64	ld	s0, 128(sp)
ffffffc080202134: 49 61	addi	sp, sp, 144
ffffffc080202136: 17 03 00 00  	auipc	t1, 0
ffffffc08020213a: 67 00 c3 d1  	jr	-740(t1)
ffffffc08020213e: 81 45	li	a1, 0
ffffffc080202140: 18 41	lw	a4, 0(a0)
ffffffc080202142: 93 08 04 f7  	addi	a7, s0, -144
ffffffc080202146: a9 42	li	t0, 10
ffffffc080202148: 3d 43	li	t1, 15
ffffffc08020214a: 19 a8	j	0xffffffc080202160 <core::fmt::num::_$LT$impl$u20$core..fmt..Debug$u20$for$u20$u32$GT$::fmt::h9052fc742c63c952+0x52>
ffffffc08020214c: b3 86 b8 00  	add	a3, a7, a1
ffffffc080202150: 1b 57 45 00  	srliw	a4, a0, 4
ffffffc080202154: 3d 9e	addw	a2, a2, a5
ffffffc080202156: a3 8f c6 06  	sb	a2, 127(a3)
ffffffc08020215a: fd 15	addi	a1, a1, -1
ffffffc08020215c: 63 77 a3 04  	bgeu	t1, a0, 0xffffffc0802021aa <core::fmt::num::_$LT$impl$u20$core..fmt..Debug$u20$for$u20$u32$GT$::fmt::h9052fc742c63c952+0x9c>
ffffffc080202160: 3a 85	mv	a0, a4
ffffffc080202162: 93 77 f7 00  	andi	a5, a4, 15
ffffffc080202166: 13 06 00 03  	li	a2, 48
ffffffc08020216a: e3 e1 57 fe  	bltu	a5, t0, 0xffffffc08020214c <core::fmt::num::_$LT$impl$u20$core..fmt..Debug$u20$for$u20$u32$GT$::fmt::h9052fc742c63c952+0x3e>
ffffffc08020216e: 13 06 70 05  	li	a2, 87
ffffffc080202172: e9 bf	j	0xffffffc08020214c <core::fmt::num::_$LT$impl$u20$core..fmt..Debug$u20$for$u20$u32$GT$::fmt::h9052fc742c63c952+0x3e>
ffffffc080202174: 81 45	li	a1, 0
ffffffc080202176: 18 41	lw	a4, 0(a0)
ffffffc080202178: 93 08 04 f7  	addi	a7, s0, -144
ffffffc08020217c: a9 42	li	t0, 10
ffffffc08020217e: 3d 43	li	t1, 15
ffffffc080202180: 19 a8	j	0xffffffc080202196 <core::fmt::num::_$LT$impl$u20$core..fmt..Debug$u20$for$u20$u32$GT$::fmt::h9052fc742c63c952+0x88>
ffffffc080202182: b3 86 b8 00  	add	a3, a7, a1
ffffffc080202186: 1b 57 45 00  	srliw	a4, a0, 4
ffffffc08020218a: 3d 9e	addw	a2, a2, a5
ffffffc08020218c: a3 8f c6 06  	sb	a2, 127(a3)
ffffffc080202190: fd 15	addi	a1, a1, -1
ffffffc080202192: 63 7c a3 00  	bgeu	t1, a0, 0xffffffc0802021aa <core::fmt::num::_$LT$impl$u20$core..fmt..Debug$u20$for$u20$u32$GT$::fmt::h9052fc742c63c952+0x9c>
ffffffc080202196: 3a 85	mv	a0, a4
ffffffc080202198: 93 77 f7 00  	andi	a5, a4, 15
ffffffc08020219c: 13 06 00 03  	li	a2, 48
ffffffc0802021a0: e3 e1 57 fe  	bltu	a5, t0, 0xffffffc080202182 <core::fmt::num::_$LT$impl$u20$core..fmt..Debug$u20$for$u20$u32$GT$::fmt::h9052fc742c63c952+0x74>
ffffffc0802021a4: 13 06 70 03  	li	a2, 55
ffffffc0802021a8: e9 bf	j	0xffffffc080202182 <core::fmt::num::_$LT$impl$u20$core..fmt..Debug$u20$for$u20$u32$GT$::fmt::h9052fc742c63c952+0x74>
ffffffc0802021aa: 13 85 05 08  	addi	a0, a1, 128
ffffffc0802021ae: 13 06 10 08  	li	a2, 129
ffffffc0802021b2: 63 78 c5 02  	bgeu	a0, a2, 0xffffffc0802021e2 <.LBB25_15>
ffffffc0802021b6: 13 05 04 f7  	addi	a0, s0, -144
ffffffc0802021ba: 2e 95	add	a0, a0, a1
ffffffc0802021bc: 13 07 05 08  	addi	a4, a0, 128
ffffffc0802021c0: b3 07 b0 40  	neg	a5, a1

ffffffc0802021c4 <.LBB25_14>:
ffffffc0802021c4: 17 36 00 00  	auipc	a2, 3
ffffffc0802021c8: 13 06 c6 2c  	addi	a2, a2, 716
ffffffc0802021cc: 85 45	li	a1, 1
ffffffc0802021ce: 89 46	li	a3, 2
ffffffc0802021d0: 42 85	mv	a0, a6
ffffffc0802021d2: 97 00 00 00  	auipc	ra, 0
ffffffc0802021d6: e7 80 60 37  	jalr	886(ra)
ffffffc0802021da: aa 60	ld	ra, 136(sp)
ffffffc0802021dc: 0a 64	ld	s0, 128(sp)
ffffffc0802021de: 49 61	addi	sp, sp, 144
ffffffc0802021e0: 82 80	ret

ffffffc0802021e2 <.LBB25_15>:
ffffffc0802021e2: 17 36 00 00  	auipc	a2, 3
ffffffc0802021e6: 13 06 66 29  	addi	a2, a2, 662
ffffffc0802021ea: 93 05 00 08  	li	a1, 128
ffffffc0802021ee: 97 00 00 00  	auipc	ra, 0
ffffffc0802021f2: e7 80 a0 00  	jalr	10(ra)
ffffffc0802021f6: 00 00	unimp	

ffffffc0802021f8 <core::slice::index::slice_start_index_len_fail::hfc3e7a9468c23c18>:
ffffffc0802021f8: 41 11	addi	sp, sp, -16
ffffffc0802021fa: 06 e4	sd	ra, 8(sp)
ffffffc0802021fc: 22 e0	sd	s0, 0(sp)
ffffffc0802021fe: 00 08	addi	s0, sp, 16
ffffffc080202200: 97 00 00 00  	auipc	ra, 0
ffffffc080202204: e7 80 a0 00  	jalr	10(ra)
ffffffc080202208: 00 00	unimp	

ffffffc08020220a <core::slice::index::slice_start_index_len_fail_rt::h9ca40b0f1c1d8693>:
ffffffc08020220a: 59 71	addi	sp, sp, -112
ffffffc08020220c: 86 f4	sd	ra, 104(sp)
ffffffc08020220e: a2 f0	sd	s0, 96(sp)
ffffffc080202210: 80 18	addi	s0, sp, 112
ffffffc080202212: 23 38 a4 f8  	sd	a0, -112(s0)
ffffffc080202216: 23 3c b4 f8  	sd	a1, -104(s0)
ffffffc08020221a: 13 05 04 f9  	addi	a0, s0, -112
ffffffc08020221e: 23 38 a4 fc  	sd	a0, -48(s0)

ffffffc080202222 <.LBB27_1>:
ffffffc080202222: 17 05 00 00  	auipc	a0, 0
ffffffc080202226: 13 05 c5 de  	addi	a0, a0, -532
ffffffc08020222a: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc08020222e: 93 05 84 f9  	addi	a1, s0, -104
ffffffc080202232: 23 30 b4 fe  	sd	a1, -32(s0)
ffffffc080202236: 23 34 a4 fe  	sd	a0, -24(s0)

ffffffc08020223a <.LBB27_2>:
ffffffc08020223a: 17 35 00 00  	auipc	a0, 3
ffffffc08020223e: 13 05 65 49  	addi	a0, a0, 1174
ffffffc080202242: 23 30 a4 fa  	sd	a0, -96(s0)
ffffffc080202246: 09 45	li	a0, 2
ffffffc080202248: 23 34 a4 fa  	sd	a0, -88(s0)
ffffffc08020224c: 23 38 04 fa  	sd	zero, -80(s0)
ffffffc080202250: 93 05 04 fd  	addi	a1, s0, -48
ffffffc080202254: 23 30 b4 fc  	sd	a1, -64(s0)
ffffffc080202258: 23 34 a4 fc  	sd	a0, -56(s0)
ffffffc08020225c: 13 05 04 fa  	addi	a0, s0, -96
ffffffc080202260: b2 85	mv	a1, a2
ffffffc080202262: 97 10 00 00  	auipc	ra, 1
ffffffc080202266: e7 80 40 a3  	jalr	-1484(ra)
ffffffc08020226a: 00 00	unimp	

ffffffc08020226c <_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$::fmt::hfcba1febfe8b22a0>:
ffffffc08020226c: 59 71	addi	sp, sp, -112
ffffffc08020226e: 86 f4	sd	ra, 104(sp)
ffffffc080202270: a2 f0	sd	s0, 96(sp)
ffffffc080202272: 80 18	addi	s0, sp, 112
ffffffc080202274: 08 61	ld	a0, 0(a0)
ffffffc080202276: 08 61	ld	a0, 0(a0)
ffffffc080202278: 23 38 a4 fa  	sd	a0, -80(s0)
ffffffc08020227c: 13 06 f5 ff  	addi	a2, a0, -1
ffffffc080202280: 13 45 f5 ff  	not	a0, a0
ffffffc080202284: 71 8d	and	a0, a0, a2

ffffffc080202286 <.LBB28_1>:
ffffffc080202286: 17 66 00 00  	auipc	a2, 6
ffffffc08020228a: 13 06 26 dc  	addi	a2, a2, -574
ffffffc08020228e: 10 62	ld	a2, 0(a2)

ffffffc080202290 <.LBB28_2>:
ffffffc080202290: 97 66 00 00  	auipc	a3, 6
ffffffc080202294: 93 86 06 dc  	addi	a3, a3, -576
ffffffc080202298: 94 62	ld	a3, 0(a3)
ffffffc08020229a: 13 57 15 00  	srli	a4, a0, 1
ffffffc08020229e: 79 8e	and	a2, a2, a4
ffffffc0802022a0: 11 8d	sub	a0, a0, a2
ffffffc0802022a2: 33 76 d5 00  	and	a2, a0, a3
ffffffc0802022a6: 09 81	srli	a0, a0, 2
ffffffc0802022a8: 75 8d	and	a0, a0, a3
ffffffc0802022aa: 32 95	add	a0, a0, a2

ffffffc0802022ac <.LBB28_3>:
ffffffc0802022ac: 17 66 00 00  	auipc	a2, 6
ffffffc0802022b0: 13 06 c6 da  	addi	a2, a2, -596
ffffffc0802022b4: 10 62	ld	a2, 0(a2)

ffffffc0802022b6 <.LBB28_4>:
ffffffc0802022b6: 97 66 00 00  	auipc	a3, 6
ffffffc0802022ba: 93 86 a6 da  	addi	a3, a3, -598
ffffffc0802022be: 94 62	ld	a3, 0(a3)
ffffffc0802022c0: 13 57 45 00  	srli	a4, a0, 4
ffffffc0802022c4: 3a 95	add	a0, a0, a4
ffffffc0802022c6: 71 8d	and	a0, a0, a2
ffffffc0802022c8: 33 05 d5 02  	mul	a0, a0, a3
ffffffc0802022cc: 61 91	srli	a0, a0, 56
ffffffc0802022ce: 23 2e a4 fa  	sw	a0, -68(s0)
ffffffc0802022d2: 13 05 04 fb  	addi	a0, s0, -80
ffffffc0802022d6: 23 38 a4 f8  	sd	a0, -112(s0)

ffffffc0802022da <.LBB28_5>:
ffffffc0802022da: 17 05 00 00  	auipc	a0, 0
ffffffc0802022de: 13 05 05 d5  	addi	a0, a0, -688
ffffffc0802022e2: 23 3c a4 f8  	sd	a0, -104(s0)
ffffffc0802022e6: 13 05 c4 fb  	addi	a0, s0, -68
ffffffc0802022ea: 23 30 a4 fa  	sd	a0, -96(s0)

ffffffc0802022ee <.LBB28_6>:
ffffffc0802022ee: 17 05 00 00  	auipc	a0, 0
ffffffc0802022f2: 13 05 05 e2  	addi	a0, a0, -480
ffffffc0802022f6: 23 34 a4 fa  	sd	a0, -88(s0)
ffffffc0802022fa: 88 71	ld	a0, 32(a1)
ffffffc0802022fc: 8c 75	ld	a1, 40(a1)

ffffffc0802022fe <.LBB28_7>:
ffffffc0802022fe: 17 36 00 00  	auipc	a2, 3
ffffffc080202302: 13 06 a6 36  	addi	a2, a2, 874
ffffffc080202306: 23 30 c4 fc  	sd	a2, -64(s0)
ffffffc08020230a: 0d 46	li	a2, 3
ffffffc08020230c: 23 34 c4 fc  	sd	a2, -56(s0)
ffffffc080202310: 23 38 04 fc  	sd	zero, -48(s0)
ffffffc080202314: 13 06 04 f9  	addi	a2, s0, -112
ffffffc080202318: 23 30 c4 fe  	sd	a2, -32(s0)
ffffffc08020231c: 09 46	li	a2, 2
ffffffc08020231e: 23 34 c4 fe  	sd	a2, -24(s0)
ffffffc080202322: 13 06 04 fc  	addi	a2, s0, -64
ffffffc080202326: 97 00 00 00  	auipc	ra, 0
ffffffc08020232a: e7 80 c0 01  	jalr	28(ra)
ffffffc08020232e: a6 70	ld	ra, 104(sp)
ffffffc080202330: 06 74	ld	s0, 96(sp)
ffffffc080202332: 65 61	addi	sp, sp, 112
ffffffc080202334: 82 80	ret

ffffffc080202336 <core::ops::function::FnOnce::call_once::h2b598354d344480a>:
ffffffc080202336: 41 11	addi	sp, sp, -16
ffffffc080202338: 06 e4	sd	ra, 8(sp)
ffffffc08020233a: 22 e0	sd	s0, 0(sp)
ffffffc08020233c: 00 08	addi	s0, sp, 16
ffffffc08020233e: 08 61	ld	a0, 0(a0)
ffffffc080202340: 01 a0	j	0xffffffc080202340 <core::ops::function::FnOnce::call_once::h2b598354d344480a+0xa>

ffffffc080202342 <core::fmt::write::h5f20ddc3cea1147d>:
ffffffc080202342: 75 71	addi	sp, sp, -144
ffffffc080202344: 06 e5	sd	ra, 136(sp)
ffffffc080202346: 22 e1	sd	s0, 128(sp)
ffffffc080202348: a6 fc	sd	s1, 120(sp)
ffffffc08020234a: ca f8	sd	s2, 112(sp)
ffffffc08020234c: ce f4	sd	s3, 104(sp)
ffffffc08020234e: d2 f0	sd	s4, 96(sp)
ffffffc080202350: d6 ec	sd	s5, 88(sp)
ffffffc080202352: da e8	sd	s6, 80(sp)
ffffffc080202354: de e4	sd	s7, 72(sp)
ffffffc080202356: 00 09	addi	s0, sp, 144
ffffffc080202358: b2 89	mv	s3, a2
ffffffc08020235a: 05 46	li	a2, 1
ffffffc08020235c: 16 16	slli	a2, a2, 37
ffffffc08020235e: 23 34 c4 fa  	sd	a2, -88(s0)
ffffffc080202362: 0d 46	li	a2, 3
ffffffc080202364: 23 08 c4 fa  	sb	a2, -80(s0)
ffffffc080202368: 03 b6 09 01  	ld	a2, 16(s3)
ffffffc08020236c: 23 3c 04 f6  	sd	zero, -136(s0)
ffffffc080202370: 23 34 04 f8  	sd	zero, -120(s0)
ffffffc080202374: 23 3c a4 f8  	sd	a0, -104(s0)
ffffffc080202378: 23 30 b4 fa  	sd	a1, -96(s0)
ffffffc08020237c: 79 ce	beqz	a2, 0xffffffc08020245a <.LBB30_32+0xb2>
ffffffc08020237e: 03 b5 89 01  	ld	a0, 24(s3)
ffffffc080202382: 63 08 05 12  	beqz	a0, 0xffffffc0802024b2 <.LBB30_32+0x10a>
ffffffc080202386: 83 b5 09 00  	ld	a1, 0(s3)
ffffffc08020238a: 93 06 f5 ff  	addi	a3, a0, -1
ffffffc08020238e: 8e 06	slli	a3, a3, 3
ffffffc080202390: 8d 82	srli	a3, a3, 3
ffffffc080202392: 13 89 16 00  	addi	s2, a3, 1
ffffffc080202396: 93 8a 85 00  	addi	s5, a1, 8
ffffffc08020239a: 93 05 80 03  	li	a1, 56
ffffffc08020239e: 33 0a b5 02  	mul	s4, a0, a1
ffffffc0802023a2: 93 04 86 01  	addi	s1, a2, 24
ffffffc0802023a6: 05 4b	li	s6, 1

ffffffc0802023a8 <.LBB30_32>:
ffffffc0802023a8: 97 0b 00 00  	auipc	s7, 0
ffffffc0802023ac: 93 8b eb f8  	addi	s7, s7, -114
ffffffc0802023b0: 03 b6 0a 00  	ld	a2, 0(s5)
ffffffc0802023b4: 19 ca	beqz	a2, 0xffffffc0802023ca <.LBB30_32+0x22>
ffffffc0802023b6: 83 36 04 fa  	ld	a3, -96(s0)
ffffffc0802023ba: 03 35 84 f9  	ld	a0, -104(s0)
ffffffc0802023be: 83 b5 8a ff  	ld	a1, -8(s5)
ffffffc0802023c2: 94 6e	ld	a3, 24(a3)
ffffffc0802023c4: 82 96	jalr	a3
ffffffc0802023c6: 63 10 05 12  	bnez	a0, 0xffffffc0802024e6 <.LBB30_32+0x13e>
ffffffc0802023ca: 88 48	lw	a0, 16(s1)
ffffffc0802023cc: 23 26 a4 fa  	sw	a0, -84(s0)
ffffffc0802023d0: 03 85 84 01  	lb	a0, 24(s1)
ffffffc0802023d4: 23 08 a4 fa  	sb	a0, -80(s0)
ffffffc0802023d8: cc 48	lw	a1, 20(s1)
ffffffc0802023da: 03 b5 09 02  	ld	a0, 32(s3)
ffffffc0802023de: 23 24 b4 fa  	sw	a1, -88(s0)
ffffffc0802023e2: 94 60	ld	a3, 0(s1)
ffffffc0802023e4: 8c 64	ld	a1, 8(s1)
ffffffc0802023e6: 89 ce	beqz	a3, 0xffffffc080202400 <.LBB30_32+0x58>
ffffffc0802023e8: 01 46	li	a2, 0
ffffffc0802023ea: 63 9c 66 01  	bne	a3, s6, 0xffffffc080202402 <.LBB30_32+0x5a>
ffffffc0802023ee: 92 05	slli	a1, a1, 4
ffffffc0802023f0: aa 95	add	a1, a1, a0
ffffffc0802023f2: 90 65	ld	a2, 8(a1)
ffffffc0802023f4: 63 04 76 01  	beq	a2, s7, 0xffffffc0802023fc <.LBB30_32+0x54>
ffffffc0802023f8: 01 46	li	a2, 0
ffffffc0802023fa: 21 a0	j	0xffffffc080202402 <.LBB30_32+0x5a>
ffffffc0802023fc: 8c 61	ld	a1, 0(a1)
ffffffc0802023fe: 8c 61	ld	a1, 0(a1)
ffffffc080202400: 05 46	li	a2, 1
ffffffc080202402: 23 3c c4 f6  	sd	a2, -136(s0)
ffffffc080202406: 23 30 b4 f8  	sd	a1, -128(s0)
ffffffc08020240a: 83 b6 04 ff  	ld	a3, -16(s1)
ffffffc08020240e: 83 b5 84 ff  	ld	a1, -8(s1)
ffffffc080202412: 89 ce	beqz	a3, 0xffffffc08020242c <.LBB30_32+0x84>
ffffffc080202414: 01 46	li	a2, 0
ffffffc080202416: 63 9c 66 01  	bne	a3, s6, 0xffffffc08020242e <.LBB30_32+0x86>
ffffffc08020241a: 92 05	slli	a1, a1, 4
ffffffc08020241c: aa 95	add	a1, a1, a0
ffffffc08020241e: 90 65	ld	a2, 8(a1)
ffffffc080202420: 63 04 76 01  	beq	a2, s7, 0xffffffc080202428 <.LBB30_32+0x80>
ffffffc080202424: 01 46	li	a2, 0
ffffffc080202426: 21 a0	j	0xffffffc08020242e <.LBB30_32+0x86>
ffffffc080202428: 8c 61	ld	a1, 0(a1)
ffffffc08020242a: 8c 61	ld	a1, 0(a1)
ffffffc08020242c: 05 46	li	a2, 1
ffffffc08020242e: 23 34 c4 f8  	sd	a2, -120(s0)
ffffffc080202432: 23 38 b4 f8  	sd	a1, -112(s0)
ffffffc080202436: 83 b5 84 fe  	ld	a1, -24(s1)
ffffffc08020243a: 92 05	slli	a1, a1, 4
ffffffc08020243c: 2e 95	add	a0, a0, a1
ffffffc08020243e: 10 65	ld	a2, 8(a0)
ffffffc080202440: 08 61	ld	a0, 0(a0)
ffffffc080202442: 93 05 84 f7  	addi	a1, s0, -136
ffffffc080202446: 02 96	jalr	a2
ffffffc080202448: 59 ed	bnez	a0, 0xffffffc0802024e6 <.LBB30_32+0x13e>
ffffffc08020244a: c1 0a	addi	s5, s5, 16
ffffffc08020244c: 13 0a 8a fc  	addi	s4, s4, -56
ffffffc080202450: 93 84 84 03  	addi	s1, s1, 56
ffffffc080202454: e3 1e 0a f4  	bnez	s4, 0xffffffc0802023b0 <.LBB30_32+0x8>
ffffffc080202458: b1 a8	j	0xffffffc0802024b4 <.LBB30_32+0x10c>
ffffffc08020245a: 03 b5 89 02  	ld	a0, 40(s3)
ffffffc08020245e: 25 c1	beqz	a0, 0xffffffc0802024be <.LBB30_32+0x116>
ffffffc080202460: 83 b5 09 02  	ld	a1, 32(s3)
ffffffc080202464: 03 b6 09 00  	ld	a2, 0(s3)
ffffffc080202468: 93 06 f5 ff  	addi	a3, a0, -1
ffffffc08020246c: 92 06	slli	a3, a3, 4
ffffffc08020246e: 91 82	srli	a3, a3, 4
ffffffc080202470: 13 89 16 00  	addi	s2, a3, 1
ffffffc080202474: 13 0a 86 00  	addi	s4, a2, 8
ffffffc080202478: 93 84 85 00  	addi	s1, a1, 8
ffffffc08020247c: 93 1a 45 00  	slli	s5, a0, 4
ffffffc080202480: 03 36 0a 00  	ld	a2, 0(s4)
ffffffc080202484: 11 ca	beqz	a2, 0xffffffc080202498 <.LBB30_32+0xf0>
ffffffc080202486: 83 36 04 fa  	ld	a3, -96(s0)
ffffffc08020248a: 03 35 84 f9  	ld	a0, -104(s0)
ffffffc08020248e: 83 35 8a ff  	ld	a1, -8(s4)
ffffffc080202492: 94 6e	ld	a3, 24(a3)
ffffffc080202494: 82 96	jalr	a3
ffffffc080202496: 21 e9	bnez	a0, 0xffffffc0802024e6 <.LBB30_32+0x13e>
ffffffc080202498: 90 60	ld	a2, 0(s1)
ffffffc08020249a: 03 b5 84 ff  	ld	a0, -8(s1)
ffffffc08020249e: 93 05 84 f7  	addi	a1, s0, -136
ffffffc0802024a2: 02 96	jalr	a2
ffffffc0802024a4: 29 e1	bnez	a0, 0xffffffc0802024e6 <.LBB30_32+0x13e>
ffffffc0802024a6: 41 0a	addi	s4, s4, 16
ffffffc0802024a8: c1 1a	addi	s5, s5, -16
ffffffc0802024aa: c1 04	addi	s1, s1, 16
ffffffc0802024ac: e3 9a 0a fc  	bnez	s5, 0xffffffc080202480 <.LBB30_32+0xd8>
ffffffc0802024b0: 11 a0	j	0xffffffc0802024b4 <.LBB30_32+0x10c>
ffffffc0802024b2: 01 49	li	s2, 0
ffffffc0802024b4: 03 b5 89 00  	ld	a0, 8(s3)
ffffffc0802024b8: 63 68 a9 00  	bltu	s2, a0, 0xffffffc0802024c8 <.LBB30_32+0x120>
ffffffc0802024bc: 3d a0	j	0xffffffc0802024ea <.LBB30_32+0x142>
ffffffc0802024be: 01 49	li	s2, 0
ffffffc0802024c0: 03 b5 89 00  	ld	a0, 8(s3)
ffffffc0802024c4: 63 73 a9 02  	bgeu	s2, a0, 0xffffffc0802024ea <.LBB30_32+0x142>
ffffffc0802024c8: 03 b5 09 00  	ld	a0, 0(s3)
ffffffc0802024cc: 93 15 49 00  	slli	a1, s2, 4
ffffffc0802024d0: 33 06 b5 00  	add	a2, a0, a1
ffffffc0802024d4: 83 36 04 fa  	ld	a3, -96(s0)
ffffffc0802024d8: 03 35 84 f9  	ld	a0, -104(s0)
ffffffc0802024dc: 0c 62	ld	a1, 0(a2)
ffffffc0802024de: 10 66	ld	a2, 8(a2)
ffffffc0802024e0: 94 6e	ld	a3, 24(a3)
ffffffc0802024e2: 82 96	jalr	a3
ffffffc0802024e4: 19 c1	beqz	a0, 0xffffffc0802024ea <.LBB30_32+0x142>
ffffffc0802024e6: 05 45	li	a0, 1
ffffffc0802024e8: 11 a0	j	0xffffffc0802024ec <.LBB30_32+0x144>
ffffffc0802024ea: 01 45	li	a0, 0
ffffffc0802024ec: aa 60	ld	ra, 136(sp)
ffffffc0802024ee: 0a 64	ld	s0, 128(sp)
ffffffc0802024f0: e6 74	ld	s1, 120(sp)
ffffffc0802024f2: 46 79	ld	s2, 112(sp)
ffffffc0802024f4: a6 79	ld	s3, 104(sp)
ffffffc0802024f6: 06 7a	ld	s4, 96(sp)
ffffffc0802024f8: e6 6a	ld	s5, 88(sp)
ffffffc0802024fa: 46 6b	ld	s6, 80(sp)
ffffffc0802024fc: a6 6b	ld	s7, 72(sp)
ffffffc0802024fe: 49 61	addi	sp, sp, 144
ffffffc080202500: 82 80	ret

ffffffc080202502 <_$LT$core..fmt..Arguments$u20$as$u20$core..fmt..Display$GT$::fmt::hbc49178a34fae159>:
ffffffc080202502: 39 71	addi	sp, sp, -64
ffffffc080202504: 06 fc	sd	ra, 56(sp)
ffffffc080202506: 22 f8	sd	s0, 48(sp)
ffffffc080202508: 80 00	addi	s0, sp, 64
ffffffc08020250a: 10 75	ld	a2, 40(a0)
ffffffc08020250c: 18 71	ld	a4, 32(a0)
ffffffc08020250e: 1c 6d	ld	a5, 24(a0)
ffffffc080202510: 23 34 c4 fe  	sd	a2, -24(s0)
ffffffc080202514: 94 71	ld	a3, 32(a1)
ffffffc080202516: 23 30 e4 fe  	sd	a4, -32(s0)
ffffffc08020251a: 23 3c f4 fc  	sd	a5, -40(s0)
ffffffc08020251e: 10 69	ld	a2, 16(a0)
ffffffc080202520: 18 65	ld	a4, 8(a0)
ffffffc080202522: 08 61	ld	a0, 0(a0)
ffffffc080202524: 8c 75	ld	a1, 40(a1)
ffffffc080202526: 23 38 c4 fc  	sd	a2, -48(s0)
ffffffc08020252a: 23 34 e4 fc  	sd	a4, -56(s0)
ffffffc08020252e: 23 30 a4 fc  	sd	a0, -64(s0)
ffffffc080202532: 13 06 04 fc  	addi	a2, s0, -64
ffffffc080202536: 36 85	mv	a0, a3
ffffffc080202538: 97 00 00 00  	auipc	ra, 0
ffffffc08020253c: e7 80 a0 e0  	jalr	-502(ra)
ffffffc080202540: e2 70	ld	ra, 56(sp)
ffffffc080202542: 42 74	ld	s0, 48(sp)
ffffffc080202544: 21 61	addi	sp, sp, 64
ffffffc080202546: 82 80	ret

ffffffc080202548 <core::fmt::Formatter::pad_integral::h05b5426713aa08de>:
ffffffc080202548: 19 71	addi	sp, sp, -128
ffffffc08020254a: 86 fc	sd	ra, 120(sp)
ffffffc08020254c: a2 f8	sd	s0, 112(sp)
ffffffc08020254e: a6 f4	sd	s1, 104(sp)
ffffffc080202550: ca f0	sd	s2, 96(sp)
ffffffc080202552: ce ec	sd	s3, 88(sp)
ffffffc080202554: d2 e8	sd	s4, 80(sp)
ffffffc080202556: d6 e4	sd	s5, 72(sp)
ffffffc080202558: da e0	sd	s6, 64(sp)
ffffffc08020255a: 5e fc	sd	s7, 56(sp)
ffffffc08020255c: 62 f8	sd	s8, 48(sp)
ffffffc08020255e: 66 f4	sd	s9, 40(sp)
ffffffc080202560: 6a f0	sd	s10, 32(sp)
ffffffc080202562: 6e ec	sd	s11, 24(sp)
ffffffc080202564: 00 01	addi	s0, sp, 128
ffffffc080202566: be 89	mv	s3, a5
ffffffc080202568: ba 8c	mv	s9, a4
ffffffc08020256a: 36 8a	mv	s4, a3
ffffffc08020256c: b2 8a	mv	s5, a2
ffffffc08020256e: 2a 89	mv	s2, a0
ffffffc080202570: b9 c1	beqz	a1, 0xffffffc0802025b6 <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0x6e>
ffffffc080202572: 03 65 09 03  	lwu	a0, 48(s2)
ffffffc080202576: 93 75 15 00  	andi	a1, a0, 1
ffffffc08020257a: 37 0b 11 00  	lui	s6, 272
ffffffc08020257e: 99 c1	beqz	a1, 0xffffffc080202584 <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0x3c>
ffffffc080202580: 13 0b b0 02  	li	s6, 43
ffffffc080202584: 33 8d 35 01  	add	s10, a1, s3
ffffffc080202588: 93 75 45 00  	andi	a1, a0, 4
ffffffc08020258c: 95 cd	beqz	a1, 0xffffffc0802025c8 <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0x80>
ffffffc08020258e: 81 45	li	a1, 0
ffffffc080202590: 63 0e 0a 00  	beqz	s4, 0xffffffc0802025ac <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0x64>
ffffffc080202594: 52 86	mv	a2, s4
ffffffc080202596: d6 86	mv	a3, s5
ffffffc080202598: 03 87 06 00  	lb	a4, 0(a3)
ffffffc08020259c: 85 06	addi	a3, a3, 1
ffffffc08020259e: 13 27 07 fc  	slti	a4, a4, -64
ffffffc0802025a2: 13 47 17 00  	xori	a4, a4, 1
ffffffc0802025a6: 7d 16	addi	a2, a2, -1
ffffffc0802025a8: ba 95	add	a1, a1, a4
ffffffc0802025aa: 7d f6	bnez	a2, 0xffffffc080202598 <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0x50>
ffffffc0802025ac: 2e 9d	add	s10, s10, a1
ffffffc0802025ae: 83 35 09 00  	ld	a1, 0(s2)
ffffffc0802025b2: 99 ed	bnez	a1, 0xffffffc0802025d0 <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0x88>
ffffffc0802025b4: b1 a0	j	0xffffffc080202600 <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0xb8>
ffffffc0802025b6: 03 25 09 03  	lw	a0, 48(s2)
ffffffc0802025ba: 13 8d 19 00  	addi	s10, s3, 1
ffffffc0802025be: 13 0b d0 02  	li	s6, 45
ffffffc0802025c2: 93 75 45 00  	andi	a1, a0, 4
ffffffc0802025c6: e1 f5	bnez	a1, 0xffffffc08020258e <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0x46>
ffffffc0802025c8: 81 4a	li	s5, 0
ffffffc0802025ca: 83 35 09 00  	ld	a1, 0(s2)
ffffffc0802025ce: 8d c9	beqz	a1, 0xffffffc080202600 <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0xb8>
ffffffc0802025d0: 83 3d 89 00  	ld	s11, 8(s2)
ffffffc0802025d4: 63 76 bd 03  	bgeu	s10, s11, 0xffffffc080202600 <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0xb8>
ffffffc0802025d8: 21 89	andi	a0, a0, 8
ffffffc0802025da: 49 e5	bnez	a0, 0xffffffc080202664 <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0x11c>
ffffffc0802025dc: 83 45 89 03  	lbu	a1, 56(s2)
ffffffc0802025e0: 0d 46	li	a2, 3
ffffffc0802025e2: 05 45	li	a0, 1
ffffffc0802025e4: 63 83 c5 00  	beq	a1, a2, 0xffffffc0802025ea <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0xa2>
ffffffc0802025e8: 2e 85	mv	a0, a1
ffffffc0802025ea: 93 75 35 00  	andi	a1, a0, 3
ffffffc0802025ee: 33 85 ad 41  	sub	a0, s11, s10
ffffffc0802025f2: e6 8d	mv	s11, s9
ffffffc0802025f4: e1 c5	beqz	a1, 0xffffffc0802026bc <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0x174>
ffffffc0802025f6: 05 46	li	a2, 1
ffffffc0802025f8: 63 95 c5 0c  	bne	a1, a2, 0xffffffc0802026c2 <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0x17a>
ffffffc0802025fc: 01 4d	li	s10, 0
ffffffc0802025fe: f9 a0	j	0xffffffc0802026cc <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0x184>
ffffffc080202600: 03 3c 09 02  	ld	s8, 32(s2)
ffffffc080202604: 83 34 89 02  	ld	s1, 40(s2)
ffffffc080202608: 62 85	mv	a0, s8
ffffffc08020260a: a6 85	mv	a1, s1
ffffffc08020260c: 5a 86	mv	a2, s6
ffffffc08020260e: d6 86	mv	a3, s5
ffffffc080202610: 52 87	mv	a4, s4
ffffffc080202612: 97 00 00 00  	auipc	ra, 0
ffffffc080202616: e7 80 e0 14  	jalr	334(ra)
ffffffc08020261a: 85 4b	li	s7, 1
ffffffc08020261c: 0d c1	beqz	a0, 0xffffffc08020263e <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0xf6>
ffffffc08020261e: 5e 85	mv	a0, s7
ffffffc080202620: e6 70	ld	ra, 120(sp)
ffffffc080202622: 46 74	ld	s0, 112(sp)
ffffffc080202624: a6 74	ld	s1, 104(sp)
ffffffc080202626: 06 79	ld	s2, 96(sp)
ffffffc080202628: e6 69	ld	s3, 88(sp)
ffffffc08020262a: 46 6a	ld	s4, 80(sp)
ffffffc08020262c: a6 6a	ld	s5, 72(sp)
ffffffc08020262e: 06 6b	ld	s6, 64(sp)
ffffffc080202630: e2 7b	ld	s7, 56(sp)
ffffffc080202632: 42 7c	ld	s8, 48(sp)
ffffffc080202634: a2 7c	ld	s9, 40(sp)
ffffffc080202636: 02 7d	ld	s10, 32(sp)
ffffffc080202638: e2 6d	ld	s11, 24(sp)
ffffffc08020263a: 09 61	addi	sp, sp, 128
ffffffc08020263c: 82 80	ret
ffffffc08020263e: 9c 6c	ld	a5, 24(s1)
ffffffc080202640: 62 85	mv	a0, s8
ffffffc080202642: e6 85	mv	a1, s9
ffffffc080202644: 4e 86	mv	a2, s3
ffffffc080202646: e6 70	ld	ra, 120(sp)
ffffffc080202648: 46 74	ld	s0, 112(sp)
ffffffc08020264a: a6 74	ld	s1, 104(sp)
ffffffc08020264c: 06 79	ld	s2, 96(sp)
ffffffc08020264e: e6 69	ld	s3, 88(sp)
ffffffc080202650: 46 6a	ld	s4, 80(sp)
ffffffc080202652: a6 6a	ld	s5, 72(sp)
ffffffc080202654: 06 6b	ld	s6, 64(sp)
ffffffc080202656: e2 7b	ld	s7, 56(sp)
ffffffc080202658: 42 7c	ld	s8, 48(sp)
ffffffc08020265a: a2 7c	ld	s9, 40(sp)
ffffffc08020265c: 02 7d	ld	s10, 32(sp)
ffffffc08020265e: e2 6d	ld	s11, 24(sp)
ffffffc080202660: 09 61	addi	sp, sp, 128
ffffffc080202662: 82 87	jr	a5
ffffffc080202664: 23 38 94 f9  	sd	s9, -112(s0)
ffffffc080202668: 83 24 49 03  	lw	s1, 52(s2)
ffffffc08020266c: 13 05 00 03  	li	a0, 48
ffffffc080202670: 83 45 89 03  	lbu	a1, 56(s2)
ffffffc080202674: 23 34 b4 f8  	sd	a1, -120(s0)
ffffffc080202678: 03 3c 09 02  	ld	s8, 32(s2)
ffffffc08020267c: 83 3c 89 02  	ld	s9, 40(s2)
ffffffc080202680: 23 2a a9 02  	sw	a0, 52(s2)
ffffffc080202684: 85 4b	li	s7, 1
ffffffc080202686: 23 0c 79 03  	sb	s7, 56(s2)
ffffffc08020268a: 62 85	mv	a0, s8
ffffffc08020268c: e6 85	mv	a1, s9
ffffffc08020268e: 5a 86	mv	a2, s6
ffffffc080202690: d6 86	mv	a3, s5
ffffffc080202692: 52 87	mv	a4, s4
ffffffc080202694: 97 00 00 00  	auipc	ra, 0
ffffffc080202698: e7 80 c0 0c  	jalr	204(ra)
ffffffc08020269c: 49 f1	bnez	a0, 0xffffffc08020261e <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0xd6>
ffffffc08020269e: 26 8a	mv	s4, s1
ffffffc0802026a0: 33 85 ad 41  	sub	a0, s11, s10
ffffffc0802026a4: 93 04 15 00  	addi	s1, a0, 1
ffffffc0802026a8: fd 14	addi	s1, s1, -1
ffffffc0802026aa: d1 c4	beqz	s1, 0xffffffc080202736 <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0x1ee>
ffffffc0802026ac: 03 b6 0c 02  	ld	a2, 32(s9)
ffffffc0802026b0: 93 05 00 03  	li	a1, 48
ffffffc0802026b4: 62 85	mv	a0, s8
ffffffc0802026b6: 02 96	jalr	a2
ffffffc0802026b8: 65 d9	beqz	a0, 0xffffffc0802026a8 <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0x160>
ffffffc0802026ba: 95 b7	j	0xffffffc08020261e <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0xd6>
ffffffc0802026bc: 2a 8d	mv	s10, a0
ffffffc0802026be: 2e 85	mv	a0, a1
ffffffc0802026c0: 31 a0	j	0xffffffc0802026cc <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0x184>
ffffffc0802026c2: 93 05 15 00  	addi	a1, a0, 1
ffffffc0802026c6: 05 81	srli	a0, a0, 1
ffffffc0802026c8: 13 dd 15 00  	srli	s10, a1, 1
ffffffc0802026cc: 03 3c 09 02  	ld	s8, 32(s2)
ffffffc0802026d0: 83 3c 89 02  	ld	s9, 40(s2)
ffffffc0802026d4: 03 29 49 03  	lw	s2, 52(s2)
ffffffc0802026d8: 93 04 15 00  	addi	s1, a0, 1
ffffffc0802026dc: fd 14	addi	s1, s1, -1
ffffffc0802026de: 89 c8	beqz	s1, 0xffffffc0802026f0 <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0x1a8>
ffffffc0802026e0: 03 b6 0c 02  	ld	a2, 32(s9)
ffffffc0802026e4: 62 85	mv	a0, s8
ffffffc0802026e6: ca 85	mv	a1, s2
ffffffc0802026e8: 02 96	jalr	a2
ffffffc0802026ea: 6d d9	beqz	a0, 0xffffffc0802026dc <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0x194>
ffffffc0802026ec: 85 4b	li	s7, 1
ffffffc0802026ee: 05 bf	j	0xffffffc08020261e <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0xd6>
ffffffc0802026f0: 37 05 11 00  	lui	a0, 272
ffffffc0802026f4: 85 4b	li	s7, 1
ffffffc0802026f6: e3 04 a9 f2  	beq	s2, a0, 0xffffffc08020261e <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0xd6>
ffffffc0802026fa: 62 85	mv	a0, s8
ffffffc0802026fc: e6 85	mv	a1, s9
ffffffc0802026fe: 5a 86	mv	a2, s6
ffffffc080202700: d6 86	mv	a3, s5
ffffffc080202702: 52 87	mv	a4, s4
ffffffc080202704: 97 00 00 00  	auipc	ra, 0
ffffffc080202708: e7 80 c0 05  	jalr	92(ra)
ffffffc08020270c: 09 f9	bnez	a0, 0xffffffc08020261e <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0xd6>
ffffffc08020270e: 83 b6 8c 01  	ld	a3, 24(s9)
ffffffc080202712: 62 85	mv	a0, s8
ffffffc080202714: ee 85	mv	a1, s11
ffffffc080202716: 4e 86	mv	a2, s3
ffffffc080202718: 82 96	jalr	a3
ffffffc08020271a: 11 f1	bnez	a0, 0xffffffc08020261e <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0xd6>
ffffffc08020271c: 81 44	li	s1, 0
ffffffc08020271e: 63 0d 9d 02  	beq	s10, s1, 0xffffffc080202758 <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0x210>
ffffffc080202722: 03 b6 0c 02  	ld	a2, 32(s9)
ffffffc080202726: 85 04	addi	s1, s1, 1
ffffffc080202728: 62 85	mv	a0, s8
ffffffc08020272a: ca 85	mv	a1, s2
ffffffc08020272c: 02 96	jalr	a2
ffffffc08020272e: 65 d9	beqz	a0, 0xffffffc08020271e <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0x1d6>
ffffffc080202730: 13 85 f4 ff  	addi	a0, s1, -1
ffffffc080202734: 1d a0	j	0xffffffc08020275a <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0x212>
ffffffc080202736: 83 b6 8c 01  	ld	a3, 24(s9)
ffffffc08020273a: 62 85	mv	a0, s8
ffffffc08020273c: 83 35 04 f9  	ld	a1, -112(s0)
ffffffc080202740: 4e 86	mv	a2, s3
ffffffc080202742: 82 96	jalr	a3
ffffffc080202744: e3 1d 05 ec  	bnez	a0, 0xffffffc08020261e <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0xd6>
ffffffc080202748: 81 4b	li	s7, 0
ffffffc08020274a: 23 2a 49 03  	sw	s4, 52(s2)
ffffffc08020274e: 03 35 84 f8  	ld	a0, -120(s0)
ffffffc080202752: 23 0c a9 02  	sb	a0, 56(s2)
ffffffc080202756: e1 b5	j	0xffffffc08020261e <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0xd6>
ffffffc080202758: 6a 85	mv	a0, s10
ffffffc08020275a: b3 3b a5 01  	sltu	s7, a0, s10
ffffffc08020275e: c1 b5	j	0xffffffc08020261e <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0xd6>

ffffffc080202760 <core::fmt::Formatter::pad_integral::write_prefix::h22b9269c3da895e1>:
ffffffc080202760: 79 71	addi	sp, sp, -48
ffffffc080202762: 06 f4	sd	ra, 40(sp)
ffffffc080202764: 22 f0	sd	s0, 32(sp)
ffffffc080202766: 26 ec	sd	s1, 24(sp)
ffffffc080202768: 4a e8	sd	s2, 16(sp)
ffffffc08020276a: 4e e4	sd	s3, 8(sp)
ffffffc08020276c: 52 e0	sd	s4, 0(sp)
ffffffc08020276e: 00 18	addi	s0, sp, 48
ffffffc080202770: 9b 07 06 00  	sext.w	a5, a2
ffffffc080202774: 37 08 11 00  	lui	a6, 272
ffffffc080202778: 3a 89	mv	s2, a4
ffffffc08020277a: b6 84	mv	s1, a3
ffffffc08020277c: 2e 8a	mv	s4, a1
ffffffc08020277e: aa 89	mv	s3, a0
ffffffc080202780: 63 8a 07 01  	beq	a5, a6, 0xffffffc080202794 <core::fmt::Formatter::pad_integral::write_prefix::h22b9269c3da895e1+0x34>
ffffffc080202784: 83 36 0a 02  	ld	a3, 32(s4)
ffffffc080202788: 4e 85	mv	a0, s3
ffffffc08020278a: b2 85	mv	a1, a2
ffffffc08020278c: 82 96	jalr	a3
ffffffc08020278e: aa 85	mv	a1, a0
ffffffc080202790: 05 45	li	a0, 1
ffffffc080202792: 85 e1	bnez	a1, 0xffffffc0802027b2 <core::fmt::Formatter::pad_integral::write_prefix::h22b9269c3da895e1+0x52>
ffffffc080202794: 91 cc	beqz	s1, 0xffffffc0802027b0 <core::fmt::Formatter::pad_integral::write_prefix::h22b9269c3da895e1+0x50>
ffffffc080202796: 83 37 8a 01  	ld	a5, 24(s4)
ffffffc08020279a: 4e 85	mv	a0, s3
ffffffc08020279c: a6 85	mv	a1, s1
ffffffc08020279e: 4a 86	mv	a2, s2
ffffffc0802027a0: a2 70	ld	ra, 40(sp)
ffffffc0802027a2: 02 74	ld	s0, 32(sp)
ffffffc0802027a4: e2 64	ld	s1, 24(sp)
ffffffc0802027a6: 42 69	ld	s2, 16(sp)
ffffffc0802027a8: a2 69	ld	s3, 8(sp)
ffffffc0802027aa: 02 6a	ld	s4, 0(sp)
ffffffc0802027ac: 45 61	addi	sp, sp, 48
ffffffc0802027ae: 82 87	jr	a5
ffffffc0802027b0: 01 45	li	a0, 0
ffffffc0802027b2: a2 70	ld	ra, 40(sp)
ffffffc0802027b4: 02 74	ld	s0, 32(sp)
ffffffc0802027b6: e2 64	ld	s1, 24(sp)
ffffffc0802027b8: 42 69	ld	s2, 16(sp)
ffffffc0802027ba: a2 69	ld	s3, 8(sp)
ffffffc0802027bc: 02 6a	ld	s4, 0(sp)
ffffffc0802027be: 45 61	addi	sp, sp, 48
ffffffc0802027c0: 82 80	ret

ffffffc0802027c2 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3>:
ffffffc0802027c2: 5d 71	addi	sp, sp, -80
ffffffc0802027c4: 86 e4	sd	ra, 72(sp)
ffffffc0802027c6: a2 e0	sd	s0, 64(sp)
ffffffc0802027c8: 26 fc	sd	s1, 56(sp)
ffffffc0802027ca: 4a f8	sd	s2, 48(sp)
ffffffc0802027cc: 4e f4	sd	s3, 40(sp)
ffffffc0802027ce: 52 f0	sd	s4, 32(sp)
ffffffc0802027d0: 56 ec	sd	s5, 24(sp)
ffffffc0802027d2: 5a e8	sd	s6, 16(sp)
ffffffc0802027d4: 5e e4	sd	s7, 8(sp)
ffffffc0802027d6: 62 e0	sd	s8, 0(sp)
ffffffc0802027d8: 80 08	addi	s0, sp, 80
ffffffc0802027da: 83 32 05 00  	ld	t0, 0(a0)
ffffffc0802027de: 14 69	ld	a3, 16(a0)
ffffffc0802027e0: 13 87 f2 ff  	addi	a4, t0, -1
ffffffc0802027e4: 33 37 e0 00  	snez	a4, a4
ffffffc0802027e8: 93 87 f6 ff  	addi	a5, a3, -1
ffffffc0802027ec: b3 37 f0 00  	snez	a5, a5
ffffffc0802027f0: 7d 8f	and	a4, a4, a5
ffffffc0802027f2: b2 89	mv	s3, a2
ffffffc0802027f4: 2e 89	mv	s2, a1
ffffffc0802027f6: 63 18 07 1a  	bnez	a4, 0xffffffc0802029a6 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1e4>
ffffffc0802027fa: 85 45	li	a1, 1
ffffffc0802027fc: 63 9a b6 10  	bne	a3, a1, 0xffffffc080202910 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc080202800: 10 6d	ld	a2, 24(a0)
ffffffc080202802: 81 45	li	a1, 0
ffffffc080202804: b3 03 39 01  	add	t2, s2, s3
ffffffc080202808: 93 07 16 00  	addi	a5, a2, 1
ffffffc08020280c: 37 03 11 00  	lui	t1, 272
ffffffc080202810: 13 08 f0 0d  	li	a6, 223
ffffffc080202814: 93 08 00 0f  	li	a7, 240
ffffffc080202818: 4a 86	mv	a2, s2
ffffffc08020281a: 01 a8	j	0xffffffc08020282a <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x68>
ffffffc08020281c: 93 04 16 00  	addi	s1, a2, 1
ffffffc080202820: 91 8d	sub	a1, a1, a2
ffffffc080202822: a6 95	add	a1, a1, s1
ffffffc080202824: 26 86	mv	a2, s1
ffffffc080202826: 63 85 66 0e  	beq	a3, t1, 0xffffffc080202910 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc08020282a: fd 17	addi	a5, a5, -1
ffffffc08020282c: bd c7	beqz	a5, 0xffffffc08020289a <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0xd8>
ffffffc08020282e: 63 01 76 0e  	beq	a2, t2, 0xffffffc080202910 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc080202832: 03 07 06 00  	lb	a4, 0(a2)
ffffffc080202836: 93 76 f7 0f  	andi	a3, a4, 255
ffffffc08020283a: e3 51 07 fe  	bgez	a4, 0xffffffc08020281c <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x5a>
ffffffc08020283e: 03 47 16 00  	lbu	a4, 1(a2)
ffffffc080202842: 93 fe f6 01  	andi	t4, a3, 31
ffffffc080202846: 13 77 f7 03  	andi	a4, a4, 63
ffffffc08020284a: 63 7b d8 02  	bgeu	a6, a3, 0xffffffc080202880 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0xbe>
ffffffc08020284e: 83 44 26 00  	lbu	s1, 2(a2)
ffffffc080202852: 1a 07	slli	a4, a4, 6
ffffffc080202854: 93 f4 f4 03  	andi	s1, s1, 63
ffffffc080202858: 33 6e 97 00  	or	t3, a4, s1
ffffffc08020285c: 63 e8 16 03  	bltu	a3, a7, 0xffffffc08020288c <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0xca>
ffffffc080202860: 83 46 36 00  	lbu	a3, 3(a2)
ffffffc080202864: 13 97 de 03  	slli	a4, t4, 61
ffffffc080202868: 2d 93	srli	a4, a4, 43
ffffffc08020286a: 93 14 6e 00  	slli	s1, t3, 6
ffffffc08020286e: 93 f6 f6 03  	andi	a3, a3, 63
ffffffc080202872: c5 8e	or	a3, a3, s1
ffffffc080202874: d9 8e	or	a3, a3, a4
ffffffc080202876: 63 8d 66 08  	beq	a3, t1, 0xffffffc080202910 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc08020287a: 93 04 46 00  	addi	s1, a2, 4
ffffffc08020287e: 4d b7	j	0xffffffc080202820 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x5e>
ffffffc080202880: 93 04 26 00  	addi	s1, a2, 2
ffffffc080202884: 93 96 6e 00  	slli	a3, t4, 6
ffffffc080202888: d9 8e	or	a3, a3, a4
ffffffc08020288a: 59 bf	j	0xffffffc080202820 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x5e>
ffffffc08020288c: 93 04 36 00  	addi	s1, a2, 3
ffffffc080202890: 93 96 ce 00  	slli	a3, t4, 12
ffffffc080202894: b3 66 de 00  	or	a3, t3, a3
ffffffc080202898: 61 b7	j	0xffffffc080202820 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x5e>
ffffffc08020289a: 63 0b 76 06  	beq	a2, t2, 0xffffffc080202910 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc08020289e: 83 06 06 00  	lb	a3, 0(a2)
ffffffc0802028a2: 63 d3 06 04  	bgez	a3, 0xffffffc0802028e8 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x126>
ffffffc0802028a6: 93 f6 f6 0f  	andi	a3, a3, 255
ffffffc0802028aa: 13 07 00 0e  	li	a4, 224
ffffffc0802028ae: 63 ed e6 02  	bltu	a3, a4, 0xffffffc0802028e8 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x126>
ffffffc0802028b2: 13 07 00 0f  	li	a4, 240
ffffffc0802028b6: 63 e9 e6 02  	bltu	a3, a4, 0xffffffc0802028e8 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x126>
ffffffc0802028ba: 03 47 16 00  	lbu	a4, 1(a2)
ffffffc0802028be: 83 47 26 00  	lbu	a5, 2(a2)
ffffffc0802028c2: 13 77 f7 03  	andi	a4, a4, 63
ffffffc0802028c6: 93 f7 f7 03  	andi	a5, a5, 63
ffffffc0802028ca: 03 46 36 00  	lbu	a2, 3(a2)
ffffffc0802028ce: f6 16	slli	a3, a3, 61
ffffffc0802028d0: ad 92	srli	a3, a3, 43
ffffffc0802028d2: 32 07	slli	a4, a4, 12
ffffffc0802028d4: 9a 07	slli	a5, a5, 6
ffffffc0802028d6: 5d 8f	or	a4, a4, a5
ffffffc0802028d8: 13 76 f6 03  	andi	a2, a2, 63
ffffffc0802028dc: 59 8e	or	a2, a2, a4
ffffffc0802028de: 55 8e	or	a2, a2, a3
ffffffc0802028e0: b7 06 11 00  	lui	a3, 272
ffffffc0802028e4: 63 06 d6 02  	beq	a2, a3, 0xffffffc080202910 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc0802028e8: 85 c1	beqz	a1, 0xffffffc080202908 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x146>
ffffffc0802028ea: 63 fd 35 01  	bgeu	a1, s3, 0xffffffc080202904 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x142>
ffffffc0802028ee: 33 06 b9 00  	add	a2, s2, a1
ffffffc0802028f2: 03 06 06 00  	lb	a2, 0(a2)
ffffffc0802028f6: 93 06 00 fc  	li	a3, -64
ffffffc0802028fa: 63 57 d6 00  	bge	a2, a3, 0xffffffc080202908 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x146>
ffffffc0802028fe: 01 46	li	a2, 0
ffffffc080202900: 11 e6	bnez	a2, 0xffffffc08020290c <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14a>
ffffffc080202902: 39 a0	j	0xffffffc080202910 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc080202904: e3 9d 35 ff  	bne	a1, s3, 0xffffffc0802028fe <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x13c>
ffffffc080202908: 4a 86	mv	a2, s2
ffffffc08020290a: 19 c2	beqz	a2, 0xffffffc080202910 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc08020290c: ae 89	mv	s3, a1
ffffffc08020290e: 32 89	mv	s2, a2
ffffffc080202910: 63 8b 02 08  	beqz	t0, 0xffffffc0802029a6 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1e4>
ffffffc080202914: 03 38 85 00  	ld	a6, 8(a0)
ffffffc080202918: 93 05 00 02  	li	a1, 32
ffffffc08020291c: 63 f2 b9 02  	bgeu	s3, a1, 0xffffffc080202940 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x17e>
ffffffc080202920: 81 4f	li	t6, 0
ffffffc080202922: 63 80 09 06  	beqz	s3, 0xffffffc080202982 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1c0>
ffffffc080202926: ce 85	mv	a1, s3
ffffffc080202928: ca 86	mv	a3, s2
ffffffc08020292a: 03 86 06 00  	lb	a2, 0(a3)
ffffffc08020292e: 85 06	addi	a3, a3, 1
ffffffc080202930: 13 26 06 fc  	slti	a2, a2, -64
ffffffc080202934: 13 46 16 00  	xori	a2, a2, 1
ffffffc080202938: fd 15	addi	a1, a1, -1
ffffffc08020293a: b2 9f	add	t6, t6, a2
ffffffc08020293c: fd f5	bnez	a1, 0xffffffc08020292a <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x168>
ffffffc08020293e: 91 a0	j	0xffffffc080202982 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1c0>
ffffffc080202940: 93 05 79 00  	addi	a1, s2, 7
ffffffc080202944: 93 f7 85 ff  	andi	a5, a1, -8
ffffffc080202948: 33 87 27 41  	sub	a4, a5, s2
ffffffc08020294c: 63 ee e9 00  	bltu	s3, a4, 0xffffffc080202968 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1a6>
ffffffc080202950: b3 88 e9 40  	sub	a7, s3, a4
ffffffc080202954: 13 d3 38 00  	srli	t1, a7, 3
ffffffc080202958: 93 35 13 00  	seqz	a1, t1
ffffffc08020295c: 13 36 97 00  	sltiu	a2, a4, 9
ffffffc080202960: 13 46 16 00  	xori	a2, a2, 1
ffffffc080202964: d1 8d	or	a1, a1, a2
ffffffc080202966: e9 c5	beqz	a1, 0xffffffc080202a30 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x26e>
ffffffc080202968: 81 4f	li	t6, 0
ffffffc08020296a: ce 85	mv	a1, s3
ffffffc08020296c: ca 86	mv	a3, s2
ffffffc08020296e: 03 87 06 00  	lb	a4, 0(a3)
ffffffc080202972: 85 06	addi	a3, a3, 1
ffffffc080202974: 13 27 07 fc  	slti	a4, a4, -64
ffffffc080202978: 13 47 17 00  	xori	a4, a4, 1
ffffffc08020297c: fd 15	addi	a1, a1, -1
ffffffc08020297e: ba 9f	add	t6, t6, a4
ffffffc080202980: fd f5	bnez	a1, 0xffffffc08020296e <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1ac>
ffffffc080202982: 63 f2 0f 03  	bgeu	t6, a6, 0xffffffc0802029a6 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1e4>
ffffffc080202986: 83 45 85 03  	lbu	a1, 56(a0)
ffffffc08020298a: 0d 46	li	a2, 3
ffffffc08020298c: 81 46	li	a3, 0
ffffffc08020298e: 63 83 c5 00  	beq	a1, a2, 0xffffffc080202994 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1d2>
ffffffc080202992: ae 86	mv	a3, a1
ffffffc080202994: 8d 8a	andi	a3, a3, 3
ffffffc080202996: b3 05 f8 41  	sub	a1, a6, t6
ffffffc08020299a: 9d c6	beqz	a3, 0xffffffc0802029c8 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x206>
ffffffc08020299c: 05 46	li	a2, 1
ffffffc08020299e: 63 98 c6 02  	bne	a3, a2, 0xffffffc0802029ce <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x20c>
ffffffc0802029a2: 01 4b	li	s6, 0
ffffffc0802029a4: 15 a8	j	0xffffffc0802029d8 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x216>
ffffffc0802029a6: 0c 75	ld	a1, 40(a0)
ffffffc0802029a8: 08 71	ld	a0, 32(a0)
ffffffc0802029aa: 9c 6d	ld	a5, 24(a1)
ffffffc0802029ac: ca 85	mv	a1, s2
ffffffc0802029ae: 4e 86	mv	a2, s3
ffffffc0802029b0: a6 60	ld	ra, 72(sp)
ffffffc0802029b2: 06 64	ld	s0, 64(sp)
ffffffc0802029b4: e2 74	ld	s1, 56(sp)
ffffffc0802029b6: 42 79	ld	s2, 48(sp)
ffffffc0802029b8: a2 79	ld	s3, 40(sp)
ffffffc0802029ba: 02 7a	ld	s4, 32(sp)
ffffffc0802029bc: e2 6a	ld	s5, 24(sp)
ffffffc0802029be: 42 6b	ld	s6, 16(sp)
ffffffc0802029c0: a2 6b	ld	s7, 8(sp)
ffffffc0802029c2: 02 6c	ld	s8, 0(sp)
ffffffc0802029c4: 61 61	addi	sp, sp, 80
ffffffc0802029c6: 82 87	jr	a5
ffffffc0802029c8: 2e 8b	mv	s6, a1
ffffffc0802029ca: b6 85	mv	a1, a3
ffffffc0802029cc: 31 a0	j	0xffffffc0802029d8 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x216>
ffffffc0802029ce: 13 86 15 00  	addi	a2, a1, 1
ffffffc0802029d2: 85 81	srli	a1, a1, 1
ffffffc0802029d4: 13 5b 16 00  	srli	s6, a2, 1
ffffffc0802029d8: 03 3a 05 02  	ld	s4, 32(a0)
ffffffc0802029dc: 83 3b 85 02  	ld	s7, 40(a0)
ffffffc0802029e0: 03 2c 45 03  	lw	s8, 52(a0)
ffffffc0802029e4: 93 84 15 00  	addi	s1, a1, 1
ffffffc0802029e8: fd 14	addi	s1, s1, -1
ffffffc0802029ea: 89 c8	beqz	s1, 0xffffffc0802029fc <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x23a>
ffffffc0802029ec: 03 b6 0b 02  	ld	a2, 32(s7)
ffffffc0802029f0: 52 85	mv	a0, s4
ffffffc0802029f2: e2 85	mv	a1, s8
ffffffc0802029f4: 02 96	jalr	a2
ffffffc0802029f6: 6d d9	beqz	a0, 0xffffffc0802029e8 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x226>
ffffffc0802029f8: 85 4a	li	s5, 1
ffffffc0802029fa: 61 a2	j	0xffffffc080202b82 <.LBB34_77+0x104>
ffffffc0802029fc: 37 05 11 00  	lui	a0, 272
ffffffc080202a00: 85 4a	li	s5, 1
ffffffc080202a02: 63 00 ac 18  	beq	s8, a0, 0xffffffc080202b82 <.LBB34_77+0x104>
ffffffc080202a06: 83 b6 8b 01  	ld	a3, 24(s7)
ffffffc080202a0a: 52 85	mv	a0, s4
ffffffc080202a0c: ca 85	mv	a1, s2
ffffffc080202a0e: 4e 86	mv	a2, s3
ffffffc080202a10: 82 96	jalr	a3
ffffffc080202a12: 63 18 05 16  	bnez	a0, 0xffffffc080202b82 <.LBB34_77+0x104>
ffffffc080202a16: 81 44	li	s1, 0
ffffffc080202a18: 63 02 9b 16  	beq	s6, s1, 0xffffffc080202b7c <.LBB34_77+0xfe>
ffffffc080202a1c: 03 b6 0b 02  	ld	a2, 32(s7)
ffffffc080202a20: 85 04	addi	s1, s1, 1
ffffffc080202a22: 52 85	mv	a0, s4
ffffffc080202a24: e2 85	mv	a1, s8
ffffffc080202a26: 02 96	jalr	a2
ffffffc080202a28: 65 d9	beqz	a0, 0xffffffc080202a18 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x256>
ffffffc080202a2a: 13 85 f4 ff  	addi	a0, s1, -1
ffffffc080202a2e: 81 aa	j	0xffffffc080202b7e <.LBB34_77+0x100>
ffffffc080202a30: 13 f6 78 00  	andi	a2, a7, 7
ffffffc080202a34: 81 45	li	a1, 0
ffffffc080202a36: 11 cf	beqz	a4, 0xffffffc080202a52 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x290>
ffffffc080202a38: b3 07 f9 40  	sub	a5, s2, a5
ffffffc080202a3c: ca 84	mv	s1, s2
ffffffc080202a3e: 83 86 04 00  	lb	a3, 0(s1)
ffffffc080202a42: 85 04	addi	s1, s1, 1
ffffffc080202a44: 93 a6 06 fc  	slti	a3, a3, -64
ffffffc080202a48: 93 c6 16 00  	xori	a3, a3, 1
ffffffc080202a4c: 85 07	addi	a5, a5, 1
ffffffc080202a4e: b6 95	add	a1, a1, a3
ffffffc080202a50: fd f7	bnez	a5, 0xffffffc080202a3e <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x27c>
ffffffc080202a52: b3 03 e9 00  	add	t2, s2, a4
ffffffc080202a56: 81 47	li	a5, 0
ffffffc080202a58: 11 ce	beqz	a2, 0xffffffc080202a74 <.LBB34_76>
ffffffc080202a5a: 93 f6 88 ff  	andi	a3, a7, -8
ffffffc080202a5e: 9e 96	add	a3, a3, t2
ffffffc080202a60: 03 87 06 00  	lb	a4, 0(a3)
ffffffc080202a64: 85 06	addi	a3, a3, 1
ffffffc080202a66: 13 27 07 fc  	slti	a4, a4, -64
ffffffc080202a6a: 13 47 17 00  	xori	a4, a4, 1
ffffffc080202a6e: 7d 16	addi	a2, a2, -1
ffffffc080202a70: ba 97	add	a5, a5, a4
ffffffc080202a72: 7d f6	bnez	a2, 0xffffffc080202a60 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x29e>

ffffffc080202a74 <.LBB34_76>:
ffffffc080202a74: 17 56 00 00  	auipc	a2, 5
ffffffc080202a78: 13 06 46 5f  	addi	a2, a2, 1524
ffffffc080202a7c: 18 62	ld	a4, 0(a2)

ffffffc080202a7e <.LBB34_77>:
ffffffc080202a7e: 17 56 00 00  	auipc	a2, 5
ffffffc080202a82: 13 06 26 5f  	addi	a2, a2, 1522
ffffffc080202a86: 83 32 06 00  	ld	t0, 0(a2)
ffffffc080202a8a: 37 16 00 10  	lui	a2, 65537
ffffffc080202a8e: 12 06	slli	a2, a2, 4
ffffffc080202a90: 05 06	addi	a2, a2, 1
ffffffc080202a92: 42 06	slli	a2, a2, 16
ffffffc080202a94: 93 08 16 00  	addi	a7, a2, 1
ffffffc080202a98: b3 8f b7 00  	add	t6, a5, a1
ffffffc080202a9c: 1d a0	j	0xffffffc080202ac2 <.LBB34_77+0x44>
ffffffc080202a9e: 93 97 3e 00  	slli	a5, t4, 3
ffffffc080202aa2: be 93	add	t2, t2, a5
ffffffc080202aa4: 33 03 de 41  	sub	t1, t3, t4
ffffffc080202aa8: 93 f5 3e 00  	andi	a1, t4, 3
ffffffc080202aac: b3 f7 54 00  	and	a5, s1, t0
ffffffc080202ab0: a1 80	srli	s1, s1, 8
ffffffc080202ab2: b3 f4 54 00  	and	s1, s1, t0
ffffffc080202ab6: a6 97	add	a5, a5, s1
ffffffc080202ab8: b3 87 17 03  	mul	a5, a5, a7
ffffffc080202abc: c1 93	srli	a5, a5, 48
ffffffc080202abe: be 9f	add	t6, t6, a5
ffffffc080202ac0: a5 ed	bnez	a1, 0xffffffc080202b38 <.LBB34_77+0xba>
ffffffc080202ac2: e3 00 03 ec  	beqz	t1, 0xffffffc080202982 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1c0>
ffffffc080202ac6: 1a 8e	mv	t3, t1
ffffffc080202ac8: 93 06 00 0c  	li	a3, 192
ffffffc080202acc: 9a 8e	mv	t4, t1
ffffffc080202ace: 63 64 d3 00  	bltu	t1, a3, 0xffffffc080202ad6 <.LBB34_77+0x58>
ffffffc080202ad2: 93 0e 00 0c  	li	t4, 192
ffffffc080202ad6: 93 f7 ce 0f  	andi	a5, t4, 252
ffffffc080202ada: 93 96 37 00  	slli	a3, a5, 3
ffffffc080202ade: 33 8f d3 00  	add	t5, t2, a3
ffffffc080202ae2: 81 44	li	s1, 0
ffffffc080202ae4: cd df	beqz	a5, 0xffffffc080202a9e <.LBB34_77+0x20>
ffffffc080202ae6: 9e 87	mv	a5, t2
ffffffc080202ae8: 8c 63	ld	a1, 0(a5)
ffffffc080202aea: 93 c6 f5 ff  	not	a3, a1
ffffffc080202aee: 9d 82	srli	a3, a3, 7
ffffffc080202af0: 99 81	srli	a1, a1, 6
ffffffc080202af2: 90 67	ld	a2, 8(a5)
ffffffc080202af4: d5 8d	or	a1, a1, a3
ffffffc080202af6: f9 8d	and	a1, a1, a4
ffffffc080202af8: a6 95	add	a1, a1, s1
ffffffc080202afa: 93 46 f6 ff  	not	a3, a2
ffffffc080202afe: 9d 82	srli	a3, a3, 7
ffffffc080202b00: 19 82	srli	a2, a2, 6
ffffffc080202b02: 84 6b	ld	s1, 16(a5)
ffffffc080202b04: 55 8e	or	a2, a2, a3
ffffffc080202b06: 79 8e	and	a2, a2, a4
ffffffc080202b08: b2 95	add	a1, a1, a2
ffffffc080202b0a: 13 c6 f4 ff  	not	a2, s1
ffffffc080202b0e: 1d 82	srli	a2, a2, 7
ffffffc080202b10: 93 d6 64 00  	srli	a3, s1, 6
ffffffc080202b14: 84 6f	ld	s1, 24(a5)
ffffffc080202b16: 55 8e	or	a2, a2, a3
ffffffc080202b18: 79 8e	and	a2, a2, a4
ffffffc080202b1a: b2 95	add	a1, a1, a2
ffffffc080202b1c: 13 c6 f4 ff  	not	a2, s1
ffffffc080202b20: 1d 82	srli	a2, a2, 7
ffffffc080202b22: 93 d6 64 00  	srli	a3, s1, 6
ffffffc080202b26: 55 8e	or	a2, a2, a3
ffffffc080202b28: 79 8e	and	a2, a2, a4
ffffffc080202b2a: 93 87 07 02  	addi	a5, a5, 32
ffffffc080202b2e: b3 04 b6 00  	add	s1, a2, a1
ffffffc080202b32: e3 9b e7 fb  	bne	a5, t5, 0xffffffc080202ae8 <.LBB34_77+0x6a>
ffffffc080202b36: a5 b7	j	0xffffffc080202a9e <.LBB34_77+0x20>
ffffffc080202b38: 93 05 00 0c  	li	a1, 192
ffffffc080202b3c: 63 64 be 00  	bltu	t3, a1, 0xffffffc080202b44 <.LBB34_77+0xc6>
ffffffc080202b40: 13 0e 00 0c  	li	t3, 192
ffffffc080202b44: 81 45	li	a1, 0
ffffffc080202b46: 13 76 3e 00  	andi	a2, t3, 3
ffffffc080202b4a: 93 17 36 00  	slli	a5, a2, 3
ffffffc080202b4e: 03 36 0f 00  	ld	a2, 0(t5)
ffffffc080202b52: 21 0f	addi	t5, t5, 8
ffffffc080202b54: 93 46 f6 ff  	not	a3, a2
ffffffc080202b58: 9d 82	srli	a3, a3, 7
ffffffc080202b5a: 19 82	srli	a2, a2, 6
ffffffc080202b5c: 55 8e	or	a2, a2, a3
ffffffc080202b5e: 79 8e	and	a2, a2, a4
ffffffc080202b60: e1 17	addi	a5, a5, -8
ffffffc080202b62: b2 95	add	a1, a1, a2
ffffffc080202b64: ed f7	bnez	a5, 0xffffffc080202b4e <.LBB34_77+0xd0>
ffffffc080202b66: 33 f6 55 00  	and	a2, a1, t0
ffffffc080202b6a: a1 81	srli	a1, a1, 8
ffffffc080202b6c: b3 f5 55 00  	and	a1, a1, t0
ffffffc080202b70: b2 95	add	a1, a1, a2
ffffffc080202b72: b3 85 15 03  	mul	a1, a1, a7
ffffffc080202b76: c1 91	srli	a1, a1, 48
ffffffc080202b78: ae 9f	add	t6, t6, a1
ffffffc080202b7a: 21 b5	j	0xffffffc080202982 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1c0>
ffffffc080202b7c: 5a 85	mv	a0, s6
ffffffc080202b7e: b3 3a 65 01  	sltu	s5, a0, s6
ffffffc080202b82: 56 85	mv	a0, s5
ffffffc080202b84: a6 60	ld	ra, 72(sp)
ffffffc080202b86: 06 64	ld	s0, 64(sp)
ffffffc080202b88: e2 74	ld	s1, 56(sp)
ffffffc080202b8a: 42 79	ld	s2, 48(sp)
ffffffc080202b8c: a2 79	ld	s3, 40(sp)
ffffffc080202b8e: 02 7a	ld	s4, 32(sp)
ffffffc080202b90: e2 6a	ld	s5, 24(sp)
ffffffc080202b92: 42 6b	ld	s6, 16(sp)
ffffffc080202b94: a2 6b	ld	s7, 8(sp)
ffffffc080202b96: 02 6c	ld	s8, 0(sp)
ffffffc080202b98: 61 61	addi	sp, sp, 80
ffffffc080202b9a: 82 80	ret

ffffffc080202b9c <_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$::fmt::h26af117cb2cfde4a>:
ffffffc080202b9c: 41 11	addi	sp, sp, -16
ffffffc080202b9e: 06 e4	sd	ra, 8(sp)
ffffffc080202ba0: 22 e0	sd	s0, 0(sp)
ffffffc080202ba2: 00 08	addi	s0, sp, 16
ffffffc080202ba4: 10 65	ld	a2, 8(a0)
ffffffc080202ba6: 08 61	ld	a0, 0(a0)
ffffffc080202ba8: 1c 6e	ld	a5, 24(a2)
ffffffc080202baa: a2 60	ld	ra, 8(sp)
ffffffc080202bac: 02 64	ld	s0, 0(sp)
ffffffc080202bae: 41 01	addi	sp, sp, 16
ffffffc080202bb0: 82 87	jr	a5
ffffffc080202bb2: 41 11	addi	sp, sp, -16
ffffffc080202bb4: 06 e4	sd	ra, 8(sp)
ffffffc080202bb6: 22 e0	sd	s0, 0(sp)
ffffffc080202bb8: 00 08	addi	s0, sp, 16
ffffffc080202bba: 90 75	ld	a2, 40(a1)
ffffffc080202bbc: 88 71	ld	a0, 32(a1)
ffffffc080202bbe: 1c 6e	ld	a5, 24(a2)

ffffffc080202bc0 <.LBB36_1>:
ffffffc080202bc0: 97 35 00 00  	auipc	a1, 3
ffffffc080202bc4: 93 85 05 b6  	addi	a1, a1, -1184
ffffffc080202bc8: 15 46	li	a2, 5
ffffffc080202bca: a2 60	ld	ra, 8(sp)
ffffffc080202bcc: 02 64	ld	s0, 0(sp)
ffffffc080202bce: 41 01	addi	sp, sp, 16
ffffffc080202bd0: 82 87	jr	a5

ffffffc080202bd2 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::h1d24ea26744595e7>:
ffffffc080202bd2: 41 11	addi	sp, sp, -16
ffffffc080202bd4: 06 e4	sd	ra, 8(sp)
ffffffc080202bd6: 22 e0	sd	s0, 0(sp)
ffffffc080202bd8: 00 08	addi	s0, sp, 16
ffffffc080202bda: 14 61	ld	a3, 0(a0)
ffffffc080202bdc: 10 65	ld	a2, 8(a0)
ffffffc080202bde: 2e 85	mv	a0, a1
ffffffc080202be0: b6 85	mv	a1, a3
ffffffc080202be2: a2 60	ld	ra, 8(sp)
ffffffc080202be4: 02 64	ld	s0, 0(sp)
ffffffc080202be6: 41 01	addi	sp, sp, 16
ffffffc080202be8: 17 03 00 00  	auipc	t1, 0
ffffffc080202bec: 67 00 a3 bd  	jr	-1062(t1)

ffffffc080202bf0 <core::panicking::panic::h2fcd3526658087dd>:
ffffffc080202bf0: 5d 71	addi	sp, sp, -80
ffffffc080202bf2: 86 e4	sd	ra, 72(sp)
ffffffc080202bf4: a2 e0	sd	s0, 64(sp)
ffffffc080202bf6: 80 08	addi	s0, sp, 80
ffffffc080202bf8: 23 30 a4 fe  	sd	a0, -32(s0)
ffffffc080202bfc: 23 34 b4 fe  	sd	a1, -24(s0)
ffffffc080202c00: 13 05 04 fe  	addi	a0, s0, -32
ffffffc080202c04: 23 38 a4 fa  	sd	a0, -80(s0)
ffffffc080202c08: 05 45	li	a0, 1
ffffffc080202c0a: 23 3c a4 fa  	sd	a0, -72(s0)
ffffffc080202c0e: 23 30 04 fc  	sd	zero, -64(s0)

ffffffc080202c12 <.LBB38_1>:
ffffffc080202c12: 17 35 00 00  	auipc	a0, 3
ffffffc080202c16: 13 05 65 2b  	addi	a0, a0, 694
ffffffc080202c1a: 23 38 a4 fc  	sd	a0, -48(s0)
ffffffc080202c1e: 23 3c 04 fc  	sd	zero, -40(s0)
ffffffc080202c22: 13 05 04 fb  	addi	a0, s0, -80
ffffffc080202c26: b2 85	mv	a1, a2
ffffffc080202c28: 97 00 00 00  	auipc	ra, 0
ffffffc080202c2c: e7 80 e0 06  	jalr	110(ra)
ffffffc080202c30: 00 00	unimp	

ffffffc080202c32 <core::panicking::panic_bounds_check::hf306a84940ec22f2>:
ffffffc080202c32: 59 71	addi	sp, sp, -112
ffffffc080202c34: 86 f4	sd	ra, 104(sp)
ffffffc080202c36: a2 f0	sd	s0, 96(sp)
ffffffc080202c38: 80 18	addi	s0, sp, 112
ffffffc080202c3a: 23 38 a4 f8  	sd	a0, -112(s0)
ffffffc080202c3e: 13 05 00 02  	li	a0, 32
ffffffc080202c42: 23 3c a4 f8  	sd	a0, -104(s0)
ffffffc080202c46: 13 05 84 f9  	addi	a0, s0, -104
ffffffc080202c4a: 23 38 a4 fc  	sd	a0, -48(s0)

ffffffc080202c4e <.LBB39_1>:
ffffffc080202c4e: 17 f5 ff ff  	auipc	a0, 1048575
ffffffc080202c52: 13 05 05 3c  	addi	a0, a0, 960
ffffffc080202c56: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc080202c5a: 13 06 04 f9  	addi	a2, s0, -112
ffffffc080202c5e: 23 30 c4 fe  	sd	a2, -32(s0)
ffffffc080202c62: 23 34 a4 fe  	sd	a0, -24(s0)

ffffffc080202c66 <.LBB39_2>:
ffffffc080202c66: 17 35 00 00  	auipc	a0, 3
ffffffc080202c6a: 13 05 a5 b3  	addi	a0, a0, -1222
ffffffc080202c6e: 23 30 a4 fa  	sd	a0, -96(s0)
ffffffc080202c72: 09 45	li	a0, 2
ffffffc080202c74: 23 34 a4 fa  	sd	a0, -88(s0)
ffffffc080202c78: 23 38 04 fa  	sd	zero, -80(s0)
ffffffc080202c7c: 13 06 04 fd  	addi	a2, s0, -48
ffffffc080202c80: 23 30 c4 fc  	sd	a2, -64(s0)
ffffffc080202c84: 23 34 a4 fc  	sd	a0, -56(s0)
ffffffc080202c88: 13 05 04 fa  	addi	a0, s0, -96
ffffffc080202c8c: 97 00 00 00  	auipc	ra, 0
ffffffc080202c90: e7 80 a0 00  	jalr	10(ra)
ffffffc080202c94: 00 00	unimp	

ffffffc080202c96 <core::panicking::panic_fmt::hb3aa97d7c990d54f>:
ffffffc080202c96: 39 71	addi	sp, sp, -64
ffffffc080202c98: 06 fc	sd	ra, 56(sp)
ffffffc080202c9a: 22 f8	sd	s0, 48(sp)
ffffffc080202c9c: 80 00	addi	s0, sp, 64

ffffffc080202c9e <.LBB40_1>:
ffffffc080202c9e: 17 36 00 00  	auipc	a2, 3
ffffffc080202ca2: 13 06 a6 22  	addi	a2, a2, 554
ffffffc080202ca6: 23 34 c4 fc  	sd	a2, -56(s0)

ffffffc080202caa <.LBB40_2>:
ffffffc080202caa: 17 36 00 00  	auipc	a2, 3
ffffffc080202cae: 13 06 e6 a7  	addi	a2, a2, -1410
ffffffc080202cb2: 23 38 c4 fc  	sd	a2, -48(s0)
ffffffc080202cb6: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc080202cba: 23 30 b4 fe  	sd	a1, -32(s0)
ffffffc080202cbe: 05 45	li	a0, 1
ffffffc080202cc0: 23 04 a4 fe  	sb	a0, -24(s0)
ffffffc080202cc4: 13 05 84 fc  	addi	a0, s0, -56
ffffffc080202cc8: 97 10 00 00  	auipc	ra, 1
ffffffc080202ccc: e7 80 e0 09  	jalr	158(ra)
ffffffc080202cd0: 00 00	unimp	

ffffffc080202cd2 <core::panicking::assert_failed_inner::ha5b1ab80dce2d04b>:
ffffffc080202cd2: 15 71	addi	sp, sp, -224
ffffffc080202cd4: 86 ed	sd	ra, 216(sp)
ffffffc080202cd6: a2 e9	sd	s0, 208(sp)
ffffffc080202cd8: 80 11	addi	s0, sp, 224
ffffffc080202cda: 23 30 a4 f2  	sd	a0, -224(s0)

ffffffc080202cde <.LBB41_4>:
ffffffc080202cde: 17 35 00 00  	auipc	a0, 3
ffffffc080202ce2: 13 05 25 2c  	addi	a0, a0, 706
ffffffc080202ce6: 23 34 a4 f2  	sd	a0, -216(s0)
ffffffc080202cea: 23 38 b4 f2  	sd	a1, -208(s0)
ffffffc080202cee: 23 3c a4 f2  	sd	a0, -200(s0)
ffffffc080202cf2: 08 62	ld	a0, 0(a2)

ffffffc080202cf4 <.LBB41_5>:
ffffffc080202cf4: 97 35 00 00  	auipc	a1, 3
ffffffc080202cf8: 93 85 c5 ac  	addi	a1, a1, -1332
ffffffc080202cfc: 23 30 b4 f4  	sd	a1, -192(s0)
ffffffc080202d00: 89 45	li	a1, 2
ffffffc080202d02: 23 34 b4 f4  	sd	a1, -184(s0)
ffffffc080202d06: 21 ed	bnez	a0, 0xffffffc080202d5e <.LBB41_8+0x22>
ffffffc080202d08: 13 05 04 f4  	addi	a0, s0, -192
ffffffc080202d0c: 23 30 a4 f8  	sd	a0, -128(s0)

ffffffc080202d10 <.LBB41_6>:
ffffffc080202d10: 17 05 00 00  	auipc	a0, 0
ffffffc080202d14: 13 05 25 ec  	addi	a0, a0, -318
ffffffc080202d18: 23 34 a4 f8  	sd	a0, -120(s0)
ffffffc080202d1c: 13 05 04 f2  	addi	a0, s0, -224
ffffffc080202d20: 23 38 a4 f8  	sd	a0, -112(s0)

ffffffc080202d24 <.LBB41_7>:
ffffffc080202d24: 17 05 00 00  	auipc	a0, 0
ffffffc080202d28: 13 05 85 e7  	addi	a0, a0, -392
ffffffc080202d2c: 23 3c a4 f8  	sd	a0, -104(s0)
ffffffc080202d30: 93 05 04 f3  	addi	a1, s0, -208
ffffffc080202d34: 23 30 b4 fa  	sd	a1, -96(s0)
ffffffc080202d38: 23 34 a4 fa  	sd	a0, -88(s0)

ffffffc080202d3c <.LBB41_8>:
ffffffc080202d3c: 17 35 00 00  	auipc	a0, 3
ffffffc080202d40: 13 05 c5 b0  	addi	a0, a0, -1268
ffffffc080202d44: 23 30 a4 fc  	sd	a0, -64(s0)
ffffffc080202d48: 11 45	li	a0, 4
ffffffc080202d4a: 23 34 a4 fc  	sd	a0, -56(s0)
ffffffc080202d4e: 23 38 04 fc  	sd	zero, -48(s0)
ffffffc080202d52: 13 05 04 f8  	addi	a0, s0, -128
ffffffc080202d56: 23 30 a4 fe  	sd	a0, -32(s0)
ffffffc080202d5a: 0d 45	li	a0, 3
ffffffc080202d5c: 71 a0	j	0xffffffc080202de8 <.LBB41_12+0x1e>
ffffffc080202d5e: 08 76	ld	a0, 40(a2)
ffffffc080202d60: 0c 72	ld	a1, 32(a2)
ffffffc080202d62: 23 3c a4 f6  	sd	a0, -136(s0)
ffffffc080202d66: 23 38 b4 f6  	sd	a1, -144(s0)
ffffffc080202d6a: 08 6e	ld	a0, 24(a2)
ffffffc080202d6c: 0c 6a	ld	a1, 16(a2)
ffffffc080202d6e: 14 66	ld	a3, 8(a2)
ffffffc080202d70: 10 62	ld	a2, 0(a2)
ffffffc080202d72: 23 34 a4 f6  	sd	a0, -152(s0)
ffffffc080202d76: 23 30 b4 f6  	sd	a1, -160(s0)
ffffffc080202d7a: 23 3c d4 f4  	sd	a3, -168(s0)
ffffffc080202d7e: 23 38 c4 f4  	sd	a2, -176(s0)
ffffffc080202d82: 13 05 04 f4  	addi	a0, s0, -192
ffffffc080202d86: 23 30 a4 f8  	sd	a0, -128(s0)

ffffffc080202d8a <.LBB41_9>:
ffffffc080202d8a: 17 05 00 00  	auipc	a0, 0
ffffffc080202d8e: 13 05 85 e4  	addi	a0, a0, -440
ffffffc080202d92: 23 34 a4 f8  	sd	a0, -120(s0)
ffffffc080202d96: 13 05 04 f2  	addi	a0, s0, -224
ffffffc080202d9a: 23 38 a4 f8  	sd	a0, -112(s0)

ffffffc080202d9e <.LBB41_10>:
ffffffc080202d9e: 17 05 00 00  	auipc	a0, 0
ffffffc080202da2: 13 05 e5 df  	addi	a0, a0, -514
ffffffc080202da6: 23 3c a4 f8  	sd	a0, -104(s0)
ffffffc080202daa: 93 05 04 f3  	addi	a1, s0, -208
ffffffc080202dae: 23 30 b4 fa  	sd	a1, -96(s0)
ffffffc080202db2: 23 34 a4 fa  	sd	a0, -88(s0)
ffffffc080202db6: 13 05 04 f5  	addi	a0, s0, -176
ffffffc080202dba: 23 38 a4 fa  	sd	a0, -80(s0)

ffffffc080202dbe <.LBB41_11>:
ffffffc080202dbe: 17 f5 ff ff  	auipc	a0, 1048575
ffffffc080202dc2: 13 05 45 74  	addi	a0, a0, 1860
ffffffc080202dc6: 23 3c a4 fa  	sd	a0, -72(s0)

ffffffc080202dca <.LBB41_12>:
ffffffc080202dca: 17 35 00 00  	auipc	a0, 3
ffffffc080202dce: 13 05 65 a3  	addi	a0, a0, -1482
ffffffc080202dd2: 23 30 a4 fc  	sd	a0, -64(s0)
ffffffc080202dd6: 11 45	li	a0, 4
ffffffc080202dd8: 23 34 a4 fc  	sd	a0, -56(s0)
ffffffc080202ddc: 23 38 04 fc  	sd	zero, -48(s0)
ffffffc080202de0: 93 05 04 f8  	addi	a1, s0, -128
ffffffc080202de4: 23 30 b4 fe  	sd	a1, -32(s0)
ffffffc080202de8: 23 34 a4 fe  	sd	a0, -24(s0)

ffffffc080202dec <.LBB41_13>:
ffffffc080202dec: 97 25 00 00  	auipc	a1, 2
ffffffc080202df0: 93 85 c5 4b  	addi	a1, a1, 1212
ffffffc080202df4: 13 05 04 fc  	addi	a0, s0, -64
ffffffc080202df8: 97 00 00 00  	auipc	ra, 0
ffffffc080202dfc: e7 80 e0 e9  	jalr	-354(ra)
ffffffc080202e00: 00 00	unimp	

ffffffc080202e02 <core::result::unwrap_failed::h88e925ce5db4cc37>:
ffffffc080202e02: 19 71	addi	sp, sp, -128
ffffffc080202e04: 86 fc	sd	ra, 120(sp)
ffffffc080202e06: a2 f8	sd	s0, 112(sp)
ffffffc080202e08: 00 01	addi	s0, sp, 128
ffffffc080202e0a: 23 30 a4 f8  	sd	a0, -128(s0)
ffffffc080202e0e: 13 05 b0 02  	li	a0, 43
ffffffc080202e12: 23 34 a4 f8  	sd	a0, -120(s0)
ffffffc080202e16: 23 38 b4 f8  	sd	a1, -112(s0)
ffffffc080202e1a: 23 3c c4 f8  	sd	a2, -104(s0)
ffffffc080202e1e: 13 05 04 f8  	addi	a0, s0, -128
ffffffc080202e22: 23 38 a4 fc  	sd	a0, -48(s0)

ffffffc080202e26 <.LBB42_1>:
ffffffc080202e26: 17 05 00 00  	auipc	a0, 0
ffffffc080202e2a: 13 05 c5 da  	addi	a0, a0, -596
ffffffc080202e2e: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc080202e32: 13 05 04 f9  	addi	a0, s0, -112
ffffffc080202e36: 23 30 a4 fe  	sd	a0, -32(s0)

ffffffc080202e3a <.LBB42_2>:
ffffffc080202e3a: 17 05 00 00  	auipc	a0, 0
ffffffc080202e3e: 13 05 25 d6  	addi	a0, a0, -670
ffffffc080202e42: 23 34 a4 fe  	sd	a0, -24(s0)

ffffffc080202e46 <.LBB42_3>:
ffffffc080202e46: 17 35 00 00  	auipc	a0, 3
ffffffc080202e4a: 13 05 a5 a4  	addi	a0, a0, -1462
ffffffc080202e4e: 23 30 a4 fa  	sd	a0, -96(s0)
ffffffc080202e52: 09 45	li	a0, 2
ffffffc080202e54: 23 34 a4 fa  	sd	a0, -88(s0)
ffffffc080202e58: 23 38 04 fa  	sd	zero, -80(s0)
ffffffc080202e5c: 93 05 04 fd  	addi	a1, s0, -48
ffffffc080202e60: 23 30 b4 fc  	sd	a1, -64(s0)
ffffffc080202e64: 23 34 a4 fc  	sd	a0, -56(s0)
ffffffc080202e68: 13 05 04 fa  	addi	a0, s0, -96
ffffffc080202e6c: b6 85	mv	a1, a3
ffffffc080202e6e: 97 00 00 00  	auipc	ra, 0
ffffffc080202e72: e7 80 80 e2  	jalr	-472(ra)
ffffffc080202e76: 00 00	unimp	

ffffffc080202e78 <_$LT$core..alloc..layout..Layout$u20$as$u20$core..fmt..Debug$GT$::fmt::hfa84b2133d2ce710>:
ffffffc080202e78: 39 71	addi	sp, sp, -64
ffffffc080202e7a: 06 fc	sd	ra, 56(sp)
ffffffc080202e7c: 22 f8	sd	s0, 48(sp)
ffffffc080202e7e: 26 f4	sd	s1, 40(sp)
ffffffc080202e80: 80 00	addi	s0, sp, 64
ffffffc080202e82: ae 84	mv	s1, a1
ffffffc080202e84: 23 34 a4 fc  	sd	a0, -56(s0)
ffffffc080202e88: 8c 75	ld	a1, 40(a1)
ffffffc080202e8a: 21 05	addi	a0, a0, 8
ffffffc080202e8c: 23 38 a4 fc  	sd	a0, -48(s0)
ffffffc080202e90: 88 70	ld	a0, 32(s1)
ffffffc080202e92: 94 6d	ld	a3, 24(a1)

ffffffc080202e94 <.LBB43_8>:
ffffffc080202e94: 97 35 00 00  	auipc	a1, 3
ffffffc080202e98: 93 85 c5 a1  	addi	a1, a1, -1508
ffffffc080202e9c: 19 46	li	a2, 6
ffffffc080202e9e: 82 96	jalr	a3
ffffffc080202ea0: 23 3c 94 fc  	sd	s1, -40(s0)
ffffffc080202ea4: 23 00 a4 fe  	sb	a0, -32(s0)
ffffffc080202ea8: a3 00 04 fe  	sb	zero, -31(s0)

ffffffc080202eac <.LBB43_9>:
ffffffc080202eac: 97 25 00 00  	auipc	a1, 2
ffffffc080202eb0: 93 85 25 6b  	addi	a1, a1, 1714

ffffffc080202eb4 <.LBB43_10>:
ffffffc080202eb4: 17 17 00 00  	auipc	a4, 1
ffffffc080202eb8: 13 07 07 fc  	addi	a4, a4, -64
ffffffc080202ebc: 13 05 84 fd  	addi	a0, s0, -40
ffffffc080202ec0: 11 46	li	a2, 4
ffffffc080202ec2: 93 06 84 fc  	addi	a3, s0, -56
ffffffc080202ec6: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080202eca: e7 80 00 b0  	jalr	-1280(ra)

ffffffc080202ece <.LBB43_11>:
ffffffc080202ece: 97 35 00 00  	auipc	a1, 3
ffffffc080202ed2: 93 85 85 9e  	addi	a1, a1, -1560

ffffffc080202ed6 <.LBB43_12>:
ffffffc080202ed6: 17 f7 ff ff  	auipc	a4, 1048575
ffffffc080202eda: 13 07 67 39  	addi	a4, a4, 918
ffffffc080202ede: 13 05 84 fd  	addi	a0, s0, -40
ffffffc080202ee2: 15 46	li	a2, 5
ffffffc080202ee4: 93 06 04 fd  	addi	a3, s0, -48
ffffffc080202ee8: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080202eec: e7 80 e0 ad  	jalr	-1314(ra)
ffffffc080202ef0: 03 45 14 fe  	lbu	a0, -31(s0)
ffffffc080202ef4: 83 45 04 fe  	lbu	a1, -32(s0)
ffffffc080202ef8: 05 cd	beqz	a0, 0xffffffc080202f30 <.LBB43_14+0xe>
ffffffc080202efa: 05 45	li	a0, 1
ffffffc080202efc: 8d e9	bnez	a1, 0xffffffc080202f2e <.LBB43_14+0xc>
ffffffc080202efe: 03 35 84 fd  	ld	a0, -40(s0)
ffffffc080202f02: 83 45 05 03  	lbu	a1, 48(a0)
ffffffc080202f06: 91 89	andi	a1, a1, 4
ffffffc080202f08: 91 e9	bnez	a1, 0xffffffc080202f1c <.LBB43_13+0xc>
ffffffc080202f0a: 0c 75	ld	a1, 40(a0)
ffffffc080202f0c: 08 71	ld	a0, 32(a0)
ffffffc080202f0e: 94 6d	ld	a3, 24(a1)

ffffffc080202f10 <.LBB43_13>:
ffffffc080202f10: 97 25 00 00  	auipc	a1, 2
ffffffc080202f14: 93 85 55 66  	addi	a1, a1, 1637
ffffffc080202f18: 09 46	li	a2, 2
ffffffc080202f1a: 09 a8	j	0xffffffc080202f2c <.LBB43_14+0xa>
ffffffc080202f1c: 0c 75	ld	a1, 40(a0)
ffffffc080202f1e: 08 71	ld	a0, 32(a0)
ffffffc080202f20: 94 6d	ld	a3, 24(a1)

ffffffc080202f22 <.LBB43_14>:
ffffffc080202f22: 97 25 00 00  	auipc	a1, 2
ffffffc080202f26: 93 85 25 65  	addi	a1, a1, 1618
ffffffc080202f2a: 05 46	li	a2, 1
ffffffc080202f2c: 82 96	jalr	a3
ffffffc080202f2e: aa 85	mv	a1, a0
ffffffc080202f30: 33 35 b0 00  	snez	a0, a1
ffffffc080202f34: e2 70	ld	ra, 56(sp)
ffffffc080202f36: 42 74	ld	s0, 48(sp)
ffffffc080202f38: a2 74	ld	s1, 40(sp)
ffffffc080202f3a: 21 61	addi	sp, sp, 64
ffffffc080202f3c: 82 80	ret

ffffffc080202f3e <__rg_oom>:
ffffffc080202f3e: 41 11	addi	sp, sp, -16
ffffffc080202f40: 06 e4	sd	ra, 8(sp)
ffffffc080202f42: 22 e0	sd	s0, 0(sp)
ffffffc080202f44: 00 08	addi	s0, sp, 16
ffffffc080202f46: 97 00 00 00  	auipc	ra, 0
ffffffc080202f4a: e7 80 a0 00  	jalr	10(ra)
ffffffc080202f4e: 00 00	unimp	

ffffffc080202f50 <kalloc::imp::handle_alloc_error::haf995f2b4744e2fd>:
ffffffc080202f50: 1d 71	addi	sp, sp, -96
ffffffc080202f52: 86 ec	sd	ra, 88(sp)
ffffffc080202f54: a2 e8	sd	s0, 80(sp)
ffffffc080202f56: 80 10	addi	s0, sp, 96
ffffffc080202f58: 23 30 a4 fa  	sd	a0, -96(s0)
ffffffc080202f5c: 23 34 b4 fa  	sd	a1, -88(s0)
ffffffc080202f60: 13 05 04 fa  	addi	a0, s0, -96
ffffffc080202f64: 23 30 a4 fe  	sd	a0, -32(s0)

ffffffc080202f68 <.LBB45_1>:
ffffffc080202f68: 17 05 00 00  	auipc	a0, 0
ffffffc080202f6c: 13 05 05 f1  	addi	a0, a0, -240
ffffffc080202f70: 23 34 a4 fe  	sd	a0, -24(s0)

ffffffc080202f74 <.LBB45_2>:
ffffffc080202f74: 17 35 00 00  	auipc	a0, 3
ffffffc080202f78: 13 05 c5 94  	addi	a0, a0, -1716
ffffffc080202f7c: 23 38 a4 fa  	sd	a0, -80(s0)
ffffffc080202f80: 05 45	li	a0, 1
ffffffc080202f82: 23 3c a4 fa  	sd	a0, -72(s0)

ffffffc080202f86 <.LBB45_3>:
ffffffc080202f86: 97 35 00 00  	auipc	a1, 3
ffffffc080202f8a: 93 85 a5 94  	addi	a1, a1, -1718
ffffffc080202f8e: 23 30 b4 fc  	sd	a1, -64(s0)
ffffffc080202f92: 23 34 a4 fc  	sd	a0, -56(s0)
ffffffc080202f96: 93 05 04 fe  	addi	a1, s0, -32
ffffffc080202f9a: 23 38 b4 fc  	sd	a1, -48(s0)
ffffffc080202f9e: 23 3c a4 fc  	sd	a0, -40(s0)

ffffffc080202fa2 <.LBB45_4>:
ffffffc080202fa2: 97 35 00 00  	auipc	a1, 3
ffffffc080202fa6: 93 85 65 98  	addi	a1, a1, -1658
ffffffc080202faa: 13 05 04 fb  	addi	a0, s0, -80
ffffffc080202fae: 97 00 00 00  	auipc	ra, 0
ffffffc080202fb2: e7 80 80 ce  	jalr	-792(ra)
ffffffc080202fb6: 00 00	unimp	

ffffffc080202fb8 <__rg_alloc>:
ffffffc080202fb8: 01 11	addi	sp, sp, -32
ffffffc080202fba: 06 ec	sd	ra, 24(sp)
ffffffc080202fbc: 22 e8	sd	s0, 16(sp)
ffffffc080202fbe: 26 e4	sd	s1, 8(sp)
ffffffc080202fc0: 00 10	addi	s0, sp, 32

ffffffc080202fc2 <.LBB46_5>:
ffffffc080202fc2: 97 64 12 00  	auipc	s1, 294
ffffffc080202fc6: 93 84 e4 03  	addi	s1, s1, 62
ffffffc080202fca: 93 f6 c4 ff  	andi	a3, s1, -4
ffffffc080202fce: 13 08 f0 0f  	li	a6, 255
ffffffc080202fd2: 85 47	li	a5, 1
ffffffc080202fd4: 2f a6 06 14  	lr.w.aq	a2, (a3)
ffffffc080202fd8: 33 77 06 01  	and	a4, a2, a6
ffffffc080202fdc: 09 eb	bnez	a4, 0xffffffc080202fee <.LBB46_5+0x2c>
ffffffc080202fde: 33 47 f6 00  	xor	a4, a2, a5
ffffffc080202fe2: 33 77 07 01  	and	a4, a4, a6
ffffffc080202fe6: 31 8f	xor	a4, a4, a2
ffffffc080202fe8: 2f a7 e6 18  	sc.w	a4, a4, (a3)
ffffffc080202fec: 65 f7	bnez	a4, 0xffffffc080202fd4 <.LBB46_5+0x12>
ffffffc080202fee: 13 77 f6 0f  	andi	a4, a2, 255
ffffffc080202ff2: 2e 86	mv	a2, a1
ffffffc080202ff4: aa 85	mv	a1, a0
ffffffc080202ff6: 01 e7	bnez	a4, 0xffffffc080202ffe <.LBB46_5+0x3c>
ffffffc080202ff8: 35 a0	j	0xffffffc080203024 <.LBB46_5+0x62>
ffffffc080202ffa: 0f 00 00 01  	fence	w, 0
ffffffc080202ffe: 03 85 04 00  	lb	a0, 0(s1)
ffffffc080203002: 65 fd	bnez	a0, 0xffffffc080202ffa <.LBB46_5+0x38>
ffffffc080203004: 2f a5 06 14  	lr.w.aq	a0, (a3)
ffffffc080203008: 33 77 05 01  	and	a4, a0, a6
ffffffc08020300c: 09 eb	bnez	a4, 0xffffffc08020301e <.LBB46_5+0x5c>
ffffffc08020300e: 33 47 f5 00  	xor	a4, a0, a5
ffffffc080203012: 33 77 07 01  	and	a4, a4, a6
ffffffc080203016: 29 8f	xor	a4, a4, a0
ffffffc080203018: 2f a7 e6 18  	sc.w	a4, a4, (a3)
ffffffc08020301c: 65 f7	bnez	a4, 0xffffffc080203004 <.LBB46_5+0x42>
ffffffc08020301e: 13 75 f5 0f  	andi	a0, a0, 255
ffffffc080203022: 71 fd	bnez	a0, 0xffffffc080202ffe <.LBB46_5+0x3c>
ffffffc080203024: 13 85 84 00  	addi	a0, s1, 8
ffffffc080203028: 97 00 00 00  	auipc	ra, 0
ffffffc08020302c: e7 80 00 1c  	jalr	448(ra)
ffffffc080203030: 0f 00 10 03  	fence	rw, w
ffffffc080203034: 23 80 04 00  	sb	zero, 0(s1)
ffffffc080203038: e2 60	ld	ra, 24(sp)
ffffffc08020303a: 42 64	ld	s0, 16(sp)
ffffffc08020303c: a2 64	ld	s1, 8(sp)
ffffffc08020303e: 05 61	addi	sp, sp, 32
ffffffc080203040: 82 80	ret

ffffffc080203042 <__rg_dealloc>:
ffffffc080203042: 01 11	addi	sp, sp, -32
ffffffc080203044: 06 ec	sd	ra, 24(sp)
ffffffc080203046: 22 e8	sd	s0, 16(sp)
ffffffc080203048: 26 e4	sd	s1, 8(sp)
ffffffc08020304a: 00 10	addi	s0, sp, 32

ffffffc08020304c <.LBB47_5>:
ffffffc08020304c: 97 64 12 00  	auipc	s1, 294
ffffffc080203050: 93 84 44 fb  	addi	s1, s1, -76
ffffffc080203054: 13 f7 c4 ff  	andi	a4, s1, -4
ffffffc080203058: 93 08 f0 0f  	li	a7, 255
ffffffc08020305c: 85 42	li	t0, 1
ffffffc08020305e: af 27 07 14  	lr.w.aq	a5, (a4)
ffffffc080203062: b3 f6 17 01  	and	a3, a5, a7
ffffffc080203066: 89 ea	bnez	a3, 0xffffffc080203078 <.LBB47_5+0x2c>
ffffffc080203068: b3 c6 57 00  	xor	a3, a5, t0
ffffffc08020306c: b3 f6 16 01  	and	a3, a3, a7
ffffffc080203070: bd 8e	xor	a3, a3, a5
ffffffc080203072: af 26 d7 18  	sc.w	a3, a3, (a4)
ffffffc080203076: e5 f6	bnez	a3, 0xffffffc08020305e <.LBB47_5+0x12>
ffffffc080203078: 93 f6 f7 0f  	andi	a3, a5, 255
ffffffc08020307c: 32 88	mv	a6, a2
ffffffc08020307e: 2e 86	mv	a2, a1
ffffffc080203080: aa 85	mv	a1, a0
ffffffc080203082: 81 e6	bnez	a3, 0xffffffc08020308a <.LBB47_5+0x3e>
ffffffc080203084: 35 a0	j	0xffffffc0802030b0 <.LBB47_5+0x64>
ffffffc080203086: 0f 00 00 01  	fence	w, 0
ffffffc08020308a: 03 85 04 00  	lb	a0, 0(s1)
ffffffc08020308e: 65 fd	bnez	a0, 0xffffffc080203086 <.LBB47_5+0x3a>
ffffffc080203090: 2f 25 07 14  	lr.w.aq	a0, (a4)
ffffffc080203094: b3 76 15 01  	and	a3, a0, a7
ffffffc080203098: 89 ea	bnez	a3, 0xffffffc0802030aa <.LBB47_5+0x5e>
ffffffc08020309a: b3 46 55 00  	xor	a3, a0, t0
ffffffc08020309e: b3 f6 16 01  	and	a3, a3, a7
ffffffc0802030a2: a9 8e	xor	a3, a3, a0
ffffffc0802030a4: af 26 d7 18  	sc.w	a3, a3, (a4)
ffffffc0802030a8: e5 f6	bnez	a3, 0xffffffc080203090 <.LBB47_5+0x44>
ffffffc0802030aa: 13 75 f5 0f  	andi	a0, a0, 255
ffffffc0802030ae: 71 fd	bnez	a0, 0xffffffc08020308a <.LBB47_5+0x3e>
ffffffc0802030b0: 13 85 84 00  	addi	a0, s1, 8
ffffffc0802030b4: c2 86	mv	a3, a6
ffffffc0802030b6: 97 00 00 00  	auipc	ra, 0
ffffffc0802030ba: e7 80 a0 32  	jalr	810(ra)
ffffffc0802030be: 0f 00 10 03  	fence	rw, w
ffffffc0802030c2: 23 80 04 00  	sb	zero, 0(s1)
ffffffc0802030c6: e2 60	ld	ra, 24(sp)
ffffffc0802030c8: 42 64	ld	s0, 16(sp)
ffffffc0802030ca: a2 64	ld	s1, 8(sp)
ffffffc0802030cc: 05 61	addi	sp, sp, 32
ffffffc0802030ce: 82 80	ret

ffffffc0802030d0 <__rg_realloc>:
ffffffc0802030d0: 5d 71	addi	sp, sp, -80
ffffffc0802030d2: 86 e4	sd	ra, 72(sp)
ffffffc0802030d4: a2 e0	sd	s0, 64(sp)
ffffffc0802030d6: 26 fc	sd	s1, 56(sp)
ffffffc0802030d8: 4a f8	sd	s2, 48(sp)
ffffffc0802030da: 4e f4	sd	s3, 40(sp)
ffffffc0802030dc: 52 f0	sd	s4, 32(sp)
ffffffc0802030de: 56 ec	sd	s5, 24(sp)
ffffffc0802030e0: 5a e8	sd	s6, 16(sp)
ffffffc0802030e2: 5e e4	sd	s7, 8(sp)
ffffffc0802030e4: 62 e0	sd	s8, 0(sp)
ffffffc0802030e6: 80 08	addi	s0, sp, 80

ffffffc0802030e8 <.LBB48_13>:
ffffffc0802030e8: 97 64 12 00  	auipc	s1, 294
ffffffc0802030ec: 93 84 84 f1  	addi	s1, s1, -232
ffffffc0802030f0: 13 fc c4 ff  	andi	s8, s1, -4
ffffffc0802030f4: 13 08 f0 0f  	li	a6, 255
ffffffc0802030f8: 85 48	li	a7, 1
ffffffc0802030fa: 2f 27 0c 14  	lr.w.aq	a4, (s8)
ffffffc0802030fe: b3 77 07 01  	and	a5, a4, a6
ffffffc080203102: 89 eb	bnez	a5, 0xffffffc080203114 <.LBB48_13+0x2c>
ffffffc080203104: b3 47 17 01  	xor	a5, a4, a7
ffffffc080203108: b3 f7 07 01  	and	a5, a5, a6
ffffffc08020310c: b9 8f	xor	a5, a5, a4
ffffffc08020310e: af 27 fc 18  	sc.w	a5, a5, (s8)
ffffffc080203112: e5 f7	bnez	a5, 0xffffffc0802030fa <.LBB48_13+0x12>
ffffffc080203114: 13 77 f7 0f  	andi	a4, a4, 255
ffffffc080203118: b6 8b	mv	s7, a3
ffffffc08020311a: 32 89	mv	s2, a2
ffffffc08020311c: 2e 8a	mv	s4, a1
ffffffc08020311e: aa 89	mv	s3, a0
ffffffc080203120: 01 e7	bnez	a4, 0xffffffc080203128 <.LBB48_13+0x40>
ffffffc080203122: 35 a0	j	0xffffffc08020314e <.LBB48_13+0x66>
ffffffc080203124: 0f 00 00 01  	fence	w, 0
ffffffc080203128: 03 85 04 00  	lb	a0, 0(s1)
ffffffc08020312c: 65 fd	bnez	a0, 0xffffffc080203124 <.LBB48_13+0x3c>
ffffffc08020312e: 2f 25 0c 14  	lr.w.aq	a0, (s8)
ffffffc080203132: b3 75 05 01  	and	a1, a0, a6
ffffffc080203136: 89 e9	bnez	a1, 0xffffffc080203148 <.LBB48_13+0x60>
ffffffc080203138: b3 45 15 01  	xor	a1, a0, a7
ffffffc08020313c: b3 f5 05 01  	and	a1, a1, a6
ffffffc080203140: a9 8d	xor	a1, a1, a0
ffffffc080203142: af 25 bc 18  	sc.w	a1, a1, (s8)
ffffffc080203146: e5 f5	bnez	a1, 0xffffffc08020312e <.LBB48_13+0x46>
ffffffc080203148: 13 75 f5 0f  	andi	a0, a0, 255
ffffffc08020314c: 71 fd	bnez	a0, 0xffffffc080203128 <.LBB48_13+0x40>
ffffffc08020314e: 93 8a 84 00  	addi	s5, s1, 8
ffffffc080203152: 56 85	mv	a0, s5
ffffffc080203154: de 85	mv	a1, s7
ffffffc080203156: 4a 86	mv	a2, s2
ffffffc080203158: 97 00 00 00  	auipc	ra, 0
ffffffc08020315c: e7 80 00 09  	jalr	144(ra)
ffffffc080203160: 2a 8b	mv	s6, a0
ffffffc080203162: 0f 00 10 03  	fence	rw, w
ffffffc080203166: 23 80 04 00  	sb	zero, 0(s1)
ffffffc08020316a: 35 c1	beqz	a0, 0xffffffc0802031ce <.LBB48_13+0xe6>
ffffffc08020316c: 52 86	mv	a2, s4
ffffffc08020316e: 63 63 7a 01  	bltu	s4, s7, 0xffffffc080203174 <.LBB48_13+0x8c>
ffffffc080203172: 5e 86	mv	a2, s7
ffffffc080203174: 5a 85	mv	a0, s6
ffffffc080203176: ce 85	mv	a1, s3
ffffffc080203178: 97 10 00 00  	auipc	ra, 1
ffffffc08020317c: e7 80 60 de  	jalr	-538(ra)
ffffffc080203180: 13 05 f0 0f  	li	a0, 255
ffffffc080203184: 85 45	li	a1, 1
ffffffc080203186: 2f 26 0c 14  	lr.w.aq	a2, (s8)
ffffffc08020318a: b3 76 a6 00  	and	a3, a2, a0
ffffffc08020318e: 81 ea	bnez	a3, 0xffffffc08020319e <.LBB48_13+0xb6>
ffffffc080203190: b3 46 b6 00  	xor	a3, a2, a1
ffffffc080203194: e9 8e	and	a3, a3, a0
ffffffc080203196: b1 8e	xor	a3, a3, a2
ffffffc080203198: af 26 dc 18  	sc.w	a3, a3, (s8)
ffffffc08020319c: ed f6	bnez	a3, 0xffffffc080203186 <.LBB48_13+0x9e>
ffffffc08020319e: 13 76 f6 0f  	andi	a2, a2, 255
ffffffc0802031a2: 11 ca	beqz	a2, 0xffffffc0802031b6 <.LBB48_13+0xce>
ffffffc0802031a4: 03 86 04 00  	lb	a2, 0(s1)
ffffffc0802031a8: 79 de	beqz	a2, 0xffffffc080203186 <.LBB48_13+0x9e>
ffffffc0802031aa: 0f 00 00 01  	fence	w, 0
ffffffc0802031ae: 03 86 04 00  	lb	a2, 0(s1)
ffffffc0802031b2: 65 fe	bnez	a2, 0xffffffc0802031aa <.LBB48_13+0xc2>
ffffffc0802031b4: c9 bf	j	0xffffffc080203186 <.LBB48_13+0x9e>
ffffffc0802031b6: 56 85	mv	a0, s5
ffffffc0802031b8: ce 85	mv	a1, s3
ffffffc0802031ba: 52 86	mv	a2, s4
ffffffc0802031bc: ca 86	mv	a3, s2
ffffffc0802031be: 97 00 00 00  	auipc	ra, 0
ffffffc0802031c2: e7 80 20 22  	jalr	546(ra)
ffffffc0802031c6: 0f 00 10 03  	fence	rw, w
ffffffc0802031ca: 23 80 04 00  	sb	zero, 0(s1)
ffffffc0802031ce: 5a 85	mv	a0, s6
ffffffc0802031d0: a6 60	ld	ra, 72(sp)
ffffffc0802031d2: 06 64	ld	s0, 64(sp)
ffffffc0802031d4: e2 74	ld	s1, 56(sp)
ffffffc0802031d6: 42 79	ld	s2, 48(sp)
ffffffc0802031d8: a2 79	ld	s3, 40(sp)
ffffffc0802031da: 02 7a	ld	s4, 32(sp)
ffffffc0802031dc: e2 6a	ld	s5, 24(sp)
ffffffc0802031de: 42 6b	ld	s6, 16(sp)
ffffffc0802031e0: a2 6b	ld	s7, 8(sp)
ffffffc0802031e2: 02 6c	ld	s8, 0(sp)
ffffffc0802031e4: 61 61	addi	sp, sp, 80
ffffffc0802031e6: 82 80	ret

ffffffc0802031e8 <buddy_system_allocator::Heap$LT$_$GT$::alloc::h57d1fb114cc4508a>:
ffffffc0802031e8: 41 11	addi	sp, sp, -16
ffffffc0802031ea: 06 e4	sd	ra, 8(sp)
ffffffc0802031ec: 22 e0	sd	s0, 0(sp)
ffffffc0802031ee: 00 08	addi	s0, sp, 16
ffffffc0802031f0: 05 47	li	a4, 1
ffffffc0802031f2: 89 47	li	a5, 2

ffffffc0802031f4 <.LBB49_27>:
ffffffc0802031f4: 17 53 00 00  	auipc	t1, 5
ffffffc0802031f8: 13 03 43 e8  	addi	t1, t1, -380

ffffffc0802031fc <.LBB49_28>:
ffffffc0802031fc: 97 52 00 00  	auipc	t0, 5
ffffffc080203200: 93 82 42 e8  	addi	t0, t0, -380

ffffffc080203204 <.LBB49_29>:
ffffffc080203204: 97 58 00 00  	auipc	a7, 5
ffffffc080203208: 93 88 48 e8  	addi	a7, a7, -380

ffffffc08020320c <.LBB49_30>:
ffffffc08020320c: 17 58 00 00  	auipc	a6, 5
ffffffc080203210: 13 08 48 e8  	addi	a6, a6, -380
ffffffc080203214: 63 fc f5 0e  	bgeu	a1, a5, 0xffffffc08020330c <.LBB49_30+0x100>
ffffffc080203218: 63 71 c7 16  	bgeu	a4, a2, 0xffffffc08020337a <.LBB49_30+0x16e>
ffffffc08020321c: a1 46	li	a3, 8
ffffffc08020321e: 63 f2 c6 16  	bgeu	a3, a2, 0xffffffc080203382 <.LBB49_30+0x176>
ffffffc080203222: 63 03 06 16  	beqz	a2, 0xffffffc080203388 <.LBB49_30+0x17c>
ffffffc080203226: 93 06 f6 ff  	addi	a3, a2, -1
ffffffc08020322a: 13 47 f6 ff  	not	a4, a2
ffffffc08020322e: 03 33 03 00  	ld	t1, 0(t1)
ffffffc080203232: f9 8e	and	a3, a3, a4
ffffffc080203234: 03 b7 02 00  	ld	a4, 0(t0)
ffffffc080203238: 93 d7 16 00  	srli	a5, a3, 1
ffffffc08020323c: b3 f7 67 00  	and	a5, a5, t1
ffffffc080203240: 9d 8e	sub	a3, a3, a5
ffffffc080203242: b3 f7 e6 00  	and	a5, a3, a4
ffffffc080203246: 89 82	srli	a3, a3, 2
ffffffc080203248: f9 8e	and	a3, a3, a4
ffffffc08020324a: be 96	add	a3, a3, a5
ffffffc08020324c: 83 b8 08 00  	ld	a7, 0(a7)
ffffffc080203250: 83 37 08 00  	ld	a5, 0(a6)
ffffffc080203254: 13 d7 46 00  	srli	a4, a3, 4
ffffffc080203258: ba 96	add	a3, a3, a4
ffffffc08020325a: b3 f6 16 01  	and	a3, a3, a7
ffffffc08020325e: b3 86 f6 02  	mul	a3, a3, a5
ffffffc080203262: 93 d8 86 03  	srli	a7, a3, 56
ffffffc080203266: 93 06 00 02  	li	a3, 32
ffffffc08020326a: c6 82	mv	t0, a7
ffffffc08020326c: 63 e4 16 01  	bltu	a3, a7, 0xffffffc080203274 <.LBB49_30+0x68>
ffffffc080203270: 93 02 00 02  	li	t0, 32
ffffffc080203274: 93 96 38 00  	slli	a3, a7, 3
ffffffc080203278: 33 88 a6 00  	add	a6, a3, a0
ffffffc08020327c: 93 07 08 ff  	addi	a5, a6, -16
ffffffc080203280: c6 86	mv	a3, a7
ffffffc080203282: 63 8f d2 06  	beq	t0, a3, 0xffffffc080203300 <.LBB49_30+0xf4>
ffffffc080203286: 03 bf 07 01  	ld	t5, 16(a5)
ffffffc08020328a: 85 06	addi	a3, a3, 1
ffffffc08020328c: a1 07	addi	a5, a5, 8
ffffffc08020328e: e3 0a 0f fe  	beqz	t5, 0xffffffc080203282 <.LBB49_30+0x76>
ffffffc080203292: 13 87 f6 ff  	addi	a4, a3, -1
ffffffc080203296: 63 ff e8 02  	bgeu	a7, a4, 0xffffffc0802032d4 <.LBB49_30+0xc8>
ffffffc08020329a: 93 82 18 00  	addi	t0, a7, 1
ffffffc08020329e: 7d 43	li	t1, 31
ffffffc0802032a0: 93 03 00 02  	li	t2, 32
ffffffc0802032a4: 05 4e	li	t3, 1
ffffffc0802032a6: 93 8e f6 ff  	addi	t4, a3, -1
ffffffc0802032aa: 63 67 d3 0f  	bltu	t1, t4, 0xffffffc080203398 <.LBB49_30+0x18c>
ffffffc0802032ae: 03 37 0f 00  	ld	a4, 0(t5)
ffffffc0802032b2: f9 16	addi	a3, a3, -2
ffffffc0802032b4: 98 e7	sd	a4, 8(a5)
ffffffc0802032b6: 63 fc 76 0e  	bgeu	a3, t2, 0xffffffc0802033ae <.LBB49_32>
ffffffc0802032ba: 98 63	ld	a4, 0(a5)
ffffffc0802032bc: b3 16 de 00  	sll	a3, t3, a3
ffffffc0802032c0: fa 96	add	a3, a3, t5
ffffffc0802032c2: 98 e2	sd	a4, 0(a3)
ffffffc0802032c4: 23 30 df 00  	sd	a3, 0(t5)
ffffffc0802032c8: 23 b0 e7 01  	sd	t5, 0(a5)
ffffffc0802032cc: e1 17	addi	a5, a5, -8
ffffffc0802032ce: f6 86	mv	a3, t4
ffffffc0802032d0: e3 eb d2 fd  	bltu	t0, t4, 0xffffffc0802032a6 <.LBB49_30+0x9a>
ffffffc0802032d4: 93 06 00 02  	li	a3, 32
ffffffc0802032d8: 63 f5 d8 0e  	bgeu	a7, a3, 0xffffffc0802033c2 <.LBB49_33>
ffffffc0802032dc: 83 36 08 00  	ld	a3, 0(a6)
ffffffc0802032e0: fd ca	beqz	a3, 0xffffffc0802033d6 <.LBB49_33+0x14>
ffffffc0802032e2: 98 62	ld	a4, 0(a3)
ffffffc0802032e4: 23 30 e8 00  	sd	a4, 0(a6)
ffffffc0802032e8: 03 37 05 10  	ld	a4, 256(a0)
ffffffc0802032ec: 83 37 85 10  	ld	a5, 264(a0)
ffffffc0802032f0: ba 95	add	a1, a1, a4
ffffffc0802032f2: 23 30 b5 10  	sd	a1, 256(a0)
ffffffc0802032f6: b3 85 c7 00  	add	a1, a5, a2
ffffffc0802032fa: 23 34 b5 10  	sd	a1, 264(a0)
ffffffc0802032fe: 11 a0	j	0xffffffc080203302 <.LBB49_30+0xf6>
ffffffc080203300: 81 46	li	a3, 0
ffffffc080203302: 36 85	mv	a0, a3
ffffffc080203304: a2 60	ld	ra, 8(sp)
ffffffc080203306: 02 64	ld	s0, 0(sp)
ffffffc080203308: 41 01	addi	sp, sp, 16
ffffffc08020330a: 82 80	ret
ffffffc08020330c: 13 87 f5 ff  	addi	a4, a1, -1
ffffffc080203310: 93 57 17 00  	srli	a5, a4, 1
ffffffc080203314: 5d 8f	or	a4, a4, a5
ffffffc080203316: 93 57 27 00  	srli	a5, a4, 2
ffffffc08020331a: 5d 8f	or	a4, a4, a5
ffffffc08020331c: 93 57 47 00  	srli	a5, a4, 4
ffffffc080203320: 5d 8f	or	a4, a4, a5
ffffffc080203322: 93 57 87 00  	srli	a5, a4, 8
ffffffc080203326: 5d 8f	or	a4, a4, a5
ffffffc080203328: 93 57 07 01  	srli	a5, a4, 16
ffffffc08020332c: 5d 8f	or	a4, a4, a5
ffffffc08020332e: 93 57 07 02  	srli	a5, a4, 32
ffffffc080203332: 5d 8f	or	a4, a4, a5
ffffffc080203334: 83 33 03 00  	ld	t2, 0(t1)
ffffffc080203338: 13 47 f7 ff  	not	a4, a4
ffffffc08020333c: 83 b6 02 00  	ld	a3, 0(t0)
ffffffc080203340: 93 57 17 00  	srli	a5, a4, 1
ffffffc080203344: b3 f7 77 00  	and	a5, a5, t2
ffffffc080203348: 1d 8f	sub	a4, a4, a5
ffffffc08020334a: b3 77 d7 00  	and	a5, a4, a3
ffffffc08020334e: 09 83	srli	a4, a4, 2
ffffffc080203350: f9 8e	and	a3, a3, a4
ffffffc080203352: be 96	add	a3, a3, a5
ffffffc080203354: 83 b3 08 00  	ld	t2, 0(a7)
ffffffc080203358: 83 37 08 00  	ld	a5, 0(a6)
ffffffc08020335c: 13 d7 46 00  	srli	a4, a3, 4
ffffffc080203360: ba 96	add	a3, a3, a4
ffffffc080203362: b3 f6 76 00  	and	a3, a3, t2
ffffffc080203366: b3 86 f6 02  	mul	a3, a3, a5
ffffffc08020336a: e1 92	srli	a3, a3, 56
ffffffc08020336c: 7d 57	li	a4, -1
ffffffc08020336e: b3 56 d7 00  	srl	a3, a4, a3
ffffffc080203372: 13 87 16 00  	addi	a4, a3, 1
ffffffc080203376: e3 63 c7 ea  	bltu	a4, a2, 0xffffffc08020321c <.LBB49_30+0x10>
ffffffc08020337a: 3a 86	mv	a2, a4
ffffffc08020337c: a1 46	li	a3, 8
ffffffc08020337e: e3 e2 c6 ea  	bltu	a3, a2, 0xffffffc080203222 <.LBB49_30+0x16>
ffffffc080203382: 21 46	li	a2, 8
ffffffc080203384: e3 11 06 ea  	bnez	a2, 0xffffffc080203226 <.LBB49_30+0x1a>
ffffffc080203388: 93 08 00 04  	li	a7, 64
ffffffc08020338c: 93 06 00 02  	li	a3, 32
ffffffc080203390: c6 82	mv	t0, a7
ffffffc080203392: e3 ff 16 ed  	bgeu	a3, a7, 0xffffffc080203270 <.LBB49_30+0x64>
ffffffc080203396: f9 bd	j	0xffffffc080203274 <.LBB49_30+0x68>
ffffffc080203398: 13 85 f6 ff  	addi	a0, a3, -1

ffffffc08020339c <.LBB49_31>:
ffffffc08020339c: 97 25 00 00  	auipc	a1, 2
ffffffc0802033a0: 93 85 c5 65  	addi	a1, a1, 1628
ffffffc0802033a4: 97 00 00 00  	auipc	ra, 0
ffffffc0802033a8: e7 80 e0 88  	jalr	-1906(ra)
ffffffc0802033ac: 00 00	unimp	

ffffffc0802033ae <.LBB49_32>:
ffffffc0802033ae: 97 25 00 00  	auipc	a1, 2
ffffffc0802033b2: 93 85 25 66  	addi	a1, a1, 1634
ffffffc0802033b6: 7d 55	li	a0, -1
ffffffc0802033b8: 97 00 00 00  	auipc	ra, 0
ffffffc0802033bc: e7 80 a0 87  	jalr	-1926(ra)
ffffffc0802033c0: 00 00	unimp	

ffffffc0802033c2 <.LBB49_33>:
ffffffc0802033c2: 97 25 00 00  	auipc	a1, 2
ffffffc0802033c6: 93 85 65 66  	addi	a1, a1, 1638
ffffffc0802033ca: 46 85	mv	a0, a7
ffffffc0802033cc: 97 00 00 00  	auipc	ra, 0
ffffffc0802033d0: e7 80 60 86  	jalr	-1946(ra)
ffffffc0802033d4: 00 00	unimp	
ffffffc0802033d6: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc0802033da: e7 80 00 9f  	jalr	-1552(ra)
ffffffc0802033de: 00 00	unimp	

ffffffc0802033e0 <buddy_system_allocator::Heap$LT$_$GT$::dealloc::hfed0a20ab053c105>:
ffffffc0802033e0: 41 11	addi	sp, sp, -16
ffffffc0802033e2: 06 e4	sd	ra, 8(sp)
ffffffc0802033e4: 22 e0	sd	s0, 0(sp)
ffffffc0802033e6: 00 08	addi	s0, sp, 16
ffffffc0802033e8: 05 47	li	a4, 1
ffffffc0802033ea: 89 47	li	a5, 2

ffffffc0802033ec <.LBB50_21>:
ffffffc0802033ec: 17 53 00 00  	auipc	t1, 5
ffffffc0802033f0: 13 03 c3 ca  	addi	t1, t1, -852

ffffffc0802033f4 <.LBB50_22>:
ffffffc0802033f4: 97 52 00 00  	auipc	t0, 5
ffffffc0802033f8: 93 82 c2 ca  	addi	t0, t0, -852

ffffffc0802033fc <.LBB50_23>:
ffffffc0802033fc: 97 58 00 00  	auipc	a7, 5
ffffffc080203400: 93 88 c8 ca  	addi	a7, a7, -852

ffffffc080203404 <.LBB50_24>:
ffffffc080203404: 17 58 00 00  	auipc	a6, 5
ffffffc080203408: 13 08 c8 ca  	addi	a6, a6, -852
ffffffc08020340c: 63 74 f6 08  	bgeu	a2, a5, 0xffffffc080203494 <.LBB50_24+0x90>
ffffffc080203410: 63 79 d7 0e  	bgeu	a4, a3, 0xffffffc080203502 <.LBB50_24+0xfe>
ffffffc080203414: 21 47	li	a4, 8
ffffffc080203416: 63 7a d7 0e  	bgeu	a4, a3, 0xffffffc08020350a <.LBB50_24+0x106>
ffffffc08020341a: f5 ca	beqz	a3, 0xffffffc08020350e <.LBB50_24+0x10a>
ffffffc08020341c: 93 83 f6 ff  	addi	t2, a3, -1
ffffffc080203420: 93 c7 f6 ff  	not	a5, a3
ffffffc080203424: 03 33 03 00  	ld	t1, 0(t1)
ffffffc080203428: b3 f3 77 00  	and	t2, a5, t2
ffffffc08020342c: 03 b7 02 00  	ld	a4, 0(t0)
ffffffc080203430: 93 d7 13 00  	srli	a5, t2, 1
ffffffc080203434: b3 f7 67 00  	and	a5, a5, t1
ffffffc080203438: b3 87 f3 40  	sub	a5, t2, a5
ffffffc08020343c: b3 f2 e7 00  	and	t0, a5, a4
ffffffc080203440: 89 83	srli	a5, a5, 2
ffffffc080203442: 7d 8f	and	a4, a4, a5
ffffffc080203444: 16 97	add	a4, a4, t0
ffffffc080203446: 83 b8 08 00  	ld	a7, 0(a7)
ffffffc08020344a: 03 38 08 00  	ld	a6, 0(a6)
ffffffc08020344e: 93 57 47 00  	srli	a5, a4, 4
ffffffc080203452: 3e 97	add	a4, a4, a5
ffffffc080203454: 33 77 17 01  	and	a4, a4, a7
ffffffc080203458: 33 07 07 03  	mul	a4, a4, a6
ffffffc08020345c: 13 53 87 03  	srli	t1, a4, 56
ffffffc080203460: 7d 48	li	a6, 31
ffffffc080203462: 63 6b 68 0a  	bltu	a6, t1, 0xffffffc080203518 <.LBB50_25>
ffffffc080203466: 93 17 33 00  	slli	a5, t1, 3
ffffffc08020346a: aa 97	add	a5, a5, a0
ffffffc08020346c: 98 63	ld	a4, 0(a5)
ffffffc08020346e: 98 e1	sd	a4, 0(a1)
ffffffc080203470: 8c e3	sd	a1, 0(a5)
ffffffc080203472: 63 1d 03 0b  	bne	t1, a6, 0xffffffc08020352c <.LBB50_25+0x14>
ffffffc080203476: 83 35 05 10  	ld	a1, 256(a0)
ffffffc08020347a: 03 37 85 10  	ld	a4, 264(a0)
ffffffc08020347e: 91 8d	sub	a1, a1, a2
ffffffc080203480: 23 30 b5 10  	sd	a1, 256(a0)
ffffffc080203484: b3 05 d7 40  	sub	a1, a4, a3
ffffffc080203488: 23 34 b5 10  	sd	a1, 264(a0)
ffffffc08020348c: a2 60	ld	ra, 8(sp)
ffffffc08020348e: 02 64	ld	s0, 0(sp)
ffffffc080203490: 41 01	addi	sp, sp, 16
ffffffc080203492: 82 80	ret
ffffffc080203494: 13 07 f6 ff  	addi	a4, a2, -1
ffffffc080203498: 93 57 17 00  	srli	a5, a4, 1
ffffffc08020349c: 5d 8f	or	a4, a4, a5
ffffffc08020349e: 93 57 27 00  	srli	a5, a4, 2
ffffffc0802034a2: 5d 8f	or	a4, a4, a5
ffffffc0802034a4: 93 57 47 00  	srli	a5, a4, 4
ffffffc0802034a8: 5d 8f	or	a4, a4, a5
ffffffc0802034aa: 93 57 87 00  	srli	a5, a4, 8
ffffffc0802034ae: 5d 8f	or	a4, a4, a5
ffffffc0802034b0: 93 57 07 01  	srli	a5, a4, 16
ffffffc0802034b4: 5d 8f	or	a4, a4, a5
ffffffc0802034b6: 93 57 07 02  	srli	a5, a4, 32
ffffffc0802034ba: 5d 8f	or	a4, a4, a5
ffffffc0802034bc: 83 33 03 00  	ld	t2, 0(t1)
ffffffc0802034c0: 13 4e f7 ff  	not	t3, a4
ffffffc0802034c4: 83 b7 02 00  	ld	a5, 0(t0)
ffffffc0802034c8: 13 57 1e 00  	srli	a4, t3, 1
ffffffc0802034cc: 33 77 77 00  	and	a4, a4, t2
ffffffc0802034d0: 33 07 ee 40  	sub	a4, t3, a4
ffffffc0802034d4: b3 73 f7 00  	and	t2, a4, a5
ffffffc0802034d8: 09 83	srli	a4, a4, 2
ffffffc0802034da: 7d 8f	and	a4, a4, a5
ffffffc0802034dc: 1e 97	add	a4, a4, t2
ffffffc0802034de: 83 b3 08 00  	ld	t2, 0(a7)
ffffffc0802034e2: 03 3e 08 00  	ld	t3, 0(a6)
ffffffc0802034e6: 93 57 47 00  	srli	a5, a4, 4
ffffffc0802034ea: 3e 97	add	a4, a4, a5
ffffffc0802034ec: 33 77 77 00  	and	a4, a4, t2
ffffffc0802034f0: 33 07 c7 03  	mul	a4, a4, t3
ffffffc0802034f4: 61 93	srli	a4, a4, 56
ffffffc0802034f6: fd 57	li	a5, -1
ffffffc0802034f8: 33 d7 e7 00  	srl	a4, a5, a4
ffffffc0802034fc: 05 07	addi	a4, a4, 1
ffffffc0802034fe: e3 6b d7 f0  	bltu	a4, a3, 0xffffffc080203414 <.LBB50_24+0x10>
ffffffc080203502: ba 86	mv	a3, a4
ffffffc080203504: 21 47	li	a4, 8
ffffffc080203506: e3 6a d7 f0  	bltu	a4, a3, 0xffffffc08020341a <.LBB50_24+0x16>
ffffffc08020350a: a1 46	li	a3, 8
ffffffc08020350c: 81 fa	bnez	a3, 0xffffffc08020341c <.LBB50_24+0x18>
ffffffc08020350e: 13 03 00 04  	li	t1, 64
ffffffc080203512: 7d 48	li	a6, 31
ffffffc080203514: e3 79 68 f4  	bgeu	a6, t1, 0xffffffc080203466 <.LBB50_24+0x62>

ffffffc080203518 <.LBB50_25>:
ffffffc080203518: 97 25 00 00  	auipc	a1, 2
ffffffc08020351c: 93 85 05 55  	addi	a1, a1, 1360
ffffffc080203520: 1a 85	mv	a0, t1
ffffffc080203522: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080203526: e7 80 00 71  	jalr	1808(ra)
ffffffc08020352a: 00 00	unimp	
ffffffc08020352c: 85 48	li	a7, 1
ffffffc08020352e: 7d 48	li	a6, 31
ffffffc080203530: 33 97 68 00  	sll	a4, a7, t1
ffffffc080203534: 93 17 33 00  	slli	a5, t1, 3
ffffffc080203538: b3 02 f5 00  	add	t0, a0, a5
ffffffc08020353c: b3 43 b7 00  	xor	t2, a4, a1
ffffffc080203540: 2e 87	mv	a4, a1
ffffffc080203542: 16 8e	mv	t3, t0
ffffffc080203544: 0d db	beqz	a4, 0xffffffc080203476 <.LBB50_24+0x72>
ffffffc080203546: ba 87	mv	a5, a4
ffffffc080203548: 18 63	ld	a4, 0(a4)
ffffffc08020354a: 63 85 f3 00  	beq	t2, a5, 0xffffffc080203554 <.LBB50_25+0x3c>
ffffffc08020354e: 3e 8e	mv	t3, a5
ffffffc080203550: 7d fb	bnez	a4, 0xffffffc080203546 <.LBB50_25+0x2e>
ffffffc080203552: 15 b7	j	0xffffffc080203476 <.LBB50_24+0x72>
ffffffc080203554: 23 30 ee 00  	sd	a4, 0(t3)
ffffffc080203558: 03 b7 02 00  	ld	a4, 0(t0)
ffffffc08020355c: 01 c7	beqz	a4, 0xffffffc080203564 <.LBB50_25+0x4c>
ffffffc08020355e: 18 63	ld	a4, 0(a4)
ffffffc080203560: 23 b0 e2 00  	sd	a4, 0(t0)
ffffffc080203564: 63 e3 75 00  	bltu	a1, t2, 0xffffffc08020356a <.LBB50_25+0x52>
ffffffc080203568: 9e 85	mv	a1, t2
ffffffc08020356a: 05 03	addi	t1, t1, 1
ffffffc08020356c: 13 17 33 00  	slli	a4, t1, 3
ffffffc080203570: 2a 97	add	a4, a4, a0
ffffffc080203572: 1c 63	ld	a5, 0(a4)
ffffffc080203574: 9c e1	sd	a5, 0(a1)
ffffffc080203576: 0c e3	sd	a1, 0(a4)
ffffffc080203578: e3 1c 03 fb  	bne	t1, a6, 0xffffffc080203530 <.LBB50_25+0x18>
ffffffc08020357c: ed bd	j	0xffffffc080203476 <.LBB50_24+0x72>

ffffffc08020357e <klog::sbi::shutdown::hc8a1e6990b5d7543>:
ffffffc08020357e: 19 71	addi	sp, sp, -128
ffffffc080203580: 86 fc	sd	ra, 120(sp)
ffffffc080203582: a2 f8	sd	s0, 112(sp)
ffffffc080203584: 00 01	addi	s0, sp, 128
ffffffc080203586: a1 48	li	a7, 8
ffffffc080203588: 81 45	li	a1, 0
ffffffc08020358a: 01 46	li	a2, 0
ffffffc08020358c: 01 45	li	a0, 0
ffffffc08020358e: 73 00 00 00  	ecall	

ffffffc080203592 <.LBB51_1>:
ffffffc080203592: 17 25 00 00  	auipc	a0, 2
ffffffc080203596: 13 05 e5 54  	addi	a0, a0, 1358
ffffffc08020359a: 23 30 a4 fc  	sd	a0, -64(s0)
ffffffc08020359e: 05 45	li	a0, 1
ffffffc0802035a0: 23 34 a4 fc  	sd	a0, -56(s0)
ffffffc0802035a4: 23 38 04 fc  	sd	zero, -48(s0)

ffffffc0802035a8 <.LBB51_2>:
ffffffc0802035a8: 97 35 00 00  	auipc	a1, 3
ffffffc0802035ac: 93 85 05 92  	addi	a1, a1, -1760
ffffffc0802035b0: 23 30 b4 fe  	sd	a1, -32(s0)
ffffffc0802035b4: 23 34 04 fe  	sd	zero, -24(s0)
ffffffc0802035b8: 93 05 04 fc  	addi	a1, s0, -64
ffffffc0802035bc: 23 38 b4 fa  	sd	a1, -80(s0)

ffffffc0802035c0 <.LBB51_3>:
ffffffc0802035c0: 97 f5 ff ff  	auipc	a1, 1048575
ffffffc0802035c4: 93 85 25 f4  	addi	a1, a1, -190
ffffffc0802035c8: 23 3c b4 fa  	sd	a1, -72(s0)

ffffffc0802035cc <.LBB51_4>:
ffffffc0802035cc: 97 25 00 00  	auipc	a1, 2
ffffffc0802035d0: 93 85 45 4e  	addi	a1, a1, 1252
ffffffc0802035d4: 23 30 b4 f8  	sd	a1, -128(s0)
ffffffc0802035d8: 23 34 a4 f8  	sd	a0, -120(s0)
ffffffc0802035dc: 23 38 04 f8  	sd	zero, -112(s0)
ffffffc0802035e0: 93 05 04 fb  	addi	a1, s0, -80
ffffffc0802035e4: 23 30 b4 fa  	sd	a1, -96(s0)
ffffffc0802035e8: 23 34 a4 fa  	sd	a0, -88(s0)

ffffffc0802035ec <.LBB51_5>:
ffffffc0802035ec: 97 25 00 00  	auipc	a1, 2
ffffffc0802035f0: 93 85 45 52  	addi	a1, a1, 1316
ffffffc0802035f4: 13 05 04 f8  	addi	a0, s0, -128
ffffffc0802035f8: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc0802035fc: e7 80 e0 69  	jalr	1694(ra)
ffffffc080203600: 00 00	unimp	
ffffffc080203602: 41 11	addi	sp, sp, -16
ffffffc080203604: 06 e4	sd	ra, 8(sp)
ffffffc080203606: 22 e0	sd	s0, 0(sp)
ffffffc080203608: 00 08	addi	s0, sp, 16
ffffffc08020360a: 88 61	ld	a0, 0(a1)
ffffffc08020360c: 13 35 55 00  	sltiu	a0, a0, 5
ffffffc080203610: a2 60	ld	ra, 8(sp)
ffffffc080203612: 02 64	ld	s0, 0(sp)
ffffffc080203614: 41 01	addi	sp, sp, 16
ffffffc080203616: 82 80	ret
ffffffc080203618: 55 71	addi	sp, sp, -208
ffffffc08020361a: 86 e5	sd	ra, 200(sp)
ffffffc08020361c: a2 e1	sd	s0, 192(sp)
ffffffc08020361e: 80 09	addi	s0, sp, 208
ffffffc080203620: 88 61	ld	a0, 0(a1)
ffffffc080203622: 11 46	li	a2, 4
ffffffc080203624: 63 67 a6 10  	bltu	a2, a0, 0xffffffc080203732 <.LBB53_23+0x1a>
ffffffc080203628: 09 46	li	a2, 2
ffffffc08020362a: 63 47 a6 00  	blt	a2, a0, 0xffffffc080203638 <.LBB51_5+0x4c>
ffffffc08020362e: 05 46	li	a2, 1
ffffffc080203630: 63 1a c5 00  	bne	a0, a2, 0xffffffc080203644 <.LBB51_5+0x58>
ffffffc080203634: 7d 46	li	a2, 31
ffffffc080203636: 21 a8	j	0xffffffc08020364e <.LBB51_5+0x62>
ffffffc080203638: 0d 46	li	a2, 3
ffffffc08020363a: 63 18 c5 00  	bne	a0, a2, 0xffffffc08020364a <.LBB51_5+0x5e>
ffffffc08020363e: 13 06 20 02  	li	a2, 34
ffffffc080203642: 31 a0	j	0xffffffc08020364e <.LBB51_5+0x62>
ffffffc080203644: 13 06 d0 05  	li	a2, 93
ffffffc080203648: 19 a0	j	0xffffffc08020364e <.LBB51_5+0x62>
ffffffc08020364a: 13 06 00 02  	li	a2, 32
ffffffc08020364e: 23 2a c4 f2  	sw	a2, -204(s0)
ffffffc080203652: b0 71	ld	a2, 96(a1)
ffffffc080203654: 89 46	li	a3, 2
ffffffc080203656: 23 34 a4 f8  	sd	a0, -120(s0)
ffffffc08020365a: 63 00 d6 0e  	beq	a2, a3, 0xffffffc08020373a <.LBB53_24>
ffffffc08020365e: a8 79	ld	a0, 112(a1)
ffffffc080203660: b0 75	ld	a2, 104(a1)
ffffffc080203662: b4 5d	lw	a3, 120(a1)
ffffffc080203664: 23 38 c4 f8  	sd	a2, -112(s0)
ffffffc080203668: 23 3c a4 f8  	sd	a0, -104(s0)
ffffffc08020366c: e5 c2	beqz	a3, 0xffffffc08020374c <.LBB53_26>
ffffffc08020366e: e8 5d	lw	a0, 124(a1)
ffffffc080203670: 23 22 a4 fa  	sw	a0, -92(s0)
ffffffc080203674: 13 85 85 01  	addi	a0, a1, 24
ffffffc080203678: 23 34 a4 fa  	sd	a0, -88(s0)
ffffffc08020367c: 13 05 44 f3  	addi	a0, s0, -204
ffffffc080203680: 23 3c a4 f2  	sd	a0, -200(s0)

ffffffc080203684 <.LBB53_16>:
ffffffc080203684: 17 f5 ff ff  	auipc	a0, 1048575
ffffffc080203688: 13 05 a5 93  	addi	a0, a0, -1734
ffffffc08020368c: 23 30 a4 f4  	sd	a0, -192(s0)
ffffffc080203690: 13 05 84 f8  	addi	a0, s0, -120
ffffffc080203694: 23 34 a4 f4  	sd	a0, -184(s0)

ffffffc080203698 <.LBB53_17>:
ffffffc080203698: 17 05 00 00  	auipc	a0, 0
ffffffc08020369c: 13 05 65 3d  	addi	a0, a0, 982
ffffffc0802036a0: 23 38 a4 f4  	sd	a0, -176(s0)
ffffffc0802036a4: 13 05 04 f9  	addi	a0, s0, -112
ffffffc0802036a8: 23 3c a4 f4  	sd	a0, -168(s0)

ffffffc0802036ac <.LBB53_18>:
ffffffc0802036ac: 17 f5 ff ff  	auipc	a0, 1048575
ffffffc0802036b0: 13 05 65 52  	addi	a0, a0, 1318
ffffffc0802036b4: 23 30 a4 f6  	sd	a0, -160(s0)
ffffffc0802036b8: 13 05 44 fa  	addi	a0, s0, -92
ffffffc0802036bc: 23 34 a4 f6  	sd	a0, -152(s0)

ffffffc0802036c0 <.LBB53_19>:
ffffffc0802036c0: 17 f5 ff ff  	auipc	a0, 1048575
ffffffc0802036c4: 13 05 05 93  	addi	a0, a0, -1744
ffffffc0802036c8: 23 38 a4 f6  	sd	a0, -144(s0)
ffffffc0802036cc: 13 05 84 fa  	addi	a0, s0, -88
ffffffc0802036d0: 23 3c a4 f6  	sd	a0, -136(s0)

ffffffc0802036d4 <.LBB53_20>:
ffffffc0802036d4: 17 05 00 00  	auipc	a0, 0
ffffffc0802036d8: 13 05 45 13  	addi	a0, a0, 308
ffffffc0802036dc: 23 30 a4 f8  	sd	a0, -128(s0)
ffffffc0802036e0: 13 05 84 fe  	addi	a0, s0, -24
ffffffc0802036e4: 23 38 a4 fa  	sd	a0, -80(s0)

ffffffc0802036e8 <.LBB53_21>:
ffffffc0802036e8: 17 25 00 00  	auipc	a0, 2
ffffffc0802036ec: 13 05 05 45  	addi	a0, a0, 1104
ffffffc0802036f0: 23 3c a4 fa  	sd	a0, -72(s0)
ffffffc0802036f4: 19 45	li	a0, 6
ffffffc0802036f6: 23 30 a4 fc  	sd	a0, -64(s0)

ffffffc0802036fa <.LBB53_22>:
ffffffc0802036fa: 17 25 00 00  	auipc	a0, 2
ffffffc0802036fe: 13 05 e5 49  	addi	a0, a0, 1182
ffffffc080203702: 23 34 a4 fc  	sd	a0, -56(s0)
ffffffc080203706: 15 45	li	a0, 5
ffffffc080203708: 23 38 a4 fc  	sd	a0, -48(s0)
ffffffc08020370c: 93 05 84 f3  	addi	a1, s0, -200
ffffffc080203710: 23 3c b4 fc  	sd	a1, -40(s0)
ffffffc080203714: 23 30 a4 fe  	sd	a0, -32(s0)

ffffffc080203718 <.LBB53_23>:
ffffffc080203718: 97 25 00 00  	auipc	a1, 2
ffffffc08020371c: 93 85 85 6f  	addi	a1, a1, 1784
ffffffc080203720: 13 05 04 fb  	addi	a0, s0, -80
ffffffc080203724: 13 06 84 fb  	addi	a2, s0, -72
ffffffc080203728: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc08020372c: e7 80 a0 c1  	jalr	-998(ra)
ffffffc080203730: 0d ed	bnez	a0, 0xffffffc08020376a <.LBB53_28>
ffffffc080203732: ae 60	ld	ra, 200(sp)
ffffffc080203734: 0e 64	ld	s0, 192(sp)
ffffffc080203736: 69 61	addi	sp, sp, 208
ffffffc080203738: 82 80	ret

ffffffc08020373a <.LBB53_24>:
ffffffc08020373a: 17 35 00 00  	auipc	a0, 3
ffffffc08020373e: 13 05 55 89  	addi	a0, a0, -1899

ffffffc080203742 <.LBB53_25>:
ffffffc080203742: 17 26 00 00  	auipc	a2, 2
ffffffc080203746: 13 06 66 5a  	addi	a2, a2, 1446
ffffffc08020374a: 09 a8	j	0xffffffc08020375c <.LBB53_27+0x8>

ffffffc08020374c <.LBB53_26>:
ffffffc08020374c: 17 35 00 00  	auipc	a0, 3
ffffffc080203750: 13 05 35 88  	addi	a0, a0, -1917

ffffffc080203754 <.LBB53_27>:
ffffffc080203754: 17 26 00 00  	auipc	a2, 2
ffffffc080203758: 13 06 c6 57  	addi	a2, a2, 1404
ffffffc08020375c: 93 05 b0 02  	li	a1, 43
ffffffc080203760: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080203764: e7 80 00 49  	jalr	1168(ra)
ffffffc080203768: 00 00	unimp	

ffffffc08020376a <.LBB53_28>:
ffffffc08020376a: 17 25 00 00  	auipc	a0, 2
ffffffc08020376e: 13 05 65 6d  	addi	a0, a0, 1750

ffffffc080203772 <.LBB53_29>:
ffffffc080203772: 17 26 00 00  	auipc	a2, 2
ffffffc080203776: 13 06 e6 6f  	addi	a2, a2, 1790

ffffffc08020377a <.LBB53_30>:
ffffffc08020377a: 97 26 00 00  	auipc	a3, 2
ffffffc08020377e: 93 86 66 73  	addi	a3, a3, 1846
ffffffc080203782: 93 05 84 fe  	addi	a1, s0, -24
ffffffc080203786: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc08020378a: e7 80 c0 67  	jalr	1660(ra)
ffffffc08020378e: 00 00	unimp	
ffffffc080203790: 19 71	addi	sp, sp, -128
ffffffc080203792: 86 fc	sd	ra, 120(sp)
ffffffc080203794: a2 f8	sd	s0, 112(sp)
ffffffc080203796: 00 01	addi	s0, sp, 128

ffffffc080203798 <.LBB54_1>:
ffffffc080203798: 17 25 00 00  	auipc	a0, 2
ffffffc08020379c: 13 05 85 5c  	addi	a0, a0, 1480
ffffffc0802037a0: 23 30 a4 fc  	sd	a0, -64(s0)
ffffffc0802037a4: 05 45	li	a0, 1
ffffffc0802037a6: 23 34 a4 fc  	sd	a0, -56(s0)
ffffffc0802037aa: 23 38 04 fc  	sd	zero, -48(s0)

ffffffc0802037ae <.LBB54_2>:
ffffffc0802037ae: 97 25 00 00  	auipc	a1, 2
ffffffc0802037b2: 93 85 a5 71  	addi	a1, a1, 1818
ffffffc0802037b6: 23 30 b4 fe  	sd	a1, -32(s0)
ffffffc0802037ba: 23 34 04 fe  	sd	zero, -24(s0)
ffffffc0802037be: 93 05 04 fc  	addi	a1, s0, -64
ffffffc0802037c2: 23 38 b4 fa  	sd	a1, -80(s0)

ffffffc0802037c6 <.LBB54_3>:
ffffffc0802037c6: 97 f5 ff ff  	auipc	a1, 1048575
ffffffc0802037ca: 93 85 c5 d3  	addi	a1, a1, -708
ffffffc0802037ce: 23 3c b4 fa  	sd	a1, -72(s0)

ffffffc0802037d2 <.LBB54_4>:
ffffffc0802037d2: 97 25 00 00  	auipc	a1, 2
ffffffc0802037d6: 93 85 65 54  	addi	a1, a1, 1350
ffffffc0802037da: 23 30 b4 f8  	sd	a1, -128(s0)
ffffffc0802037de: 23 34 a4 f8  	sd	a0, -120(s0)
ffffffc0802037e2: 23 38 04 f8  	sd	zero, -112(s0)
ffffffc0802037e6: 93 05 04 fb  	addi	a1, s0, -80
ffffffc0802037ea: 23 30 b4 fa  	sd	a1, -96(s0)
ffffffc0802037ee: 23 34 a4 fa  	sd	a0, -88(s0)

ffffffc0802037f2 <.LBB54_5>:
ffffffc0802037f2: 97 25 00 00  	auipc	a1, 2
ffffffc0802037f6: 93 85 e5 57  	addi	a1, a1, 1406
ffffffc0802037fa: 13 05 04 f8  	addi	a0, s0, -128
ffffffc0802037fe: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080203802: e7 80 80 49  	jalr	1176(ra)
ffffffc080203806: 00 00	unimp	

ffffffc080203808 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc>:
ffffffc080203808: 39 71	addi	sp, sp, -64
ffffffc08020380a: 06 fc	sd	ra, 56(sp)
ffffffc08020380c: 22 f8	sd	s0, 48(sp)
ffffffc08020380e: 80 00	addi	s0, sp, 64
ffffffc080203810: 10 61	ld	a2, 0(a0)
ffffffc080203812: 08 76	ld	a0, 40(a2)
ffffffc080203814: 23 34 a4 fe  	sd	a0, -24(s0)
ffffffc080203818: 08 72	ld	a0, 32(a2)
ffffffc08020381a: 23 30 a4 fe  	sd	a0, -32(s0)
ffffffc08020381e: 08 6e	ld	a0, 24(a2)
ffffffc080203820: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc080203824: 08 6a	ld	a0, 16(a2)
ffffffc080203826: 23 38 a4 fc  	sd	a0, -48(s0)
ffffffc08020382a: 14 66	ld	a3, 8(a2)
ffffffc08020382c: 88 71	ld	a0, 32(a1)
ffffffc08020382e: 23 34 d4 fc  	sd	a3, -56(s0)
ffffffc080203832: 10 62	ld	a2, 0(a2)
ffffffc080203834: 8c 75	ld	a1, 40(a1)
ffffffc080203836: 23 30 c4 fc  	sd	a2, -64(s0)
ffffffc08020383a: 13 06 04 fc  	addi	a2, s0, -64
ffffffc08020383e: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080203842: e7 80 40 b0  	jalr	-1276(ra)
ffffffc080203846: e2 70	ld	ra, 56(sp)
ffffffc080203848: 42 74	ld	s0, 48(sp)
ffffffc08020384a: 21 61	addi	sp, sp, 64
ffffffc08020384c: 82 80	ret
ffffffc08020384e: 41 11	addi	sp, sp, -16
ffffffc080203850: 06 e4	sd	ra, 8(sp)
ffffffc080203852: 22 e0	sd	s0, 0(sp)
ffffffc080203854: 00 08	addi	s0, sp, 16
ffffffc080203856: 41 c2	beqz	a2, 0xffffffc0802038d6 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0xce>
ffffffc080203858: ae 86	mv	a3, a1
ffffffc08020385a: 33 87 c5 00  	add	a4, a1, a2
ffffffc08020385e: 13 03 f0 0d  	li	t1, 223
ffffffc080203862: 13 08 00 0f  	li	a6, 240
ffffffc080203866: b7 02 11 00  	lui	t0, 272
ffffffc08020386a: 85 48	li	a7, 1
ffffffc08020386c: 01 a8	j	0xffffffc08020387c <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x74>
ffffffc08020386e: 85 06	addi	a3, a3, 1
ffffffc080203870: 81 45	li	a1, 0
ffffffc080203872: 01 46	li	a2, 0
ffffffc080203874: 73 00 00 00  	ecall	
ffffffc080203878: 63 8f e6 04  	beq	a3, a4, 0xffffffc0802038d6 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0xce>
ffffffc08020387c: 83 85 06 00  	lb	a1, 0(a3)
ffffffc080203880: 13 f5 f5 0f  	andi	a0, a1, 255
ffffffc080203884: e3 d5 05 fe  	bgez	a1, 0xffffffc08020386e <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x66>
ffffffc080203888: 03 c6 16 00  	lbu	a2, 1(a3)
ffffffc08020388c: 93 75 f5 01  	andi	a1, a0, 31
ffffffc080203890: 13 76 f6 03  	andi	a2, a2, 63
ffffffc080203894: 63 77 a3 02  	bgeu	t1, a0, 0xffffffc0802038c2 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0xba>
ffffffc080203898: 83 c7 26 00  	lbu	a5, 2(a3)
ffffffc08020389c: 1a 06	slli	a2, a2, 6
ffffffc08020389e: 93 f7 f7 03  	andi	a5, a5, 63
ffffffc0802038a2: 5d 8e	or	a2, a2, a5
ffffffc0802038a4: 63 64 05 03  	bltu	a0, a6, 0xffffffc0802038cc <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0xc4>
ffffffc0802038a8: 03 c5 36 00  	lbu	a0, 3(a3)
ffffffc0802038ac: f6 15	slli	a1, a1, 61
ffffffc0802038ae: ad 91	srli	a1, a1, 43
ffffffc0802038b0: 1a 06	slli	a2, a2, 6
ffffffc0802038b2: 13 75 f5 03  	andi	a0, a0, 63
ffffffc0802038b6: 51 8d	or	a0, a0, a2
ffffffc0802038b8: 4d 8d	or	a0, a0, a1
ffffffc0802038ba: 63 0e 55 00  	beq	a0, t0, 0xffffffc0802038d6 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0xce>
ffffffc0802038be: 91 06	addi	a3, a3, 4
ffffffc0802038c0: 45 bf	j	0xffffffc080203870 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x68>
ffffffc0802038c2: 89 06	addi	a3, a3, 2
ffffffc0802038c4: 13 95 65 00  	slli	a0, a1, 6
ffffffc0802038c8: 51 8d	or	a0, a0, a2
ffffffc0802038ca: 5d b7	j	0xffffffc080203870 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x68>
ffffffc0802038cc: 8d 06	addi	a3, a3, 3
ffffffc0802038ce: 13 95 c5 00  	slli	a0, a1, 12
ffffffc0802038d2: 51 8d	or	a0, a0, a2
ffffffc0802038d4: 71 bf	j	0xffffffc080203870 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x68>
ffffffc0802038d6: 01 45	li	a0, 0
ffffffc0802038d8: a2 60	ld	ra, 8(sp)
ffffffc0802038da: 02 64	ld	s0, 0(sp)
ffffffc0802038dc: 41 01	addi	sp, sp, 16
ffffffc0802038de: 82 80	ret
ffffffc0802038e0: 01 11	addi	sp, sp, -32
ffffffc0802038e2: 06 ec	sd	ra, 24(sp)
ffffffc0802038e4: 22 e8	sd	s0, 16(sp)
ffffffc0802038e6: 00 10	addi	s0, sp, 32
ffffffc0802038e8: 1b 85 05 00  	sext.w	a0, a1
ffffffc0802038ec: 13 06 00 08  	li	a2, 128
ffffffc0802038f0: 23 26 04 fe  	sw	zero, -20(s0)
ffffffc0802038f4: 63 76 c5 00  	bgeu	a0, a2, 0xffffffc080203900 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0xf8>
ffffffc0802038f8: 23 06 b4 fe  	sb	a1, -20(s0)
ffffffc0802038fc: 05 45	li	a0, 1
ffffffc0802038fe: 51 a8	j	0xffffffc080203992 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x18a>
ffffffc080203900: 1b d5 b5 00  	srliw	a0, a1, 11
ffffffc080203904: 19 ed	bnez	a0, 0xffffffc080203922 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x11a>
ffffffc080203906: 13 d5 65 00  	srli	a0, a1, 6
ffffffc08020390a: 13 65 05 0c  	ori	a0, a0, 192
ffffffc08020390e: 23 06 a4 fe  	sb	a0, -20(s0)
ffffffc080203912: 13 f5 f5 03  	andi	a0, a1, 63
ffffffc080203916: 13 65 05 08  	ori	a0, a0, 128
ffffffc08020391a: a3 06 a4 fe  	sb	a0, -19(s0)
ffffffc08020391e: 09 45	li	a0, 2
ffffffc080203920: 8d a8	j	0xffffffc080203992 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x18a>
ffffffc080203922: 1b d5 05 01  	srliw	a0, a1, 16
ffffffc080203926: 05 e9	bnez	a0, 0xffffffc080203956 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x14e>
ffffffc080203928: 13 95 05 02  	slli	a0, a1, 32
ffffffc08020392c: 01 91	srli	a0, a0, 32
ffffffc08020392e: 1b d6 c5 00  	srliw	a2, a1, 12
ffffffc080203932: 13 66 06 0e  	ori	a2, a2, 224
ffffffc080203936: 23 06 c4 fe  	sb	a2, -20(s0)
ffffffc08020393a: 52 15	slli	a0, a0, 52
ffffffc08020393c: 69 91	srli	a0, a0, 58
ffffffc08020393e: 13 65 05 08  	ori	a0, a0, 128
ffffffc080203942: a3 06 a4 fe  	sb	a0, -19(s0)
ffffffc080203946: 13 f5 f5 03  	andi	a0, a1, 63
ffffffc08020394a: 13 65 05 08  	ori	a0, a0, 128
ffffffc08020394e: 23 07 a4 fe  	sb	a0, -18(s0)
ffffffc080203952: 0d 45	li	a0, 3
ffffffc080203954: 3d a8	j	0xffffffc080203992 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x18a>
ffffffc080203956: 13 95 05 02  	slli	a0, a1, 32
ffffffc08020395a: 01 91	srli	a0, a0, 32
ffffffc08020395c: 13 16 b5 02  	slli	a2, a0, 43
ffffffc080203960: 75 92	srli	a2, a2, 61
ffffffc080203962: 13 66 06 0f  	ori	a2, a2, 240
ffffffc080203966: 23 06 c4 fe  	sb	a2, -20(s0)
ffffffc08020396a: 13 16 e5 02  	slli	a2, a0, 46
ffffffc08020396e: 69 92	srli	a2, a2, 58
ffffffc080203970: 13 66 06 08  	ori	a2, a2, 128
ffffffc080203974: a3 06 c4 fe  	sb	a2, -19(s0)
ffffffc080203978: 52 15	slli	a0, a0, 52
ffffffc08020397a: 69 91	srli	a0, a0, 58
ffffffc08020397c: 13 65 05 08  	ori	a0, a0, 128
ffffffc080203980: 23 07 a4 fe  	sb	a0, -18(s0)
ffffffc080203984: 13 f5 f5 03  	andi	a0, a1, 63
ffffffc080203988: 13 65 05 08  	ori	a0, a0, 128
ffffffc08020398c: a3 07 a4 fe  	sb	a0, -17(s0)
ffffffc080203990: 11 45	li	a0, 4
ffffffc080203992: 93 06 c4 fe  	addi	a3, s0, -20
ffffffc080203996: 33 87 a6 00  	add	a4, a3, a0
ffffffc08020399a: 13 03 f0 0d  	li	t1, 223
ffffffc08020399e: 13 08 00 0f  	li	a6, 240
ffffffc0802039a2: b7 02 11 00  	lui	t0, 272
ffffffc0802039a6: 85 48	li	a7, 1
ffffffc0802039a8: 01 a8	j	0xffffffc0802039b8 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x1b0>
ffffffc0802039aa: 85 06	addi	a3, a3, 1
ffffffc0802039ac: 81 45	li	a1, 0
ffffffc0802039ae: 01 46	li	a2, 0
ffffffc0802039b0: 73 00 00 00  	ecall	
ffffffc0802039b4: 63 8f e6 04  	beq	a3, a4, 0xffffffc080203a12 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x20a>
ffffffc0802039b8: 83 85 06 00  	lb	a1, 0(a3)
ffffffc0802039bc: 13 f5 f5 0f  	andi	a0, a1, 255
ffffffc0802039c0: e3 d5 05 fe  	bgez	a1, 0xffffffc0802039aa <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x1a2>
ffffffc0802039c4: 03 c6 16 00  	lbu	a2, 1(a3)
ffffffc0802039c8: 93 75 f5 01  	andi	a1, a0, 31
ffffffc0802039cc: 13 76 f6 03  	andi	a2, a2, 63
ffffffc0802039d0: 63 77 a3 02  	bgeu	t1, a0, 0xffffffc0802039fe <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x1f6>
ffffffc0802039d4: 83 c7 26 00  	lbu	a5, 2(a3)
ffffffc0802039d8: 1a 06	slli	a2, a2, 6
ffffffc0802039da: 93 f7 f7 03  	andi	a5, a5, 63
ffffffc0802039de: 5d 8e	or	a2, a2, a5
ffffffc0802039e0: 63 64 05 03  	bltu	a0, a6, 0xffffffc080203a08 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x200>
ffffffc0802039e4: 03 c5 36 00  	lbu	a0, 3(a3)
ffffffc0802039e8: f6 15	slli	a1, a1, 61
ffffffc0802039ea: ad 91	srli	a1, a1, 43
ffffffc0802039ec: 1a 06	slli	a2, a2, 6
ffffffc0802039ee: 13 75 f5 03  	andi	a0, a0, 63
ffffffc0802039f2: 51 8d	or	a0, a0, a2
ffffffc0802039f4: 4d 8d	or	a0, a0, a1
ffffffc0802039f6: 63 0e 55 00  	beq	a0, t0, 0xffffffc080203a12 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x20a>
ffffffc0802039fa: 91 06	addi	a3, a3, 4
ffffffc0802039fc: 45 bf	j	0xffffffc0802039ac <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x1a4>
ffffffc0802039fe: 89 06	addi	a3, a3, 2
ffffffc080203a00: 13 95 65 00  	slli	a0, a1, 6
ffffffc080203a04: 51 8d	or	a0, a0, a2
ffffffc080203a06: 5d b7	j	0xffffffc0802039ac <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x1a4>
ffffffc080203a08: 8d 06	addi	a3, a3, 3
ffffffc080203a0a: 13 95 c5 00  	slli	a0, a1, 12
ffffffc080203a0e: 51 8d	or	a0, a0, a2
ffffffc080203a10: 71 bf	j	0xffffffc0802039ac <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x1a4>
ffffffc080203a12: 01 45	li	a0, 0
ffffffc080203a14: e2 60	ld	ra, 24(sp)
ffffffc080203a16: 42 64	ld	s0, 16(sp)
ffffffc080203a18: 05 61	addi	sp, sp, 32
ffffffc080203a1a: 82 80	ret
ffffffc080203a1c: 5d 71	addi	sp, sp, -80
ffffffc080203a1e: 86 e4	sd	ra, 72(sp)
ffffffc080203a20: a2 e0	sd	s0, 64(sp)
ffffffc080203a22: 80 08	addi	s0, sp, 80
ffffffc080203a24: 08 61	ld	a0, 0(a0)
ffffffc080203a26: 90 75	ld	a2, 40(a1)
ffffffc080203a28: 94 71	ld	a3, 32(a1)
ffffffc080203a2a: 23 3c a4 fa  	sd	a0, -72(s0)
ffffffc080203a2e: 23 34 c4 fe  	sd	a2, -24(s0)
ffffffc080203a32: 23 30 d4 fe  	sd	a3, -32(s0)
ffffffc080203a36: 88 6d	ld	a0, 24(a1)
ffffffc080203a38: 90 69	ld	a2, 16(a1)
ffffffc080203a3a: 94 65	ld	a3, 8(a1)
ffffffc080203a3c: 8c 61	ld	a1, 0(a1)
ffffffc080203a3e: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc080203a42: 23 38 c4 fc  	sd	a2, -48(s0)
ffffffc080203a46: 23 34 d4 fc  	sd	a3, -56(s0)
ffffffc080203a4a: 23 30 b4 fc  	sd	a1, -64(s0)

ffffffc080203a4e <.LBB58_1>:
ffffffc080203a4e: 97 25 00 00  	auipc	a1, 2
ffffffc080203a52: 93 85 25 3c  	addi	a1, a1, 962
ffffffc080203a56: 13 05 84 fb  	addi	a0, s0, -72
ffffffc080203a5a: 13 06 04 fc  	addi	a2, s0, -64
ffffffc080203a5e: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080203a62: e7 80 40 8e  	jalr	-1820(ra)
ffffffc080203a66: a6 60	ld	ra, 72(sp)
ffffffc080203a68: 06 64	ld	s0, 64(sp)
ffffffc080203a6a: 61 61	addi	sp, sp, 80
ffffffc080203a6c: 82 80	ret

ffffffc080203a6e <_$LT$log..Level$u20$as$u20$core..fmt..Display$GT$::fmt::hdcd570d8b8ea9bad>:
ffffffc080203a6e: 41 11	addi	sp, sp, -16
ffffffc080203a70: 06 e4	sd	ra, 8(sp)
ffffffc080203a72: 22 e0	sd	s0, 0(sp)
ffffffc080203a74: 00 08	addi	s0, sp, 16
ffffffc080203a76: 08 61	ld	a0, 0(a0)
ffffffc080203a78: 12 05	slli	a0, a0, 4

ffffffc080203a7a <.LBB59_1>:
ffffffc080203a7a: 17 26 00 00  	auipc	a2, 2
ffffffc080203a7e: 13 06 66 4b  	addi	a2, a2, 1206
ffffffc080203a82: 32 95	add	a0, a0, a2
ffffffc080203a84: 14 61	ld	a3, 0(a0)
ffffffc080203a86: 10 65	ld	a2, 8(a0)
ffffffc080203a88: 2e 85	mv	a0, a1
ffffffc080203a8a: b6 85	mv	a1, a3
ffffffc080203a8c: a2 60	ld	ra, 8(sp)
ffffffc080203a8e: 02 64	ld	s0, 0(sp)
ffffffc080203a90: 41 01	addi	sp, sp, 16
ffffffc080203a92: 17 f3 ff ff  	auipc	t1, 1048575
ffffffc080203a96: 67 00 03 d3  	jr	-720(t1)
ffffffc080203a9a: 41 11	addi	sp, sp, -16
ffffffc080203a9c: 06 e4	sd	ra, 8(sp)
ffffffc080203a9e: 22 e0	sd	s0, 0(sp)
ffffffc080203aa0: 00 08	addi	s0, sp, 16
ffffffc080203aa2: 01 45	li	a0, 0
ffffffc080203aa4: a2 60	ld	ra, 8(sp)
ffffffc080203aa6: 02 64	ld	s0, 0(sp)
ffffffc080203aa8: 41 01	addi	sp, sp, 16
ffffffc080203aaa: 82 80	ret
ffffffc080203aac: 41 11	addi	sp, sp, -16
ffffffc080203aae: 06 e4	sd	ra, 8(sp)
ffffffc080203ab0: 22 e0	sd	s0, 0(sp)
ffffffc080203ab2: 00 08	addi	s0, sp, 16
ffffffc080203ab4: a2 60	ld	ra, 8(sp)
ffffffc080203ab6: 02 64	ld	s0, 0(sp)
ffffffc080203ab8: 41 01	addi	sp, sp, 16
ffffffc080203aba: 82 80	ret
ffffffc080203abc: 41 11	addi	sp, sp, -16
ffffffc080203abe: 06 e4	sd	ra, 8(sp)
ffffffc080203ac0: 22 e0	sd	s0, 0(sp)
ffffffc080203ac2: 00 08	addi	s0, sp, 16
ffffffc080203ac4: a2 60	ld	ra, 8(sp)
ffffffc080203ac6: 02 64	ld	s0, 0(sp)
ffffffc080203ac8: 41 01	addi	sp, sp, 16
ffffffc080203aca: 82 80	ret
ffffffc080203acc: 35 71	addi	sp, sp, -160
ffffffc080203ace: 06 ed	sd	ra, 152(sp)
ffffffc080203ad0: 22 e9	sd	s0, 144(sp)
ffffffc080203ad2: 26 e5	sd	s1, 136(sp)
ffffffc080203ad4: 4a e1	sd	s2, 128(sp)
ffffffc080203ad6: ce fc	sd	s3, 120(sp)
ffffffc080203ad8: d2 f8	sd	s4, 112(sp)
ffffffc080203ada: d6 f4	sd	s5, 104(sp)
ffffffc080203adc: da f0	sd	s6, 96(sp)
ffffffc080203ade: 00 11	addi	s0, sp, 160
ffffffc080203ae0: ae 84	mv	s1, a1
ffffffc080203ae2: 83 ba 85 02  	ld	s5, 40(a1)
ffffffc080203ae6: 03 b9 05 02  	ld	s2, 32(a1)
ffffffc080203aea: 03 ba 8a 01  	ld	s4, 24(s5)

ffffffc080203aee <.LBB63_9>:
ffffffc080203aee: 97 25 00 00  	auipc	a1, 2
ffffffc080203af2: 93 85 25 4a  	addi	a1, a1, 1186
ffffffc080203af6: 39 46	li	a2, 14
ffffffc080203af8: 4a 85	mv	a0, s2
ffffffc080203afa: 02 9a	jalr	s4
ffffffc080203afc: 85 49	li	s3, 1
ffffffc080203afe: 79 ed	bnez	a0, 0xffffffc080203bdc <.LBB63_16+0x10>
ffffffc080203b00: 03 eb 04 03  	lwu	s6, 48(s1)
ffffffc080203b04: 13 75 4b 00  	andi	a0, s6, 4
ffffffc080203b08: 1d e5	bnez	a0, 0xffffffc080203b36 <.LBB63_12>

ffffffc080203b0a <.LBB63_10>:
ffffffc080203b0a: 97 25 00 00  	auipc	a1, 2
ffffffc080203b0e: 93 85 f5 a6  	addi	a1, a1, -1425
ffffffc080203b12: 05 46	li	a2, 1
ffffffc080203b14: 85 49	li	s3, 1
ffffffc080203b16: 4a 85	mv	a0, s2
ffffffc080203b18: 02 9a	jalr	s4
ffffffc080203b1a: 69 e1	bnez	a0, 0xffffffc080203bdc <.LBB63_16+0x10>

ffffffc080203b1c <.LBB63_11>:
ffffffc080203b1c: 97 25 00 00  	auipc	a1, 2
ffffffc080203b20: 93 85 25 48  	addi	a1, a1, 1154
ffffffc080203b24: 09 46	li	a2, 2
ffffffc080203b26: 26 85	mv	a0, s1
ffffffc080203b28: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080203b2c: e7 80 a0 c9  	jalr	-870(ra)
ffffffc080203b30: 85 49	li	s3, 1
ffffffc080203b32: 49 cd	beqz	a0, 0xffffffc080203bcc <.LBB63_16>
ffffffc080203b34: 65 a0	j	0xffffffc080203bdc <.LBB63_16+0x10>

ffffffc080203b36 <.LBB63_12>:
ffffffc080203b36: 97 25 00 00  	auipc	a1, 2
ffffffc080203b3a: 93 85 15 a4  	addi	a1, a1, -1471
ffffffc080203b3e: 09 46	li	a2, 2
ffffffc080203b40: 4a 85	mv	a0, s2
ffffffc080203b42: 02 9a	jalr	s4
ffffffc080203b44: 41 ed	bnez	a0, 0xffffffc080203bdc <.LBB63_16+0x10>
ffffffc080203b46: 85 49	li	s3, 1
ffffffc080203b48: a3 0f 34 f7  	sb	s3, -129(s0)
ffffffc080203b4c: 23 30 24 f7  	sd	s2, -160(s0)
ffffffc080203b50: 23 34 54 f7  	sd	s5, -152(s0)
ffffffc080203b54: 13 05 f4 f7  	addi	a0, s0, -129
ffffffc080203b58: 23 38 a4 f6  	sd	a0, -144(s0)
ffffffc080203b5c: c8 58	lw	a0, 52(s1)
ffffffc080203b5e: 83 85 84 03  	lb	a1, 56(s1)
ffffffc080203b62: 90 60	ld	a2, 0(s1)
ffffffc080203b64: 94 64	ld	a3, 8(s1)
ffffffc080203b66: 98 68	ld	a4, 16(s1)
ffffffc080203b68: 9c 6c	ld	a5, 24(s1)
ffffffc080203b6a: 23 28 64 fb  	sw	s6, -80(s0)
ffffffc080203b6e: 23 2a a4 fa  	sw	a0, -76(s0)
ffffffc080203b72: 23 0c b4 fa  	sb	a1, -72(s0)
ffffffc080203b76: 23 30 c4 f8  	sd	a2, -128(s0)
ffffffc080203b7a: 23 34 d4 f8  	sd	a3, -120(s0)
ffffffc080203b7e: 23 38 e4 f8  	sd	a4, -112(s0)
ffffffc080203b82: 23 3c f4 f8  	sd	a5, -104(s0)
ffffffc080203b86: 13 05 04 f6  	addi	a0, s0, -160
ffffffc080203b8a: 23 30 a4 fa  	sd	a0, -96(s0)

ffffffc080203b8e <.LBB63_13>:
ffffffc080203b8e: 17 25 00 00  	auipc	a0, 2
ffffffc080203b92: 13 05 25 b6  	addi	a0, a0, -1182
ffffffc080203b96: 23 34 a4 fa  	sd	a0, -88(s0)

ffffffc080203b9a <.LBB63_14>:
ffffffc080203b9a: 97 25 00 00  	auipc	a1, 2
ffffffc080203b9e: 93 85 45 40  	addi	a1, a1, 1028
ffffffc080203ba2: 13 05 04 f8  	addi	a0, s0, -128
ffffffc080203ba6: 09 46	li	a2, 2
ffffffc080203ba8: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080203bac: e7 80 a0 c1  	jalr	-998(ra)
ffffffc080203bb0: 15 e5	bnez	a0, 0xffffffc080203bdc <.LBB63_16+0x10>

ffffffc080203bb2 <.LBB63_15>:
ffffffc080203bb2: 97 25 00 00  	auipc	a1, 2
ffffffc080203bb6: 93 85 b5 9b  	addi	a1, a1, -1605
ffffffc080203bba: 13 05 04 f6  	addi	a0, s0, -160
ffffffc080203bbe: 09 46	li	a2, 2
ffffffc080203bc0: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc080203bc4: e7 80 00 bd  	jalr	-1072(ra)
ffffffc080203bc8: 85 49	li	s3, 1
ffffffc080203bca: 09 e9	bnez	a0, 0xffffffc080203bdc <.LBB63_16+0x10>

ffffffc080203bcc <.LBB63_16>:
ffffffc080203bcc: 97 25 00 00  	auipc	a1, 2
ffffffc080203bd0: 93 85 b5 a9  	addi	a1, a1, -1381
ffffffc080203bd4: 05 46	li	a2, 1
ffffffc080203bd6: 4a 85	mv	a0, s2
ffffffc080203bd8: 02 9a	jalr	s4
ffffffc080203bda: aa 89	mv	s3, a0
ffffffc080203bdc: 4e 85	mv	a0, s3
ffffffc080203bde: ea 60	ld	ra, 152(sp)
ffffffc080203be0: 4a 64	ld	s0, 144(sp)
ffffffc080203be2: aa 64	ld	s1, 136(sp)
ffffffc080203be4: 0a 69	ld	s2, 128(sp)
ffffffc080203be6: e6 79	ld	s3, 120(sp)
ffffffc080203be8: 46 7a	ld	s4, 112(sp)
ffffffc080203bea: a6 7a	ld	s5, 104(sp)
ffffffc080203bec: 06 7b	ld	s6, 96(sp)
ffffffc080203bee: 0d 61	addi	sp, sp, 160
ffffffc080203bf0: 82 80	ret

ffffffc080203bf2 <alloc::raw_vec::RawVec$LT$T$C$A$GT$::reserve_for_push::h66b3bb48cd071180>:
ffffffc080203bf2: 5d 71	addi	sp, sp, -80
ffffffc080203bf4: 86 e4	sd	ra, 72(sp)
ffffffc080203bf6: a2 e0	sd	s0, 64(sp)
ffffffc080203bf8: 26 fc	sd	s1, 56(sp)
ffffffc080203bfa: 4a f8	sd	s2, 48(sp)
ffffffc080203bfc: 80 08	addi	s0, sp, 80
ffffffc080203bfe: 85 05	addi	a1, a1, 1
ffffffc080203c00: b5 c5	beqz	a1, 0xffffffc080203c6c <alloc::raw_vec::RawVec$LT$T$C$A$GT$::reserve_for_push::h66b3bb48cd071180+0x7a>
ffffffc080203c02: 2a 89	mv	s2, a0
ffffffc080203c04: 08 65	ld	a0, 8(a0)
ffffffc080203c06: 93 14 15 00  	slli	s1, a0, 1
ffffffc080203c0a: 63 e3 95 00  	bltu	a1, s1, 0xffffffc080203c10 <alloc::raw_vec::RawVec$LT$T$C$A$GT$::reserve_for_push::h66b3bb48cd071180+0x1e>
ffffffc080203c0e: ae 84	mv	s1, a1
ffffffc080203c10: 91 45	li	a1, 4
ffffffc080203c12: 63 e3 95 00  	bltu	a1, s1, 0xffffffc080203c18 <alloc::raw_vec::RawVec$LT$T$C$A$GT$::reserve_for_push::h66b3bb48cd071180+0x26>
ffffffc080203c16: 91 44	li	s1, 4
ffffffc080203c18: 93 d5 c4 03  	srli	a1, s1, 60
ffffffc080203c1c: 13 b6 15 00  	seqz	a2, a1
ffffffc080203c20: 93 95 34 00  	slli	a1, s1, 3
ffffffc080203c24: 0e 06	slli	a2, a2, 3
ffffffc080203c26: 01 cd	beqz	a0, 0xffffffc080203c3e <alloc::raw_vec::RawVec$LT$T$C$A$GT$::reserve_for_push::h66b3bb48cd071180+0x4c>
ffffffc080203c28: 83 36 09 00  	ld	a3, 0(s2)
ffffffc080203c2c: 0e 05	slli	a0, a0, 3
ffffffc080203c2e: 23 34 d4 fc  	sd	a3, -56(s0)
ffffffc080203c32: 23 38 a4 fc  	sd	a0, -48(s0)
ffffffc080203c36: 21 45	li	a0, 8
ffffffc080203c38: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc080203c3c: 19 a0	j	0xffffffc080203c42 <alloc::raw_vec::RawVec$LT$T$C$A$GT$::reserve_for_push::h66b3bb48cd071180+0x50>
ffffffc080203c3e: 23 3c 04 fc  	sd	zero, -40(s0)
ffffffc080203c42: 13 05 04 fb  	addi	a0, s0, -80
ffffffc080203c46: 93 06 84 fc  	addi	a3, s0, -56
ffffffc080203c4a: 97 00 00 00  	auipc	ra, 0
ffffffc080203c4e: e7 80 a0 04  	jalr	74(ra)
ffffffc080203c52: 83 35 04 fb  	ld	a1, -80(s0)
ffffffc080203c56: 03 35 84 fb  	ld	a0, -72(s0)
ffffffc080203c5a: 91 cd	beqz	a1, 0xffffffc080203c76 <alloc::raw_vec::RawVec$LT$T$C$A$GT$::reserve_for_push::h66b3bb48cd071180+0x84>
ffffffc080203c5c: 83 35 04 fc  	ld	a1, -64(s0)
ffffffc080203c60: 7d 56	li	a2, -1
ffffffc080203c62: 7e 16	slli	a2, a2, 63
ffffffc080203c64: 05 06	addi	a2, a2, 1
ffffffc080203c66: 63 8c c5 00  	beq	a1, a2, 0xffffffc080203c7e <alloc::raw_vec::RawVec$LT$T$C$A$GT$::reserve_for_push::h66b3bb48cd071180+0x8c>
ffffffc080203c6a: 85 e1	bnez	a1, 0xffffffc080203c8a <alloc::raw_vec::RawVec$LT$T$C$A$GT$::reserve_for_push::h66b3bb48cd071180+0x98>
ffffffc080203c6c: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc080203c70: e7 80 c0 ab  	jalr	-1348(ra)
ffffffc080203c74: 00 00	unimp	
ffffffc080203c76: 23 30 a9 00  	sd	a0, 0(s2)
ffffffc080203c7a: 23 34 99 00  	sd	s1, 8(s2)
ffffffc080203c7e: a6 60	ld	ra, 72(sp)
ffffffc080203c80: 06 64	ld	s0, 64(sp)
ffffffc080203c82: e2 74	ld	s1, 56(sp)
ffffffc080203c84: 42 79	ld	s2, 48(sp)
ffffffc080203c86: 61 61	addi	sp, sp, 80
ffffffc080203c88: 82 80	ret
ffffffc080203c8a: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc080203c8e: e7 80 20 ae  	jalr	-1310(ra)
ffffffc080203c92: 00 00	unimp	

ffffffc080203c94 <alloc::raw_vec::finish_grow::h3fd0e38165f0b1e0>:
ffffffc080203c94: 79 71	addi	sp, sp, -48
ffffffc080203c96: 06 f4	sd	ra, 40(sp)
ffffffc080203c98: 22 f0	sd	s0, 32(sp)
ffffffc080203c9a: 26 ec	sd	s1, 24(sp)
ffffffc080203c9c: 4a e8	sd	s2, 16(sp)
ffffffc080203c9e: 4e e4	sd	s3, 8(sp)
ffffffc080203ca0: 00 18	addi	s0, sp, 48
ffffffc080203ca2: ae 89	mv	s3, a1
ffffffc080203ca4: aa 84	mv	s1, a0
ffffffc080203ca6: 05 c6	beqz	a2, 0xffffffc080203cce <alloc::raw_vec::finish_grow::h3fd0e38165f0b1e0+0x3a>
ffffffc080203ca8: 32 89	mv	s2, a2
ffffffc080203caa: 88 6a	ld	a0, 16(a3)
ffffffc080203cac: 1d c5	beqz	a0, 0xffffffc080203cda <alloc::raw_vec::finish_grow::h3fd0e38165f0b1e0+0x46>
ffffffc080203cae: 8c 66	ld	a1, 8(a3)
ffffffc080203cb0: 8d c5	beqz	a1, 0xffffffc080203cda <alloc::raw_vec::finish_grow::h3fd0e38165f0b1e0+0x46>
ffffffc080203cb2: 88 62	ld	a0, 0(a3)
ffffffc080203cb4: 4a 86	mv	a2, s2
ffffffc080203cb6: ce 86	mv	a3, s3
ffffffc080203cb8: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc080203cbc: e7 80 e0 a5  	jalr	-1442(ra)
ffffffc080203cc0: ce 85	mv	a1, s3
ffffffc080203cc2: 15 e5	bnez	a0, 0xffffffc080203cee <alloc::raw_vec::finish_grow::h3fd0e38165f0b1e0+0x5a>
ffffffc080203cc4: 23 b4 34 01  	sd	s3, 8(s1)
ffffffc080203cc8: 23 b8 24 01  	sd	s2, 16(s1)
ffffffc080203ccc: 29 a0	j	0xffffffc080203cd6 <alloc::raw_vec::finish_grow::h3fd0e38165f0b1e0+0x42>
ffffffc080203cce: 23 b4 34 01  	sd	s3, 8(s1)
ffffffc080203cd2: 23 b8 04 00  	sd	zero, 16(s1)
ffffffc080203cd6: 05 46	li	a2, 1
ffffffc080203cd8: 31 a8	j	0xffffffc080203cf4 <alloc::raw_vec::finish_grow::h3fd0e38165f0b1e0+0x60>
ffffffc080203cda: 63 85 09 02  	beqz	s3, 0xffffffc080203d04 <alloc::raw_vec::finish_grow::h3fd0e38165f0b1e0+0x70>
ffffffc080203cde: 4e 85	mv	a0, s3
ffffffc080203ce0: ca 85	mv	a1, s2
ffffffc080203ce2: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc080203ce6: e7 80 40 a2  	jalr	-1500(ra)
ffffffc080203cea: ce 85	mv	a1, s3
ffffffc080203cec: 61 dd	beqz	a0, 0xffffffc080203cc4 <alloc::raw_vec::finish_grow::h3fd0e38165f0b1e0+0x30>
ffffffc080203cee: 01 46	li	a2, 0
ffffffc080203cf0: 88 e4	sd	a0, 8(s1)
ffffffc080203cf2: 8c e8	sd	a1, 16(s1)
ffffffc080203cf4: 90 e0	sd	a2, 0(s1)
ffffffc080203cf6: a2 70	ld	ra, 40(sp)
ffffffc080203cf8: 02 74	ld	s0, 32(sp)
ffffffc080203cfa: e2 64	ld	s1, 24(sp)
ffffffc080203cfc: 42 69	ld	s2, 16(sp)
ffffffc080203cfe: a2 69	ld	s3, 8(sp)
ffffffc080203d00: 45 61	addi	sp, sp, 48
ffffffc080203d02: 82 80	ret
ffffffc080203d04: 81 45	li	a1, 0
ffffffc080203d06: 4a 85	mv	a0, s2
ffffffc080203d08: 7d f1	bnez	a0, 0xffffffc080203cee <alloc::raw_vec::finish_grow::h3fd0e38165f0b1e0+0x5a>
ffffffc080203d0a: 6d bf	j	0xffffffc080203cc4 <alloc::raw_vec::finish_grow::h3fd0e38165f0b1e0+0x30>
ffffffc080203d0c: 41 11	addi	sp, sp, -16
ffffffc080203d0e: 06 e4	sd	ra, 8(sp)
ffffffc080203d10: 22 e0	sd	s0, 0(sp)
ffffffc080203d12: 00 08	addi	s0, sp, 16
ffffffc080203d14: a2 60	ld	ra, 8(sp)
ffffffc080203d16: 02 64	ld	s0, 0(sp)
ffffffc080203d18: 41 01	addi	sp, sp, 16
ffffffc080203d1a: 82 80	ret

ffffffc080203d1c <core::panicking::assert_failed::hb2cb29c763e68bd7>:
ffffffc080203d1c: 5d 71	addi	sp, sp, -80
ffffffc080203d1e: 86 e4	sd	ra, 72(sp)
ffffffc080203d20: a2 e0	sd	s0, 64(sp)
ffffffc080203d22: 80 08	addi	s0, sp, 80
ffffffc080203d24: 14 76	ld	a3, 40(a2)
ffffffc080203d26: 18 72	ld	a4, 32(a2)
ffffffc080203d28: 23 38 a4 fa  	sd	a0, -80(s0)
ffffffc080203d2c: 23 3c b4 fa  	sd	a1, -72(s0)
ffffffc080203d30: 23 34 d4 fe  	sd	a3, -24(s0)
ffffffc080203d34: 23 30 e4 fe  	sd	a4, -32(s0)
ffffffc080203d38: 08 6e	ld	a0, 24(a2)
ffffffc080203d3a: 0c 6a	ld	a1, 16(a2)
ffffffc080203d3c: 14 66	ld	a3, 8(a2)
ffffffc080203d3e: 10 62	ld	a2, 0(a2)
ffffffc080203d40: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc080203d44: 23 38 b4 fc  	sd	a1, -48(s0)
ffffffc080203d48: 23 34 d4 fc  	sd	a3, -56(s0)
ffffffc080203d4c: 23 30 c4 fc  	sd	a2, -64(s0)
ffffffc080203d50: 13 05 04 fb  	addi	a0, s0, -80
ffffffc080203d54: 93 05 84 fb  	addi	a1, s0, -72
ffffffc080203d58: 13 06 04 fc  	addi	a2, s0, -64
ffffffc080203d5c: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080203d60: e7 80 60 f7  	jalr	-138(ra)
ffffffc080203d64: 00 00	unimp	

ffffffc080203d66 <rust_begin_unwind>:
ffffffc080203d66: 31 71	addi	sp, sp, -192
ffffffc080203d68: 06 fd	sd	ra, 184(sp)
ffffffc080203d6a: 22 f9	sd	s0, 176(sp)
ffffffc080203d6c: 80 01	addi	s0, sp, 192
ffffffc080203d6e: 0c 6d	ld	a1, 24(a0)
ffffffc080203d70: 12 86	mv	a2, tp
ffffffc080203d72: 23 34 c4 f8  	sd	a2, -120(s0)
ffffffc080203d76: 90 61	ld	a2, 0(a1)
ffffffc080203d78: 94 65	ld	a3, 8(a1)
ffffffc080203d7a: 23 38 c4 f8  	sd	a2, -112(s0)
ffffffc080203d7e: 23 3c d4 f8  	sd	a3, -104(s0)
ffffffc080203d82: 8c 49	lw	a1, 16(a1)
ffffffc080203d84: 08 69	ld	a0, 16(a0)
ffffffc080203d86: 23 22 b4 fa  	sw	a1, -92(s0)
ffffffc080203d8a: 05 e1	bnez	a0, 0xffffffc080203daa <.LBB68_6+0x16>

ffffffc080203d8c <.LBB68_5>:
ffffffc080203d8c: 17 25 00 00  	auipc	a0, 2
ffffffc080203d90: 13 05 35 24  	addi	a0, a0, 579

ffffffc080203d94 <.LBB68_6>:
ffffffc080203d94: 17 26 00 00  	auipc	a2, 2
ffffffc080203d98: 13 06 46 2e  	addi	a2, a2, 740
ffffffc080203d9c: 93 05 b0 02  	li	a1, 43
ffffffc080203da0: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080203da4: e7 80 00 e5  	jalr	-432(ra)
ffffffc080203da8: 00 00	unimp	
ffffffc080203daa: 23 34 a4 fa  	sd	a0, -88(s0)
ffffffc080203dae: 13 05 84 f8  	addi	a0, s0, -120
ffffffc080203db2: 23 34 a4 f4  	sd	a0, -184(s0)

ffffffc080203db6 <.LBB68_7>:
ffffffc080203db6: 17 e5 ff ff  	auipc	a0, 1048574
ffffffc080203dba: 13 05 85 25  	addi	a0, a0, 600
ffffffc080203dbe: 23 38 a4 f4  	sd	a0, -176(s0)
ffffffc080203dc2: 13 05 04 f9  	addi	a0, s0, -112
ffffffc080203dc6: 23 3c a4 f4  	sd	a0, -168(s0)

ffffffc080203dca <.LBB68_8>:
ffffffc080203dca: 17 f5 ff ff  	auipc	a0, 1048575
ffffffc080203dce: 13 05 85 e0  	addi	a0, a0, -504
ffffffc080203dd2: 23 30 a4 f6  	sd	a0, -160(s0)
ffffffc080203dd6: 13 05 44 fa  	addi	a0, s0, -92
ffffffc080203dda: 23 34 a4 f6  	sd	a0, -152(s0)

ffffffc080203dde <.LBB68_9>:
ffffffc080203dde: 17 e5 ff ff  	auipc	a0, 1048574
ffffffc080203de2: 13 05 25 21  	addi	a0, a0, 530
ffffffc080203de6: 23 38 a4 f6  	sd	a0, -144(s0)
ffffffc080203dea: 13 05 84 fa  	addi	a0, s0, -88
ffffffc080203dee: 23 3c a4 f6  	sd	a0, -136(s0)

ffffffc080203df2 <.LBB68_10>:
ffffffc080203df2: 17 05 00 00  	auipc	a0, 0
ffffffc080203df6: 13 05 65 a1  	addi	a0, a0, -1514
ffffffc080203dfa: 23 30 a4 f8  	sd	a0, -128(s0)
ffffffc080203dfe: 13 05 84 fe  	addi	a0, s0, -24
ffffffc080203e02: 23 38 a4 fa  	sd	a0, -80(s0)

ffffffc080203e06 <.LBB68_11>:
ffffffc080203e06: 17 25 00 00  	auipc	a0, 2
ffffffc080203e0a: 13 05 25 22  	addi	a0, a0, 546
ffffffc080203e0e: 23 3c a4 fa  	sd	a0, -72(s0)
ffffffc080203e12: 15 45	li	a0, 5
ffffffc080203e14: 23 30 a4 fc  	sd	a0, -64(s0)
ffffffc080203e18: 23 34 04 fc  	sd	zero, -56(s0)
ffffffc080203e1c: 13 05 84 f4  	addi	a0, s0, -184
ffffffc080203e20: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc080203e24: 11 45	li	a0, 4
ffffffc080203e26: 23 30 a4 fe  	sd	a0, -32(s0)

ffffffc080203e2a <.LBB68_12>:
ffffffc080203e2a: 97 25 00 00  	auipc	a1, 2
ffffffc080203e2e: 93 85 65 fe  	addi	a1, a1, -26
ffffffc080203e32: 13 05 04 fb  	addi	a0, s0, -80
ffffffc080203e36: 13 06 84 fb  	addi	a2, s0, -72
ffffffc080203e3a: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc080203e3e: e7 80 80 50  	jalr	1288(ra)
ffffffc080203e42: 05 c5	beqz	a0, 0xffffffc080203e6a <.LBB68_15+0x16>

ffffffc080203e44 <.LBB68_13>:
ffffffc080203e44: 17 25 00 00  	auipc	a0, 2
ffffffc080203e48: 13 05 c5 ff  	addi	a0, a0, -4

ffffffc080203e4c <.LBB68_14>:
ffffffc080203e4c: 17 26 00 00  	auipc	a2, 2
ffffffc080203e50: 13 06 46 02  	addi	a2, a2, 36

ffffffc080203e54 <.LBB68_15>:
ffffffc080203e54: 97 26 00 00  	auipc	a3, 2
ffffffc080203e58: 93 86 c6 05  	addi	a3, a3, 92
ffffffc080203e5c: 93 05 84 fe  	addi	a1, s0, -24
ffffffc080203e60: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080203e64: e7 80 20 fa  	jalr	-94(ra)
ffffffc080203e68: 00 00	unimp	
ffffffc080203e6a: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080203e6e: e7 80 40 71  	jalr	1812(ra)
ffffffc080203e72: 00 00	unimp	
ffffffc080203e74: 75 71	addi	sp, sp, -144
ffffffc080203e76: 06 e5	sd	ra, 136(sp)
ffffffc080203e78: 22 e1	sd	s0, 128(sp)
ffffffc080203e7a: 00 09	addi	s0, sp, 144
ffffffc080203e7c: 2e 88	mv	a6, a1
ffffffc080203e7e: 83 e5 05 03  	lwu	a1, 48(a1)
ffffffc080203e82: 08 61	ld	a0, 0(a0)
ffffffc080203e84: 13 f6 05 01  	andi	a2, a1, 16
ffffffc080203e88: 11 ee	bnez	a2, 0xffffffc080203ea4 <.LBB68_15+0x50>
ffffffc080203e8a: 93 f5 05 02  	andi	a1, a1, 32
ffffffc080203e8e: b1 e5	bnez	a1, 0xffffffc080203eda <.LBB68_15+0x86>
ffffffc080203e90: 08 61	ld	a0, 0(a0)
ffffffc080203e92: 85 45	li	a1, 1
ffffffc080203e94: 42 86	mv	a2, a6
ffffffc080203e96: aa 60	ld	ra, 136(sp)
ffffffc080203e98: 0a 64	ld	s0, 128(sp)
ffffffc080203e9a: 49 61	addi	sp, sp, 144
ffffffc080203e9c: 17 e3 ff ff  	auipc	t1, 1048574
ffffffc080203ea0: 67 00 63 fb  	jr	-74(t1)
ffffffc080203ea4: 81 45	li	a1, 0
ffffffc080203ea6: 18 61	ld	a4, 0(a0)
ffffffc080203ea8: 93 08 04 f7  	addi	a7, s0, -144
ffffffc080203eac: a9 42	li	t0, 10
ffffffc080203eae: 3d 43	li	t1, 15
ffffffc080203eb0: 19 a8	j	0xffffffc080203ec6 <.LBB68_15+0x72>
ffffffc080203eb2: b3 86 b8 00  	add	a3, a7, a1
ffffffc080203eb6: 13 57 45 00  	srli	a4, a0, 4
ffffffc080203eba: 3d 9e	addw	a2, a2, a5
ffffffc080203ebc: a3 8f c6 06  	sb	a2, 127(a3)
ffffffc080203ec0: fd 15	addi	a1, a1, -1
ffffffc080203ec2: 63 77 a3 04  	bgeu	t1, a0, 0xffffffc080203f10 <.LBB68_15+0xbc>
ffffffc080203ec6: 3a 85	mv	a0, a4
ffffffc080203ec8: 93 77 f7 00  	andi	a5, a4, 15
ffffffc080203ecc: 13 06 00 03  	li	a2, 48
ffffffc080203ed0: e3 e1 57 fe  	bltu	a5, t0, 0xffffffc080203eb2 <.LBB68_15+0x5e>
ffffffc080203ed4: 13 06 70 05  	li	a2, 87
ffffffc080203ed8: e9 bf	j	0xffffffc080203eb2 <.LBB68_15+0x5e>
ffffffc080203eda: 81 45	li	a1, 0
ffffffc080203edc: 18 61	ld	a4, 0(a0)
ffffffc080203ede: 93 08 04 f7  	addi	a7, s0, -144
ffffffc080203ee2: a9 42	li	t0, 10
ffffffc080203ee4: 3d 43	li	t1, 15
ffffffc080203ee6: 19 a8	j	0xffffffc080203efc <.LBB68_15+0xa8>
ffffffc080203ee8: b3 86 b8 00  	add	a3, a7, a1
ffffffc080203eec: 13 57 45 00  	srli	a4, a0, 4
ffffffc080203ef0: 3d 9e	addw	a2, a2, a5
ffffffc080203ef2: a3 8f c6 06  	sb	a2, 127(a3)
ffffffc080203ef6: fd 15	addi	a1, a1, -1
ffffffc080203ef8: 63 7c a3 00  	bgeu	t1, a0, 0xffffffc080203f10 <.LBB68_15+0xbc>
ffffffc080203efc: 3a 85	mv	a0, a4
ffffffc080203efe: 93 77 f7 00  	andi	a5, a4, 15
ffffffc080203f02: 13 06 00 03  	li	a2, 48
ffffffc080203f06: e3 e1 57 fe  	bltu	a5, t0, 0xffffffc080203ee8 <.LBB68_15+0x94>
ffffffc080203f0a: 13 06 70 03  	li	a2, 55
ffffffc080203f0e: e9 bf	j	0xffffffc080203ee8 <.LBB68_15+0x94>
ffffffc080203f10: 13 85 05 08  	addi	a0, a1, 128
ffffffc080203f14: 13 06 10 08  	li	a2, 129
ffffffc080203f18: 63 78 c5 02  	bgeu	a0, a2, 0xffffffc080203f48 <.LBB69_15>
ffffffc080203f1c: 13 05 04 f7  	addi	a0, s0, -144
ffffffc080203f20: 2e 95	add	a0, a0, a1
ffffffc080203f22: 13 07 05 08  	addi	a4, a0, 128
ffffffc080203f26: b3 07 b0 40  	neg	a5, a1

ffffffc080203f2a <.LBB69_14>:
ffffffc080203f2a: 17 16 00 00  	auipc	a2, 1
ffffffc080203f2e: 13 06 66 56  	addi	a2, a2, 1382
ffffffc080203f32: 85 45	li	a1, 1
ffffffc080203f34: 89 46	li	a3, 2
ffffffc080203f36: 42 85	mv	a0, a6
ffffffc080203f38: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc080203f3c: e7 80 00 61  	jalr	1552(ra)
ffffffc080203f40: aa 60	ld	ra, 136(sp)
ffffffc080203f42: 0a 64	ld	s0, 128(sp)
ffffffc080203f44: 49 61	addi	sp, sp, 144
ffffffc080203f46: 82 80	ret

ffffffc080203f48 <.LBB69_15>:
ffffffc080203f48: 17 16 00 00  	auipc	a2, 1
ffffffc080203f4c: 13 06 06 53  	addi	a2, a2, 1328
ffffffc080203f50: 93 05 00 08  	li	a1, 128
ffffffc080203f54: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc080203f58: e7 80 40 2a  	jalr	676(ra)
ffffffc080203f5c: 00 00	unimp	

ffffffc080203f5e <memcpy>:
ffffffc080203f5e: 41 11	addi	sp, sp, -16
ffffffc080203f60: 06 e4	sd	ra, 8(sp)
ffffffc080203f62: 22 e0	sd	s0, 0(sp)
ffffffc080203f64: 00 08	addi	s0, sp, 16
ffffffc080203f66: a2 60	ld	ra, 8(sp)
ffffffc080203f68: 02 64	ld	s0, 0(sp)
ffffffc080203f6a: 41 01	addi	sp, sp, 16
ffffffc080203f6c: 17 03 00 00  	auipc	t1, 0
ffffffc080203f70: 67 00 e3 01  	jr	30(t1)

ffffffc080203f74 <memset>:
ffffffc080203f74: 41 11	addi	sp, sp, -16
ffffffc080203f76: 06 e4	sd	ra, 8(sp)
ffffffc080203f78: 22 e0	sd	s0, 0(sp)
ffffffc080203f7a: 00 08	addi	s0, sp, 16
ffffffc080203f7c: a2 60	ld	ra, 8(sp)
ffffffc080203f7e: 02 64	ld	s0, 0(sp)
ffffffc080203f80: 41 01	addi	sp, sp, 16
ffffffc080203f82: 17 03 00 00  	auipc	t1, 0
ffffffc080203f86: 67 00 43 0c  	jr	196(t1)

ffffffc080203f8a <compiler_builtins::mem::memcpy::h029b4162c7698a71>:
ffffffc080203f8a: 41 11	addi	sp, sp, -16
ffffffc080203f8c: 06 e4	sd	ra, 8(sp)
ffffffc080203f8e: 22 e0	sd	s0, 0(sp)
ffffffc080203f90: 00 08	addi	s0, sp, 16
ffffffc080203f92: bd 46	li	a3, 15
ffffffc080203f94: 63 fa c6 06  	bgeu	a3, a2, 0xffffffc080204008 <compiler_builtins::mem::memcpy::h029b4162c7698a71+0x7e>
ffffffc080203f98: bb 06 a0 40  	negw	a3, a0
ffffffc080203f9c: 13 f8 76 00  	andi	a6, a3, 7
ffffffc080203fa0: b3 03 05 01  	add	t2, a0, a6
ffffffc080203fa4: 63 0c 08 00  	beqz	a6, 0xffffffc080203fbc <compiler_builtins::mem::memcpy::h029b4162c7698a71+0x32>
ffffffc080203fa8: aa 87	mv	a5, a0
ffffffc080203faa: ae 86	mv	a3, a1
ffffffc080203fac: 03 87 06 00  	lb	a4, 0(a3)
ffffffc080203fb0: 23 80 e7 00  	sb	a4, 0(a5)
ffffffc080203fb4: 85 07	addi	a5, a5, 1
ffffffc080203fb6: 85 06	addi	a3, a3, 1
ffffffc080203fb8: e3 ea 77 fe  	bltu	a5, t2, 0xffffffc080203fac <compiler_builtins::mem::memcpy::h029b4162c7698a71+0x22>
ffffffc080203fbc: b3 88 05 01  	add	a7, a1, a6
ffffffc080203fc0: 33 08 06 41  	sub	a6, a2, a6
ffffffc080203fc4: 93 72 88 ff  	andi	t0, a6, -8
ffffffc080203fc8: 93 f5 78 00  	andi	a1, a7, 7
ffffffc080203fcc: b3 86 53 00  	add	a3, t2, t0
ffffffc080203fd0: 9d cd	beqz	a1, 0xffffffc08020400e <compiler_builtins::mem::memcpy::h029b4162c7698a71+0x84>
ffffffc080203fd2: 63 58 50 04  	blez	t0, 0xffffffc080204022 <compiler_builtins::mem::memcpy::h029b4162c7698a71+0x98>
ffffffc080203fd6: 13 93 35 00  	slli	t1, a1, 3
ffffffc080203fda: 13 f7 88 ff  	andi	a4, a7, -8
ffffffc080203fde: 10 63	ld	a2, 0(a4)
ffffffc080203fe0: bb 05 60 40  	negw	a1, t1
ffffffc080203fe4: 13 fe 85 03  	andi	t3, a1, 56
ffffffc080203fe8: 93 07 87 00  	addi	a5, a4, 8
ffffffc080203fec: 98 63	ld	a4, 0(a5)
ffffffc080203fee: 33 56 66 00  	srl	a2, a2, t1
ffffffc080203ff2: b3 15 c7 01  	sll	a1, a4, t3
ffffffc080203ff6: d1 8d	or	a1, a1, a2
ffffffc080203ff8: 23 b0 b3 00  	sd	a1, 0(t2)
ffffffc080203ffc: a1 03	addi	t2, t2, 8
ffffffc080203ffe: a1 07	addi	a5, a5, 8
ffffffc080204000: 3a 86	mv	a2, a4
ffffffc080204002: e3 e5 d3 fe  	bltu	t2, a3, 0xffffffc080203fec <compiler_builtins::mem::memcpy::h029b4162c7698a71+0x62>
ffffffc080204006: 31 a8	j	0xffffffc080204022 <compiler_builtins::mem::memcpy::h029b4162c7698a71+0x98>
ffffffc080204008: aa 86	mv	a3, a0
ffffffc08020400a: 0d e2	bnez	a2, 0xffffffc08020402c <compiler_builtins::mem::memcpy::h029b4162c7698a71+0xa2>
ffffffc08020400c: 0d a8	j	0xffffffc08020403e <compiler_builtins::mem::memcpy::h029b4162c7698a71+0xb4>
ffffffc08020400e: 63 5a 50 00  	blez	t0, 0xffffffc080204022 <compiler_builtins::mem::memcpy::h029b4162c7698a71+0x98>
ffffffc080204012: c6 85	mv	a1, a7
ffffffc080204014: 90 61	ld	a2, 0(a1)
ffffffc080204016: 23 b0 c3 00  	sd	a2, 0(t2)
ffffffc08020401a: a1 03	addi	t2, t2, 8
ffffffc08020401c: a1 05	addi	a1, a1, 8
ffffffc08020401e: e3 eb d3 fe  	bltu	t2, a3, 0xffffffc080204014 <compiler_builtins::mem::memcpy::h029b4162c7698a71+0x8a>
ffffffc080204022: b3 85 58 00  	add	a1, a7, t0
ffffffc080204026: 13 76 78 00  	andi	a2, a6, 7
ffffffc08020402a: 11 ca	beqz	a2, 0xffffffc08020403e <compiler_builtins::mem::memcpy::h029b4162c7698a71+0xb4>
ffffffc08020402c: 36 96	add	a2, a2, a3
ffffffc08020402e: 03 87 05 00  	lb	a4, 0(a1)
ffffffc080204032: 23 80 e6 00  	sb	a4, 0(a3)
ffffffc080204036: 85 06	addi	a3, a3, 1
ffffffc080204038: 85 05	addi	a1, a1, 1
ffffffc08020403a: e3 ea c6 fe  	bltu	a3, a2, 0xffffffc08020402e <compiler_builtins::mem::memcpy::h029b4162c7698a71+0xa4>
ffffffc08020403e: a2 60	ld	ra, 8(sp)
ffffffc080204040: 02 64	ld	s0, 0(sp)
ffffffc080204042: 41 01	addi	sp, sp, 16
ffffffc080204044: 82 80	ret

ffffffc080204046 <compiler_builtins::mem::memset::hc92ef8a82d73d4d9>:
ffffffc080204046: 41 11	addi	sp, sp, -16
ffffffc080204048: 06 e4	sd	ra, 8(sp)
ffffffc08020404a: 22 e0	sd	s0, 0(sp)
ffffffc08020404c: 00 08	addi	s0, sp, 16
ffffffc08020404e: bd 46	li	a3, 15
ffffffc080204050: 63 f9 c6 04  	bgeu	a3, a2, 0xffffffc0802040a2 <compiler_builtins::mem::memset::hc92ef8a82d73d4d9+0x5c>
ffffffc080204054: bb 06 a0 40  	negw	a3, a0
ffffffc080204058: 9d 8a	andi	a3, a3, 7
ffffffc08020405a: 33 07 d5 00  	add	a4, a0, a3
ffffffc08020405e: 99 c6	beqz	a3, 0xffffffc08020406c <compiler_builtins::mem::memset::hc92ef8a82d73d4d9+0x26>
ffffffc080204060: aa 87	mv	a5, a0
ffffffc080204062: 23 80 b7 00  	sb	a1, 0(a5)
ffffffc080204066: 85 07	addi	a5, a5, 1
ffffffc080204068: e3 ed e7 fe  	bltu	a5, a4, 0xffffffc080204062 <compiler_builtins::mem::memset::hc92ef8a82d73d4d9+0x1c>
ffffffc08020406c: 33 08 d6 40  	sub	a6, a2, a3
ffffffc080204070: 93 77 88 ff  	andi	a5, a6, -8
ffffffc080204074: b3 06 f7 00  	add	a3, a4, a5
ffffffc080204078: 63 51 f0 02  	blez	a5, 0xffffffc08020409a <compiler_builtins::mem::memset::hc92ef8a82d73d4d9+0x54>
ffffffc08020407c: 93 f7 f5 0f  	andi	a5, a1, 255
ffffffc080204080: 13 96 87 00  	slli	a2, a5, 8
ffffffc080204084: 5d 8e	or	a2, a2, a5
ffffffc080204086: 93 17 06 01  	slli	a5, a2, 16
ffffffc08020408a: 5d 8e	or	a2, a2, a5
ffffffc08020408c: 93 17 06 02  	slli	a5, a2, 32
ffffffc080204090: d1 8f	or	a5, a5, a2
ffffffc080204092: 1c e3	sd	a5, 0(a4)
ffffffc080204094: 21 07	addi	a4, a4, 8
ffffffc080204096: e3 6e d7 fe  	bltu	a4, a3, 0xffffffc080204092 <compiler_builtins::mem::memset::hc92ef8a82d73d4d9+0x4c>
ffffffc08020409a: 13 76 78 00  	andi	a2, a6, 7
ffffffc08020409e: 01 e6	bnez	a2, 0xffffffc0802040a6 <compiler_builtins::mem::memset::hc92ef8a82d73d4d9+0x60>
ffffffc0802040a0: 09 a8	j	0xffffffc0802040b2 <compiler_builtins::mem::memset::hc92ef8a82d73d4d9+0x6c>
ffffffc0802040a2: aa 86	mv	a3, a0
ffffffc0802040a4: 19 c6	beqz	a2, 0xffffffc0802040b2 <compiler_builtins::mem::memset::hc92ef8a82d73d4d9+0x6c>
ffffffc0802040a6: 36 96	add	a2, a2, a3
ffffffc0802040a8: 23 80 b6 00  	sb	a1, 0(a3)
ffffffc0802040ac: 85 06	addi	a3, a3, 1
ffffffc0802040ae: e3 ed c6 fe  	bltu	a3, a2, 0xffffffc0802040a8 <compiler_builtins::mem::memset::hc92ef8a82d73d4d9+0x62>
ffffffc0802040b2: a2 60	ld	ra, 8(sp)
ffffffc0802040b4: 02 64	ld	s0, 0(sp)
ffffffc0802040b6: 41 01	addi	sp, sp, 16
ffffffc0802040b8: 82 80	ret

Disassembly of section .plt:

ffffffc0802040c0 <.plt>:
ffffffc0802040c0: 97 43 00 00  	auipc	t2, 4
ffffffc0802040c4: 33 03 c3 41  	sub	t1, t1, t3
ffffffc0802040c8: 03 be 03 00  	ld	t3, 0(t2)
ffffffc0802040cc: 13 03 43 fd  	addi	t1, t1, -44
ffffffc0802040d0: 93 82 03 00  	mv	t0, t2
ffffffc0802040d4: 13 53 13 00  	srli	t1, t1, 1
ffffffc0802040d8: 83 b2 82 00  	ld	t0, 8(t0)
ffffffc0802040dc: 67 00 0e 00  	jr	t3
ffffffc0802040e0: 17 4e 00 00  	auipc	t3, 4
ffffffc0802040e4: 03 3e 0e ff  	ld	t3, -16(t3)
ffffffc0802040e8: 67 03 0e 00  	jalr	t1, t3
ffffffc0802040ec: 13 00 00 00  	nop
ffffffc0802040f0: 17 4e 00 00  	auipc	t3, 4
ffffffc0802040f4: 03 3e 8e fe  	ld	t3, -24(t3)
ffffffc0802040f8: 67 03 0e 00  	jalr	t1, t3
ffffffc0802040fc: 13 00 00 00  	nop
ffffffc080204100: 17 4e 00 00  	auipc	t3, 4
ffffffc080204104: 03 3e 0e fe  	ld	t3, -32(t3)
ffffffc080204108: 67 03 0e 00  	jalr	t1, t3
ffffffc08020410c: 13 00 00 00  	nop
ffffffc080204110: 17 4e 00 00  	auipc	t3, 4
ffffffc080204114: 03 3e 8e fd  	ld	t3, -40(t3)
ffffffc080204118: 67 03 0e 00  	jalr	t1, t3
ffffffc08020411c: 13 00 00 00  	nop
ffffffc080204120: 17 4e 00 00  	auipc	t3, 4
ffffffc080204124: 03 3e 0e fd  	ld	t3, -48(t3)
ffffffc080204128: 67 03 0e 00  	jalr	t1, t3
ffffffc08020412c: 13 00 00 00  	nop
ffffffc080204130: 17 4e 00 00  	auipc	t3, 4
ffffffc080204134: 03 3e 8e fc  	ld	t3, -56(t3)
ffffffc080204138: 67 03 0e 00  	jalr	t1, t3
ffffffc08020413c: 13 00 00 00  	nop
ffffffc080204140: 17 4e 00 00  	auipc	t3, 4
ffffffc080204144: 03 3e 0e fc  	ld	t3, -64(t3)
ffffffc080204148: 67 03 0e 00  	jalr	t1, t3
ffffffc08020414c: 13 00 00 00  	nop
ffffffc080204150: 17 4e 00 00  	auipc	t3, 4
ffffffc080204154: 03 3e 8e fb  	ld	t3, -72(t3)
ffffffc080204158: 67 03 0e 00  	jalr	t1, t3
ffffffc08020415c: 13 00 00 00  	nop
ffffffc080204160: 17 4e 00 00  	auipc	t3, 4
ffffffc080204164: 03 3e 0e fb  	ld	t3, -80(t3)
ffffffc080204168: 67 03 0e 00  	jalr	t1, t3
ffffffc08020416c: 13 00 00 00  	nop
ffffffc080204170: 17 4e 00 00  	auipc	t3, 4
ffffffc080204174: 03 3e 8e fa  	ld	t3, -88(t3)
ffffffc080204178: 67 03 0e 00  	jalr	t1, t3
ffffffc08020417c: 13 00 00 00  	nop
ffffffc080204180: 17 4e 00 00  	auipc	t3, 4
ffffffc080204184: 03 3e 0e fa  	ld	t3, -96(t3)
ffffffc080204188: 67 03 0e 00  	jalr	t1, t3
ffffffc08020418c: 13 00 00 00  	nop
ffffffc080204190: 17 4e 00 00  	auipc	t3, 4
ffffffc080204194: 03 3e 8e f9  	ld	t3, -104(t3)
ffffffc080204198: 67 03 0e 00  	jalr	t1, t3
ffffffc08020419c: 13 00 00 00  	nop
ffffffc0802041a0: 17 4e 00 00  	auipc	t3, 4
ffffffc0802041a4: 03 3e 0e f9  	ld	t3, -112(t3)
ffffffc0802041a8: 67 03 0e 00  	jalr	t1, t3
ffffffc0802041ac: 13 00 00 00  	nop
ffffffc0802041b0: 17 4e 00 00  	auipc	t3, 4
ffffffc0802041b4: 03 3e 8e f8  	ld	t3, -120(t3)
ffffffc0802041b8: 67 03 0e 00  	jalr	t1, t3
ffffffc0802041bc: 13 00 00 00  	nop
ffffffc0802041c0: 17 4e 00 00  	auipc	t3, 4
ffffffc0802041c4: 03 3e 0e f8  	ld	t3, -128(t3)
ffffffc0802041c8: 67 03 0e 00  	jalr	t1, t3
ffffffc0802041cc: 13 00 00 00  	nop
ffffffc0802041d0: 17 4e 00 00  	auipc	t3, 4
ffffffc0802041d4: 03 3e 8e f7  	ld	t3, -136(t3)
ffffffc0802041d8: 67 03 0e 00  	jalr	t1, t3
ffffffc0802041dc: 13 00 00 00  	nop
ffffffc0802041e0: 17 4e 00 00  	auipc	t3, 4
ffffffc0802041e4: 03 3e 0e f7  	ld	t3, -144(t3)
ffffffc0802041e8: 67 03 0e 00  	jalr	t1, t3
ffffffc0802041ec: 13 00 00 00  	nop
ffffffc0802041f0: 17 4e 00 00  	auipc	t3, 4
ffffffc0802041f4: 03 3e 8e f6  	ld	t3, -152(t3)
ffffffc0802041f8: 67 03 0e 00  	jalr	t1, t3
ffffffc0802041fc: 13 00 00 00  	nop
ffffffc080204200: 17 4e 00 00  	auipc	t3, 4
ffffffc080204204: 03 3e 0e f6  	ld	t3, -160(t3)
ffffffc080204208: 67 03 0e 00  	jalr	t1, t3
ffffffc08020420c: 13 00 00 00  	nop
ffffffc080204210: 17 4e 00 00  	auipc	t3, 4
ffffffc080204214: 03 3e 8e f5  	ld	t3, -168(t3)
ffffffc080204218: 67 03 0e 00  	jalr	t1, t3
ffffffc08020421c: 13 00 00 00  	nop
