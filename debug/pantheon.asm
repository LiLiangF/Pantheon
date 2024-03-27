
/home/kawaii/WorkSpace/Pantheon/kernel-qemu:	file format elf64-littleriscv

Disassembly of section .text:

ffffffc080200000 <stext>:
ffffffc080200000: 2a 82	mv	tp, a0

ffffffc080200002 <.Lpcrel_hi0>:
ffffffc080200002: 17 71 00 00  	auipc	sp, 7
ffffffc080200006: 13 01 e1 ff  	addi	sp, sp, -2
ffffffc08020000a: 41 65	lui	a0, 16
ffffffc08020000c: 93 05 12 00  	addi	a1, tp, 1
ffffffc080200010: 33 05 b5 02  	mul	a0, a0, a1
ffffffc080200014: 2a 91	add	sp, sp, a0

ffffffc080200016 <.Lpcrel_hi1>:
ffffffc080200016: 97 52 00 00  	auipc	t0, 5
ffffffc08020001a: 93 82 a2 fe  	addi	t0, t0, -22
ffffffc08020001e: 93 d2 c2 00  	srli	t0, t0, 12
ffffffc080200022: 7d 53	li	t1, -1
ffffffc080200024: 7e 13	slli	t1, t1, 63
ffffffc080200026: b3 e2 62 00  	or	t0, t0, t1
ffffffc08020002a: 73 90 02 18  	csrw	satp, t0
ffffffc08020002e: 73 00 00 12  	sfence.vma
ffffffc080200032: 97 30 00 00  	auipc	ra, 3
ffffffc080200036: e7 80 60 a6  	jalr	-1434(ra)
		...
ffffffc080200ffe: 00 00	unimp	

ffffffc080201000 <strampoline>:
ffffffc080201000: 01 11	addi	sp, sp, -32
ffffffc080201002: 06 ec	sd	ra, 24(sp)
ffffffc080201004: 22 e8	sd	s0, 16(sp)
ffffffc080201006: 00 10	addi	s0, sp, 32

ffffffc080201008 <.LBB0_29>:
ffffffc080201008: 17 75 02 02  	auipc	a0, 8231
ffffffc08020100c: 13 05 85 ff  	addi	a0, a0, -8
ffffffc080201010: 0c 61	ld	a1, 0(a0)

ffffffc080201012 <.LBB0_30>:
ffffffc080201012: 17 65 02 00  	auipc	a0, 38
ffffffc080201016: 13 05 e5 fe  	addi	a0, a0, -18
ffffffc08020101a: 10 61	ld	a2, 0(a0)
ffffffc08020101c: 63 8c c5 00  	beq	a1, a2, 0xffffffc080201034 <.LBB0_31>
ffffffc080201020: 8e 05	slli	a1, a1, 3
ffffffc080201022: 0e 06	slli	a2, a2, 3
ffffffc080201024: 91 8d	sub	a1, a1, a2
ffffffc080201026: 13 06 85 00  	addi	a2, a0, 8
ffffffc08020102a: e1 15	addi	a1, a1, -8
ffffffc08020102c: 23 30 05 00  	sd	zero, 0(a0)
ffffffc080201030: 32 85	mv	a0, a2
ffffffc080201032: f5 f9	bnez	a1, 0xffffffc080201026 <.LBB0_30+0x14>

ffffffc080201034 <.LBB0_31>:
ffffffc080201034: 17 65 02 02  	auipc	a0, 8230
ffffffc080201038: 13 05 c5 0e  	addi	a0, a0, 236
ffffffc08020103c: 85 46	li	a3, 1
ffffffc08020103e: af 35 05 16  	lr.d.aqrl	a1, (a0)
ffffffc080201042: 81 e5	bnez	a1, 0xffffffc08020104a <.LBB0_31+0x16>
ffffffc080201044: 2f 36 d5 1e  	sc.d.aqrl	a2, a3, (a0)
ffffffc080201048: 7d fa	bnez	a2, 0xffffffc08020103e <.LBB0_31+0xa>
ffffffc08020104a: 63 9c 05 1c  	bnez	a1, 0xffffffc080201222 <.LBB0_40+0xfc>

ffffffc08020104e <.LBB0_32>:
ffffffc08020104e: 97 55 00 00  	auipc	a1, 5
ffffffc080201052: 93 85 a5 00  	addi	a1, a1, 10

ffffffc080201056 <.LBB0_33>:
ffffffc080201056: 17 36 00 00  	auipc	a2, 3
ffffffc08020105a: 13 06 26 72  	addi	a2, a2, 1826
ffffffc08020105e: 90 e1	sd	a2, 0(a1)
ffffffc080201060: 0f 00 10 03  	fence	rw, w
ffffffc080201064: 89 45	li	a1, 2
ffffffc080201066: 0c e1	sd	a1, 0(a0)

ffffffc080201068 <.LBB0_34>:
ffffffc080201068: 17 65 02 02  	auipc	a0, 8230
ffffffc08020106c: 13 05 05 0c  	addi	a0, a0, 192
ffffffc080201070: 8d 45	li	a1, 3
ffffffc080201072: 0c e1	sd	a1, 0(a0)

ffffffc080201074 <.LBB0_35>:
ffffffc080201074: 97 65 02 02  	auipc	a1, 8230
ffffffc080201078: 93 85 c5 f8  	addi	a1, a1, -116
ffffffc08020107c: 13 f5 c5 ff  	andi	a0, a1, -4
ffffffc080201080: 13 06 f0 0f  	li	a2, 255
ffffffc080201084: 2f 27 05 14  	lr.w.aq	a4, (a0)
ffffffc080201088: b3 77 c7 00  	and	a5, a4, a2
ffffffc08020108c: 81 eb	bnez	a5, 0xffffffc08020109c <.LBB0_35+0x28>
ffffffc08020108e: b3 47 d7 00  	xor	a5, a4, a3
ffffffc080201092: f1 8f	and	a5, a5, a2
ffffffc080201094: b9 8f	xor	a5, a5, a4
ffffffc080201096: af 27 f5 18  	sc.w	a5, a5, (a0)
ffffffc08020109a: ed f7	bnez	a5, 0xffffffc080201084 <.LBB0_35+0x10>
ffffffc08020109c: 93 76 f7 0f  	andi	a3, a4, 255
ffffffc0802010a0: 9d c6	beqz	a3, 0xffffffc0802010ce <.LBB0_36>
ffffffc0802010a2: 85 46	li	a3, 1
ffffffc0802010a4: 19 a0	j	0xffffffc0802010aa <.LBB0_35+0x36>
ffffffc0802010a6: 0f 00 00 01  	fence	w, 0
ffffffc0802010aa: 03 87 05 00  	lb	a4, 0(a1)
ffffffc0802010ae: 65 ff	bnez	a4, 0xffffffc0802010a6 <.LBB0_35+0x32>
ffffffc0802010b0: 2f 27 05 14  	lr.w.aq	a4, (a0)
ffffffc0802010b4: b3 77 c7 00  	and	a5, a4, a2
ffffffc0802010b8: 81 eb	bnez	a5, 0xffffffc0802010c8 <.LBB0_35+0x54>
ffffffc0802010ba: b3 47 d7 00  	xor	a5, a4, a3
ffffffc0802010be: f1 8f	and	a5, a5, a2
ffffffc0802010c0: b9 8f	xor	a5, a5, a4
ffffffc0802010c2: af 27 f5 18  	sc.w	a5, a5, (a0)
ffffffc0802010c6: ed f7	bnez	a5, 0xffffffc0802010b0 <.LBB0_35+0x3c>
ffffffc0802010c8: 13 77 f7 0f  	andi	a4, a4, 255
ffffffc0802010cc: 79 ff	bnez	a4, 0xffffffc0802010aa <.LBB0_35+0x36>

ffffffc0802010ce <.LBB0_36>:
ffffffc0802010ce: 17 65 02 00  	auipc	a0, 38
ffffffc0802010d2: 13 05 25 f3  	addi	a0, a0, -206
ffffffc0802010d6: 37 06 00 02  	lui	a2, 8192
ffffffc0802010da: 2a 96	add	a2, a2, a0
ffffffc0802010dc: 93 76 86 ff  	andi	a3, a2, -8
ffffffc0802010e0: 13 06 75 00  	addi	a2, a0, 7
ffffffc0802010e4: 61 9a	andi	a2, a2, -8
ffffffc0802010e6: 63 e4 c6 18  	bltu	a3, a2, 0xffffffc08020126e <.LBB0_44>
ffffffc0802010ea: 13 07 86 00  	addi	a4, a2, 8
ffffffc0802010ee: 63 f4 e6 00  	bgeu	a3, a4, 0xffffffc0802010f6 <.LBB0_36+0x28>
ffffffc0802010f2: 81 46	li	a3, 0
ffffffc0802010f4: 29 a2	j	0xffffffc0802011fe <.LBB0_40+0xd8>
ffffffc0802010f6: 81 46	li	a3, 0
ffffffc0802010f8: 37 07 00 02  	lui	a4, 8192
ffffffc0802010fc: 3a 95	add	a0, a0, a4
ffffffc0802010fe: 93 7e 85 ff  	andi	t4, a0, -8

ffffffc080201102 <.LBB0_37>:
ffffffc080201102: 17 55 00 00  	auipc	a0, 5
ffffffc080201106: 13 05 e5 ef  	addi	a0, a0, -258
ffffffc08020110a: 03 38 05 00  	ld	a6, 0(a0)

ffffffc08020110e <.LBB0_38>:
ffffffc08020110e: 17 55 00 00  	auipc	a0, 5
ffffffc080201112: 13 05 a5 ef  	addi	a0, a0, -262
ffffffc080201116: 03 3f 05 00  	ld	t5, 0(a0)

ffffffc08020111a <.LBB0_39>:
ffffffc08020111a: 17 55 00 00  	auipc	a0, 5
ffffffc08020111e: 13 05 65 ef  	addi	a0, a0, -266
ffffffc080201122: 83 38 05 00  	ld	a7, 0(a0)

ffffffc080201126 <.LBB0_40>:
ffffffc080201126: 17 55 00 00  	auipc	a0, 5
ffffffc08020112a: 13 05 25 ef  	addi	a0, a0, -270
ffffffc08020112e: 83 32 05 00  	ld	t0, 0(a0)
ffffffc080201132: 13 03 f0 03  	li	t1, 63
ffffffc080201136: 85 43	li	t2, 1
ffffffc080201138: 7d 4e	li	t3, 31
ffffffc08020113a: 33 85 ce 40  	sub	a0, t4, a2
ffffffc08020113e: 29 c9	beqz	a0, 0xffffffc080201190 <.LBB0_40+0x6a>
ffffffc080201140: 13 57 15 00  	srli	a4, a0, 1
ffffffc080201144: 59 8d	or	a0, a0, a4
ffffffc080201146: 13 57 25 00  	srli	a4, a0, 2
ffffffc08020114a: 59 8d	or	a0, a0, a4
ffffffc08020114c: 13 57 45 00  	srli	a4, a0, 4
ffffffc080201150: 59 8d	or	a0, a0, a4
ffffffc080201152: 13 57 85 00  	srli	a4, a0, 8
ffffffc080201156: 59 8d	or	a0, a0, a4
ffffffc080201158: 13 57 05 01  	srli	a4, a0, 16
ffffffc08020115c: 59 8d	or	a0, a0, a4
ffffffc08020115e: 13 57 05 02  	srli	a4, a0, 32
ffffffc080201162: 59 8d	or	a0, a0, a4
ffffffc080201164: 13 45 f5 ff  	not	a0, a0
ffffffc080201168: 13 57 15 00  	srli	a4, a0, 1
ffffffc08020116c: 33 77 07 01  	and	a4, a4, a6
ffffffc080201170: 19 8d	sub	a0, a0, a4
ffffffc080201172: 33 77 e5 01  	and	a4, a0, t5
ffffffc080201176: 09 81	srli	a0, a0, 2
ffffffc080201178: 33 75 e5 01  	and	a0, a0, t5
ffffffc08020117c: 3a 95	add	a0, a0, a4
ffffffc08020117e: 13 57 45 00  	srli	a4, a0, 4
ffffffc080201182: 3a 95	add	a0, a0, a4
ffffffc080201184: 33 75 15 01  	and	a0, a0, a7
ffffffc080201188: 33 05 55 02  	mul	a0, a0, t0
ffffffc08020118c: 61 91	srli	a0, a0, 56
ffffffc08020118e: 19 a0	j	0xffffffc080201194 <.LBB0_40+0x6e>
ffffffc080201190: 13 05 00 04  	li	a0, 64
ffffffc080201194: 33 07 c0 40  	neg	a4, a2
ffffffc080201198: 71 8f	and	a4, a4, a2
ffffffc08020119a: 33 05 a3 40  	sub	a0, t1, a0
ffffffc08020119e: 33 95 a3 00  	sll	a0, t2, a0
ffffffc0802011a2: 63 63 a7 00  	bltu	a4, a0, 0xffffffc0802011a8 <.LBB0_40+0x82>
ffffffc0802011a6: 2a 87	mv	a4, a0
ffffffc0802011a8: 05 cf	beqz	a4, 0xffffffc0802011e0 <.LBB0_40+0xba>
ffffffc0802011aa: 13 05 f7 ff  	addi	a0, a4, -1
ffffffc0802011ae: 93 47 f7 ff  	not	a5, a4
ffffffc0802011b2: 7d 8d	and	a0, a0, a5
ffffffc0802011b4: 93 57 15 00  	srli	a5, a0, 1
ffffffc0802011b8: b3 f7 07 01  	and	a5, a5, a6
ffffffc0802011bc: 1d 8d	sub	a0, a0, a5
ffffffc0802011be: b3 77 e5 01  	and	a5, a0, t5
ffffffc0802011c2: 09 81	srli	a0, a0, 2
ffffffc0802011c4: 33 75 e5 01  	and	a0, a0, t5
ffffffc0802011c8: 3e 95	add	a0, a0, a5
ffffffc0802011ca: 93 57 45 00  	srli	a5, a0, 4
ffffffc0802011ce: 3e 95	add	a0, a0, a5
ffffffc0802011d0: 33 75 15 01  	and	a0, a0, a7
ffffffc0802011d4: 33 05 55 02  	mul	a0, a0, t0
ffffffc0802011d8: 61 91	srli	a0, a0, 56
ffffffc0802011da: 63 77 ae 00  	bgeu	t3, a0, 0xffffffc0802011e8 <.LBB0_40+0xc2>
ffffffc0802011de: 2d a8	j	0xffffffc080201218 <.LBB0_40+0xf2>
ffffffc0802011e0: 13 05 00 04  	li	a0, 64
ffffffc0802011e4: 63 6a ae 02  	bltu	t3, a0, 0xffffffc080201218 <.LBB0_40+0xf2>
ffffffc0802011e8: 0e 05	slli	a0, a0, 3
ffffffc0802011ea: 2e 95	add	a0, a0, a1
ffffffc0802011ec: 1c 65	ld	a5, 8(a0)
ffffffc0802011ee: 1c e2	sd	a5, 0(a2)
ffffffc0802011f0: 10 e5	sd	a2, 8(a0)
ffffffc0802011f2: 3a 96	add	a2, a2, a4
ffffffc0802011f4: 13 05 86 00  	addi	a0, a2, 8
ffffffc0802011f8: ba 96	add	a3, a3, a4
ffffffc0802011fa: e3 f0 ae f4  	bgeu	t4, a0, 0xffffffc08020113a <.LBB0_40+0x14>
ffffffc0802011fe: 03 b5 85 11  	ld	a0, 280(a1)
ffffffc080201202: 36 95	add	a0, a0, a3
ffffffc080201204: 23 bc a5 10  	sd	a0, 280(a1)
ffffffc080201208: 0f 00 10 03  	fence	rw, w
ffffffc08020120c: 23 80 05 00  	sb	zero, 0(a1)
ffffffc080201210: e2 60	ld	ra, 24(sp)
ffffffc080201212: 42 64	ld	s0, 16(sp)
ffffffc080201214: 05 61	addi	sp, sp, 32
ffffffc080201216: 82 80	ret
ffffffc080201218: 97 10 00 00  	auipc	ra, 1
ffffffc08020121c: e7 80 e0 0d  	jalr	222(ra)
ffffffc080201220: 00 00	unimp	
ffffffc080201222: 63 93 d5 02  	bne	a1, a3, 0xffffffc080201248 <.LBB0_41>
ffffffc080201226: 0f 00 30 03  	fence	rw, rw
ffffffc08020122a: 10 61	ld	a2, 0(a0)
ffffffc08020122c: 85 45	li	a1, 1
ffffffc08020122e: 0f 00 30 02  	fence	r, rw
ffffffc080201232: 63 1b b6 00  	bne	a2, a1, 0xffffffc080201248 <.LBB0_41>
ffffffc080201236: 0f 00 00 01  	fence	w, 0
ffffffc08020123a: 0f 00 30 03  	fence	rw, rw
ffffffc08020123e: 10 61	ld	a2, 0(a0)
ffffffc080201240: 0f 00 30 02  	fence	r, rw
ffffffc080201244: e3 09 b6 fe  	beq	a2, a1, 0xffffffc080201236 <.LBB0_40+0x110>

ffffffc080201248 <.LBB0_41>:
ffffffc080201248: 17 35 00 00  	auipc	a0, 3
ffffffc08020124c: 13 05 05 5d  	addi	a0, a0, 1488

ffffffc080201250 <.LBB0_42>:
ffffffc080201250: 17 36 00 00  	auipc	a2, 3
ffffffc080201254: 13 06 06 56  	addi	a2, a2, 1376

ffffffc080201258 <.LBB0_43>:
ffffffc080201258: 97 36 00 00  	auipc	a3, 3
ffffffc08020125c: 93 86 86 57  	addi	a3, a3, 1400
ffffffc080201260: 93 05 84 fe  	addi	a1, s0, -24
ffffffc080201264: 97 10 00 00  	auipc	ra, 1
ffffffc080201268: e7 80 a0 13  	jalr	314(ra)
ffffffc08020126c: 00 00	unimp	

ffffffc08020126e <.LBB0_44>:
ffffffc08020126e: 17 35 00 00  	auipc	a0, 3
ffffffc080201272: 13 05 25 11  	addi	a0, a0, 274

ffffffc080201276 <.LBB0_45>:
ffffffc080201276: 17 36 00 00  	auipc	a2, 3
ffffffc08020127a: 13 06 26 18  	addi	a2, a2, 386
ffffffc08020127e: f9 45	li	a1, 30
ffffffc080201280: 97 10 00 00  	auipc	ra, 1
ffffffc080201284: e7 80 40 03  	jalr	52(ra)
ffffffc080201288: 00 00	unimp	

ffffffc08020128a <rust_begin_unwind>:
ffffffc08020128a: 31 71	addi	sp, sp, -192
ffffffc08020128c: 06 fd	sd	ra, 184(sp)
ffffffc08020128e: 22 f9	sd	s0, 176(sp)
ffffffc080201290: 80 01	addi	s0, sp, 192
ffffffc080201292: 0c 6d	ld	a1, 24(a0)
ffffffc080201294: 12 86	mv	a2, tp
ffffffc080201296: 23 34 c4 f8  	sd	a2, -120(s0)
ffffffc08020129a: 90 61	ld	a2, 0(a1)
ffffffc08020129c: 94 65	ld	a3, 8(a1)
ffffffc08020129e: 23 38 c4 f8  	sd	a2, -112(s0)
ffffffc0802012a2: 23 3c d4 f8  	sd	a3, -104(s0)
ffffffc0802012a6: 8c 49	lw	a1, 16(a1)
ffffffc0802012a8: 08 69	ld	a0, 16(a0)
ffffffc0802012aa: 23 22 b4 fa  	sw	a1, -92(s0)
ffffffc0802012ae: 05 e1	bnez	a0, 0xffffffc0802012ce <.LBB1_6+0x16>

ffffffc0802012b0 <.LBB1_5>:
ffffffc0802012b0: 17 35 00 00  	auipc	a0, 3
ffffffc0802012b4: 13 05 85 3a  	addi	a0, a0, 936

ffffffc0802012b8 <.LBB1_6>:
ffffffc0802012b8: 17 36 00 00  	auipc	a2, 3
ffffffc0802012bc: 13 06 06 dd  	addi	a2, a2, -560
ffffffc0802012c0: 93 05 b0 02  	li	a1, 43
ffffffc0802012c4: 97 10 00 00  	auipc	ra, 1
ffffffc0802012c8: e7 80 00 ff  	jalr	-16(ra)
ffffffc0802012cc: 00 00	unimp	
ffffffc0802012ce: 23 34 a4 fa  	sd	a0, -88(s0)
ffffffc0802012d2: 13 05 84 f8  	addi	a0, s0, -120
ffffffc0802012d6: 23 34 a4 f4  	sd	a0, -184(s0)

ffffffc0802012da <.LBB1_7>:
ffffffc0802012da: 17 15 00 00  	auipc	a0, 1
ffffffc0802012de: 13 05 a5 8a  	addi	a0, a0, -1878
ffffffc0802012e2: 23 38 a4 f4  	sd	a0, -176(s0)
ffffffc0802012e6: 13 05 04 f9  	addi	a0, s0, -112
ffffffc0802012ea: 23 3c a4 f4  	sd	a0, -168(s0)

ffffffc0802012ee <.LBB1_8>:
ffffffc0802012ee: 17 15 00 00  	auipc	a0, 1
ffffffc0802012f2: 13 05 85 fa  	addi	a0, a0, -88
ffffffc0802012f6: 23 30 a4 f6  	sd	a0, -160(s0)
ffffffc0802012fa: 13 05 44 fa  	addi	a0, s0, -92
ffffffc0802012fe: 23 34 a4 f6  	sd	a0, -152(s0)

ffffffc080201302 <.LBB1_9>:
ffffffc080201302: 17 15 00 00  	auipc	a0, 1
ffffffc080201306: 13 05 45 86  	addi	a0, a0, -1948
ffffffc08020130a: 23 38 a4 f6  	sd	a0, -144(s0)
ffffffc08020130e: 13 05 84 fa  	addi	a0, s0, -88
ffffffc080201312: 23 3c a4 f6  	sd	a0, -136(s0)

ffffffc080201316 <.LBB1_10>:
ffffffc080201316: 17 15 00 00  	auipc	a0, 1
ffffffc08020131a: 13 05 85 38  	addi	a0, a0, 904
ffffffc08020131e: 23 30 a4 f8  	sd	a0, -128(s0)
ffffffc080201322: 13 05 84 fe  	addi	a0, s0, -24
ffffffc080201326: 23 38 a4 fa  	sd	a0, -80(s0)

ffffffc08020132a <.LBB1_11>:
ffffffc08020132a: 17 35 00 00  	auipc	a0, 3
ffffffc08020132e: 13 05 e5 d0  	addi	a0, a0, -754
ffffffc080201332: 23 3c a4 fa  	sd	a0, -72(s0)
ffffffc080201336: 15 45	li	a0, 5
ffffffc080201338: 23 30 a4 fc  	sd	a0, -64(s0)
ffffffc08020133c: 23 34 04 fc  	sd	zero, -56(s0)
ffffffc080201340: 13 05 84 f4  	addi	a0, s0, -184
ffffffc080201344: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc080201348: 11 45	li	a0, 4
ffffffc08020134a: 23 30 a4 fe  	sd	a0, -32(s0)

ffffffc08020134e <.LBB1_12>:
ffffffc08020134e: 97 35 00 00  	auipc	a1, 3
ffffffc080201352: 93 85 a5 49  	addi	a1, a1, 1178
ffffffc080201356: 13 05 04 fb  	addi	a0, s0, -80
ffffffc08020135a: 13 06 84 fb  	addi	a2, s0, -72
ffffffc08020135e: 97 10 00 00  	auipc	ra, 1
ffffffc080201362: e7 80 80 8c  	jalr	-1848(ra)
ffffffc080201366: 05 c5	beqz	a0, 0xffffffc08020138e <.LBB1_15+0x16>

ffffffc080201368 <.LBB1_13>:
ffffffc080201368: 17 35 00 00  	auipc	a0, 3
ffffffc08020136c: 13 05 05 4b  	addi	a0, a0, 1200

ffffffc080201370 <.LBB1_14>:
ffffffc080201370: 17 36 00 00  	auipc	a2, 3
ffffffc080201374: 13 06 86 4d  	addi	a2, a2, 1240

ffffffc080201378 <.LBB1_15>:
ffffffc080201378: 97 36 00 00  	auipc	a3, 3
ffffffc08020137c: 93 86 06 51  	addi	a3, a3, 1296
ffffffc080201380: 93 05 84 fe  	addi	a1, s0, -24
ffffffc080201384: 97 10 00 00  	auipc	ra, 1
ffffffc080201388: e7 80 a0 01  	jalr	26(ra)
ffffffc08020138c: 00 00	unimp	
ffffffc08020138e: 97 10 00 00  	auipc	ra, 1
ffffffc080201392: e7 80 60 08  	jalr	134(ra)
ffffffc080201396: 00 00	unimp	
ffffffc080201398: 15 71	addi	sp, sp, -224
ffffffc08020139a: 86 ed	sd	ra, 216(sp)
ffffffc08020139c: a2 e9	sd	s0, 208(sp)
ffffffc08020139e: a6 e5	sd	s1, 200(sp)
ffffffc0802013a0: ca e1	sd	s2, 192(sp)
ffffffc0802013a2: 4e fd	sd	s3, 184(sp)
ffffffc0802013a4: 52 f9	sd	s4, 176(sp)
ffffffc0802013a6: 56 f5	sd	s5, 168(sp)
ffffffc0802013a8: 5a f1	sd	s6, 160(sp)
ffffffc0802013aa: 5e ed	sd	s7, 152(sp)
ffffffc0802013ac: 62 e9	sd	s8, 144(sp)
ffffffc0802013ae: 66 e5	sd	s9, 136(sp)
ffffffc0802013b0: 6a e1	sd	s10, 128(sp)
ffffffc0802013b2: ee fc	sd	s11, 120(sp)
ffffffc0802013b4: 80 11	addi	s0, sp, 224
ffffffc0802013b6: 32 8c	mv	s8, a2
ffffffc0802013b8: ae 84	mv	s1, a1
ffffffc0802013ba: 01 4d	li	s10, 0
ffffffc0802013bc: 23 34 04 f4  	sd	zero, -184(s0)
ffffffc0802013c0: 01 49	li	s2, 0
ffffffc0802013c2: 81 49	li	s3, 0

ffffffc0802013c4 <.LBB2_42>:
ffffffc0802013c4: 97 55 00 00  	auipc	a1, 5
ffffffc0802013c8: 93 85 c5 c5  	addi	a1, a1, -932
ffffffc0802013cc: 03 bb 05 00  	ld	s6, 0(a1)

ffffffc0802013d0 <.LBB2_43>:
ffffffc0802013d0: 97 55 00 00  	auipc	a1, 5
ffffffc0802013d4: 93 85 85 c5  	addi	a1, a1, -936
ffffffc0802013d8: 83 bb 05 00  	ld	s7, 0(a1)

ffffffc0802013dc <.LBB2_44>:
ffffffc0802013dc: 97 55 00 00  	auipc	a1, 5
ffffffc0802013e0: 93 85 45 c5  	addi	a1, a1, -940
ffffffc0802013e4: 83 bc 05 00  	ld	s9, 0(a1)
ffffffc0802013e8: 23 38 04 f4  	sd	zero, -176(s0)
ffffffc0802013ec: 23 3c c4 f4  	sd	a2, -168(s0)
ffffffc0802013f0: 23 30 94 f6  	sd	s1, -160(s0)
ffffffc0802013f4: 23 34 c4 f6  	sd	a2, -152(s0)
ffffffc0802013f8: 23 38 04 f6  	sd	zero, -144(s0)
ffffffc0802013fc: 23 3c c4 f6  	sd	a2, -136(s0)
ffffffc080201400: 85 45	li	a1, 1
ffffffc080201402: 23 30 b4 f8  	sd	a1, -128(s0)
ffffffc080201406: 95 45	li	a1, 5
ffffffc080201408: 86 15	slli	a1, a1, 33
ffffffc08020140a: a9 05	addi	a1, a1, 10
ffffffc08020140c: 23 34 b4 f8  	sd	a1, -120(s0)
ffffffc080201410: 0c 69	ld	a1, 16(a0)
ffffffc080201412: 23 30 b4 f4  	sd	a1, -192(s0)
ffffffc080201416: 0c 61	ld	a1, 0(a0)
ffffffc080201418: 23 3c b4 f2  	sd	a1, -200(s0)
ffffffc08020141c: 08 65	ld	a0, 8(a0)
ffffffc08020141e: 23 38 a4 f2  	sd	a0, -208(s0)

ffffffc080201422 <.LBB2_45>:
ffffffc080201422: 17 35 00 00  	auipc	a0, 3
ffffffc080201426: 13 05 65 d4  	addi	a0, a0, -698
ffffffc08020142a: 23 34 a4 f2  	sd	a0, -216(s0)
ffffffc08020142e: 29 4a	li	s4, 10
ffffffc080201430: 2d a0	j	0xffffffc08020145a <.LBB2_45+0x38>
ffffffc080201432: 33 05 b6 00  	add	a0, a2, a1
ffffffc080201436: 03 45 f5 ff  	lbu	a0, -1(a0)
ffffffc08020143a: 59 15	addi	a0, a0, -10
ffffffc08020143c: 13 35 15 00  	seqz	a0, a0
ffffffc080201440: 83 36 04 f4  	ld	a3, -192(s0)
ffffffc080201444: 23 80 a6 00  	sb	a0, 0(a3)
ffffffc080201448: 03 35 04 f3  	ld	a0, -208(s0)
ffffffc08020144c: 14 6d	ld	a3, 24(a0)
ffffffc08020144e: 03 35 84 f3  	ld	a0, -200(s0)
ffffffc080201452: 82 96	jalr	a3
ffffffc080201454: 6e 8d	mv	s10, s11
ffffffc080201456: 63 13 05 14  	bnez	a0, 0xffffffc08020159c <.LBB2_45+0x17a>
ffffffc08020145a: 13 f5 f9 0f  	andi	a0, s3, 255
ffffffc08020145e: 63 1d 05 12  	bnez	a0, 0xffffffc080201598 <.LBB2_45+0x176>
ffffffc080201462: 63 75 2c 01  	bgeu	s8, s2, 0xffffffc08020146c <.LBB2_45+0x4a>
ffffffc080201466: d5 a0	j	0xffffffc08020154a <.LBB2_45+0x128>
ffffffc080201468: 63 61 2c 0f  	bltu	s8, s2, 0xffffffc08020154a <.LBB2_45+0x128>
ffffffc08020146c: b3 05 2c 41  	sub	a1, s8, s2
ffffffc080201470: 33 86 24 01  	add	a2, s1, s2
ffffffc080201474: 41 45	li	a0, 16
ffffffc080201476: 63 ff a5 00  	bgeu	a1, a0, 0xffffffc080201494 <.LBB2_45+0x72>
ffffffc08020147a: 63 07 89 0d  	beq	s2, s8, 0xffffffc080201548 <.LBB2_45+0x126>
ffffffc08020147e: 81 46	li	a3, 0
ffffffc080201480: 33 05 d6 00  	add	a0, a2, a3
ffffffc080201484: 03 45 05 00  	lbu	a0, 0(a0)
ffffffc080201488: 63 0b 45 09  	beq	a0, s4, 0xffffffc08020151e <.LBB2_45+0xfc>
ffffffc08020148c: 85 06	addi	a3, a3, 1
ffffffc08020148e: e3 99 d5 fe  	bne	a1, a3, 0xffffffc080201480 <.LBB2_45+0x5e>
ffffffc080201492: 5d a8	j	0xffffffc080201548 <.LBB2_45+0x126>
ffffffc080201494: 13 05 76 00  	addi	a0, a2, 7
ffffffc080201498: 61 99	andi	a0, a0, -8
ffffffc08020149a: 63 1e c5 04  	bne	a0, a2, 0xffffffc0802014f6 <.LBB2_45+0xd4>
ffffffc08020149e: 01 45	li	a0, 0
ffffffc0802014a0: 93 86 05 ff  	addi	a3, a1, -16
ffffffc0802014a4: 26 88	mv	a6, s1
ffffffc0802014a6: 33 07 a6 00  	add	a4, a2, a0
ffffffc0802014aa: 1c 63	ld	a5, 0(a4)
ffffffc0802014ac: 93 c4 f7 ff  	not	s1, a5
ffffffc0802014b0: b3 c7 97 01  	xor	a5, a5, s9
ffffffc0802014b4: da 97	add	a5, a5, s6
ffffffc0802014b6: b3 f4 74 01  	and	s1, s1, s7
ffffffc0802014ba: e5 8f	and	a5, a5, s1
ffffffc0802014bc: 91 ef	bnez	a5, 0xffffffc0802014d8 <.LBB2_45+0xb6>
ffffffc0802014be: 18 67	ld	a4, 8(a4)
ffffffc0802014c0: 93 47 f7 ff  	not	a5, a4
ffffffc0802014c4: 33 47 97 01  	xor	a4, a4, s9
ffffffc0802014c8: 5a 97	add	a4, a4, s6
ffffffc0802014ca: b3 f7 77 01  	and	a5, a5, s7
ffffffc0802014ce: 7d 8f	and	a4, a4, a5
ffffffc0802014d0: 01 e7	bnez	a4, 0xffffffc0802014d8 <.LBB2_45+0xb6>
ffffffc0802014d2: 41 05	addi	a0, a0, 16
ffffffc0802014d4: e3 f9 a6 fc  	bgeu	a3, a0, 0xffffffc0802014a6 <.LBB2_45+0x84>
ffffffc0802014d8: 63 e2 a5 0e  	bltu	a1, a0, 0xffffffc0802015bc <.LBB2_45+0x19a>
ffffffc0802014dc: c2 84	mv	s1, a6
ffffffc0802014de: 63 85 a5 06  	beq	a1, a0, 0xffffffc080201548 <.LBB2_45+0x126>
ffffffc0802014e2: b3 06 a6 00  	add	a3, a2, a0
ffffffc0802014e6: 83 c6 06 00  	lbu	a3, 0(a3)
ffffffc0802014ea: 63 89 46 03  	beq	a3, s4, 0xffffffc08020151c <.LBB2_45+0xfa>
ffffffc0802014ee: 05 05	addi	a0, a0, 1
ffffffc0802014f0: e3 99 a5 fe  	bne	a1, a0, 0xffffffc0802014e2 <.LBB2_45+0xc0>
ffffffc0802014f4: 91 a8	j	0xffffffc080201548 <.LBB2_45+0x126>
ffffffc0802014f6: 11 8d	sub	a0, a0, a2
ffffffc0802014f8: 63 63 b5 00  	bltu	a0, a1, 0xffffffc0802014fe <.LBB2_45+0xdc>
ffffffc0802014fc: 2e 85	mv	a0, a1
ffffffc0802014fe: 81 46	li	a3, 0
ffffffc080201500: 33 07 d6 00  	add	a4, a2, a3
ffffffc080201504: 03 47 07 00  	lbu	a4, 0(a4)
ffffffc080201508: 63 0b 47 01  	beq	a4, s4, 0xffffffc08020151e <.LBB2_45+0xfc>
ffffffc08020150c: 85 06	addi	a3, a3, 1
ffffffc08020150e: e3 19 d5 fe  	bne	a0, a3, 0xffffffc080201500 <.LBB2_45+0xde>
ffffffc080201512: 93 86 05 ff  	addi	a3, a1, -16
ffffffc080201516: e3 f7 a6 f8  	bgeu	a3, a0, 0xffffffc0802014a4 <.LBB2_45+0x82>
ffffffc08020151a: d1 b7	j	0xffffffc0802014de <.LBB2_45+0xbc>
ffffffc08020151c: aa 86	mv	a3, a0
ffffffc08020151e: 33 85 26 01  	add	a0, a3, s2
ffffffc080201522: 13 09 15 00  	addi	s2, a0, 1
ffffffc080201526: 93 35 19 00  	seqz	a1, s2
ffffffc08020152a: 33 36 2c 01  	sltu	a2, s8, s2
ffffffc08020152e: d1 8d	or	a1, a1, a2
ffffffc080201530: 85 fd	bnez	a1, 0xffffffc080201468 <.LBB2_45+0x46>
ffffffc080201532: 26 95	add	a0, a0, s1
ffffffc080201534: 03 45 05 00  	lbu	a0, 0(a0)
ffffffc080201538: 83 45 c4 f8  	lbu	a1, -116(s0)
ffffffc08020153c: e3 16 b5 f2  	bne	a0, a1, 0xffffffc080201468 <.LBB2_45+0x46>
ffffffc080201540: 81 49	li	s3, 0
ffffffc080201542: ca 8d	mv	s11, s2
ffffffc080201544: ca 8a	mv	s5, s2
ffffffc080201546: 15 a0	j	0xffffffc08020156a <.LBB2_45+0x148>
ffffffc080201548: 62 89	mv	s2, s8
ffffffc08020154a: 03 45 84 f4  	lbu	a0, -184(s0)
ffffffc08020154e: 33 35 a0 00  	snez	a0, a0
ffffffc080201552: b3 45 8d 01  	xor	a1, s10, s8
ffffffc080201556: 93 b5 15 00  	seqz	a1, a1
ffffffc08020155a: 4d 8d	or	a0, a0, a1
ffffffc08020155c: 85 45	li	a1, 1
ffffffc08020155e: 23 34 b4 f4  	sd	a1, -184(s0)
ffffffc080201562: ea 8d	mv	s11, s10
ffffffc080201564: 85 49	li	s3, 1
ffffffc080201566: e2 8a	mv	s5, s8
ffffffc080201568: 05 e9	bnez	a0, 0xffffffc080201598 <.LBB2_45+0x176>
ffffffc08020156a: 03 35 04 f4  	ld	a0, -192(s0)
ffffffc08020156e: 03 45 05 00  	lbu	a0, 0(a0)
ffffffc080201572: 19 c9	beqz	a0, 0xffffffc080201588 <.LBB2_45+0x166>
ffffffc080201574: 03 35 04 f3  	ld	a0, -208(s0)
ffffffc080201578: 14 6d	ld	a3, 24(a0)
ffffffc08020157a: 11 46	li	a2, 4
ffffffc08020157c: 03 35 84 f3  	ld	a0, -200(s0)
ffffffc080201580: 83 35 84 f2  	ld	a1, -216(s0)
ffffffc080201584: 82 96	jalr	a3
ffffffc080201586: 19 e9	bnez	a0, 0xffffffc08020159c <.LBB2_45+0x17a>
ffffffc080201588: b3 85 a4 01  	add	a1, s1, s10
ffffffc08020158c: 33 86 aa 41  	sub	a2, s5, s10
ffffffc080201590: e3 91 aa eb  	bne	s5, s10, 0xffffffc080201432 <.LBB2_45+0x10>
ffffffc080201594: 01 45	li	a0, 0
ffffffc080201596: 6d b5	j	0xffffffc080201440 <.LBB2_45+0x1e>
ffffffc080201598: 01 45	li	a0, 0
ffffffc08020159a: 11 a0	j	0xffffffc08020159e <.LBB2_45+0x17c>
ffffffc08020159c: 05 45	li	a0, 1
ffffffc08020159e: ee 60	ld	ra, 216(sp)
ffffffc0802015a0: 4e 64	ld	s0, 208(sp)
ffffffc0802015a2: ae 64	ld	s1, 200(sp)
ffffffc0802015a4: 0e 69	ld	s2, 192(sp)
ffffffc0802015a6: ea 79	ld	s3, 184(sp)
ffffffc0802015a8: 4a 7a	ld	s4, 176(sp)
ffffffc0802015aa: aa 7a	ld	s5, 168(sp)
ffffffc0802015ac: 0a 7b	ld	s6, 160(sp)
ffffffc0802015ae: ea 6b	ld	s7, 152(sp)
ffffffc0802015b0: 4a 6c	ld	s8, 144(sp)
ffffffc0802015b2: aa 6c	ld	s9, 136(sp)
ffffffc0802015b4: 0a 6d	ld	s10, 128(sp)
ffffffc0802015b6: e6 7d	ld	s11, 120(sp)
ffffffc0802015b8: 2d 61	addi	sp, sp, 224
ffffffc0802015ba: 82 80	ret
ffffffc0802015bc: 97 00 00 00  	auipc	ra, 0
ffffffc0802015c0: e7 80 40 5e  	jalr	1508(ra)
ffffffc0802015c4: 00 00	unimp	
ffffffc0802015c6: 01 11	addi	sp, sp, -32
ffffffc0802015c8: 06 ec	sd	ra, 24(sp)
ffffffc0802015ca: 22 e8	sd	s0, 16(sp)
ffffffc0802015cc: 00 10	addi	s0, sp, 32
ffffffc0802015ce: 1b 86 05 00  	sext.w	a2, a1
ffffffc0802015d2: 93 06 00 08  	li	a3, 128
ffffffc0802015d6: 23 26 04 fe  	sw	zero, -20(s0)
ffffffc0802015da: 63 76 d6 00  	bgeu	a2, a3, 0xffffffc0802015e6 <.LBB2_45+0x1c4>
ffffffc0802015de: 23 06 b4 fe  	sb	a1, -20(s0)
ffffffc0802015e2: 05 46	li	a2, 1
ffffffc0802015e4: 51 a8	j	0xffffffc080201678 <.LBB2_45+0x256>
ffffffc0802015e6: 1b d6 b5 00  	srliw	a2, a1, 11
ffffffc0802015ea: 19 ee	bnez	a2, 0xffffffc080201608 <.LBB2_45+0x1e6>
ffffffc0802015ec: 13 d6 65 00  	srli	a2, a1, 6
ffffffc0802015f0: 13 66 06 0c  	ori	a2, a2, 192
ffffffc0802015f4: 23 06 c4 fe  	sb	a2, -20(s0)
ffffffc0802015f8: 93 f5 f5 03  	andi	a1, a1, 63
ffffffc0802015fc: 93 e5 05 08  	ori	a1, a1, 128
ffffffc080201600: a3 06 b4 fe  	sb	a1, -19(s0)
ffffffc080201604: 09 46	li	a2, 2
ffffffc080201606: 8d a8	j	0xffffffc080201678 <.LBB2_45+0x256>
ffffffc080201608: 1b d6 05 01  	srliw	a2, a1, 16
ffffffc08020160c: 05 ea	bnez	a2, 0xffffffc08020163c <.LBB2_45+0x21a>
ffffffc08020160e: 13 96 05 02  	slli	a2, a1, 32
ffffffc080201612: 01 92	srli	a2, a2, 32
ffffffc080201614: 9b d6 c5 00  	srliw	a3, a1, 12
ffffffc080201618: 93 e6 06 0e  	ori	a3, a3, 224
ffffffc08020161c: 23 06 d4 fe  	sb	a3, -20(s0)
ffffffc080201620: 52 16	slli	a2, a2, 52
ffffffc080201622: 69 92	srli	a2, a2, 58
ffffffc080201624: 13 66 06 08  	ori	a2, a2, 128
ffffffc080201628: a3 06 c4 fe  	sb	a2, -19(s0)
ffffffc08020162c: 93 f5 f5 03  	andi	a1, a1, 63
ffffffc080201630: 93 e5 05 08  	ori	a1, a1, 128
ffffffc080201634: 23 07 b4 fe  	sb	a1, -18(s0)
ffffffc080201638: 0d 46	li	a2, 3
ffffffc08020163a: 3d a8	j	0xffffffc080201678 <.LBB2_45+0x256>
ffffffc08020163c: 13 96 05 02  	slli	a2, a1, 32
ffffffc080201640: 01 92	srli	a2, a2, 32
ffffffc080201642: 93 16 b6 02  	slli	a3, a2, 43
ffffffc080201646: f5 92	srli	a3, a3, 61
ffffffc080201648: 93 e6 06 0f  	ori	a3, a3, 240
ffffffc08020164c: 23 06 d4 fe  	sb	a3, -20(s0)
ffffffc080201650: 93 16 e6 02  	slli	a3, a2, 46
ffffffc080201654: e9 92	srli	a3, a3, 58
ffffffc080201656: 93 e6 06 08  	ori	a3, a3, 128
ffffffc08020165a: a3 06 d4 fe  	sb	a3, -19(s0)
ffffffc08020165e: 52 16	slli	a2, a2, 52
ffffffc080201660: 69 92	srli	a2, a2, 58
ffffffc080201662: 13 66 06 08  	ori	a2, a2, 128
ffffffc080201666: 23 07 c4 fe  	sb	a2, -18(s0)
ffffffc08020166a: 93 f5 f5 03  	andi	a1, a1, 63
ffffffc08020166e: 93 e5 05 08  	ori	a1, a1, 128
ffffffc080201672: a3 07 b4 fe  	sb	a1, -17(s0)
ffffffc080201676: 11 46	li	a2, 4
ffffffc080201678: 93 05 c4 fe  	addi	a1, s0, -20
ffffffc08020167c: 97 00 00 00  	auipc	ra, 0
ffffffc080201680: e7 80 c0 d1  	jalr	-740(ra)
ffffffc080201684: e2 60	ld	ra, 24(sp)
ffffffc080201686: 42 64	ld	s0, 16(sp)
ffffffc080201688: 05 61	addi	sp, sp, 32
ffffffc08020168a: 82 80	ret
ffffffc08020168c: 5d 71	addi	sp, sp, -80
ffffffc08020168e: 86 e4	sd	ra, 72(sp)
ffffffc080201690: a2 e0	sd	s0, 64(sp)
ffffffc080201692: 80 08	addi	s0, sp, 80
ffffffc080201694: 90 75	ld	a2, 40(a1)
ffffffc080201696: 94 71	ld	a3, 32(a1)
ffffffc080201698: 23 3c a4 fa  	sd	a0, -72(s0)
ffffffc08020169c: 23 34 c4 fe  	sd	a2, -24(s0)
ffffffc0802016a0: 23 30 d4 fe  	sd	a3, -32(s0)
ffffffc0802016a4: 88 6d	ld	a0, 24(a1)
ffffffc0802016a6: 90 69	ld	a2, 16(a1)
ffffffc0802016a8: 94 65	ld	a3, 8(a1)
ffffffc0802016aa: 8c 61	ld	a1, 0(a1)
ffffffc0802016ac: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc0802016b0: 23 38 c4 fc  	sd	a2, -48(s0)
ffffffc0802016b4: 23 34 d4 fc  	sd	a3, -56(s0)
ffffffc0802016b8: 23 30 b4 fc  	sd	a1, -64(s0)

ffffffc0802016bc <.LBB4_1>:
ffffffc0802016bc: 97 35 00 00  	auipc	a1, 3
ffffffc0802016c0: 93 85 45 ac  	addi	a1, a1, -1340
ffffffc0802016c4: 13 05 84 fb  	addi	a0, s0, -72
ffffffc0802016c8: 13 06 04 fc  	addi	a2, s0, -64
ffffffc0802016cc: 97 00 00 00  	auipc	ra, 0
ffffffc0802016d0: e7 80 a0 55  	jalr	1370(ra)
ffffffc0802016d4: a6 60	ld	ra, 72(sp)
ffffffc0802016d6: 06 64	ld	s0, 64(sp)
ffffffc0802016d8: 61 61	addi	sp, sp, 80
ffffffc0802016da: 82 80	ret
ffffffc0802016dc: 41 11	addi	sp, sp, -16
ffffffc0802016de: 06 e4	sd	ra, 8(sp)
ffffffc0802016e0: 22 e0	sd	s0, 0(sp)
ffffffc0802016e2: 00 08	addi	s0, sp, 16
ffffffc0802016e4: 08 61	ld	a0, 0(a0)
ffffffc0802016e6: a2 60	ld	ra, 8(sp)
ffffffc0802016e8: 02 64	ld	s0, 0(sp)
ffffffc0802016ea: 41 01	addi	sp, sp, 16
ffffffc0802016ec: 17 03 00 00  	auipc	t1, 0
ffffffc0802016f0: 67 00 c3 ca  	jr	-852(t1)
ffffffc0802016f4: 01 11	addi	sp, sp, -32
ffffffc0802016f6: 06 ec	sd	ra, 24(sp)
ffffffc0802016f8: 22 e8	sd	s0, 16(sp)
ffffffc0802016fa: 00 10	addi	s0, sp, 32
ffffffc0802016fc: 08 61	ld	a0, 0(a0)
ffffffc0802016fe: 1b 86 05 00  	sext.w	a2, a1
ffffffc080201702: 93 06 00 08  	li	a3, 128
ffffffc080201706: 23 26 04 fe  	sw	zero, -20(s0)
ffffffc08020170a: 63 76 d6 00  	bgeu	a2, a3, 0xffffffc080201716 <.LBB4_1+0x5a>
ffffffc08020170e: 23 06 b4 fe  	sb	a1, -20(s0)
ffffffc080201712: 05 46	li	a2, 1
ffffffc080201714: 51 a8	j	0xffffffc0802017a8 <.LBB4_1+0xec>
ffffffc080201716: 1b d6 b5 00  	srliw	a2, a1, 11
ffffffc08020171a: 19 ee	bnez	a2, 0xffffffc080201738 <.LBB4_1+0x7c>
ffffffc08020171c: 13 d6 65 00  	srli	a2, a1, 6
ffffffc080201720: 13 66 06 0c  	ori	a2, a2, 192
ffffffc080201724: 23 06 c4 fe  	sb	a2, -20(s0)
ffffffc080201728: 93 f5 f5 03  	andi	a1, a1, 63
ffffffc08020172c: 93 e5 05 08  	ori	a1, a1, 128
ffffffc080201730: a3 06 b4 fe  	sb	a1, -19(s0)
ffffffc080201734: 09 46	li	a2, 2
ffffffc080201736: 8d a8	j	0xffffffc0802017a8 <.LBB4_1+0xec>
ffffffc080201738: 1b d6 05 01  	srliw	a2, a1, 16
ffffffc08020173c: 05 ea	bnez	a2, 0xffffffc08020176c <.LBB4_1+0xb0>
ffffffc08020173e: 13 96 05 02  	slli	a2, a1, 32
ffffffc080201742: 01 92	srli	a2, a2, 32
ffffffc080201744: 9b d6 c5 00  	srliw	a3, a1, 12
ffffffc080201748: 93 e6 06 0e  	ori	a3, a3, 224
ffffffc08020174c: 23 06 d4 fe  	sb	a3, -20(s0)
ffffffc080201750: 52 16	slli	a2, a2, 52
ffffffc080201752: 69 92	srli	a2, a2, 58
ffffffc080201754: 13 66 06 08  	ori	a2, a2, 128
ffffffc080201758: a3 06 c4 fe  	sb	a2, -19(s0)
ffffffc08020175c: 93 f5 f5 03  	andi	a1, a1, 63
ffffffc080201760: 93 e5 05 08  	ori	a1, a1, 128
ffffffc080201764: 23 07 b4 fe  	sb	a1, -18(s0)
ffffffc080201768: 0d 46	li	a2, 3
ffffffc08020176a: 3d a8	j	0xffffffc0802017a8 <.LBB4_1+0xec>
ffffffc08020176c: 13 96 05 02  	slli	a2, a1, 32
ffffffc080201770: 01 92	srli	a2, a2, 32
ffffffc080201772: 93 16 b6 02  	slli	a3, a2, 43
ffffffc080201776: f5 92	srli	a3, a3, 61
ffffffc080201778: 93 e6 06 0f  	ori	a3, a3, 240
ffffffc08020177c: 23 06 d4 fe  	sb	a3, -20(s0)
ffffffc080201780: 93 16 e6 02  	slli	a3, a2, 46
ffffffc080201784: e9 92	srli	a3, a3, 58
ffffffc080201786: 93 e6 06 08  	ori	a3, a3, 128
ffffffc08020178a: a3 06 d4 fe  	sb	a3, -19(s0)
ffffffc08020178e: 52 16	slli	a2, a2, 52
ffffffc080201790: 69 92	srli	a2, a2, 58
ffffffc080201792: 13 66 06 08  	ori	a2, a2, 128
ffffffc080201796: 23 07 c4 fe  	sb	a2, -18(s0)
ffffffc08020179a: 93 f5 f5 03  	andi	a1, a1, 63
ffffffc08020179e: 93 e5 05 08  	ori	a1, a1, 128
ffffffc0802017a2: a3 07 b4 fe  	sb	a1, -17(s0)
ffffffc0802017a6: 11 46	li	a2, 4
ffffffc0802017a8: 93 05 c4 fe  	addi	a1, s0, -20
ffffffc0802017ac: 97 00 00 00  	auipc	ra, 0
ffffffc0802017b0: e7 80 c0 be  	jalr	-1044(ra)
ffffffc0802017b4: e2 60	ld	ra, 24(sp)
ffffffc0802017b6: 42 64	ld	s0, 16(sp)
ffffffc0802017b8: 05 61	addi	sp, sp, 32
ffffffc0802017ba: 82 80	ret
ffffffc0802017bc: 5d 71	addi	sp, sp, -80
ffffffc0802017be: 86 e4	sd	ra, 72(sp)
ffffffc0802017c0: a2 e0	sd	s0, 64(sp)
ffffffc0802017c2: 80 08	addi	s0, sp, 80
ffffffc0802017c4: 08 61	ld	a0, 0(a0)
ffffffc0802017c6: 90 75	ld	a2, 40(a1)
ffffffc0802017c8: 94 71	ld	a3, 32(a1)
ffffffc0802017ca: 23 3c a4 fa  	sd	a0, -72(s0)
ffffffc0802017ce: 23 34 c4 fe  	sd	a2, -24(s0)
ffffffc0802017d2: 23 30 d4 fe  	sd	a3, -32(s0)
ffffffc0802017d6: 88 6d	ld	a0, 24(a1)
ffffffc0802017d8: 90 69	ld	a2, 16(a1)
ffffffc0802017da: 94 65	ld	a3, 8(a1)
ffffffc0802017dc: 8c 61	ld	a1, 0(a1)
ffffffc0802017de: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc0802017e2: 23 38 c4 fc  	sd	a2, -48(s0)
ffffffc0802017e6: 23 34 d4 fc  	sd	a3, -56(s0)
ffffffc0802017ea: 23 30 b4 fc  	sd	a1, -64(s0)

ffffffc0802017ee <.LBB7_1>:
ffffffc0802017ee: 97 35 00 00  	auipc	a1, 3
ffffffc0802017f2: 93 85 25 99  	addi	a1, a1, -1646
ffffffc0802017f6: 13 05 84 fb  	addi	a0, s0, -72
ffffffc0802017fa: 13 06 04 fc  	addi	a2, s0, -64
ffffffc0802017fe: 97 00 00 00  	auipc	ra, 0
ffffffc080201802: e7 80 80 42  	jalr	1064(ra)
ffffffc080201806: a6 60	ld	ra, 72(sp)
ffffffc080201808: 06 64	ld	s0, 64(sp)
ffffffc08020180a: 61 61	addi	sp, sp, 80
ffffffc08020180c: 82 80	ret
ffffffc08020180e: 41 11	addi	sp, sp, -16
ffffffc080201810: 06 e4	sd	ra, 8(sp)
ffffffc080201812: 22 e0	sd	s0, 0(sp)
ffffffc080201814: 00 08	addi	s0, sp, 16

ffffffc080201816 <.LBB8_1>:
ffffffc080201816: 17 55 00 00  	auipc	a0, 5
ffffffc08020181a: 13 05 25 82  	addi	a0, a0, -2014
ffffffc08020181e: 08 61	ld	a0, 0(a0)
ffffffc080201820: a2 60	ld	ra, 8(sp)
ffffffc080201822: 02 64	ld	s0, 0(sp)
ffffffc080201824: 41 01	addi	sp, sp, 16
ffffffc080201826: 82 80	ret

ffffffc080201828 <core::fmt::num::imp::fmt_u64::h7d364eecd25b6e87>:
ffffffc080201828: 35 71	addi	sp, sp, -160
ffffffc08020182a: 06 ed	sd	ra, 152(sp)
ffffffc08020182c: 22 e9	sd	s0, 144(sp)
ffffffc08020182e: 26 e5	sd	s1, 136(sp)
ffffffc080201830: 4a e1	sd	s2, 128(sp)
ffffffc080201832: ce fc	sd	s3, 120(sp)
ffffffc080201834: d2 f8	sd	s4, 112(sp)
ffffffc080201836: d6 f4	sd	s5, 104(sp)
ffffffc080201838: da f0	sd	s6, 96(sp)
ffffffc08020183a: de ec	sd	s7, 88(sp)
ffffffc08020183c: e2 e8	sd	s8, 80(sp)
ffffffc08020183e: e6 e4	sd	s9, 72(sp)
ffffffc080201840: ea e0	sd	s10, 64(sp)
ffffffc080201842: 6e fc	sd	s11, 56(sp)
ffffffc080201844: 00 11	addi	s0, sp, 160
ffffffc080201846: b2 8b	mv	s7, a2
ffffffc080201848: 13 57 45 00  	srli	a4, a0, 4
ffffffc08020184c: 93 06 70 02  	li	a3, 39
ffffffc080201850: 93 07 10 27  	li	a5, 625

ffffffc080201854 <.LBB9_45>:
ffffffc080201854: 97 33 00 00  	auipc	t2, 3
ffffffc080201858: 93 83 c3 84  	addi	t2, t2, -1972
ffffffc08020185c: 63 72 f7 04  	bgeu	a4, a5, 0xffffffc0802018a0 <.LBB9_45+0x4c>
ffffffc080201860: 13 07 30 06  	li	a4, 99
ffffffc080201864: 63 65 a7 0c  	bltu	a4, a0, 0xffffffc08020192e <.LBB9_46+0x8c>
ffffffc080201868: 29 46	li	a2, 10
ffffffc08020186a: 63 73 c5 10  	bgeu	a0, a2, 0xffffffc080201970 <.LBB9_46+0xce>
ffffffc08020186e: fd 16	addi	a3, a3, -1
ffffffc080201870: 13 06 14 f7  	addi	a2, s0, -143
ffffffc080201874: 36 96	add	a2, a2, a3
ffffffc080201876: 1b 05 05 03  	addiw	a0, a0, 48
ffffffc08020187a: 23 00 a6 00  	sb	a0, 0(a2)
ffffffc08020187e: 13 06 14 f7  	addi	a2, s0, -143
ffffffc080201882: 13 05 70 02  	li	a0, 39
ffffffc080201886: 33 09 d5 40  	sub	s2, a0, a3
ffffffc08020188a: 63 99 05 10  	bnez	a1, 0xffffffc08020199c <.LBB9_46+0xfa>
ffffffc08020188e: 03 a5 0b 03  	lw	a0, 48(s7)
ffffffc080201892: 93 05 80 02  	li	a1, 40
ffffffc080201896: b3 8c d5 40  	sub	s9, a1, a3
ffffffc08020189a: 13 0a d0 02  	li	s4, 45
ffffffc08020189e: 11 aa	j	0xffffffc0802019b2 <.LBB9_46+0x110>
ffffffc0802018a0: 81 46	li	a3, 0

ffffffc0802018a2 <.LBB9_46>:
ffffffc0802018a2: 17 47 00 00  	auipc	a4, 4
ffffffc0802018a6: 13 07 e7 79  	addi	a4, a4, 1950
ffffffc0802018aa: 83 32 07 00  	ld	t0, 0(a4)
ffffffc0802018ae: 09 67	lui	a4, 2
ffffffc0802018b0: 1b 03 07 71  	addiw	t1, a4, 1808
ffffffc0802018b4: 05 67	lui	a4, 1
ffffffc0802018b6: 1b 0e b7 47  	addiw	t3, a4, 1147
ffffffc0802018ba: 13 08 40 06  	li	a6, 100
ffffffc0802018be: 93 08 14 f7  	addi	a7, s0, -143
ffffffc0802018c2: 37 e7 f5 05  	lui	a4, 24414
ffffffc0802018c6: 9b 0e f7 0f  	addiw	t4, a4, 255
ffffffc0802018ca: aa 87	mv	a5, a0
ffffffc0802018cc: 33 35 55 02  	mulhu	a0, a0, t0
ffffffc0802018d0: 2d 81	srli	a0, a0, 11
ffffffc0802018d2: 3b 06 65 02  	mulw	a2, a0, t1
ffffffc0802018d6: 3b 86 c7 40  	subw	a2, a5, a2
ffffffc0802018da: 93 14 06 03  	slli	s1, a2, 48
ffffffc0802018de: c9 90	srli	s1, s1, 50
ffffffc0802018e0: b3 84 c4 03  	mul	s1, s1, t3
ffffffc0802018e4: c5 80	srli	s1, s1, 17
ffffffc0802018e6: 13 97 14 00  	slli	a4, s1, 1
ffffffc0802018ea: bb 84 04 03  	mulw	s1, s1, a6
ffffffc0802018ee: 05 9e	subw	a2, a2, s1
ffffffc0802018f0: 46 16	slli	a2, a2, 49
ffffffc0802018f2: 41 92	srli	a2, a2, 48
ffffffc0802018f4: 1e 97	add	a4, a4, t2
ffffffc0802018f6: b3 84 d8 00  	add	s1, a7, a3
ffffffc0802018fa: 03 4f 07 00  	lbu	t5, 0(a4)
ffffffc0802018fe: 83 0f 17 00  	lb	t6, 1(a4)
ffffffc080201902: 1e 96	add	a2, a2, t2
ffffffc080201904: 03 07 16 00  	lb	a4, 1(a2)
ffffffc080201908: 03 46 06 00  	lbu	a2, 0(a2)
ffffffc08020190c: 23 82 f4 03  	sb	t6, 36(s1)
ffffffc080201910: a3 81 e4 03  	sb	t5, 35(s1)
ffffffc080201914: 23 83 e4 02  	sb	a4, 38(s1)
ffffffc080201918: a3 82 c4 02  	sb	a2, 37(s1)
ffffffc08020191c: f1 16	addi	a3, a3, -4
ffffffc08020191e: e3 e6 fe fa  	bltu	t4, a5, 0xffffffc0802018ca <.LBB9_46+0x28>
ffffffc080201922: 93 86 76 02  	addi	a3, a3, 39
ffffffc080201926: 13 07 30 06  	li	a4, 99
ffffffc08020192a: e3 7f a7 f2  	bgeu	a4, a0, 0xffffffc080201868 <.LBB9_45+0x14>
ffffffc08020192e: 13 16 05 03  	slli	a2, a0, 48
ffffffc080201932: 49 92	srli	a2, a2, 50
ffffffc080201934: 05 67	lui	a4, 1
ffffffc080201936: 1b 07 b7 47  	addiw	a4, a4, 1147
ffffffc08020193a: 33 06 e6 02  	mul	a2, a2, a4
ffffffc08020193e: 45 82	srli	a2, a2, 17
ffffffc080201940: 13 07 40 06  	li	a4, 100
ffffffc080201944: 3b 07 e6 02  	mulw	a4, a2, a4
ffffffc080201948: 19 9d	subw	a0, a0, a4
ffffffc08020194a: 46 15	slli	a0, a0, 49
ffffffc08020194c: 41 91	srli	a0, a0, 48
ffffffc08020194e: f9 16	addi	a3, a3, -2
ffffffc080201950: 1e 95	add	a0, a0, t2
ffffffc080201952: 03 07 15 00  	lb	a4, 1(a0)
ffffffc080201956: 03 45 05 00  	lbu	a0, 0(a0)
ffffffc08020195a: 93 07 14 f7  	addi	a5, s0, -143
ffffffc08020195e: b6 97	add	a5, a5, a3
ffffffc080201960: a3 80 e7 00  	sb	a4, 1(a5)
ffffffc080201964: 23 80 a7 00  	sb	a0, 0(a5)
ffffffc080201968: 32 85	mv	a0, a2
ffffffc08020196a: 29 46	li	a2, 10
ffffffc08020196c: e3 61 c5 f0  	bltu	a0, a2, 0xffffffc08020186e <.LBB9_45+0x1a>
ffffffc080201970: 06 05	slli	a0, a0, 1
ffffffc080201972: f9 16	addi	a3, a3, -2
ffffffc080201974: 1e 95	add	a0, a0, t2
ffffffc080201976: 03 06 15 00  	lb	a2, 1(a0)
ffffffc08020197a: 03 45 05 00  	lbu	a0, 0(a0)
ffffffc08020197e: 13 07 14 f7  	addi	a4, s0, -143
ffffffc080201982: 36 97	add	a4, a4, a3
ffffffc080201984: a3 00 c7 00  	sb	a2, 1(a4)
ffffffc080201988: 23 00 a7 00  	sb	a0, 0(a4)
ffffffc08020198c: 13 06 14 f7  	addi	a2, s0, -143
ffffffc080201990: 13 05 70 02  	li	a0, 39
ffffffc080201994: 33 09 d5 40  	sub	s2, a0, a3
ffffffc080201998: e3 8b 05 ee  	beqz	a1, 0xffffffc08020188e <.LBB9_45+0x3a>
ffffffc08020199c: 03 e5 0b 03  	lwu	a0, 48(s7)
ffffffc0802019a0: 93 75 15 00  	andi	a1, a0, 1
ffffffc0802019a4: 37 0a 11 00  	lui	s4, 272
ffffffc0802019a8: 99 c1	beqz	a1, 0xffffffc0802019ae <.LBB9_46+0x10c>
ffffffc0802019aa: 13 0a b0 02  	li	s4, 43
ffffffc0802019ae: b3 0c b9 00  	add	s9, s2, a1
ffffffc0802019b2: b3 09 d6 00  	add	s3, a2, a3
ffffffc0802019b6: 83 b5 0b 00  	ld	a1, 0(s7)
ffffffc0802019ba: 13 16 d5 03  	slli	a2, a0, 61
ffffffc0802019be: 7d 96	srai	a2, a2, 63

ffffffc0802019c0 <.LBB9_47>:
ffffffc0802019c0: 97 36 00 00  	auipc	a3, 3
ffffffc0802019c4: 93 86 86 fb  	addi	a3, a3, -72
ffffffc0802019c8: 33 7b d6 00  	and	s6, a2, a3
ffffffc0802019cc: 85 c9	beqz	a1, 0xffffffc0802019fc <.LBB9_47+0x3c>
ffffffc0802019ce: 03 bd 8b 00  	ld	s10, 8(s7)
ffffffc0802019d2: 63 f5 ac 03  	bgeu	s9, s10, 0xffffffc0802019fc <.LBB9_47+0x3c>
ffffffc0802019d6: 21 89	andi	a0, a0, 8
ffffffc0802019d8: 35 e5	bnez	a0, 0xffffffc080201a44 <.LBB9_47+0x84>
ffffffc0802019da: 83 c5 8b 03  	lbu	a1, 56(s7)
ffffffc0802019de: 0d 46	li	a2, 3
ffffffc0802019e0: 05 45	li	a0, 1
ffffffc0802019e2: 63 83 c5 00  	beq	a1, a2, 0xffffffc0802019e8 <.LBB9_47+0x28>
ffffffc0802019e6: 2e 85	mv	a0, a1
ffffffc0802019e8: 93 75 35 00  	andi	a1, a0, 3
ffffffc0802019ec: 33 05 9d 41  	sub	a0, s10, s9
ffffffc0802019f0: dd c1	beqz	a1, 0xffffffc080201a96 <.LBB9_47+0xd6>
ffffffc0802019f2: 05 46	li	a2, 1
ffffffc0802019f4: 63 94 c5 0a  	bne	a1, a2, 0xffffffc080201a9c <.LBB9_47+0xdc>
ffffffc0802019f8: 01 4d	li	s10, 0
ffffffc0802019fa: 75 a0	j	0xffffffc080201aa6 <.LBB9_47+0xe6>
ffffffc0802019fc: 03 bc 0b 02  	ld	s8, 32(s7)
ffffffc080201a00: 83 b4 8b 02  	ld	s1, 40(s7)
ffffffc080201a04: 62 85	mv	a0, s8
ffffffc080201a06: a6 85	mv	a1, s1
ffffffc080201a08: 52 86	mv	a2, s4
ffffffc080201a0a: da 86	mv	a3, s6
ffffffc080201a0c: 97 00 00 00  	auipc	ra, 0
ffffffc080201a10: e7 80 00 42  	jalr	1056(ra)
ffffffc080201a14: 85 4a	li	s5, 1
ffffffc080201a16: 19 e5	bnez	a0, 0xffffffc080201a24 <.LBB9_47+0x64>
ffffffc080201a18: 94 6c	ld	a3, 24(s1)
ffffffc080201a1a: 62 85	mv	a0, s8
ffffffc080201a1c: ce 85	mv	a1, s3
ffffffc080201a1e: 4a 86	mv	a2, s2
ffffffc080201a20: 82 96	jalr	a3
ffffffc080201a22: aa 8a	mv	s5, a0
ffffffc080201a24: 56 85	mv	a0, s5
ffffffc080201a26: ea 60	ld	ra, 152(sp)
ffffffc080201a28: 4a 64	ld	s0, 144(sp)
ffffffc080201a2a: aa 64	ld	s1, 136(sp)
ffffffc080201a2c: 0a 69	ld	s2, 128(sp)
ffffffc080201a2e: e6 79	ld	s3, 120(sp)
ffffffc080201a30: 46 7a	ld	s4, 112(sp)
ffffffc080201a32: a6 7a	ld	s5, 104(sp)
ffffffc080201a34: 06 7b	ld	s6, 96(sp)
ffffffc080201a36: e6 6b	ld	s7, 88(sp)
ffffffc080201a38: 46 6c	ld	s8, 80(sp)
ffffffc080201a3a: a6 6c	ld	s9, 72(sp)
ffffffc080201a3c: 06 6d	ld	s10, 64(sp)
ffffffc080201a3e: e2 7d	ld	s11, 56(sp)
ffffffc080201a40: 0d 61	addi	sp, sp, 160
ffffffc080201a42: 82 80	ret
ffffffc080201a44: 83 a4 4b 03  	lw	s1, 52(s7)
ffffffc080201a48: 13 05 00 03  	li	a0, 48
ffffffc080201a4c: 83 c5 8b 03  	lbu	a1, 56(s7)
ffffffc080201a50: 23 34 b4 f6  	sd	a1, -152(s0)
ffffffc080201a54: 03 bc 0b 02  	ld	s8, 32(s7)
ffffffc080201a58: 83 bd 8b 02  	ld	s11, 40(s7)
ffffffc080201a5c: 23 aa ab 02  	sw	a0, 52(s7)
ffffffc080201a60: 85 4a	li	s5, 1
ffffffc080201a62: 23 8c 5b 03  	sb	s5, 56(s7)
ffffffc080201a66: 62 85	mv	a0, s8
ffffffc080201a68: ee 85	mv	a1, s11
ffffffc080201a6a: 52 86	mv	a2, s4
ffffffc080201a6c: da 86	mv	a3, s6
ffffffc080201a6e: 97 00 00 00  	auipc	ra, 0
ffffffc080201a72: e7 80 e0 3b  	jalr	958(ra)
ffffffc080201a76: 5d f5	bnez	a0, 0xffffffc080201a24 <.LBB9_47+0x64>
ffffffc080201a78: 26 8a	mv	s4, s1
ffffffc080201a7a: 33 05 9d 41  	sub	a0, s10, s9
ffffffc080201a7e: 93 04 15 00  	addi	s1, a0, 1
ffffffc080201a82: fd 14	addi	s1, s1, -1
ffffffc080201a84: c9 c4	beqz	s1, 0xffffffc080201b0e <.LBB9_47+0x14e>
ffffffc080201a86: 03 b6 0d 02  	ld	a2, 32(s11)
ffffffc080201a8a: 93 05 00 03  	li	a1, 48
ffffffc080201a8e: 62 85	mv	a0, s8
ffffffc080201a90: 02 96	jalr	a2
ffffffc080201a92: 65 d9	beqz	a0, 0xffffffc080201a82 <.LBB9_47+0xc2>
ffffffc080201a94: 41 bf	j	0xffffffc080201a24 <.LBB9_47+0x64>
ffffffc080201a96: 2a 8d	mv	s10, a0
ffffffc080201a98: 2e 85	mv	a0, a1
ffffffc080201a9a: 31 a0	j	0xffffffc080201aa6 <.LBB9_47+0xe6>
ffffffc080201a9c: 93 05 15 00  	addi	a1, a0, 1
ffffffc080201aa0: 05 81	srli	a0, a0, 1
ffffffc080201aa2: 13 dd 15 00  	srli	s10, a1, 1
ffffffc080201aa6: 03 bc 0b 02  	ld	s8, 32(s7)
ffffffc080201aaa: 83 bc 8b 02  	ld	s9, 40(s7)
ffffffc080201aae: 83 ab 4b 03  	lw	s7, 52(s7)
ffffffc080201ab2: 93 04 15 00  	addi	s1, a0, 1
ffffffc080201ab6: fd 14	addi	s1, s1, -1
ffffffc080201ab8: 89 c8	beqz	s1, 0xffffffc080201aca <.LBB9_47+0x10a>
ffffffc080201aba: 03 b6 0c 02  	ld	a2, 32(s9)
ffffffc080201abe: 62 85	mv	a0, s8
ffffffc080201ac0: de 85	mv	a1, s7
ffffffc080201ac2: 02 96	jalr	a2
ffffffc080201ac4: 6d d9	beqz	a0, 0xffffffc080201ab6 <.LBB9_47+0xf6>
ffffffc080201ac6: 85 4a	li	s5, 1
ffffffc080201ac8: b1 bf	j	0xffffffc080201a24 <.LBB9_47+0x64>
ffffffc080201aca: 37 05 11 00  	lui	a0, 272
ffffffc080201ace: 85 4a	li	s5, 1
ffffffc080201ad0: e3 8a ab f4  	beq	s7, a0, 0xffffffc080201a24 <.LBB9_47+0x64>
ffffffc080201ad4: 62 85	mv	a0, s8
ffffffc080201ad6: e6 85	mv	a1, s9
ffffffc080201ad8: 52 86	mv	a2, s4
ffffffc080201ada: da 86	mv	a3, s6
ffffffc080201adc: 97 00 00 00  	auipc	ra, 0
ffffffc080201ae0: e7 80 00 35  	jalr	848(ra)
ffffffc080201ae4: 21 f1	bnez	a0, 0xffffffc080201a24 <.LBB9_47+0x64>
ffffffc080201ae6: 83 b6 8c 01  	ld	a3, 24(s9)
ffffffc080201aea: 62 85	mv	a0, s8
ffffffc080201aec: ce 85	mv	a1, s3
ffffffc080201aee: 4a 86	mv	a2, s2
ffffffc080201af0: 82 96	jalr	a3
ffffffc080201af2: 0d f9	bnez	a0, 0xffffffc080201a24 <.LBB9_47+0x64>
ffffffc080201af4: 81 44	li	s1, 0
ffffffc080201af6: 63 0b 9d 02  	beq	s10, s1, 0xffffffc080201b2c <.LBB9_47+0x16c>
ffffffc080201afa: 03 b6 0c 02  	ld	a2, 32(s9)
ffffffc080201afe: 85 04	addi	s1, s1, 1
ffffffc080201b00: 62 85	mv	a0, s8
ffffffc080201b02: de 85	mv	a1, s7
ffffffc080201b04: 02 96	jalr	a2
ffffffc080201b06: 65 d9	beqz	a0, 0xffffffc080201af6 <.LBB9_47+0x136>
ffffffc080201b08: 13 85 f4 ff  	addi	a0, s1, -1
ffffffc080201b0c: 0d a0	j	0xffffffc080201b2e <.LBB9_47+0x16e>
ffffffc080201b0e: 83 b6 8d 01  	ld	a3, 24(s11)
ffffffc080201b12: 62 85	mv	a0, s8
ffffffc080201b14: ce 85	mv	a1, s3
ffffffc080201b16: 4a 86	mv	a2, s2
ffffffc080201b18: 82 96	jalr	a3
ffffffc080201b1a: 09 f5	bnez	a0, 0xffffffc080201a24 <.LBB9_47+0x64>
ffffffc080201b1c: 81 4a	li	s5, 0
ffffffc080201b1e: 23 aa 4b 03  	sw	s4, 52(s7)
ffffffc080201b22: 03 35 84 f6  	ld	a0, -152(s0)
ffffffc080201b26: 23 8c ab 02  	sb	a0, 56(s7)
ffffffc080201b2a: ed bd	j	0xffffffc080201a24 <.LBB9_47+0x64>
ffffffc080201b2c: 6a 85	mv	a0, s10
ffffffc080201b2e: b3 3a a5 01  	sltu	s5, a0, s10
ffffffc080201b32: cd bd	j	0xffffffc080201a24 <.LBB9_47+0x64>

ffffffc080201b34 <core::fmt::num::imp::_$LT$impl$u20$core..fmt..Display$u20$for$u20$i32$GT$::fmt::h8ec2644a07ba279b>:
ffffffc080201b34: 41 11	addi	sp, sp, -16
ffffffc080201b36: 06 e4	sd	ra, 8(sp)
ffffffc080201b38: 22 e0	sd	s0, 0(sp)
ffffffc080201b3a: 00 08	addi	s0, sp, 16
ffffffc080201b3c: 08 41	lw	a0, 0(a0)
ffffffc080201b3e: 13 26 05 00  	slti	a2, a0, 0
ffffffc080201b42: 13 46 16 00  	xori	a2, a2, 1
ffffffc080201b46: 9b 56 f5 41  	sraiw	a3, a0, 31
ffffffc080201b4a: 35 8d	xor	a0, a0, a3
ffffffc080201b4c: 15 9d	subw	a0, a0, a3
ffffffc080201b4e: 02 15	slli	a0, a0, 32
ffffffc080201b50: 01 91	srli	a0, a0, 32
ffffffc080201b52: ae 86	mv	a3, a1
ffffffc080201b54: b2 85	mv	a1, a2
ffffffc080201b56: 36 86	mv	a2, a3
ffffffc080201b58: a2 60	ld	ra, 8(sp)
ffffffc080201b5a: 02 64	ld	s0, 0(sp)
ffffffc080201b5c: 41 01	addi	sp, sp, 16
ffffffc080201b5e: 17 03 00 00  	auipc	t1, 0
ffffffc080201b62: 67 00 a3 cc  	jr	-822(t1)

ffffffc080201b66 <core::fmt::num::imp::_$LT$impl$u20$core..fmt..Display$u20$for$u20$u32$GT$::fmt::h6a3c50fa003e5343>:
ffffffc080201b66: 41 11	addi	sp, sp, -16
ffffffc080201b68: 06 e4	sd	ra, 8(sp)
ffffffc080201b6a: 22 e0	sd	s0, 0(sp)
ffffffc080201b6c: 00 08	addi	s0, sp, 16
ffffffc080201b6e: 03 65 05 00  	lwu	a0, 0(a0)
ffffffc080201b72: 2e 86	mv	a2, a1
ffffffc080201b74: 85 45	li	a1, 1
ffffffc080201b76: a2 60	ld	ra, 8(sp)
ffffffc080201b78: 02 64	ld	s0, 0(sp)
ffffffc080201b7a: 41 01	addi	sp, sp, 16
ffffffc080201b7c: 17 03 00 00  	auipc	t1, 0
ffffffc080201b80: 67 00 c3 ca  	jr	-852(t1)

ffffffc080201b84 <core::fmt::num::imp::_$LT$impl$u20$core..fmt..Display$u20$for$u20$usize$GT$::fmt::h348bc1358fb0ba2d>:
ffffffc080201b84: 41 11	addi	sp, sp, -16
ffffffc080201b86: 06 e4	sd	ra, 8(sp)
ffffffc080201b88: 22 e0	sd	s0, 0(sp)
ffffffc080201b8a: 00 08	addi	s0, sp, 16
ffffffc080201b8c: 08 61	ld	a0, 0(a0)
ffffffc080201b8e: 2e 86	mv	a2, a1
ffffffc080201b90: 85 45	li	a1, 1
ffffffc080201b92: a2 60	ld	ra, 8(sp)
ffffffc080201b94: 02 64	ld	s0, 0(sp)
ffffffc080201b96: 41 01	addi	sp, sp, 16
ffffffc080201b98: 17 03 00 00  	auipc	t1, 0
ffffffc080201b9c: 67 00 03 c9  	jr	-880(t1)

ffffffc080201ba0 <core::slice::index::slice_start_index_len_fail::hfc3e7a9468c23c18>:
ffffffc080201ba0: 41 11	addi	sp, sp, -16
ffffffc080201ba2: 06 e4	sd	ra, 8(sp)
ffffffc080201ba4: 22 e0	sd	s0, 0(sp)
ffffffc080201ba6: 00 08	addi	s0, sp, 16
ffffffc080201ba8: 97 00 00 00  	auipc	ra, 0
ffffffc080201bac: e7 80 a0 00  	jalr	10(ra)
ffffffc080201bb0: 00 00	unimp	

ffffffc080201bb2 <core::slice::index::slice_start_index_len_fail_rt::h9ca40b0f1c1d8693>:
ffffffc080201bb2: 59 71	addi	sp, sp, -112
ffffffc080201bb4: 86 f4	sd	ra, 104(sp)
ffffffc080201bb6: a2 f0	sd	s0, 96(sp)
ffffffc080201bb8: 80 18	addi	s0, sp, 112
ffffffc080201bba: 23 38 a4 f8  	sd	a0, -112(s0)
ffffffc080201bbe: 23 3c b4 f8  	sd	a1, -104(s0)
ffffffc080201bc2: 13 05 04 f9  	addi	a0, s0, -112
ffffffc080201bc6: 23 38 a4 fc  	sd	a0, -48(s0)

ffffffc080201bca <.LBB14_1>:
ffffffc080201bca: 17 05 00 00  	auipc	a0, 0
ffffffc080201bce: 13 05 a5 fb  	addi	a0, a0, -70
ffffffc080201bd2: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc080201bd6: 93 05 84 f9  	addi	a1, s0, -104
ffffffc080201bda: 23 30 b4 fe  	sd	a1, -32(s0)
ffffffc080201bde: 23 34 a4 fe  	sd	a0, -24(s0)

ffffffc080201be2 <.LBB14_2>:
ffffffc080201be2: 17 25 00 00  	auipc	a0, 2
ffffffc080201be6: 13 05 65 6a  	addi	a0, a0, 1702
ffffffc080201bea: 23 30 a4 fa  	sd	a0, -96(s0)
ffffffc080201bee: 09 45	li	a0, 2
ffffffc080201bf0: 23 34 a4 fa  	sd	a0, -88(s0)
ffffffc080201bf4: 23 38 04 fa  	sd	zero, -80(s0)
ffffffc080201bf8: 93 05 04 fd  	addi	a1, s0, -48
ffffffc080201bfc: 23 30 b4 fc  	sd	a1, -64(s0)
ffffffc080201c00: 23 34 a4 fc  	sd	a0, -56(s0)

ffffffc080201c04 <.LBB14_3>:
ffffffc080201c04: 97 25 00 00  	auipc	a1, 2
ffffffc080201c08: 93 85 45 63  	addi	a1, a1, 1588
ffffffc080201c0c: 13 05 04 fa  	addi	a0, s0, -96
ffffffc080201c10: 97 00 00 00  	auipc	ra, 0
ffffffc080201c14: e7 80 20 75  	jalr	1874(ra)
ffffffc080201c18: 00 00	unimp	

ffffffc080201c1a <core::ops::function::FnOnce::call_once::h2b598354d344480a>:
ffffffc080201c1a: 41 11	addi	sp, sp, -16
ffffffc080201c1c: 06 e4	sd	ra, 8(sp)
ffffffc080201c1e: 22 e0	sd	s0, 0(sp)
ffffffc080201c20: 00 08	addi	s0, sp, 16
ffffffc080201c22: 08 61	ld	a0, 0(a0)
ffffffc080201c24: 01 a0	j	0xffffffc080201c24 <core::ops::function::FnOnce::call_once::h2b598354d344480a+0xa>

ffffffc080201c26 <core::fmt::write::h5f20ddc3cea1147d>:
ffffffc080201c26: 75 71	addi	sp, sp, -144
ffffffc080201c28: 06 e5	sd	ra, 136(sp)
ffffffc080201c2a: 22 e1	sd	s0, 128(sp)
ffffffc080201c2c: a6 fc	sd	s1, 120(sp)
ffffffc080201c2e: ca f8	sd	s2, 112(sp)
ffffffc080201c30: ce f4	sd	s3, 104(sp)
ffffffc080201c32: d2 f0	sd	s4, 96(sp)
ffffffc080201c34: d6 ec	sd	s5, 88(sp)
ffffffc080201c36: da e8	sd	s6, 80(sp)
ffffffc080201c38: de e4	sd	s7, 72(sp)
ffffffc080201c3a: 00 09	addi	s0, sp, 144
ffffffc080201c3c: b2 89	mv	s3, a2
ffffffc080201c3e: 05 46	li	a2, 1
ffffffc080201c40: 16 16	slli	a2, a2, 37
ffffffc080201c42: 23 34 c4 fa  	sd	a2, -88(s0)
ffffffc080201c46: 0d 46	li	a2, 3
ffffffc080201c48: 23 08 c4 fa  	sb	a2, -80(s0)
ffffffc080201c4c: 03 b6 09 01  	ld	a2, 16(s3)
ffffffc080201c50: 23 3c 04 f6  	sd	zero, -136(s0)
ffffffc080201c54: 23 34 04 f8  	sd	zero, -120(s0)
ffffffc080201c58: 23 3c a4 f8  	sd	a0, -104(s0)
ffffffc080201c5c: 23 30 b4 fa  	sd	a1, -96(s0)
ffffffc080201c60: 79 ce	beqz	a2, 0xffffffc080201d3e <.LBB16_32+0xb2>
ffffffc080201c62: 03 b5 89 01  	ld	a0, 24(s3)
ffffffc080201c66: 63 08 05 12  	beqz	a0, 0xffffffc080201d96 <.LBB16_32+0x10a>
ffffffc080201c6a: 83 b5 09 00  	ld	a1, 0(s3)
ffffffc080201c6e: 93 06 f5 ff  	addi	a3, a0, -1
ffffffc080201c72: 8e 06	slli	a3, a3, 3
ffffffc080201c74: 8d 82	srli	a3, a3, 3
ffffffc080201c76: 13 89 16 00  	addi	s2, a3, 1
ffffffc080201c7a: 93 8a 85 00  	addi	s5, a1, 8
ffffffc080201c7e: 93 05 80 03  	li	a1, 56
ffffffc080201c82: 33 0a b5 02  	mul	s4, a0, a1
ffffffc080201c86: 93 04 86 01  	addi	s1, a2, 24
ffffffc080201c8a: 05 4b	li	s6, 1

ffffffc080201c8c <.LBB16_32>:
ffffffc080201c8c: 97 0b 00 00  	auipc	s7, 0
ffffffc080201c90: 93 8b eb f8  	addi	s7, s7, -114
ffffffc080201c94: 03 b6 0a 00  	ld	a2, 0(s5)
ffffffc080201c98: 19 ca	beqz	a2, 0xffffffc080201cae <.LBB16_32+0x22>
ffffffc080201c9a: 83 36 04 fa  	ld	a3, -96(s0)
ffffffc080201c9e: 03 35 84 f9  	ld	a0, -104(s0)
ffffffc080201ca2: 83 b5 8a ff  	ld	a1, -8(s5)
ffffffc080201ca6: 94 6e	ld	a3, 24(a3)
ffffffc080201ca8: 82 96	jalr	a3
ffffffc080201caa: 63 10 05 12  	bnez	a0, 0xffffffc080201dca <.LBB16_32+0x13e>
ffffffc080201cae: 88 48	lw	a0, 16(s1)
ffffffc080201cb0: 23 26 a4 fa  	sw	a0, -84(s0)
ffffffc080201cb4: 03 85 84 01  	lb	a0, 24(s1)
ffffffc080201cb8: 23 08 a4 fa  	sb	a0, -80(s0)
ffffffc080201cbc: cc 48	lw	a1, 20(s1)
ffffffc080201cbe: 03 b5 09 02  	ld	a0, 32(s3)
ffffffc080201cc2: 23 24 b4 fa  	sw	a1, -88(s0)
ffffffc080201cc6: 94 60	ld	a3, 0(s1)
ffffffc080201cc8: 8c 64	ld	a1, 8(s1)
ffffffc080201cca: 89 ce	beqz	a3, 0xffffffc080201ce4 <.LBB16_32+0x58>
ffffffc080201ccc: 01 46	li	a2, 0
ffffffc080201cce: 63 9c 66 01  	bne	a3, s6, 0xffffffc080201ce6 <.LBB16_32+0x5a>
ffffffc080201cd2: 92 05	slli	a1, a1, 4
ffffffc080201cd4: aa 95	add	a1, a1, a0
ffffffc080201cd6: 90 65	ld	a2, 8(a1)
ffffffc080201cd8: 63 04 76 01  	beq	a2, s7, 0xffffffc080201ce0 <.LBB16_32+0x54>
ffffffc080201cdc: 01 46	li	a2, 0
ffffffc080201cde: 21 a0	j	0xffffffc080201ce6 <.LBB16_32+0x5a>
ffffffc080201ce0: 8c 61	ld	a1, 0(a1)
ffffffc080201ce2: 8c 61	ld	a1, 0(a1)
ffffffc080201ce4: 05 46	li	a2, 1
ffffffc080201ce6: 23 3c c4 f6  	sd	a2, -136(s0)
ffffffc080201cea: 23 30 b4 f8  	sd	a1, -128(s0)
ffffffc080201cee: 83 b6 04 ff  	ld	a3, -16(s1)
ffffffc080201cf2: 83 b5 84 ff  	ld	a1, -8(s1)
ffffffc080201cf6: 89 ce	beqz	a3, 0xffffffc080201d10 <.LBB16_32+0x84>
ffffffc080201cf8: 01 46	li	a2, 0
ffffffc080201cfa: 63 9c 66 01  	bne	a3, s6, 0xffffffc080201d12 <.LBB16_32+0x86>
ffffffc080201cfe: 92 05	slli	a1, a1, 4
ffffffc080201d00: aa 95	add	a1, a1, a0
ffffffc080201d02: 90 65	ld	a2, 8(a1)
ffffffc080201d04: 63 04 76 01  	beq	a2, s7, 0xffffffc080201d0c <.LBB16_32+0x80>
ffffffc080201d08: 01 46	li	a2, 0
ffffffc080201d0a: 21 a0	j	0xffffffc080201d12 <.LBB16_32+0x86>
ffffffc080201d0c: 8c 61	ld	a1, 0(a1)
ffffffc080201d0e: 8c 61	ld	a1, 0(a1)
ffffffc080201d10: 05 46	li	a2, 1
ffffffc080201d12: 23 34 c4 f8  	sd	a2, -120(s0)
ffffffc080201d16: 23 38 b4 f8  	sd	a1, -112(s0)
ffffffc080201d1a: 83 b5 84 fe  	ld	a1, -24(s1)
ffffffc080201d1e: 92 05	slli	a1, a1, 4
ffffffc080201d20: 2e 95	add	a0, a0, a1
ffffffc080201d22: 10 65	ld	a2, 8(a0)
ffffffc080201d24: 08 61	ld	a0, 0(a0)
ffffffc080201d26: 93 05 84 f7  	addi	a1, s0, -136
ffffffc080201d2a: 02 96	jalr	a2
ffffffc080201d2c: 59 ed	bnez	a0, 0xffffffc080201dca <.LBB16_32+0x13e>
ffffffc080201d2e: c1 0a	addi	s5, s5, 16
ffffffc080201d30: 13 0a 8a fc  	addi	s4, s4, -56
ffffffc080201d34: 93 84 84 03  	addi	s1, s1, 56
ffffffc080201d38: e3 1e 0a f4  	bnez	s4, 0xffffffc080201c94 <.LBB16_32+0x8>
ffffffc080201d3c: b1 a8	j	0xffffffc080201d98 <.LBB16_32+0x10c>
ffffffc080201d3e: 03 b5 89 02  	ld	a0, 40(s3)
ffffffc080201d42: 25 c1	beqz	a0, 0xffffffc080201da2 <.LBB16_32+0x116>
ffffffc080201d44: 83 b5 09 02  	ld	a1, 32(s3)
ffffffc080201d48: 03 b6 09 00  	ld	a2, 0(s3)
ffffffc080201d4c: 93 06 f5 ff  	addi	a3, a0, -1
ffffffc080201d50: 92 06	slli	a3, a3, 4
ffffffc080201d52: 91 82	srli	a3, a3, 4
ffffffc080201d54: 13 89 16 00  	addi	s2, a3, 1
ffffffc080201d58: 13 0a 86 00  	addi	s4, a2, 8
ffffffc080201d5c: 93 84 85 00  	addi	s1, a1, 8
ffffffc080201d60: 93 1a 45 00  	slli	s5, a0, 4
ffffffc080201d64: 03 36 0a 00  	ld	a2, 0(s4)
ffffffc080201d68: 11 ca	beqz	a2, 0xffffffc080201d7c <.LBB16_32+0xf0>
ffffffc080201d6a: 83 36 04 fa  	ld	a3, -96(s0)
ffffffc080201d6e: 03 35 84 f9  	ld	a0, -104(s0)
ffffffc080201d72: 83 35 8a ff  	ld	a1, -8(s4)
ffffffc080201d76: 94 6e	ld	a3, 24(a3)
ffffffc080201d78: 82 96	jalr	a3
ffffffc080201d7a: 21 e9	bnez	a0, 0xffffffc080201dca <.LBB16_32+0x13e>
ffffffc080201d7c: 90 60	ld	a2, 0(s1)
ffffffc080201d7e: 03 b5 84 ff  	ld	a0, -8(s1)
ffffffc080201d82: 93 05 84 f7  	addi	a1, s0, -136
ffffffc080201d86: 02 96	jalr	a2
ffffffc080201d88: 29 e1	bnez	a0, 0xffffffc080201dca <.LBB16_32+0x13e>
ffffffc080201d8a: 41 0a	addi	s4, s4, 16
ffffffc080201d8c: c1 1a	addi	s5, s5, -16
ffffffc080201d8e: c1 04	addi	s1, s1, 16
ffffffc080201d90: e3 9a 0a fc  	bnez	s5, 0xffffffc080201d64 <.LBB16_32+0xd8>
ffffffc080201d94: 11 a0	j	0xffffffc080201d98 <.LBB16_32+0x10c>
ffffffc080201d96: 01 49	li	s2, 0
ffffffc080201d98: 03 b5 89 00  	ld	a0, 8(s3)
ffffffc080201d9c: 63 68 a9 00  	bltu	s2, a0, 0xffffffc080201dac <.LBB16_32+0x120>
ffffffc080201da0: 3d a0	j	0xffffffc080201dce <.LBB16_32+0x142>
ffffffc080201da2: 01 49	li	s2, 0
ffffffc080201da4: 03 b5 89 00  	ld	a0, 8(s3)
ffffffc080201da8: 63 73 a9 02  	bgeu	s2, a0, 0xffffffc080201dce <.LBB16_32+0x142>
ffffffc080201dac: 03 b5 09 00  	ld	a0, 0(s3)
ffffffc080201db0: 93 15 49 00  	slli	a1, s2, 4
ffffffc080201db4: 33 06 b5 00  	add	a2, a0, a1
ffffffc080201db8: 83 36 04 fa  	ld	a3, -96(s0)
ffffffc080201dbc: 03 35 84 f9  	ld	a0, -104(s0)
ffffffc080201dc0: 0c 62	ld	a1, 0(a2)
ffffffc080201dc2: 10 66	ld	a2, 8(a2)
ffffffc080201dc4: 94 6e	ld	a3, 24(a3)
ffffffc080201dc6: 82 96	jalr	a3
ffffffc080201dc8: 19 c1	beqz	a0, 0xffffffc080201dce <.LBB16_32+0x142>
ffffffc080201dca: 05 45	li	a0, 1
ffffffc080201dcc: 11 a0	j	0xffffffc080201dd0 <.LBB16_32+0x144>
ffffffc080201dce: 01 45	li	a0, 0
ffffffc080201dd0: aa 60	ld	ra, 136(sp)
ffffffc080201dd2: 0a 64	ld	s0, 128(sp)
ffffffc080201dd4: e6 74	ld	s1, 120(sp)
ffffffc080201dd6: 46 79	ld	s2, 112(sp)
ffffffc080201dd8: a6 79	ld	s3, 104(sp)
ffffffc080201dda: 06 7a	ld	s4, 96(sp)
ffffffc080201ddc: e6 6a	ld	s5, 88(sp)
ffffffc080201dde: 46 6b	ld	s6, 80(sp)
ffffffc080201de0: a6 6b	ld	s7, 72(sp)
ffffffc080201de2: 49 61	addi	sp, sp, 144
ffffffc080201de4: 82 80	ret

ffffffc080201de6 <_$LT$core..fmt..Arguments$u20$as$u20$core..fmt..Display$GT$::fmt::hbc49178a34fae159>:
ffffffc080201de6: 39 71	addi	sp, sp, -64
ffffffc080201de8: 06 fc	sd	ra, 56(sp)
ffffffc080201dea: 22 f8	sd	s0, 48(sp)
ffffffc080201dec: 80 00	addi	s0, sp, 64
ffffffc080201dee: 10 75	ld	a2, 40(a0)
ffffffc080201df0: 18 71	ld	a4, 32(a0)
ffffffc080201df2: 1c 6d	ld	a5, 24(a0)
ffffffc080201df4: 23 34 c4 fe  	sd	a2, -24(s0)
ffffffc080201df8: 94 71	ld	a3, 32(a1)
ffffffc080201dfa: 23 30 e4 fe  	sd	a4, -32(s0)
ffffffc080201dfe: 23 3c f4 fc  	sd	a5, -40(s0)
ffffffc080201e02: 10 69	ld	a2, 16(a0)
ffffffc080201e04: 18 65	ld	a4, 8(a0)
ffffffc080201e06: 08 61	ld	a0, 0(a0)
ffffffc080201e08: 8c 75	ld	a1, 40(a1)
ffffffc080201e0a: 23 38 c4 fc  	sd	a2, -48(s0)
ffffffc080201e0e: 23 34 e4 fc  	sd	a4, -56(s0)
ffffffc080201e12: 23 30 a4 fc  	sd	a0, -64(s0)
ffffffc080201e16: 13 06 04 fc  	addi	a2, s0, -64
ffffffc080201e1a: 36 85	mv	a0, a3
ffffffc080201e1c: 97 00 00 00  	auipc	ra, 0
ffffffc080201e20: e7 80 a0 e0  	jalr	-502(ra)
ffffffc080201e24: e2 70	ld	ra, 56(sp)
ffffffc080201e26: 42 74	ld	s0, 48(sp)
ffffffc080201e28: 21 61	addi	sp, sp, 64
ffffffc080201e2a: 82 80	ret

ffffffc080201e2c <core::fmt::Formatter::pad_integral::write_prefix::h22b9269c3da895e1>:
ffffffc080201e2c: 79 71	addi	sp, sp, -48
ffffffc080201e2e: 06 f4	sd	ra, 40(sp)
ffffffc080201e30: 22 f0	sd	s0, 32(sp)
ffffffc080201e32: 26 ec	sd	s1, 24(sp)
ffffffc080201e34: 4a e8	sd	s2, 16(sp)
ffffffc080201e36: 4e e4	sd	s3, 8(sp)
ffffffc080201e38: 00 18	addi	s0, sp, 48
ffffffc080201e3a: 1b 07 06 00  	sext.w	a4, a2
ffffffc080201e3e: b7 07 11 00  	lui	a5, 272
ffffffc080201e42: b6 84	mv	s1, a3
ffffffc080201e44: ae 89	mv	s3, a1
ffffffc080201e46: 2a 89	mv	s2, a0
ffffffc080201e48: 63 0a f7 00  	beq	a4, a5, 0xffffffc080201e5c <core::fmt::Formatter::pad_integral::write_prefix::h22b9269c3da895e1+0x30>
ffffffc080201e4c: 83 b6 09 02  	ld	a3, 32(s3)
ffffffc080201e50: 4a 85	mv	a0, s2
ffffffc080201e52: b2 85	mv	a1, a2
ffffffc080201e54: 82 96	jalr	a3
ffffffc080201e56: aa 85	mv	a1, a0
ffffffc080201e58: 05 45	li	a0, 1
ffffffc080201e5a: 99 ed	bnez	a1, 0xffffffc080201e78 <core::fmt::Formatter::pad_integral::write_prefix::h22b9269c3da895e1+0x4c>
ffffffc080201e5c: 89 cc	beqz	s1, 0xffffffc080201e76 <core::fmt::Formatter::pad_integral::write_prefix::h22b9269c3da895e1+0x4a>
ffffffc080201e5e: 83 b7 89 01  	ld	a5, 24(s3)
ffffffc080201e62: 4a 85	mv	a0, s2
ffffffc080201e64: a6 85	mv	a1, s1
ffffffc080201e66: 01 46	li	a2, 0
ffffffc080201e68: a2 70	ld	ra, 40(sp)
ffffffc080201e6a: 02 74	ld	s0, 32(sp)
ffffffc080201e6c: e2 64	ld	s1, 24(sp)
ffffffc080201e6e: 42 69	ld	s2, 16(sp)
ffffffc080201e70: a2 69	ld	s3, 8(sp)
ffffffc080201e72: 45 61	addi	sp, sp, 48
ffffffc080201e74: 82 87	jr	a5
ffffffc080201e76: 01 45	li	a0, 0
ffffffc080201e78: a2 70	ld	ra, 40(sp)
ffffffc080201e7a: 02 74	ld	s0, 32(sp)
ffffffc080201e7c: e2 64	ld	s1, 24(sp)
ffffffc080201e7e: 42 69	ld	s2, 16(sp)
ffffffc080201e80: a2 69	ld	s3, 8(sp)
ffffffc080201e82: 45 61	addi	sp, sp, 48
ffffffc080201e84: 82 80	ret

ffffffc080201e86 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3>:
ffffffc080201e86: 5d 71	addi	sp, sp, -80
ffffffc080201e88: 86 e4	sd	ra, 72(sp)
ffffffc080201e8a: a2 e0	sd	s0, 64(sp)
ffffffc080201e8c: 26 fc	sd	s1, 56(sp)
ffffffc080201e8e: 4a f8	sd	s2, 48(sp)
ffffffc080201e90: 4e f4	sd	s3, 40(sp)
ffffffc080201e92: 52 f0	sd	s4, 32(sp)
ffffffc080201e94: 56 ec	sd	s5, 24(sp)
ffffffc080201e96: 5a e8	sd	s6, 16(sp)
ffffffc080201e98: 5e e4	sd	s7, 8(sp)
ffffffc080201e9a: 62 e0	sd	s8, 0(sp)
ffffffc080201e9c: 80 08	addi	s0, sp, 80
ffffffc080201e9e: 83 32 05 00  	ld	t0, 0(a0)
ffffffc080201ea2: 14 69	ld	a3, 16(a0)
ffffffc080201ea4: 13 87 f2 ff  	addi	a4, t0, -1
ffffffc080201ea8: 33 37 e0 00  	snez	a4, a4
ffffffc080201eac: 93 87 f6 ff  	addi	a5, a3, -1
ffffffc080201eb0: b3 37 f0 00  	snez	a5, a5
ffffffc080201eb4: 7d 8f	and	a4, a4, a5
ffffffc080201eb6: b2 89	mv	s3, a2
ffffffc080201eb8: 2e 89	mv	s2, a1
ffffffc080201eba: 63 18 07 1a  	bnez	a4, 0xffffffc08020206a <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1e4>
ffffffc080201ebe: 85 45	li	a1, 1
ffffffc080201ec0: 63 9a b6 10  	bne	a3, a1, 0xffffffc080201fd4 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc080201ec4: 10 6d	ld	a2, 24(a0)
ffffffc080201ec6: 81 45	li	a1, 0
ffffffc080201ec8: b3 03 39 01  	add	t2, s2, s3
ffffffc080201ecc: 93 07 16 00  	addi	a5, a2, 1
ffffffc080201ed0: 37 03 11 00  	lui	t1, 272
ffffffc080201ed4: 13 08 f0 0d  	li	a6, 223
ffffffc080201ed8: 93 08 00 0f  	li	a7, 240
ffffffc080201edc: 4a 86	mv	a2, s2
ffffffc080201ede: 01 a8	j	0xffffffc080201eee <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x68>
ffffffc080201ee0: 93 04 16 00  	addi	s1, a2, 1
ffffffc080201ee4: 91 8d	sub	a1, a1, a2
ffffffc080201ee6: a6 95	add	a1, a1, s1
ffffffc080201ee8: 26 86	mv	a2, s1
ffffffc080201eea: 63 85 66 0e  	beq	a3, t1, 0xffffffc080201fd4 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc080201eee: fd 17	addi	a5, a5, -1
ffffffc080201ef0: bd c7	beqz	a5, 0xffffffc080201f5e <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0xd8>
ffffffc080201ef2: 63 01 76 0e  	beq	a2, t2, 0xffffffc080201fd4 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc080201ef6: 03 07 06 00  	lb	a4, 0(a2)
ffffffc080201efa: 93 76 f7 0f  	andi	a3, a4, 255
ffffffc080201efe: e3 51 07 fe  	bgez	a4, 0xffffffc080201ee0 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x5a>
ffffffc080201f02: 03 47 16 00  	lbu	a4, 1(a2)
ffffffc080201f06: 93 fe f6 01  	andi	t4, a3, 31
ffffffc080201f0a: 13 77 f7 03  	andi	a4, a4, 63
ffffffc080201f0e: 63 7b d8 02  	bgeu	a6, a3, 0xffffffc080201f44 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0xbe>
ffffffc080201f12: 83 44 26 00  	lbu	s1, 2(a2)
ffffffc080201f16: 1a 07	slli	a4, a4, 6
ffffffc080201f18: 93 f4 f4 03  	andi	s1, s1, 63
ffffffc080201f1c: 33 6e 97 00  	or	t3, a4, s1
ffffffc080201f20: 63 e8 16 03  	bltu	a3, a7, 0xffffffc080201f50 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0xca>
ffffffc080201f24: 83 46 36 00  	lbu	a3, 3(a2)
ffffffc080201f28: 13 97 de 03  	slli	a4, t4, 61
ffffffc080201f2c: 2d 93	srli	a4, a4, 43
ffffffc080201f2e: 93 14 6e 00  	slli	s1, t3, 6
ffffffc080201f32: 93 f6 f6 03  	andi	a3, a3, 63
ffffffc080201f36: c5 8e	or	a3, a3, s1
ffffffc080201f38: d9 8e	or	a3, a3, a4
ffffffc080201f3a: 63 8d 66 08  	beq	a3, t1, 0xffffffc080201fd4 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc080201f3e: 93 04 46 00  	addi	s1, a2, 4
ffffffc080201f42: 4d b7	j	0xffffffc080201ee4 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x5e>
ffffffc080201f44: 93 04 26 00  	addi	s1, a2, 2
ffffffc080201f48: 93 96 6e 00  	slli	a3, t4, 6
ffffffc080201f4c: d9 8e	or	a3, a3, a4
ffffffc080201f4e: 59 bf	j	0xffffffc080201ee4 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x5e>
ffffffc080201f50: 93 04 36 00  	addi	s1, a2, 3
ffffffc080201f54: 93 96 ce 00  	slli	a3, t4, 12
ffffffc080201f58: b3 66 de 00  	or	a3, t3, a3
ffffffc080201f5c: 61 b7	j	0xffffffc080201ee4 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x5e>
ffffffc080201f5e: 63 0b 76 06  	beq	a2, t2, 0xffffffc080201fd4 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc080201f62: 83 06 06 00  	lb	a3, 0(a2)
ffffffc080201f66: 63 d3 06 04  	bgez	a3, 0xffffffc080201fac <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x126>
ffffffc080201f6a: 93 f6 f6 0f  	andi	a3, a3, 255
ffffffc080201f6e: 13 07 00 0e  	li	a4, 224
ffffffc080201f72: 63 ed e6 02  	bltu	a3, a4, 0xffffffc080201fac <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x126>
ffffffc080201f76: 13 07 00 0f  	li	a4, 240
ffffffc080201f7a: 63 e9 e6 02  	bltu	a3, a4, 0xffffffc080201fac <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x126>
ffffffc080201f7e: 03 47 16 00  	lbu	a4, 1(a2)
ffffffc080201f82: 83 47 26 00  	lbu	a5, 2(a2)
ffffffc080201f86: 13 77 f7 03  	andi	a4, a4, 63
ffffffc080201f8a: 93 f7 f7 03  	andi	a5, a5, 63
ffffffc080201f8e: 03 46 36 00  	lbu	a2, 3(a2)
ffffffc080201f92: f6 16	slli	a3, a3, 61
ffffffc080201f94: ad 92	srli	a3, a3, 43
ffffffc080201f96: 32 07	slli	a4, a4, 12
ffffffc080201f98: 9a 07	slli	a5, a5, 6
ffffffc080201f9a: 5d 8f	or	a4, a4, a5
ffffffc080201f9c: 13 76 f6 03  	andi	a2, a2, 63
ffffffc080201fa0: 59 8e	or	a2, a2, a4
ffffffc080201fa2: 55 8e	or	a2, a2, a3
ffffffc080201fa4: b7 06 11 00  	lui	a3, 272
ffffffc080201fa8: 63 06 d6 02  	beq	a2, a3, 0xffffffc080201fd4 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc080201fac: 85 c1	beqz	a1, 0xffffffc080201fcc <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x146>
ffffffc080201fae: 63 fd 35 01  	bgeu	a1, s3, 0xffffffc080201fc8 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x142>
ffffffc080201fb2: 33 06 b9 00  	add	a2, s2, a1
ffffffc080201fb6: 03 06 06 00  	lb	a2, 0(a2)
ffffffc080201fba: 93 06 00 fc  	li	a3, -64
ffffffc080201fbe: 63 57 d6 00  	bge	a2, a3, 0xffffffc080201fcc <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x146>
ffffffc080201fc2: 01 46	li	a2, 0
ffffffc080201fc4: 11 e6	bnez	a2, 0xffffffc080201fd0 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14a>
ffffffc080201fc6: 39 a0	j	0xffffffc080201fd4 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc080201fc8: e3 9d 35 ff  	bne	a1, s3, 0xffffffc080201fc2 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x13c>
ffffffc080201fcc: 4a 86	mv	a2, s2
ffffffc080201fce: 19 c2	beqz	a2, 0xffffffc080201fd4 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc080201fd0: ae 89	mv	s3, a1
ffffffc080201fd2: 32 89	mv	s2, a2
ffffffc080201fd4: 63 8b 02 08  	beqz	t0, 0xffffffc08020206a <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1e4>
ffffffc080201fd8: 03 38 85 00  	ld	a6, 8(a0)
ffffffc080201fdc: 93 05 00 02  	li	a1, 32
ffffffc080201fe0: 63 f2 b9 02  	bgeu	s3, a1, 0xffffffc080202004 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x17e>
ffffffc080201fe4: 81 4f	li	t6, 0
ffffffc080201fe6: 63 80 09 06  	beqz	s3, 0xffffffc080202046 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1c0>
ffffffc080201fea: ce 85	mv	a1, s3
ffffffc080201fec: ca 86	mv	a3, s2
ffffffc080201fee: 03 86 06 00  	lb	a2, 0(a3)
ffffffc080201ff2: 85 06	addi	a3, a3, 1
ffffffc080201ff4: 13 26 06 fc  	slti	a2, a2, -64
ffffffc080201ff8: 13 46 16 00  	xori	a2, a2, 1
ffffffc080201ffc: fd 15	addi	a1, a1, -1
ffffffc080201ffe: b2 9f	add	t6, t6, a2
ffffffc080202000: fd f5	bnez	a1, 0xffffffc080201fee <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x168>
ffffffc080202002: 91 a0	j	0xffffffc080202046 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1c0>
ffffffc080202004: 93 05 79 00  	addi	a1, s2, 7
ffffffc080202008: 93 f7 85 ff  	andi	a5, a1, -8
ffffffc08020200c: 33 87 27 41  	sub	a4, a5, s2
ffffffc080202010: 63 ee e9 00  	bltu	s3, a4, 0xffffffc08020202c <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1a6>
ffffffc080202014: b3 88 e9 40  	sub	a7, s3, a4
ffffffc080202018: 13 d3 38 00  	srli	t1, a7, 3
ffffffc08020201c: 93 35 13 00  	seqz	a1, t1
ffffffc080202020: 13 36 97 00  	sltiu	a2, a4, 9
ffffffc080202024: 13 46 16 00  	xori	a2, a2, 1
ffffffc080202028: d1 8d	or	a1, a1, a2
ffffffc08020202a: e9 c5	beqz	a1, 0xffffffc0802020f4 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x26e>
ffffffc08020202c: 81 4f	li	t6, 0
ffffffc08020202e: ce 85	mv	a1, s3
ffffffc080202030: ca 86	mv	a3, s2
ffffffc080202032: 03 87 06 00  	lb	a4, 0(a3)
ffffffc080202036: 85 06	addi	a3, a3, 1
ffffffc080202038: 13 27 07 fc  	slti	a4, a4, -64
ffffffc08020203c: 13 47 17 00  	xori	a4, a4, 1
ffffffc080202040: fd 15	addi	a1, a1, -1
ffffffc080202042: ba 9f	add	t6, t6, a4
ffffffc080202044: fd f5	bnez	a1, 0xffffffc080202032 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1ac>
ffffffc080202046: 63 f2 0f 03  	bgeu	t6, a6, 0xffffffc08020206a <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1e4>
ffffffc08020204a: 83 45 85 03  	lbu	a1, 56(a0)
ffffffc08020204e: 0d 46	li	a2, 3
ffffffc080202050: 81 46	li	a3, 0
ffffffc080202052: 63 83 c5 00  	beq	a1, a2, 0xffffffc080202058 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1d2>
ffffffc080202056: ae 86	mv	a3, a1
ffffffc080202058: 8d 8a	andi	a3, a3, 3
ffffffc08020205a: b3 05 f8 41  	sub	a1, a6, t6
ffffffc08020205e: 9d c6	beqz	a3, 0xffffffc08020208c <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x206>
ffffffc080202060: 05 46	li	a2, 1
ffffffc080202062: 63 98 c6 02  	bne	a3, a2, 0xffffffc080202092 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x20c>
ffffffc080202066: 01 4b	li	s6, 0
ffffffc080202068: 15 a8	j	0xffffffc08020209c <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x216>
ffffffc08020206a: 0c 75	ld	a1, 40(a0)
ffffffc08020206c: 08 71	ld	a0, 32(a0)
ffffffc08020206e: 9c 6d	ld	a5, 24(a1)
ffffffc080202070: ca 85	mv	a1, s2
ffffffc080202072: 4e 86	mv	a2, s3
ffffffc080202074: a6 60	ld	ra, 72(sp)
ffffffc080202076: 06 64	ld	s0, 64(sp)
ffffffc080202078: e2 74	ld	s1, 56(sp)
ffffffc08020207a: 42 79	ld	s2, 48(sp)
ffffffc08020207c: a2 79	ld	s3, 40(sp)
ffffffc08020207e: 02 7a	ld	s4, 32(sp)
ffffffc080202080: e2 6a	ld	s5, 24(sp)
ffffffc080202082: 42 6b	ld	s6, 16(sp)
ffffffc080202084: a2 6b	ld	s7, 8(sp)
ffffffc080202086: 02 6c	ld	s8, 0(sp)
ffffffc080202088: 61 61	addi	sp, sp, 80
ffffffc08020208a: 82 87	jr	a5
ffffffc08020208c: 2e 8b	mv	s6, a1
ffffffc08020208e: b6 85	mv	a1, a3
ffffffc080202090: 31 a0	j	0xffffffc08020209c <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x216>
ffffffc080202092: 13 86 15 00  	addi	a2, a1, 1
ffffffc080202096: 85 81	srli	a1, a1, 1
ffffffc080202098: 13 5b 16 00  	srli	s6, a2, 1
ffffffc08020209c: 03 3a 05 02  	ld	s4, 32(a0)
ffffffc0802020a0: 83 3b 85 02  	ld	s7, 40(a0)
ffffffc0802020a4: 03 2c 45 03  	lw	s8, 52(a0)
ffffffc0802020a8: 93 84 15 00  	addi	s1, a1, 1
ffffffc0802020ac: fd 14	addi	s1, s1, -1
ffffffc0802020ae: 89 c8	beqz	s1, 0xffffffc0802020c0 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x23a>
ffffffc0802020b0: 03 b6 0b 02  	ld	a2, 32(s7)
ffffffc0802020b4: 52 85	mv	a0, s4
ffffffc0802020b6: e2 85	mv	a1, s8
ffffffc0802020b8: 02 96	jalr	a2
ffffffc0802020ba: 6d d9	beqz	a0, 0xffffffc0802020ac <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x226>
ffffffc0802020bc: 85 4a	li	s5, 1
ffffffc0802020be: 61 a2	j	0xffffffc080202246 <.LBB19_77+0x104>
ffffffc0802020c0: 37 05 11 00  	lui	a0, 272
ffffffc0802020c4: 85 4a	li	s5, 1
ffffffc0802020c6: 63 00 ac 18  	beq	s8, a0, 0xffffffc080202246 <.LBB19_77+0x104>
ffffffc0802020ca: 83 b6 8b 01  	ld	a3, 24(s7)
ffffffc0802020ce: 52 85	mv	a0, s4
ffffffc0802020d0: ca 85	mv	a1, s2
ffffffc0802020d2: 4e 86	mv	a2, s3
ffffffc0802020d4: 82 96	jalr	a3
ffffffc0802020d6: 63 18 05 16  	bnez	a0, 0xffffffc080202246 <.LBB19_77+0x104>
ffffffc0802020da: 81 44	li	s1, 0
ffffffc0802020dc: 63 02 9b 16  	beq	s6, s1, 0xffffffc080202240 <.LBB19_77+0xfe>
ffffffc0802020e0: 03 b6 0b 02  	ld	a2, 32(s7)
ffffffc0802020e4: 85 04	addi	s1, s1, 1
ffffffc0802020e6: 52 85	mv	a0, s4
ffffffc0802020e8: e2 85	mv	a1, s8
ffffffc0802020ea: 02 96	jalr	a2
ffffffc0802020ec: 65 d9	beqz	a0, 0xffffffc0802020dc <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x256>
ffffffc0802020ee: 13 85 f4 ff  	addi	a0, s1, -1
ffffffc0802020f2: 81 aa	j	0xffffffc080202242 <.LBB19_77+0x100>
ffffffc0802020f4: 13 f6 78 00  	andi	a2, a7, 7
ffffffc0802020f8: 81 45	li	a1, 0
ffffffc0802020fa: 11 cf	beqz	a4, 0xffffffc080202116 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x290>
ffffffc0802020fc: b3 07 f9 40  	sub	a5, s2, a5
ffffffc080202100: ca 84	mv	s1, s2
ffffffc080202102: 83 86 04 00  	lb	a3, 0(s1)
ffffffc080202106: 85 04	addi	s1, s1, 1
ffffffc080202108: 93 a6 06 fc  	slti	a3, a3, -64
ffffffc08020210c: 93 c6 16 00  	xori	a3, a3, 1
ffffffc080202110: 85 07	addi	a5, a5, 1
ffffffc080202112: b6 95	add	a1, a1, a3
ffffffc080202114: fd f7	bnez	a5, 0xffffffc080202102 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x27c>
ffffffc080202116: b3 03 e9 00  	add	t2, s2, a4
ffffffc08020211a: 81 47	li	a5, 0
ffffffc08020211c: 11 ce	beqz	a2, 0xffffffc080202138 <.LBB19_76>
ffffffc08020211e: 93 f6 88 ff  	andi	a3, a7, -8
ffffffc080202122: 9e 96	add	a3, a3, t2
ffffffc080202124: 03 87 06 00  	lb	a4, 0(a3)
ffffffc080202128: 85 06	addi	a3, a3, 1
ffffffc08020212a: 13 27 07 fc  	slti	a4, a4, -64
ffffffc08020212e: 13 47 17 00  	xori	a4, a4, 1
ffffffc080202132: 7d 16	addi	a2, a2, -1
ffffffc080202134: ba 97	add	a5, a5, a4
ffffffc080202136: 7d f6	bnez	a2, 0xffffffc080202124 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x29e>

ffffffc080202138 <.LBB19_76>:
ffffffc080202138: 17 46 00 00  	auipc	a2, 4
ffffffc08020213c: 13 06 06 f1  	addi	a2, a2, -240
ffffffc080202140: 18 62	ld	a4, 0(a2)

ffffffc080202142 <.LBB19_77>:
ffffffc080202142: 17 46 00 00  	auipc	a2, 4
ffffffc080202146: 13 06 e6 f0  	addi	a2, a2, -242
ffffffc08020214a: 83 32 06 00  	ld	t0, 0(a2)
ffffffc08020214e: 37 16 00 10  	lui	a2, 65537
ffffffc080202152: 12 06	slli	a2, a2, 4
ffffffc080202154: 05 06	addi	a2, a2, 1
ffffffc080202156: 42 06	slli	a2, a2, 16
ffffffc080202158: 93 08 16 00  	addi	a7, a2, 1
ffffffc08020215c: b3 8f b7 00  	add	t6, a5, a1
ffffffc080202160: 1d a0	j	0xffffffc080202186 <.LBB19_77+0x44>
ffffffc080202162: 93 97 3e 00  	slli	a5, t4, 3
ffffffc080202166: be 93	add	t2, t2, a5
ffffffc080202168: 33 03 de 41  	sub	t1, t3, t4
ffffffc08020216c: 93 f5 3e 00  	andi	a1, t4, 3
ffffffc080202170: b3 f7 54 00  	and	a5, s1, t0
ffffffc080202174: a1 80	srli	s1, s1, 8
ffffffc080202176: b3 f4 54 00  	and	s1, s1, t0
ffffffc08020217a: a6 97	add	a5, a5, s1
ffffffc08020217c: b3 87 17 03  	mul	a5, a5, a7
ffffffc080202180: c1 93	srli	a5, a5, 48
ffffffc080202182: be 9f	add	t6, t6, a5
ffffffc080202184: a5 ed	bnez	a1, 0xffffffc0802021fc <.LBB19_77+0xba>
ffffffc080202186: e3 00 03 ec  	beqz	t1, 0xffffffc080202046 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1c0>
ffffffc08020218a: 1a 8e	mv	t3, t1
ffffffc08020218c: 93 06 00 0c  	li	a3, 192
ffffffc080202190: 9a 8e	mv	t4, t1
ffffffc080202192: 63 64 d3 00  	bltu	t1, a3, 0xffffffc08020219a <.LBB19_77+0x58>
ffffffc080202196: 93 0e 00 0c  	li	t4, 192
ffffffc08020219a: 93 f7 ce 0f  	andi	a5, t4, 252
ffffffc08020219e: 93 96 37 00  	slli	a3, a5, 3
ffffffc0802021a2: 33 8f d3 00  	add	t5, t2, a3
ffffffc0802021a6: 81 44	li	s1, 0
ffffffc0802021a8: cd df	beqz	a5, 0xffffffc080202162 <.LBB19_77+0x20>
ffffffc0802021aa: 9e 87	mv	a5, t2
ffffffc0802021ac: 8c 63	ld	a1, 0(a5)
ffffffc0802021ae: 93 c6 f5 ff  	not	a3, a1
ffffffc0802021b2: 9d 82	srli	a3, a3, 7
ffffffc0802021b4: 99 81	srli	a1, a1, 6
ffffffc0802021b6: 90 67	ld	a2, 8(a5)
ffffffc0802021b8: d5 8d	or	a1, a1, a3
ffffffc0802021ba: f9 8d	and	a1, a1, a4
ffffffc0802021bc: a6 95	add	a1, a1, s1
ffffffc0802021be: 93 46 f6 ff  	not	a3, a2
ffffffc0802021c2: 9d 82	srli	a3, a3, 7
ffffffc0802021c4: 19 82	srli	a2, a2, 6
ffffffc0802021c6: 84 6b	ld	s1, 16(a5)
ffffffc0802021c8: 55 8e	or	a2, a2, a3
ffffffc0802021ca: 79 8e	and	a2, a2, a4
ffffffc0802021cc: b2 95	add	a1, a1, a2
ffffffc0802021ce: 13 c6 f4 ff  	not	a2, s1
ffffffc0802021d2: 1d 82	srli	a2, a2, 7
ffffffc0802021d4: 93 d6 64 00  	srli	a3, s1, 6
ffffffc0802021d8: 84 6f	ld	s1, 24(a5)
ffffffc0802021da: 55 8e	or	a2, a2, a3
ffffffc0802021dc: 79 8e	and	a2, a2, a4
ffffffc0802021de: b2 95	add	a1, a1, a2
ffffffc0802021e0: 13 c6 f4 ff  	not	a2, s1
ffffffc0802021e4: 1d 82	srli	a2, a2, 7
ffffffc0802021e6: 93 d6 64 00  	srli	a3, s1, 6
ffffffc0802021ea: 55 8e	or	a2, a2, a3
ffffffc0802021ec: 79 8e	and	a2, a2, a4
ffffffc0802021ee: 93 87 07 02  	addi	a5, a5, 32
ffffffc0802021f2: b3 04 b6 00  	add	s1, a2, a1
ffffffc0802021f6: e3 9b e7 fb  	bne	a5, t5, 0xffffffc0802021ac <.LBB19_77+0x6a>
ffffffc0802021fa: a5 b7	j	0xffffffc080202162 <.LBB19_77+0x20>
ffffffc0802021fc: 93 05 00 0c  	li	a1, 192
ffffffc080202200: 63 64 be 00  	bltu	t3, a1, 0xffffffc080202208 <.LBB19_77+0xc6>
ffffffc080202204: 13 0e 00 0c  	li	t3, 192
ffffffc080202208: 81 45	li	a1, 0
ffffffc08020220a: 13 76 3e 00  	andi	a2, t3, 3
ffffffc08020220e: 93 17 36 00  	slli	a5, a2, 3
ffffffc080202212: 03 36 0f 00  	ld	a2, 0(t5)
ffffffc080202216: 21 0f	addi	t5, t5, 8
ffffffc080202218: 93 46 f6 ff  	not	a3, a2
ffffffc08020221c: 9d 82	srli	a3, a3, 7
ffffffc08020221e: 19 82	srli	a2, a2, 6
ffffffc080202220: 55 8e	or	a2, a2, a3
ffffffc080202222: 79 8e	and	a2, a2, a4
ffffffc080202224: e1 17	addi	a5, a5, -8
ffffffc080202226: b2 95	add	a1, a1, a2
ffffffc080202228: ed f7	bnez	a5, 0xffffffc080202212 <.LBB19_77+0xd0>
ffffffc08020222a: 33 f6 55 00  	and	a2, a1, t0
ffffffc08020222e: a1 81	srli	a1, a1, 8
ffffffc080202230: b3 f5 55 00  	and	a1, a1, t0
ffffffc080202234: b2 95	add	a1, a1, a2
ffffffc080202236: b3 85 15 03  	mul	a1, a1, a7
ffffffc08020223a: c1 91	srli	a1, a1, 48
ffffffc08020223c: ae 9f	add	t6, t6, a1
ffffffc08020223e: 21 b5	j	0xffffffc080202046 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1c0>
ffffffc080202240: 5a 85	mv	a0, s6
ffffffc080202242: b3 3a 65 01  	sltu	s5, a0, s6
ffffffc080202246: 56 85	mv	a0, s5
ffffffc080202248: a6 60	ld	ra, 72(sp)
ffffffc08020224a: 06 64	ld	s0, 64(sp)
ffffffc08020224c: e2 74	ld	s1, 56(sp)
ffffffc08020224e: 42 79	ld	s2, 48(sp)
ffffffc080202250: a2 79	ld	s3, 40(sp)
ffffffc080202252: 02 7a	ld	s4, 32(sp)
ffffffc080202254: e2 6a	ld	s5, 24(sp)
ffffffc080202256: 42 6b	ld	s6, 16(sp)
ffffffc080202258: a2 6b	ld	s7, 8(sp)
ffffffc08020225a: 02 6c	ld	s8, 0(sp)
ffffffc08020225c: 61 61	addi	sp, sp, 80
ffffffc08020225e: 82 80	ret

ffffffc080202260 <_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$::fmt::h26af117cb2cfde4a>:
ffffffc080202260: 41 11	addi	sp, sp, -16
ffffffc080202262: 06 e4	sd	ra, 8(sp)
ffffffc080202264: 22 e0	sd	s0, 0(sp)
ffffffc080202266: 00 08	addi	s0, sp, 16
ffffffc080202268: 10 65	ld	a2, 8(a0)
ffffffc08020226a: 08 61	ld	a0, 0(a0)
ffffffc08020226c: 1c 6e	ld	a5, 24(a2)
ffffffc08020226e: a2 60	ld	ra, 8(sp)
ffffffc080202270: 02 64	ld	s0, 0(sp)
ffffffc080202272: 41 01	addi	sp, sp, 16
ffffffc080202274: 82 87	jr	a5
ffffffc080202276: 41 11	addi	sp, sp, -16
ffffffc080202278: 06 e4	sd	ra, 8(sp)
ffffffc08020227a: 22 e0	sd	s0, 0(sp)
ffffffc08020227c: 00 08	addi	s0, sp, 16
ffffffc08020227e: 90 75	ld	a2, 40(a1)
ffffffc080202280: 88 71	ld	a0, 32(a1)
ffffffc080202282: 1c 6e	ld	a5, 24(a2)

ffffffc080202284 <.LBB21_1>:
ffffffc080202284: 97 25 00 00  	auipc	a1, 2
ffffffc080202288: 93 85 45 05  	addi	a1, a1, 84
ffffffc08020228c: 15 46	li	a2, 5
ffffffc08020228e: a2 60	ld	ra, 8(sp)
ffffffc080202290: 02 64	ld	s0, 0(sp)
ffffffc080202292: 41 01	addi	sp, sp, 16
ffffffc080202294: 82 87	jr	a5

ffffffc080202296 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::h1d24ea26744595e7>:
ffffffc080202296: 41 11	addi	sp, sp, -16
ffffffc080202298: 06 e4	sd	ra, 8(sp)
ffffffc08020229a: 22 e0	sd	s0, 0(sp)
ffffffc08020229c: 00 08	addi	s0, sp, 16
ffffffc08020229e: 14 61	ld	a3, 0(a0)
ffffffc0802022a0: 10 65	ld	a2, 8(a0)
ffffffc0802022a2: 2e 85	mv	a0, a1
ffffffc0802022a4: b6 85	mv	a1, a3
ffffffc0802022a6: a2 60	ld	ra, 8(sp)
ffffffc0802022a8: 02 64	ld	s0, 0(sp)
ffffffc0802022aa: 41 01	addi	sp, sp, 16
ffffffc0802022ac: 17 03 00 00  	auipc	t1, 0
ffffffc0802022b0: 67 00 a3 bd  	jr	-1062(t1)

ffffffc0802022b4 <core::panicking::panic::h2fcd3526658087dd>:
ffffffc0802022b4: 5d 71	addi	sp, sp, -80
ffffffc0802022b6: 86 e4	sd	ra, 72(sp)
ffffffc0802022b8: a2 e0	sd	s0, 64(sp)
ffffffc0802022ba: 80 08	addi	s0, sp, 80
ffffffc0802022bc: 23 30 a4 fe  	sd	a0, -32(s0)
ffffffc0802022c0: 23 34 b4 fe  	sd	a1, -24(s0)
ffffffc0802022c4: 13 05 04 fe  	addi	a0, s0, -32
ffffffc0802022c8: 23 38 a4 fa  	sd	a0, -80(s0)
ffffffc0802022cc: 05 45	li	a0, 1
ffffffc0802022ce: 23 3c a4 fa  	sd	a0, -72(s0)
ffffffc0802022d2: 23 30 04 fc  	sd	zero, -64(s0)

ffffffc0802022d6 <.LBB23_1>:
ffffffc0802022d6: 17 25 00 00  	auipc	a0, 2
ffffffc0802022da: 13 05 25 6a  	addi	a0, a0, 1698
ffffffc0802022de: 23 38 a4 fc  	sd	a0, -48(s0)
ffffffc0802022e2: 23 3c 04 fc  	sd	zero, -40(s0)
ffffffc0802022e6: 13 05 04 fb  	addi	a0, s0, -80
ffffffc0802022ea: b2 85	mv	a1, a2
ffffffc0802022ec: 97 00 00 00  	auipc	ra, 0
ffffffc0802022f0: e7 80 60 07  	jalr	118(ra)
ffffffc0802022f4: 00 00	unimp	

ffffffc0802022f6 <core::panicking::panic_bounds_check::hf306a84940ec22f2>:
ffffffc0802022f6: 59 71	addi	sp, sp, -112
ffffffc0802022f8: 86 f4	sd	ra, 104(sp)
ffffffc0802022fa: a2 f0	sd	s0, 96(sp)
ffffffc0802022fc: 80 18	addi	s0, sp, 112
ffffffc0802022fe: 23 38 a4 f8  	sd	a0, -112(s0)
ffffffc080202302: 13 05 00 02  	li	a0, 32
ffffffc080202306: 23 3c a4 f8  	sd	a0, -104(s0)
ffffffc08020230a: 13 05 84 f9  	addi	a0, s0, -104
ffffffc08020230e: 23 38 a4 fc  	sd	a0, -48(s0)

ffffffc080202312 <.LBB24_1>:
ffffffc080202312: 17 05 00 00  	auipc	a0, 0
ffffffc080202316: 13 05 25 87  	addi	a0, a0, -1934
ffffffc08020231a: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc08020231e: 93 05 04 f9  	addi	a1, s0, -112
ffffffc080202322: 23 30 b4 fe  	sd	a1, -32(s0)
ffffffc080202326: 23 34 a4 fe  	sd	a0, -24(s0)

ffffffc08020232a <.LBB24_2>:
ffffffc08020232a: 17 25 00 00  	auipc	a0, 2
ffffffc08020232e: 13 05 e5 00  	addi	a0, a0, 14
ffffffc080202332: 23 30 a4 fa  	sd	a0, -96(s0)
ffffffc080202336: 09 45	li	a0, 2
ffffffc080202338: 23 34 a4 fa  	sd	a0, -88(s0)
ffffffc08020233c: 23 38 04 fa  	sd	zero, -80(s0)
ffffffc080202340: 93 05 04 fd  	addi	a1, s0, -48
ffffffc080202344: 23 30 b4 fc  	sd	a1, -64(s0)
ffffffc080202348: 23 34 a4 fc  	sd	a0, -56(s0)

ffffffc08020234c <.LBB24_3>:
ffffffc08020234c: 97 25 00 00  	auipc	a1, 2
ffffffc080202350: 93 85 45 0c  	addi	a1, a1, 196
ffffffc080202354: 13 05 04 fa  	addi	a0, s0, -96
ffffffc080202358: 97 00 00 00  	auipc	ra, 0
ffffffc08020235c: e7 80 a0 00  	jalr	10(ra)
ffffffc080202360: 00 00	unimp	

ffffffc080202362 <core::panicking::panic_fmt::hb3aa97d7c990d54f>:
ffffffc080202362: 39 71	addi	sp, sp, -64
ffffffc080202364: 06 fc	sd	ra, 56(sp)
ffffffc080202366: 22 f8	sd	s0, 48(sp)
ffffffc080202368: 80 00	addi	s0, sp, 64

ffffffc08020236a <.LBB25_1>:
ffffffc08020236a: 17 26 00 00  	auipc	a2, 2
ffffffc08020236e: 13 06 e6 60  	addi	a2, a2, 1550
ffffffc080202372: 23 34 c4 fc  	sd	a2, -56(s0)

ffffffc080202376 <.LBB25_2>:
ffffffc080202376: 17 26 00 00  	auipc	a2, 2
ffffffc08020237a: 13 06 a6 f6  	addi	a2, a2, -150
ffffffc08020237e: 23 38 c4 fc  	sd	a2, -48(s0)
ffffffc080202382: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc080202386: 23 30 b4 fe  	sd	a1, -32(s0)
ffffffc08020238a: 05 45	li	a0, 1
ffffffc08020238c: 23 04 a4 fe  	sb	a0, -24(s0)
ffffffc080202390: 13 05 84 fc  	addi	a0, s0, -56
ffffffc080202394: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080202398: e7 80 60 ef  	jalr	-266(ra)
ffffffc08020239c: 00 00	unimp	

ffffffc08020239e <core::result::unwrap_failed::h88e925ce5db4cc37>:
ffffffc08020239e: 19 71	addi	sp, sp, -128
ffffffc0802023a0: 86 fc	sd	ra, 120(sp)
ffffffc0802023a2: a2 f8	sd	s0, 112(sp)
ffffffc0802023a4: 00 01	addi	s0, sp, 128
ffffffc0802023a6: 23 30 a4 f8  	sd	a0, -128(s0)
ffffffc0802023aa: 13 05 b0 02  	li	a0, 43
ffffffc0802023ae: 23 34 a4 f8  	sd	a0, -120(s0)
ffffffc0802023b2: 23 38 b4 f8  	sd	a1, -112(s0)
ffffffc0802023b6: 23 3c c4 f8  	sd	a2, -104(s0)
ffffffc0802023ba: 13 05 04 f8  	addi	a0, s0, -128
ffffffc0802023be: 23 38 a4 fc  	sd	a0, -48(s0)

ffffffc0802023c2 <.LBB26_1>:
ffffffc0802023c2: 17 05 00 00  	auipc	a0, 0
ffffffc0802023c6: 13 05 45 ed  	addi	a0, a0, -300
ffffffc0802023ca: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc0802023ce: 13 05 04 f9  	addi	a0, s0, -112
ffffffc0802023d2: 23 30 a4 fe  	sd	a0, -32(s0)

ffffffc0802023d6 <.LBB26_2>:
ffffffc0802023d6: 17 05 00 00  	auipc	a0, 0
ffffffc0802023da: 13 05 a5 e8  	addi	a0, a0, -374
ffffffc0802023de: 23 34 a4 fe  	sd	a0, -24(s0)

ffffffc0802023e2 <.LBB26_3>:
ffffffc0802023e2: 17 25 00 00  	auipc	a0, 2
ffffffc0802023e6: 13 05 e5 f7  	addi	a0, a0, -130
ffffffc0802023ea: 23 30 a4 fa  	sd	a0, -96(s0)
ffffffc0802023ee: 09 45	li	a0, 2
ffffffc0802023f0: 23 34 a4 fa  	sd	a0, -88(s0)
ffffffc0802023f4: 23 38 04 fa  	sd	zero, -80(s0)
ffffffc0802023f8: 93 05 04 fd  	addi	a1, s0, -48
ffffffc0802023fc: 23 30 b4 fc  	sd	a1, -64(s0)
ffffffc080202400: 23 34 a4 fc  	sd	a0, -56(s0)
ffffffc080202404: 13 05 04 fa  	addi	a0, s0, -96
ffffffc080202408: b6 85	mv	a1, a3
ffffffc08020240a: 97 00 00 00  	auipc	ra, 0
ffffffc08020240e: e7 80 80 f5  	jalr	-168(ra)
ffffffc080202412: 00 00	unimp	

ffffffc080202414 <klog::sbi::shutdown::hc8a1e6990b5d7543>:
ffffffc080202414: 19 71	addi	sp, sp, -128
ffffffc080202416: 86 fc	sd	ra, 120(sp)
ffffffc080202418: a2 f8	sd	s0, 112(sp)
ffffffc08020241a: 00 01	addi	s0, sp, 128
ffffffc08020241c: a1 48	li	a7, 8
ffffffc08020241e: 81 45	li	a1, 0
ffffffc080202420: 01 46	li	a2, 0
ffffffc080202422: 01 45	li	a0, 0
ffffffc080202424: 73 00 00 00  	ecall	

ffffffc080202428 <.LBB27_1>:
ffffffc080202428: 17 25 00 00  	auipc	a0, 2
ffffffc08020242c: 13 05 05 06  	addi	a0, a0, 96
ffffffc080202430: 23 30 a4 fc  	sd	a0, -64(s0)
ffffffc080202434: 05 45	li	a0, 1
ffffffc080202436: 23 34 a4 fc  	sd	a0, -56(s0)
ffffffc08020243a: 23 38 04 fc  	sd	zero, -48(s0)

ffffffc08020243e <.LBB27_2>:
ffffffc08020243e: 97 25 00 00  	auipc	a1, 2
ffffffc080202442: 93 85 a5 53  	addi	a1, a1, 1338
ffffffc080202446: 23 30 b4 fe  	sd	a1, -32(s0)
ffffffc08020244a: 23 34 04 fe  	sd	zero, -24(s0)
ffffffc08020244e: 93 05 04 fc  	addi	a1, s0, -64
ffffffc080202452: 23 38 b4 fa  	sd	a1, -80(s0)

ffffffc080202456 <.LBB27_3>:
ffffffc080202456: 97 05 00 00  	auipc	a1, 0
ffffffc08020245a: 93 85 05 99  	addi	a1, a1, -1648
ffffffc08020245e: 23 3c b4 fa  	sd	a1, -72(s0)

ffffffc080202462 <.LBB27_4>:
ffffffc080202462: 97 25 00 00  	auipc	a1, 2
ffffffc080202466: 93 85 65 ff  	addi	a1, a1, -10
ffffffc08020246a: 23 30 b4 f8  	sd	a1, -128(s0)
ffffffc08020246e: 23 34 a4 f8  	sd	a0, -120(s0)
ffffffc080202472: 23 38 04 f8  	sd	zero, -112(s0)
ffffffc080202476: 93 05 04 fb  	addi	a1, s0, -80
ffffffc08020247a: 23 30 b4 fa  	sd	a1, -96(s0)
ffffffc08020247e: 23 34 a4 fa  	sd	a0, -88(s0)

ffffffc080202482 <.LBB27_5>:
ffffffc080202482: 97 25 00 00  	auipc	a1, 2
ffffffc080202486: 93 85 65 03  	addi	a1, a1, 54
ffffffc08020248a: 13 05 04 f8  	addi	a0, s0, -128
ffffffc08020248e: 97 00 00 00  	auipc	ra, 0
ffffffc080202492: e7 80 40 ed  	jalr	-300(ra)
ffffffc080202496: 00 00	unimp	
ffffffc080202498: 41 11	addi	sp, sp, -16
ffffffc08020249a: 06 e4	sd	ra, 8(sp)
ffffffc08020249c: 22 e0	sd	s0, 0(sp)
ffffffc08020249e: 00 08	addi	s0, sp, 16
ffffffc0802024a0: 88 61	ld	a0, 0(a1)
ffffffc0802024a2: 13 35 55 00  	sltiu	a0, a0, 5
ffffffc0802024a6: a2 60	ld	ra, 8(sp)
ffffffc0802024a8: 02 64	ld	s0, 0(sp)
ffffffc0802024aa: 41 01	addi	sp, sp, 16
ffffffc0802024ac: 82 80	ret
ffffffc0802024ae: 55 71	addi	sp, sp, -208
ffffffc0802024b0: 86 e5	sd	ra, 200(sp)
ffffffc0802024b2: a2 e1	sd	s0, 192(sp)
ffffffc0802024b4: 80 09	addi	s0, sp, 208
ffffffc0802024b6: 88 61	ld	a0, 0(a1)
ffffffc0802024b8: 11 46	li	a2, 4
ffffffc0802024ba: 63 67 a6 10  	bltu	a2, a0, 0xffffffc0802025c8 <.LBB29_23+0x1a>
ffffffc0802024be: 09 46	li	a2, 2
ffffffc0802024c0: 63 47 a6 00  	blt	a2, a0, 0xffffffc0802024ce <.LBB27_5+0x4c>
ffffffc0802024c4: 05 46	li	a2, 1
ffffffc0802024c6: 63 1a c5 00  	bne	a0, a2, 0xffffffc0802024da <.LBB27_5+0x58>
ffffffc0802024ca: 7d 46	li	a2, 31
ffffffc0802024cc: 21 a8	j	0xffffffc0802024e4 <.LBB27_5+0x62>
ffffffc0802024ce: 0d 46	li	a2, 3
ffffffc0802024d0: 63 18 c5 00  	bne	a0, a2, 0xffffffc0802024e0 <.LBB27_5+0x5e>
ffffffc0802024d4: 13 06 20 02  	li	a2, 34
ffffffc0802024d8: 31 a0	j	0xffffffc0802024e4 <.LBB27_5+0x62>
ffffffc0802024da: 13 06 d0 05  	li	a2, 93
ffffffc0802024de: 19 a0	j	0xffffffc0802024e4 <.LBB27_5+0x62>
ffffffc0802024e0: 13 06 00 02  	li	a2, 32
ffffffc0802024e4: 23 2a c4 f2  	sw	a2, -204(s0)
ffffffc0802024e8: b0 71	ld	a2, 96(a1)
ffffffc0802024ea: 89 46	li	a3, 2
ffffffc0802024ec: 23 34 a4 f8  	sd	a0, -120(s0)
ffffffc0802024f0: 63 00 d6 0e  	beq	a2, a3, 0xffffffc0802025d0 <.LBB29_24>
ffffffc0802024f4: a8 79	ld	a0, 112(a1)
ffffffc0802024f6: b0 75	ld	a2, 104(a1)
ffffffc0802024f8: b4 5d	lw	a3, 120(a1)
ffffffc0802024fa: 23 38 c4 f8  	sd	a2, -112(s0)
ffffffc0802024fe: 23 3c a4 f8  	sd	a0, -104(s0)
ffffffc080202502: e5 c2	beqz	a3, 0xffffffc0802025e2 <.LBB29_26>
ffffffc080202504: e8 5d	lw	a0, 124(a1)
ffffffc080202506: 23 22 a4 fa  	sw	a0, -92(s0)
ffffffc08020250a: 13 85 85 01  	addi	a0, a1, 24
ffffffc08020250e: 23 34 a4 fa  	sd	a0, -88(s0)
ffffffc080202512: 13 05 44 f3  	addi	a0, s0, -204
ffffffc080202516: 23 3c a4 f2  	sd	a0, -200(s0)

ffffffc08020251a <.LBB29_16>:
ffffffc08020251a: 17 f5 ff ff  	auipc	a0, 1048575
ffffffc08020251e: 13 05 a5 61  	addi	a0, a0, 1562
ffffffc080202522: 23 30 a4 f4  	sd	a0, -192(s0)
ffffffc080202526: 13 05 84 f8  	addi	a0, s0, -120
ffffffc08020252a: 23 34 a4 f4  	sd	a0, -184(s0)

ffffffc08020252e <.LBB29_17>:
ffffffc08020252e: 17 05 00 00  	auipc	a0, 0
ffffffc080202532: 13 05 65 3d  	addi	a0, a0, 982
ffffffc080202536: 23 38 a4 f4  	sd	a0, -176(s0)
ffffffc08020253a: 13 05 04 f9  	addi	a0, s0, -112
ffffffc08020253e: 23 3c a4 f4  	sd	a0, -168(s0)

ffffffc080202542 <.LBB29_18>:
ffffffc080202542: 17 05 00 00  	auipc	a0, 0
ffffffc080202546: 13 05 45 d5  	addi	a0, a0, -684
ffffffc08020254a: 23 30 a4 f6  	sd	a0, -160(s0)
ffffffc08020254e: 13 05 44 fa  	addi	a0, s0, -92
ffffffc080202552: 23 34 a4 f6  	sd	a0, -152(s0)

ffffffc080202556 <.LBB29_19>:
ffffffc080202556: 17 f5 ff ff  	auipc	a0, 1048575
ffffffc08020255a: 13 05 05 61  	addi	a0, a0, 1552
ffffffc08020255e: 23 38 a4 f6  	sd	a0, -144(s0)
ffffffc080202562: 13 05 84 fa  	addi	a0, s0, -88
ffffffc080202566: 23 3c a4 f6  	sd	a0, -136(s0)

ffffffc08020256a <.LBB29_20>:
ffffffc08020256a: 17 05 00 00  	auipc	a0, 0
ffffffc08020256e: 13 05 45 13  	addi	a0, a0, 308
ffffffc080202572: 23 30 a4 f8  	sd	a0, -128(s0)
ffffffc080202576: 13 05 84 fe  	addi	a0, s0, -24
ffffffc08020257a: 23 38 a4 fa  	sd	a0, -80(s0)

ffffffc08020257e <.LBB29_21>:
ffffffc08020257e: 17 25 00 00  	auipc	a0, 2
ffffffc080202582: 13 05 25 f6  	addi	a0, a0, -158
ffffffc080202586: 23 3c a4 fa  	sd	a0, -72(s0)
ffffffc08020258a: 19 45	li	a0, 6
ffffffc08020258c: 23 30 a4 fc  	sd	a0, -64(s0)

ffffffc080202590 <.LBB29_22>:
ffffffc080202590: 17 25 00 00  	auipc	a0, 2
ffffffc080202594: 13 05 05 fb  	addi	a0, a0, -80
ffffffc080202598: 23 34 a4 fc  	sd	a0, -56(s0)
ffffffc08020259c: 15 45	li	a0, 5
ffffffc08020259e: 23 38 a4 fc  	sd	a0, -48(s0)
ffffffc0802025a2: 93 05 84 f3  	addi	a1, s0, -200
ffffffc0802025a6: 23 3c b4 fc  	sd	a1, -40(s0)
ffffffc0802025aa: 23 30 a4 fe  	sd	a0, -32(s0)

ffffffc0802025ae <.LBB29_23>:
ffffffc0802025ae: 97 25 00 00  	auipc	a1, 2
ffffffc0802025b2: 93 85 a5 23  	addi	a1, a1, 570
ffffffc0802025b6: 13 05 04 fb  	addi	a0, s0, -80
ffffffc0802025ba: 13 06 84 fb  	addi	a2, s0, -72
ffffffc0802025be: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc0802025c2: e7 80 80 66  	jalr	1640(ra)
ffffffc0802025c6: 0d ed	bnez	a0, 0xffffffc080202600 <.LBB29_28>
ffffffc0802025c8: ae 60	ld	ra, 200(sp)
ffffffc0802025ca: 0e 64	ld	s0, 192(sp)
ffffffc0802025cc: 69 61	addi	sp, sp, 208
ffffffc0802025ce: 82 80	ret

ffffffc0802025d0 <.LBB29_24>:
ffffffc0802025d0: 17 25 00 00  	auipc	a0, 2
ffffffc0802025d4: 13 05 85 08  	addi	a0, a0, 136

ffffffc0802025d8 <.LBB29_25>:
ffffffc0802025d8: 17 26 00 00  	auipc	a2, 2
ffffffc0802025dc: 13 06 86 0e  	addi	a2, a2, 232
ffffffc0802025e0: 09 a8	j	0xffffffc0802025f2 <.LBB29_27+0x8>

ffffffc0802025e2 <.LBB29_26>:
ffffffc0802025e2: 17 25 00 00  	auipc	a0, 2
ffffffc0802025e6: 13 05 65 07  	addi	a0, a0, 118

ffffffc0802025ea <.LBB29_27>:
ffffffc0802025ea: 17 26 00 00  	auipc	a2, 2
ffffffc0802025ee: 13 06 e6 0b  	addi	a2, a2, 190
ffffffc0802025f2: 93 05 b0 02  	li	a1, 43
ffffffc0802025f6: 97 00 00 00  	auipc	ra, 0
ffffffc0802025fa: e7 80 e0 cb  	jalr	-834(ra)
ffffffc0802025fe: 00 00	unimp	

ffffffc080202600 <.LBB29_28>:
ffffffc080202600: 17 25 00 00  	auipc	a0, 2
ffffffc080202604: 13 05 85 21  	addi	a0, a0, 536

ffffffc080202608 <.LBB29_29>:
ffffffc080202608: 17 26 00 00  	auipc	a2, 2
ffffffc08020260c: 13 06 06 24  	addi	a2, a2, 576

ffffffc080202610 <.LBB29_30>:
ffffffc080202610: 97 26 00 00  	auipc	a3, 2
ffffffc080202614: 93 86 86 27  	addi	a3, a3, 632
ffffffc080202618: 93 05 84 fe  	addi	a1, s0, -24
ffffffc08020261c: 97 00 00 00  	auipc	ra, 0
ffffffc080202620: e7 80 20 d8  	jalr	-638(ra)
ffffffc080202624: 00 00	unimp	
ffffffc080202626: 19 71	addi	sp, sp, -128
ffffffc080202628: 86 fc	sd	ra, 120(sp)
ffffffc08020262a: a2 f8	sd	s0, 112(sp)
ffffffc08020262c: 00 01	addi	s0, sp, 128

ffffffc08020262e <.LBB30_1>:
ffffffc08020262e: 17 25 00 00  	auipc	a0, 2
ffffffc080202632: 13 05 a5 10  	addi	a0, a0, 266
ffffffc080202636: 23 30 a4 fc  	sd	a0, -64(s0)
ffffffc08020263a: 05 45	li	a0, 1
ffffffc08020263c: 23 34 a4 fc  	sd	a0, -56(s0)
ffffffc080202640: 23 38 04 fc  	sd	zero, -48(s0)

ffffffc080202644 <.LBB30_2>:
ffffffc080202644: 97 25 00 00  	auipc	a1, 2
ffffffc080202648: 93 85 45 33  	addi	a1, a1, 820
ffffffc08020264c: 23 30 b4 fe  	sd	a1, -32(s0)
ffffffc080202650: 23 34 04 fe  	sd	zero, -24(s0)
ffffffc080202654: 93 05 04 fc  	addi	a1, s0, -64
ffffffc080202658: 23 38 b4 fa  	sd	a1, -80(s0)

ffffffc08020265c <.LBB30_3>:
ffffffc08020265c: 97 f5 ff ff  	auipc	a1, 1048575
ffffffc080202660: 93 85 a5 78  	addi	a1, a1, 1930
ffffffc080202664: 23 3c b4 fa  	sd	a1, -72(s0)

ffffffc080202668 <.LBB30_4>:
ffffffc080202668: 97 25 00 00  	auipc	a1, 2
ffffffc08020266c: 93 85 85 08  	addi	a1, a1, 136
ffffffc080202670: 23 30 b4 f8  	sd	a1, -128(s0)
ffffffc080202674: 23 34 a4 f8  	sd	a0, -120(s0)
ffffffc080202678: 23 38 04 f8  	sd	zero, -112(s0)
ffffffc08020267c: 93 05 04 fb  	addi	a1, s0, -80
ffffffc080202680: 23 30 b4 fa  	sd	a1, -96(s0)
ffffffc080202684: 23 34 a4 fa  	sd	a0, -88(s0)

ffffffc080202688 <.LBB30_5>:
ffffffc080202688: 97 25 00 00  	auipc	a1, 2
ffffffc08020268c: 93 85 05 0c  	addi	a1, a1, 192
ffffffc080202690: 13 05 04 f8  	addi	a0, s0, -128
ffffffc080202694: 97 00 00 00  	auipc	ra, 0
ffffffc080202698: e7 80 e0 cc  	jalr	-818(ra)
ffffffc08020269c: 00 00	unimp	

ffffffc08020269e <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc>:
ffffffc08020269e: 39 71	addi	sp, sp, -64
ffffffc0802026a0: 06 fc	sd	ra, 56(sp)
ffffffc0802026a2: 22 f8	sd	s0, 48(sp)
ffffffc0802026a4: 80 00	addi	s0, sp, 64
ffffffc0802026a6: 10 61	ld	a2, 0(a0)
ffffffc0802026a8: 08 76	ld	a0, 40(a2)
ffffffc0802026aa: 23 34 a4 fe  	sd	a0, -24(s0)
ffffffc0802026ae: 08 72	ld	a0, 32(a2)
ffffffc0802026b0: 23 30 a4 fe  	sd	a0, -32(s0)
ffffffc0802026b4: 08 6e	ld	a0, 24(a2)
ffffffc0802026b6: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc0802026ba: 08 6a	ld	a0, 16(a2)
ffffffc0802026bc: 23 38 a4 fc  	sd	a0, -48(s0)
ffffffc0802026c0: 14 66	ld	a3, 8(a2)
ffffffc0802026c2: 88 71	ld	a0, 32(a1)
ffffffc0802026c4: 23 34 d4 fc  	sd	a3, -56(s0)
ffffffc0802026c8: 10 62	ld	a2, 0(a2)
ffffffc0802026ca: 8c 75	ld	a1, 40(a1)
ffffffc0802026cc: 23 30 c4 fc  	sd	a2, -64(s0)
ffffffc0802026d0: 13 06 04 fc  	addi	a2, s0, -64
ffffffc0802026d4: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc0802026d8: e7 80 20 55  	jalr	1362(ra)
ffffffc0802026dc: e2 70	ld	ra, 56(sp)
ffffffc0802026de: 42 74	ld	s0, 48(sp)
ffffffc0802026e0: 21 61	addi	sp, sp, 64
ffffffc0802026e2: 82 80	ret
ffffffc0802026e4: 41 11	addi	sp, sp, -16
ffffffc0802026e6: 06 e4	sd	ra, 8(sp)
ffffffc0802026e8: 22 e0	sd	s0, 0(sp)
ffffffc0802026ea: 00 08	addi	s0, sp, 16
ffffffc0802026ec: 41 c2	beqz	a2, 0xffffffc08020276c <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0xce>
ffffffc0802026ee: ae 86	mv	a3, a1
ffffffc0802026f0: 33 87 c5 00  	add	a4, a1, a2
ffffffc0802026f4: 13 03 f0 0d  	li	t1, 223
ffffffc0802026f8: 13 08 00 0f  	li	a6, 240
ffffffc0802026fc: b7 02 11 00  	lui	t0, 272
ffffffc080202700: 85 48	li	a7, 1
ffffffc080202702: 01 a8	j	0xffffffc080202712 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x74>
ffffffc080202704: 85 06	addi	a3, a3, 1
ffffffc080202706: 81 45	li	a1, 0
ffffffc080202708: 01 46	li	a2, 0
ffffffc08020270a: 73 00 00 00  	ecall	
ffffffc08020270e: 63 8f e6 04  	beq	a3, a4, 0xffffffc08020276c <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0xce>
ffffffc080202712: 83 85 06 00  	lb	a1, 0(a3)
ffffffc080202716: 13 f5 f5 0f  	andi	a0, a1, 255
ffffffc08020271a: e3 d5 05 fe  	bgez	a1, 0xffffffc080202704 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x66>
ffffffc08020271e: 03 c6 16 00  	lbu	a2, 1(a3)
ffffffc080202722: 93 75 f5 01  	andi	a1, a0, 31
ffffffc080202726: 13 76 f6 03  	andi	a2, a2, 63
ffffffc08020272a: 63 77 a3 02  	bgeu	t1, a0, 0xffffffc080202758 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0xba>
ffffffc08020272e: 83 c7 26 00  	lbu	a5, 2(a3)
ffffffc080202732: 1a 06	slli	a2, a2, 6
ffffffc080202734: 93 f7 f7 03  	andi	a5, a5, 63
ffffffc080202738: 5d 8e	or	a2, a2, a5
ffffffc08020273a: 63 64 05 03  	bltu	a0, a6, 0xffffffc080202762 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0xc4>
ffffffc08020273e: 03 c5 36 00  	lbu	a0, 3(a3)
ffffffc080202742: f6 15	slli	a1, a1, 61
ffffffc080202744: ad 91	srli	a1, a1, 43
ffffffc080202746: 1a 06	slli	a2, a2, 6
ffffffc080202748: 13 75 f5 03  	andi	a0, a0, 63
ffffffc08020274c: 51 8d	or	a0, a0, a2
ffffffc08020274e: 4d 8d	or	a0, a0, a1
ffffffc080202750: 63 0e 55 00  	beq	a0, t0, 0xffffffc08020276c <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0xce>
ffffffc080202754: 91 06	addi	a3, a3, 4
ffffffc080202756: 45 bf	j	0xffffffc080202706 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x68>
ffffffc080202758: 89 06	addi	a3, a3, 2
ffffffc08020275a: 13 95 65 00  	slli	a0, a1, 6
ffffffc08020275e: 51 8d	or	a0, a0, a2
ffffffc080202760: 5d b7	j	0xffffffc080202706 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x68>
ffffffc080202762: 8d 06	addi	a3, a3, 3
ffffffc080202764: 13 95 c5 00  	slli	a0, a1, 12
ffffffc080202768: 51 8d	or	a0, a0, a2
ffffffc08020276a: 71 bf	j	0xffffffc080202706 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x68>
ffffffc08020276c: 01 45	li	a0, 0
ffffffc08020276e: a2 60	ld	ra, 8(sp)
ffffffc080202770: 02 64	ld	s0, 0(sp)
ffffffc080202772: 41 01	addi	sp, sp, 16
ffffffc080202774: 82 80	ret
ffffffc080202776: 01 11	addi	sp, sp, -32
ffffffc080202778: 06 ec	sd	ra, 24(sp)
ffffffc08020277a: 22 e8	sd	s0, 16(sp)
ffffffc08020277c: 00 10	addi	s0, sp, 32
ffffffc08020277e: 1b 85 05 00  	sext.w	a0, a1
ffffffc080202782: 13 06 00 08  	li	a2, 128
ffffffc080202786: 23 26 04 fe  	sw	zero, -20(s0)
ffffffc08020278a: 63 76 c5 00  	bgeu	a0, a2, 0xffffffc080202796 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0xf8>
ffffffc08020278e: 23 06 b4 fe  	sb	a1, -20(s0)
ffffffc080202792: 05 45	li	a0, 1
ffffffc080202794: 51 a8	j	0xffffffc080202828 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x18a>
ffffffc080202796: 1b d5 b5 00  	srliw	a0, a1, 11
ffffffc08020279a: 19 ed	bnez	a0, 0xffffffc0802027b8 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x11a>
ffffffc08020279c: 13 d5 65 00  	srli	a0, a1, 6
ffffffc0802027a0: 13 65 05 0c  	ori	a0, a0, 192
ffffffc0802027a4: 23 06 a4 fe  	sb	a0, -20(s0)
ffffffc0802027a8: 13 f5 f5 03  	andi	a0, a1, 63
ffffffc0802027ac: 13 65 05 08  	ori	a0, a0, 128
ffffffc0802027b0: a3 06 a4 fe  	sb	a0, -19(s0)
ffffffc0802027b4: 09 45	li	a0, 2
ffffffc0802027b6: 8d a8	j	0xffffffc080202828 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x18a>
ffffffc0802027b8: 1b d5 05 01  	srliw	a0, a1, 16
ffffffc0802027bc: 05 e9	bnez	a0, 0xffffffc0802027ec <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x14e>
ffffffc0802027be: 13 95 05 02  	slli	a0, a1, 32
ffffffc0802027c2: 01 91	srli	a0, a0, 32
ffffffc0802027c4: 1b d6 c5 00  	srliw	a2, a1, 12
ffffffc0802027c8: 13 66 06 0e  	ori	a2, a2, 224
ffffffc0802027cc: 23 06 c4 fe  	sb	a2, -20(s0)
ffffffc0802027d0: 52 15	slli	a0, a0, 52
ffffffc0802027d2: 69 91	srli	a0, a0, 58
ffffffc0802027d4: 13 65 05 08  	ori	a0, a0, 128
ffffffc0802027d8: a3 06 a4 fe  	sb	a0, -19(s0)
ffffffc0802027dc: 13 f5 f5 03  	andi	a0, a1, 63
ffffffc0802027e0: 13 65 05 08  	ori	a0, a0, 128
ffffffc0802027e4: 23 07 a4 fe  	sb	a0, -18(s0)
ffffffc0802027e8: 0d 45	li	a0, 3
ffffffc0802027ea: 3d a8	j	0xffffffc080202828 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x18a>
ffffffc0802027ec: 13 95 05 02  	slli	a0, a1, 32
ffffffc0802027f0: 01 91	srli	a0, a0, 32
ffffffc0802027f2: 13 16 b5 02  	slli	a2, a0, 43
ffffffc0802027f6: 75 92	srli	a2, a2, 61
ffffffc0802027f8: 13 66 06 0f  	ori	a2, a2, 240
ffffffc0802027fc: 23 06 c4 fe  	sb	a2, -20(s0)
ffffffc080202800: 13 16 e5 02  	slli	a2, a0, 46
ffffffc080202804: 69 92	srli	a2, a2, 58
ffffffc080202806: 13 66 06 08  	ori	a2, a2, 128
ffffffc08020280a: a3 06 c4 fe  	sb	a2, -19(s0)
ffffffc08020280e: 52 15	slli	a0, a0, 52
ffffffc080202810: 69 91	srli	a0, a0, 58
ffffffc080202812: 13 65 05 08  	ori	a0, a0, 128
ffffffc080202816: 23 07 a4 fe  	sb	a0, -18(s0)
ffffffc08020281a: 13 f5 f5 03  	andi	a0, a1, 63
ffffffc08020281e: 13 65 05 08  	ori	a0, a0, 128
ffffffc080202822: a3 07 a4 fe  	sb	a0, -17(s0)
ffffffc080202826: 11 45	li	a0, 4
ffffffc080202828: 93 06 c4 fe  	addi	a3, s0, -20
ffffffc08020282c: 33 87 a6 00  	add	a4, a3, a0
ffffffc080202830: 13 03 f0 0d  	li	t1, 223
ffffffc080202834: 13 08 00 0f  	li	a6, 240
ffffffc080202838: b7 02 11 00  	lui	t0, 272
ffffffc08020283c: 85 48	li	a7, 1
ffffffc08020283e: 01 a8	j	0xffffffc08020284e <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x1b0>
ffffffc080202840: 85 06	addi	a3, a3, 1
ffffffc080202842: 81 45	li	a1, 0
ffffffc080202844: 01 46	li	a2, 0
ffffffc080202846: 73 00 00 00  	ecall	
ffffffc08020284a: 63 8f e6 04  	beq	a3, a4, 0xffffffc0802028a8 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x20a>
ffffffc08020284e: 83 85 06 00  	lb	a1, 0(a3)
ffffffc080202852: 13 f5 f5 0f  	andi	a0, a1, 255
ffffffc080202856: e3 d5 05 fe  	bgez	a1, 0xffffffc080202840 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x1a2>
ffffffc08020285a: 03 c6 16 00  	lbu	a2, 1(a3)
ffffffc08020285e: 93 75 f5 01  	andi	a1, a0, 31
ffffffc080202862: 13 76 f6 03  	andi	a2, a2, 63
ffffffc080202866: 63 77 a3 02  	bgeu	t1, a0, 0xffffffc080202894 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x1f6>
ffffffc08020286a: 83 c7 26 00  	lbu	a5, 2(a3)
ffffffc08020286e: 1a 06	slli	a2, a2, 6
ffffffc080202870: 93 f7 f7 03  	andi	a5, a5, 63
ffffffc080202874: 5d 8e	or	a2, a2, a5
ffffffc080202876: 63 64 05 03  	bltu	a0, a6, 0xffffffc08020289e <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x200>
ffffffc08020287a: 03 c5 36 00  	lbu	a0, 3(a3)
ffffffc08020287e: f6 15	slli	a1, a1, 61
ffffffc080202880: ad 91	srli	a1, a1, 43
ffffffc080202882: 1a 06	slli	a2, a2, 6
ffffffc080202884: 13 75 f5 03  	andi	a0, a0, 63
ffffffc080202888: 51 8d	or	a0, a0, a2
ffffffc08020288a: 4d 8d	or	a0, a0, a1
ffffffc08020288c: 63 0e 55 00  	beq	a0, t0, 0xffffffc0802028a8 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x20a>
ffffffc080202890: 91 06	addi	a3, a3, 4
ffffffc080202892: 45 bf	j	0xffffffc080202842 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x1a4>
ffffffc080202894: 89 06	addi	a3, a3, 2
ffffffc080202896: 13 95 65 00  	slli	a0, a1, 6
ffffffc08020289a: 51 8d	or	a0, a0, a2
ffffffc08020289c: 5d b7	j	0xffffffc080202842 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x1a4>
ffffffc08020289e: 8d 06	addi	a3, a3, 3
ffffffc0802028a0: 13 95 c5 00  	slli	a0, a1, 12
ffffffc0802028a4: 51 8d	or	a0, a0, a2
ffffffc0802028a6: 71 bf	j	0xffffffc080202842 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb43f985b762834cc+0x1a4>
ffffffc0802028a8: 01 45	li	a0, 0
ffffffc0802028aa: e2 60	ld	ra, 24(sp)
ffffffc0802028ac: 42 64	ld	s0, 16(sp)
ffffffc0802028ae: 05 61	addi	sp, sp, 32
ffffffc0802028b0: 82 80	ret
ffffffc0802028b2: 5d 71	addi	sp, sp, -80
ffffffc0802028b4: 86 e4	sd	ra, 72(sp)
ffffffc0802028b6: a2 e0	sd	s0, 64(sp)
ffffffc0802028b8: 80 08	addi	s0, sp, 80
ffffffc0802028ba: 08 61	ld	a0, 0(a0)
ffffffc0802028bc: 90 75	ld	a2, 40(a1)
ffffffc0802028be: 94 71	ld	a3, 32(a1)
ffffffc0802028c0: 23 3c a4 fa  	sd	a0, -72(s0)
ffffffc0802028c4: 23 34 c4 fe  	sd	a2, -24(s0)
ffffffc0802028c8: 23 30 d4 fe  	sd	a3, -32(s0)
ffffffc0802028cc: 88 6d	ld	a0, 24(a1)
ffffffc0802028ce: 90 69	ld	a2, 16(a1)
ffffffc0802028d0: 94 65	ld	a3, 8(a1)
ffffffc0802028d2: 8c 61	ld	a1, 0(a1)
ffffffc0802028d4: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc0802028d8: 23 38 c4 fc  	sd	a2, -48(s0)
ffffffc0802028dc: 23 34 d4 fc  	sd	a3, -56(s0)
ffffffc0802028e0: 23 30 b4 fc  	sd	a1, -64(s0)

ffffffc0802028e4 <.LBB34_1>:
ffffffc0802028e4: 97 25 00 00  	auipc	a1, 2
ffffffc0802028e8: 93 85 45 f0  	addi	a1, a1, -252
ffffffc0802028ec: 13 05 84 fb  	addi	a0, s0, -72
ffffffc0802028f0: 13 06 04 fc  	addi	a2, s0, -64
ffffffc0802028f4: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc0802028f8: e7 80 20 33  	jalr	818(ra)
ffffffc0802028fc: a6 60	ld	ra, 72(sp)
ffffffc0802028fe: 06 64	ld	s0, 64(sp)
ffffffc080202900: 61 61	addi	sp, sp, 80
ffffffc080202902: 82 80	ret

ffffffc080202904 <_$LT$log..Level$u20$as$u20$core..fmt..Display$GT$::fmt::hdcd570d8b8ea9bad>:
ffffffc080202904: 41 11	addi	sp, sp, -16
ffffffc080202906: 06 e4	sd	ra, 8(sp)
ffffffc080202908: 22 e0	sd	s0, 0(sp)
ffffffc08020290a: 00 08	addi	s0, sp, 16
ffffffc08020290c: 08 61	ld	a0, 0(a0)
ffffffc08020290e: 12 05	slli	a0, a0, 4

ffffffc080202910 <.LBB35_1>:
ffffffc080202910: 17 26 00 00  	auipc	a2, 2
ffffffc080202914: 13 06 86 ff  	addi	a2, a2, -8
ffffffc080202918: 32 95	add	a0, a0, a2
ffffffc08020291a: 14 61	ld	a3, 0(a0)
ffffffc08020291c: 10 65	ld	a2, 8(a0)
ffffffc08020291e: 2e 85	mv	a0, a1
ffffffc080202920: b6 85	mv	a1, a3
ffffffc080202922: a2 60	ld	ra, 8(sp)
ffffffc080202924: 02 64	ld	s0, 0(sp)
ffffffc080202926: 41 01	addi	sp, sp, 16
ffffffc080202928: 17 f3 ff ff  	auipc	t1, 1048575
ffffffc08020292c: 67 00 e3 55  	jr	1374(t1)
ffffffc080202930: 41 11	addi	sp, sp, -16
ffffffc080202932: 06 e4	sd	ra, 8(sp)
ffffffc080202934: 22 e0	sd	s0, 0(sp)
ffffffc080202936: 00 08	addi	s0, sp, 16
ffffffc080202938: 01 45	li	a0, 0
ffffffc08020293a: a2 60	ld	ra, 8(sp)
ffffffc08020293c: 02 64	ld	s0, 0(sp)
ffffffc08020293e: 41 01	addi	sp, sp, 16
ffffffc080202940: 82 80	ret
ffffffc080202942: 41 11	addi	sp, sp, -16
ffffffc080202944: 06 e4	sd	ra, 8(sp)
ffffffc080202946: 22 e0	sd	s0, 0(sp)
ffffffc080202948: 00 08	addi	s0, sp, 16
ffffffc08020294a: a2 60	ld	ra, 8(sp)
ffffffc08020294c: 02 64	ld	s0, 0(sp)
ffffffc08020294e: 41 01	addi	sp, sp, 16
ffffffc080202950: 82 80	ret
ffffffc080202952: 41 11	addi	sp, sp, -16
ffffffc080202954: 06 e4	sd	ra, 8(sp)
ffffffc080202956: 22 e0	sd	s0, 0(sp)
ffffffc080202958: 00 08	addi	s0, sp, 16
ffffffc08020295a: a2 60	ld	ra, 8(sp)
ffffffc08020295c: 02 64	ld	s0, 0(sp)
ffffffc08020295e: 41 01	addi	sp, sp, 16
ffffffc080202960: 82 80	ret
ffffffc080202962: 41 11	addi	sp, sp, -16
ffffffc080202964: 06 e4	sd	ra, 8(sp)
ffffffc080202966: 22 e0	sd	s0, 0(sp)
ffffffc080202968: 00 08	addi	s0, sp, 16
ffffffc08020296a: a2 60	ld	ra, 8(sp)
ffffffc08020296c: 02 64	ld	s0, 0(sp)
ffffffc08020296e: 41 01	addi	sp, sp, 16
ffffffc080202970: 82 80	ret
ffffffc080202972: 35 71	addi	sp, sp, -160
ffffffc080202974: 06 ed	sd	ra, 152(sp)
ffffffc080202976: 22 e9	sd	s0, 144(sp)
ffffffc080202978: 26 e5	sd	s1, 136(sp)
ffffffc08020297a: 4a e1	sd	s2, 128(sp)
ffffffc08020297c: ce fc	sd	s3, 120(sp)
ffffffc08020297e: d2 f8	sd	s4, 112(sp)
ffffffc080202980: d6 f4	sd	s5, 104(sp)
ffffffc080202982: da f0	sd	s6, 96(sp)
ffffffc080202984: 00 11	addi	s0, sp, 160
ffffffc080202986: ae 84	mv	s1, a1
ffffffc080202988: 83 ba 85 02  	ld	s5, 40(a1)
ffffffc08020298c: 03 b9 05 02  	ld	s2, 32(a1)
ffffffc080202990: 03 ba 8a 01  	ld	s4, 24(s5)

ffffffc080202994 <.LBB40_9>:
ffffffc080202994: 97 25 00 00  	auipc	a1, 2
ffffffc080202998: 93 85 45 fd  	addi	a1, a1, -44
ffffffc08020299c: 39 46	li	a2, 14
ffffffc08020299e: 4a 85	mv	a0, s2
ffffffc0802029a0: 02 9a	jalr	s4
ffffffc0802029a2: 85 49	li	s3, 1
ffffffc0802029a4: 79 ed	bnez	a0, 0xffffffc080202a82 <.LBB40_16+0x10>
ffffffc0802029a6: 03 eb 04 03  	lwu	s6, 48(s1)
ffffffc0802029aa: 13 75 4b 00  	andi	a0, s6, 4
ffffffc0802029ae: 1d e5	bnez	a0, 0xffffffc0802029dc <.LBB40_12>

ffffffc0802029b0 <.LBB40_10>:
ffffffc0802029b0: 97 15 00 00  	auipc	a1, 1
ffffffc0802029b4: 93 85 85 7c  	addi	a1, a1, 1992
ffffffc0802029b8: 05 46	li	a2, 1
ffffffc0802029ba: 85 49	li	s3, 1
ffffffc0802029bc: 4a 85	mv	a0, s2
ffffffc0802029be: 02 9a	jalr	s4
ffffffc0802029c0: 69 e1	bnez	a0, 0xffffffc080202a82 <.LBB40_16+0x10>

ffffffc0802029c2 <.LBB40_11>:
ffffffc0802029c2: 97 25 00 00  	auipc	a1, 2
ffffffc0802029c6: 93 85 45 fb  	addi	a1, a1, -76
ffffffc0802029ca: 09 46	li	a2, 2
ffffffc0802029cc: 26 85	mv	a0, s1
ffffffc0802029ce: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc0802029d2: e7 80 80 4b  	jalr	1208(ra)
ffffffc0802029d6: 85 49	li	s3, 1
ffffffc0802029d8: 49 cd	beqz	a0, 0xffffffc080202a72 <.LBB40_16>
ffffffc0802029da: 65 a0	j	0xffffffc080202a82 <.LBB40_16+0x10>

ffffffc0802029dc <.LBB40_12>:
ffffffc0802029dc: 97 15 00 00  	auipc	a1, 1
ffffffc0802029e0: 93 85 a5 79  	addi	a1, a1, 1946
ffffffc0802029e4: 09 46	li	a2, 2
ffffffc0802029e6: 4a 85	mv	a0, s2
ffffffc0802029e8: 02 9a	jalr	s4
ffffffc0802029ea: 41 ed	bnez	a0, 0xffffffc080202a82 <.LBB40_16+0x10>
ffffffc0802029ec: 85 49	li	s3, 1
ffffffc0802029ee: a3 0f 34 f7  	sb	s3, -129(s0)
ffffffc0802029f2: 23 30 24 f7  	sd	s2, -160(s0)
ffffffc0802029f6: 23 34 54 f7  	sd	s5, -152(s0)
ffffffc0802029fa: 13 05 f4 f7  	addi	a0, s0, -129
ffffffc0802029fe: 23 38 a4 f6  	sd	a0, -144(s0)
ffffffc080202a02: c8 58	lw	a0, 52(s1)
ffffffc080202a04: 83 85 84 03  	lb	a1, 56(s1)
ffffffc080202a08: 90 60	ld	a2, 0(s1)
ffffffc080202a0a: 94 64	ld	a3, 8(s1)
ffffffc080202a0c: 98 68	ld	a4, 16(s1)
ffffffc080202a0e: 9c 6c	ld	a5, 24(s1)
ffffffc080202a10: 23 28 64 fb  	sw	s6, -80(s0)
ffffffc080202a14: 23 2a a4 fa  	sw	a0, -76(s0)
ffffffc080202a18: 23 0c b4 fa  	sb	a1, -72(s0)
ffffffc080202a1c: 23 30 c4 f8  	sd	a2, -128(s0)
ffffffc080202a20: 23 34 d4 f8  	sd	a3, -120(s0)
ffffffc080202a24: 23 38 e4 f8  	sd	a4, -112(s0)
ffffffc080202a28: 23 3c f4 f8  	sd	a5, -104(s0)
ffffffc080202a2c: 13 05 04 f6  	addi	a0, s0, -160
ffffffc080202a30: 23 30 a4 fa  	sd	a0, -96(s0)

ffffffc080202a34 <.LBB40_13>:
ffffffc080202a34: 17 25 00 00  	auipc	a0, 2
ffffffc080202a38: 13 05 45 87  	addi	a0, a0, -1932
ffffffc080202a3c: 23 34 a4 fa  	sd	a0, -88(s0)

ffffffc080202a40 <.LBB40_14>:
ffffffc080202a40: 97 25 00 00  	auipc	a1, 2
ffffffc080202a44: 93 85 65 f3  	addi	a1, a1, -202
ffffffc080202a48: 13 05 04 f8  	addi	a0, s0, -128
ffffffc080202a4c: 09 46	li	a2, 2
ffffffc080202a4e: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080202a52: e7 80 80 43  	jalr	1080(ra)
ffffffc080202a56: 15 e5	bnez	a0, 0xffffffc080202a82 <.LBB40_16+0x10>

ffffffc080202a58 <.LBB40_15>:
ffffffc080202a58: 97 15 00 00  	auipc	a1, 1
ffffffc080202a5c: 93 85 c5 71  	addi	a1, a1, 1820
ffffffc080202a60: 13 05 04 f6  	addi	a0, s0, -160
ffffffc080202a64: 09 46	li	a2, 2
ffffffc080202a66: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080202a6a: e7 80 20 93  	jalr	-1742(ra)
ffffffc080202a6e: 85 49	li	s3, 1
ffffffc080202a70: 09 e9	bnez	a0, 0xffffffc080202a82 <.LBB40_16+0x10>

ffffffc080202a72 <.LBB40_16>:
ffffffc080202a72: 97 15 00 00  	auipc	a1, 1
ffffffc080202a76: 93 85 75 70  	addi	a1, a1, 1799
ffffffc080202a7a: 05 46	li	a2, 1
ffffffc080202a7c: 4a 85	mv	a0, s2
ffffffc080202a7e: 02 9a	jalr	s4
ffffffc080202a80: aa 89	mv	s3, a0
ffffffc080202a82: 4e 85	mv	a0, s3
ffffffc080202a84: ea 60	ld	ra, 152(sp)
ffffffc080202a86: 4a 64	ld	s0, 144(sp)
ffffffc080202a88: aa 64	ld	s1, 136(sp)
ffffffc080202a8a: 0a 69	ld	s2, 128(sp)
ffffffc080202a8c: e6 79	ld	s3, 120(sp)
ffffffc080202a8e: 46 7a	ld	s4, 112(sp)
ffffffc080202a90: a6 7a	ld	s5, 104(sp)
ffffffc080202a92: 06 7b	ld	s6, 96(sp)
ffffffc080202a94: 0d 61	addi	sp, sp, 160
ffffffc080202a96: 82 80	ret

ffffffc080202a98 <fake_main>:
ffffffc080202a98: 41 11	addi	sp, sp, -16
ffffffc080202a9a: 06 e4	sd	ra, 8(sp)
ffffffc080202a9c: 22 e0	sd	s0, 0(sp)
ffffffc080202a9e: 00 08	addi	s0, sp, 16
ffffffc080202aa0: 7d 55	li	a0, -1
ffffffc080202aa2: 1a 15	slli	a0, a0, 38
ffffffc080202aa4: 2a 91	add	sp, sp, a0

ffffffc080202aa6 <.Lpcrel_hi2>:
ffffffc080202aa6: 97 02 00 00  	auipc	t0, 0
ffffffc080202aaa: 93 82 42 01  	addi	t0, t0, 20
ffffffc080202aae: aa 92	add	t0, t0, a0
ffffffc080202ab0: 82 82	jr	t0
ffffffc080202ab2: a2 60	ld	ra, 8(sp)
ffffffc080202ab4: 02 64	ld	s0, 0(sp)
ffffffc080202ab6: 41 01	addi	sp, sp, 16
ffffffc080202ab8: 82 80	ret

ffffffc080202aba <rust_main>:
ffffffc080202aba: 55 71	addi	sp, sp, -208
ffffffc080202abc: 86 e5	sd	ra, 200(sp)
ffffffc080202abe: a2 e1	sd	s0, 192(sp)
ffffffc080202ac0: 26 fd	sd	s1, 184(sp)
ffffffc080202ac2: 4a f9	sd	s2, 176(sp)
ffffffc080202ac4: 4e f5	sd	s3, 168(sp)
ffffffc080202ac6: 80 09	addi	s0, sp, 208
ffffffc080202ac8: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc080202acc: e7 80 80 53  	jalr	1336(ra)

ffffffc080202ad0 <.LBB42_10>:
ffffffc080202ad0: 17 25 00 00  	auipc	a0, 2
ffffffc080202ad4: 13 05 85 01  	addi	a0, a0, 24
ffffffc080202ad8: 23 38 a4 f2  	sd	a0, -208(s0)

ffffffc080202adc <.LBB42_11>:
ffffffc080202adc: 17 f5 ff ff  	auipc	a0, 1048575
ffffffc080202ae0: 13 05 a5 7b  	addi	a0, a0, 1978
ffffffc080202ae4: 23 3c a4 f2  	sd	a0, -200(s0)
ffffffc080202ae8: 13 09 04 fd  	addi	s2, s0, -48
ffffffc080202aec: 23 34 24 f5  	sd	s2, -184(s0)

ffffffc080202af0 <.LBB42_12>:
ffffffc080202af0: 17 25 00 00  	auipc	a0, 2
ffffffc080202af4: 13 05 05 e9  	addi	a0, a0, -368
ffffffc080202af8: 23 38 a4 f4  	sd	a0, -176(s0)
ffffffc080202afc: 09 45	li	a0, 2
ffffffc080202afe: 23 3c a4 f4  	sd	a0, -168(s0)
ffffffc080202b02: 23 30 04 f6  	sd	zero, -160(s0)
ffffffc080202b06: 13 05 04 f3  	addi	a0, s0, -208
ffffffc080202b0a: 23 38 a4 f6  	sd	a0, -144(s0)
ffffffc080202b0e: 85 44	li	s1, 1
ffffffc080202b10: 23 3c 94 f6  	sd	s1, -136(s0)

ffffffc080202b14 <.LBB42_13>:
ffffffc080202b14: 97 25 00 00  	auipc	a1, 2
ffffffc080202b18: 93 85 45 cd  	addi	a1, a1, -812
ffffffc080202b1c: 13 05 84 f4  	addi	a0, s0, -184
ffffffc080202b20: 13 06 04 f5  	addi	a2, s0, -176
ffffffc080202b24: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080202b28: e7 80 20 10  	jalr	258(ra)
ffffffc080202b2c: 63 11 05 16  	bnez	a0, 0xffffffc080202c8e <.LBB42_28>
ffffffc080202b30: 23 38 24 f3  	sd	s2, -208(s0)

ffffffc080202b34 <.LBB42_14>:
ffffffc080202b34: 17 25 00 00  	auipc	a0, 2
ffffffc080202b38: 13 05 c5 fd  	addi	a0, a0, -36
ffffffc080202b3c: 23 38 a4 f4  	sd	a0, -176(s0)
ffffffc080202b40: 23 3c 94 f4  	sd	s1, -168(s0)
ffffffc080202b44: 23 30 04 f6  	sd	zero, -160(s0)

ffffffc080202b48 <.LBB42_15>:
ffffffc080202b48: 17 29 00 00  	auipc	s2, 2
ffffffc080202b4c: 13 09 09 e3  	addi	s2, s2, -464
ffffffc080202b50: 23 38 24 f7  	sd	s2, -144(s0)
ffffffc080202b54: 23 3c 04 f6  	sd	zero, -136(s0)

ffffffc080202b58 <.LBB42_16>:
ffffffc080202b58: 97 25 00 00  	auipc	a1, 2
ffffffc080202b5c: 93 85 05 c9  	addi	a1, a1, -880
ffffffc080202b60: 13 05 04 f3  	addi	a0, s0, -208
ffffffc080202b64: 13 06 04 f5  	addi	a2, s0, -176
ffffffc080202b68: 93 09 04 f3  	addi	s3, s0, -208
ffffffc080202b6c: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080202b70: e7 80 a0 0b  	jalr	186(ra)
ffffffc080202b74: 63 1d 05 10  	bnez	a0, 0xffffffc080202c8e <.LBB42_28>
ffffffc080202b78: 12 85	mv	a0, tp
ffffffc080202b7a: 23 30 a4 f4  	sd	a0, -192(s0)
ffffffc080202b7e: 13 05 04 f4  	addi	a0, s0, -192
ffffffc080202b82: 23 38 a4 f2  	sd	a0, -208(s0)

ffffffc080202b86 <.LBB42_17>:
ffffffc080202b86: 17 f5 ff ff  	auipc	a0, 1048575
ffffffc080202b8a: 13 05 e5 ff  	addi	a0, a0, -2
ffffffc080202b8e: 23 3c a4 f2  	sd	a0, -200(s0)
ffffffc080202b92: 13 05 04 fd  	addi	a0, s0, -48
ffffffc080202b96: 23 34 a4 f4  	sd	a0, -184(s0)

ffffffc080202b9a <.LBB42_18>:
ffffffc080202b9a: 17 25 00 00  	auipc	a0, 2
ffffffc080202b9e: 13 05 e5 fa  	addi	a0, a0, -82
ffffffc080202ba2: 23 38 a4 f4  	sd	a0, -176(s0)
ffffffc080202ba6: 89 44	li	s1, 2
ffffffc080202ba8: 23 3c 94 f4  	sd	s1, -168(s0)
ffffffc080202bac: 23 30 04 f6  	sd	zero, -160(s0)
ffffffc080202bb0: 23 38 34 f7  	sd	s3, -144(s0)
ffffffc080202bb4: 05 45	li	a0, 1
ffffffc080202bb6: 23 3c a4 f6  	sd	a0, -136(s0)

ffffffc080202bba <.LBB42_19>:
ffffffc080202bba: 97 25 00 00  	auipc	a1, 2
ffffffc080202bbe: 93 85 e5 c2  	addi	a1, a1, -978
ffffffc080202bc2: 13 05 84 f4  	addi	a0, s0, -184
ffffffc080202bc6: 13 06 04 f5  	addi	a2, s0, -176
ffffffc080202bca: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080202bce: e7 80 c0 05  	jalr	92(ra)
ffffffc080202bd2: 55 ed	bnez	a0, 0xffffffc080202c8e <.LBB42_28>

ffffffc080202bd4 <.LBB42_20>:
ffffffc080202bd4: 17 45 02 02  	auipc	a0, 8228
ffffffc080202bd8: 13 05 45 55  	addi	a0, a0, 1364
ffffffc080202bdc: 08 61	ld	a0, 0(a0)
ffffffc080202bde: 63 f1 a4 0a  	bgeu	s1, a0, 0xffffffc080202c80 <.LBB42_27+0x26>

ffffffc080202be2 <.LBB42_21>:
ffffffc080202be2: 17 45 02 02  	auipc	a0, 8228
ffffffc080202be6: 13 05 e5 53  	addi	a0, a0, 1342
ffffffc080202bea: 08 61	ld	a0, 0(a0)
ffffffc080202bec: 89 45	li	a1, 2
ffffffc080202bee: 0f 00 30 02  	fence	r, rw
ffffffc080202bf2: 63 0b b5 00  	beq	a0, a1, 0xffffffc080202c08 <.LBB42_24>

ffffffc080202bf6 <.LBB42_22>:
ffffffc080202bf6: 97 25 00 00  	auipc	a1, 2
ffffffc080202bfa: 93 85 25 cc  	addi	a1, a1, -830

ffffffc080202bfe <.LBB42_23>:
ffffffc080202bfe: 17 25 00 00  	auipc	a0, 2
ffffffc080202c02: 13 05 a5 d6  	addi	a0, a0, -662
ffffffc080202c06: 39 a0	j	0xffffffc080202c14 <.LBB42_24+0xc>

ffffffc080202c08 <.LBB42_24>:
ffffffc080202c08: 17 35 00 00  	auipc	a0, 3
ffffffc080202c0c: 13 05 05 45  	addi	a0, a0, 1104
ffffffc080202c10: 0c 61	ld	a1, 0(a0)
ffffffc080202c12: 4a 85	mv	a0, s2
ffffffc080202c14: 0d 46	li	a2, 3
ffffffc080202c16: 23 38 c4 f4  	sd	a2, -176(s0)

ffffffc080202c1a <.LBB42_25>:
ffffffc080202c1a: 17 26 00 00  	auipc	a2, 2
ffffffc080202c1e: 13 06 66 f6  	addi	a2, a2, -154
ffffffc080202c22: 23 3c c4 f4  	sd	a2, -168(s0)
ffffffc080202c26: a1 46	li	a3, 8
ffffffc080202c28: 23 30 d4 f6  	sd	a3, -160(s0)

ffffffc080202c2c <.LBB42_26>:
ffffffc080202c2c: 17 27 00 00  	auipc	a4, 2
ffffffc080202c30: 13 07 47 f4  	addi	a4, a4, -188
ffffffc080202c34: 23 34 e4 f6  	sd	a4, -152(s0)
ffffffc080202c38: 05 47	li	a4, 1
ffffffc080202c3a: 23 38 e4 f6  	sd	a4, -144(s0)
ffffffc080202c3e: 23 3c 04 f6  	sd	zero, -136(s0)
ffffffc080202c42: 23 34 24 f9  	sd	s2, -120(s0)
ffffffc080202c46: 23 38 04 f8  	sd	zero, -112(s0)
ffffffc080202c4a: 23 3c 04 f8  	sd	zero, -104(s0)
ffffffc080202c4e: 23 30 c4 fa  	sd	a2, -96(s0)
ffffffc080202c52: 23 34 d4 fa  	sd	a3, -88(s0)
ffffffc080202c56: 23 38 04 fa  	sd	zero, -80(s0)

ffffffc080202c5a <.LBB42_27>:
ffffffc080202c5a: 17 26 00 00  	auipc	a2, 2
ffffffc080202c5e: 13 06 e6 f2  	addi	a2, a2, -210
ffffffc080202c62: 23 3c c4 fa  	sd	a2, -72(s0)
ffffffc080202c66: 6d 46	li	a2, 27
ffffffc080202c68: 23 30 c4 fc  	sd	a2, -64(s0)
ffffffc080202c6c: 13 06 d0 03  	li	a2, 61
ffffffc080202c70: 02 16	slli	a2, a2, 32
ffffffc080202c72: 05 06	addi	a2, a2, 1
ffffffc080202c74: 23 34 c4 fc  	sd	a2, -56(s0)
ffffffc080202c78: 90 75	ld	a2, 40(a1)
ffffffc080202c7a: 93 05 04 f5  	addi	a1, s0, -176
ffffffc080202c7e: 02 96	jalr	a2
ffffffc080202c80: ae 60	ld	ra, 200(sp)
ffffffc080202c82: 0e 64	ld	s0, 192(sp)
ffffffc080202c84: ea 74	ld	s1, 184(sp)
ffffffc080202c86: 4a 79	ld	s2, 176(sp)
ffffffc080202c88: aa 79	ld	s3, 168(sp)
ffffffc080202c8a: 69 61	addi	sp, sp, 208
ffffffc080202c8c: 82 80	ret

ffffffc080202c8e <.LBB42_28>:
ffffffc080202c8e: 17 25 00 00  	auipc	a0, 2
ffffffc080202c92: 13 05 a5 b8  	addi	a0, a0, -1142

ffffffc080202c96 <.LBB42_29>:
ffffffc080202c96: 17 26 00 00  	auipc	a2, 2
ffffffc080202c9a: 13 06 26 bb  	addi	a2, a2, -1102

ffffffc080202c9e <.LBB42_30>:
ffffffc080202c9e: 97 26 00 00  	auipc	a3, 2
ffffffc080202ca2: 93 86 a6 be  	addi	a3, a3, -1046
ffffffc080202ca6: 93 05 04 fd  	addi	a1, s0, -48
ffffffc080202caa: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080202cae: e7 80 40 6f  	jalr	1780(ra)
ffffffc080202cb2: 00 00	unimp	

Disassembly of section .plt:

ffffffc080202cc0 <.plt>:
ffffffc080202cc0: 97 33 00 00  	auipc	t2, 3
ffffffc080202cc4: 33 03 c3 41  	sub	t1, t1, t3
ffffffc080202cc8: 03 be 03 3a  	ld	t3, 928(t2)
ffffffc080202ccc: 13 03 43 fd  	addi	t1, t1, -44
ffffffc080202cd0: 93 82 03 3a  	addi	t0, t2, 928
ffffffc080202cd4: 13 53 13 00  	srli	t1, t1, 1
ffffffc080202cd8: 83 b2 82 00  	ld	t0, 8(t0)
ffffffc080202cdc: 67 00 0e 00  	jr	t3
ffffffc080202ce0: 17 3e 00 00  	auipc	t3, 3
ffffffc080202ce4: 03 3e 0e 39  	ld	t3, 912(t3)
ffffffc080202ce8: 67 03 0e 00  	jalr	t1, t3
ffffffc080202cec: 13 00 00 00  	nop
ffffffc080202cf0: 17 3e 00 00  	auipc	t3, 3
ffffffc080202cf4: 03 3e 8e 38  	ld	t3, 904(t3)
ffffffc080202cf8: 67 03 0e 00  	jalr	t1, t3
ffffffc080202cfc: 13 00 00 00  	nop
ffffffc080202d00: 17 3e 00 00  	auipc	t3, 3
ffffffc080202d04: 03 3e 0e 38  	ld	t3, 896(t3)
ffffffc080202d08: 67 03 0e 00  	jalr	t1, t3
ffffffc080202d0c: 13 00 00 00  	nop
ffffffc080202d10: 17 3e 00 00  	auipc	t3, 3
ffffffc080202d14: 03 3e 8e 37  	ld	t3, 888(t3)
ffffffc080202d18: 67 03 0e 00  	jalr	t1, t3
ffffffc080202d1c: 13 00 00 00  	nop
ffffffc080202d20: 17 3e 00 00  	auipc	t3, 3
ffffffc080202d24: 03 3e 0e 37  	ld	t3, 880(t3)
ffffffc080202d28: 67 03 0e 00  	jalr	t1, t3
ffffffc080202d2c: 13 00 00 00  	nop
ffffffc080202d30: 17 3e 00 00  	auipc	t3, 3
ffffffc080202d34: 03 3e 8e 36  	ld	t3, 872(t3)
ffffffc080202d38: 67 03 0e 00  	jalr	t1, t3
ffffffc080202d3c: 13 00 00 00  	nop
ffffffc080202d40: 17 3e 00 00  	auipc	t3, 3
ffffffc080202d44: 03 3e 0e 36  	ld	t3, 864(t3)
ffffffc080202d48: 67 03 0e 00  	jalr	t1, t3
ffffffc080202d4c: 13 00 00 00  	nop
ffffffc080202d50: 17 3e 00 00  	auipc	t3, 3
ffffffc080202d54: 03 3e 8e 35  	ld	t3, 856(t3)
ffffffc080202d58: 67 03 0e 00  	jalr	t1, t3
ffffffc080202d5c: 13 00 00 00  	nop
ffffffc080202d60: 17 3e 00 00  	auipc	t3, 3
ffffffc080202d64: 03 3e 0e 35  	ld	t3, 848(t3)
ffffffc080202d68: 67 03 0e 00  	jalr	t1, t3
ffffffc080202d6c: 13 00 00 00  	nop
ffffffc080202d70: 17 3e 00 00  	auipc	t3, 3
ffffffc080202d74: 03 3e 8e 34  	ld	t3, 840(t3)
ffffffc080202d78: 67 03 0e 00  	jalr	t1, t3
ffffffc080202d7c: 13 00 00 00  	nop
ffffffc080202d80: 17 3e 00 00  	auipc	t3, 3
ffffffc080202d84: 03 3e 0e 34  	ld	t3, 832(t3)
ffffffc080202d88: 67 03 0e 00  	jalr	t1, t3
ffffffc080202d8c: 13 00 00 00  	nop
ffffffc080202d90: 17 3e 00 00  	auipc	t3, 3
ffffffc080202d94: 03 3e 8e 33  	ld	t3, 824(t3)
ffffffc080202d98: 67 03 0e 00  	jalr	t1, t3
ffffffc080202d9c: 13 00 00 00  	nop
ffffffc080202da0: 17 3e 00 00  	auipc	t3, 3
ffffffc080202da4: 03 3e 0e 33  	ld	t3, 816(t3)
ffffffc080202da8: 67 03 0e 00  	jalr	t1, t3
ffffffc080202dac: 13 00 00 00  	nop
ffffffc080202db0: 17 3e 00 00  	auipc	t3, 3
ffffffc080202db4: 03 3e 8e 32  	ld	t3, 808(t3)
ffffffc080202db8: 67 03 0e 00  	jalr	t1, t3
ffffffc080202dbc: 13 00 00 00  	nop
ffffffc080202dc0: 17 3e 00 00  	auipc	t3, 3
ffffffc080202dc4: 03 3e 0e 32  	ld	t3, 800(t3)
ffffffc080202dc8: 67 03 0e 00  	jalr	t1, t3
ffffffc080202dcc: 13 00 00 00  	nop
ffffffc080202dd0: 17 3e 00 00  	auipc	t3, 3
ffffffc080202dd4: 03 3e 8e 31  	ld	t3, 792(t3)
ffffffc080202dd8: 67 03 0e 00  	jalr	t1, t3
ffffffc080202ddc: 13 00 00 00  	nop
ffffffc080202de0: 17 3e 00 00  	auipc	t3, 3
ffffffc080202de4: 03 3e 0e 31  	ld	t3, 784(t3)
ffffffc080202de8: 67 03 0e 00  	jalr	t1, t3
ffffffc080202dec: 13 00 00 00  	nop
ffffffc080202df0: 17 3e 00 00  	auipc	t3, 3
ffffffc080202df4: 03 3e 8e 30  	ld	t3, 776(t3)
ffffffc080202df8: 67 03 0e 00  	jalr	t1, t3
ffffffc080202dfc: 13 00 00 00  	nop
ffffffc080202e00: 17 3e 00 00  	auipc	t3, 3
ffffffc080202e04: 03 3e 0e 30  	ld	t3, 768(t3)
ffffffc080202e08: 67 03 0e 00  	jalr	t1, t3
ffffffc080202e0c: 13 00 00 00  	nop
