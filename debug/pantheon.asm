
/home/kawaii/WorkSpace/Pantheon/kernel-qemu:	file format elf64-littleriscv

Disassembly of section .text:

0000000080200000 <stext>:
80200000: 2a 82        	mv	tp, a0

0000000080200002 <.Lpcrel_hi0>:
80200002: 17 21 00 00  	auipc	sp, 2
80200006: 03 31 61 47  	ld	sp, 1142(sp)
8020000a: 41 65        	lui	a0, 16
8020000c: 93 05 12 00  	addi	a1, tp, 1
80200010: 33 05 b5 02  	mul	a0, a0, a1
80200014: 2a 91        	add	sp, sp, a0

0000000080200016 <.Lpcrel_hi1>:
80200016: 97 22 00 00  	auipc	t0, 2
8020001a: 83 b2 a2 46  	ld	t0, 1130(t0)
8020001e: 93 d2 c2 00  	srli	t0, t0, 12
80200022: 7d 53        	li	t1, -1
80200024: 7e 13        	slli	t1, t1, 63
80200026: b3 e2 62 00  	or	t0, t0, t1
8020002a: 73 90 02 18  	csrw	satp, t0
8020002e: 73 00 00 12  	sfence.vma
80200032: 97 20 00 00  	auipc	ra, 2
80200036: e7 80 40 d2  	jalr	-732(ra)
		...
80200ffe: 00 00        	unimp	

0000000080201000 <strampoline>:
80201000: 35 71        	addi	sp, sp, -160
80201002: 06 ed        	sd	ra, 152(sp)
80201004: 0c 6d        	ld	a1, 24(a0)
80201006: 90 61        	ld	a2, 0(a1)
80201008: 94 65        	ld	a3, 8(a1)
8020100a: 32 fc        	sd	a2, 56(sp)
8020100c: b6 e0        	sd	a3, 64(sp)
8020100e: 8c 49        	lw	a1, 16(a1)
80201010: 08 69        	ld	a0, 16(a0)
80201012: ae c6        	sw	a1, 76(sp)
80201014: 11 e5        	bnez	a0, 0x80201020 <strampoline+0x20>
80201016: 97 00 00 00  	auipc	ra, 0
8020101a: e7 80 80 7e  	jalr	2024(ra)
8020101e: 00 00        	unimp	
80201020: aa e8        	sd	a0, 80(sp)
80201022: 28 18        	addi	a0, sp, 56
80201024: 2a e4        	sd	a0, 8(sp)

0000000080201026 <.LBB0_5>:
80201026: 17 15 00 00  	auipc	a0, 1
8020102a: 13 05 e5 e0  	addi	a0, a0, -498
8020102e: 2a e8        	sd	a0, 16(sp)
80201030: e8 00        	addi	a0, sp, 76
80201032: 2a ec        	sd	a0, 24(sp)

0000000080201034 <.LBB0_6>:
80201034: 17 15 00 00  	auipc	a0, 1
80201038: 13 05 25 9e  	addi	a0, a0, -1566
8020103c: 2a f0        	sd	a0, 32(sp)
8020103e: 88 08        	addi	a0, sp, 80
80201040: 2a f4        	sd	a0, 40(sp)

0000000080201042 <.LBB0_7>:
80201042: 17 15 00 00  	auipc	a0, 1
80201046: 13 05 25 e0  	addi	a0, a0, -510
8020104a: 2a f8        	sd	a0, 48(sp)
8020104c: 08 09        	addi	a0, sp, 144
8020104e: aa ec        	sd	a0, 88(sp)

0000000080201050 <.LBB0_8>:
80201050: 17 35 00 00  	auipc	a0, 3
80201054: 13 05 05 fb  	addi	a0, a0, -80
80201058: aa f0        	sd	a0, 96(sp)
8020105a: 11 45        	li	a0, 4
8020105c: aa f4        	sd	a0, 104(sp)
8020105e: 82 f8        	sd	zero, 112(sp)
80201060: 28 00        	addi	a0, sp, 8
80201062: 2a e1        	sd	a0, 128(sp)
80201064: 0d 45        	li	a0, 3
80201066: 2a e5        	sd	a0, 136(sp)

0000000080201068 <.LBB0_9>:
80201068: 97 35 00 00  	auipc	a1, 3
8020106c: 93 85 85 05  	addi	a1, a1, 88
80201070: a8 08        	addi	a0, sp, 88
80201072: 90 10        	addi	a2, sp, 96
80201074: 97 10 00 00  	auipc	ra, 1
80201078: e7 80 20 81  	jalr	-2030(ra)
8020107c: 19 c5        	beqz	a0, 0x8020108a <.LBB0_9+0x22>
8020107e: 08 09        	addi	a0, sp, 144
80201080: 97 10 00 00  	auipc	ra, 1
80201084: e7 80 60 9a  	jalr	-1626(ra)
80201088: 00 00        	unimp	
8020108a: 97 10 00 00  	auipc	ra, 1
8020108e: e7 80 60 a3  	jalr	-1482(ra)
80201092: 00 00        	unimp	

0000000080201094 <core::ops::function::FnOnce::call_once::h17c4ae1b02f4a04b>:
80201094: 08 61        	ld	a0, 0(a0)
80201096: 01 a0        	j	0x80201096 <core::ops::function::FnOnce::call_once::h17c4ae1b02f4a04b+0x2>

0000000080201098 <core::panicking::panic_fmt::h0bed8dab6338d42a>:
80201098: 79 71        	addi	sp, sp, -48
8020109a: 06 f4        	sd	ra, 40(sp)

000000008020109c <.LBB2_1>:
8020109c: 17 16 00 00  	auipc	a2, 1
802010a0: 13 06 46 11  	addi	a2, a2, 276
802010a4: 32 e0        	sd	a2, 0(sp)

00000000802010a6 <.LBB2_2>:
802010a6: 17 36 00 00  	auipc	a2, 3
802010aa: 13 06 26 fb  	addi	a2, a2, -78
802010ae: 32 e4        	sd	a2, 8(sp)
802010b0: 2a e8        	sd	a0, 16(sp)
802010b2: 2e ec        	sd	a1, 24(sp)
802010b4: 05 45        	li	a0, 1
802010b6: 23 00 a1 02  	sb	a0, 32(sp)
802010ba: 0a 85        	mv	a0, sp
802010bc: 97 00 00 00  	auipc	ra, 0
802010c0: e7 80 40 f4  	jalr	-188(ra)
802010c4: 00 00        	unimp	

00000000802010c6 <core::ptr::drop_in_place$LT$$RF$core..iter..adapters..copied..Copied$LT$core..slice..iter..Iter$LT$u8$GT$$GT$$GT$::he14b127c3fbdb52d>:
802010c6: 82 80        	ret

00000000802010c8 <_$LT$T$u20$as$u20$core..any..Any$GT$::type_id::h1e577700b95d4275>:
802010c8: 17 35 00 00  	auipc	a0, 3
802010cc: 13 05 85 0d  	addi	a0, a0, 216
802010d0: 08 61        	ld	a0, 0(a0)
802010d2: 82 80        	ret

00000000802010d4 <core::fmt::num::imp::fmt_u64::h80f0e7019e8edac3>:
802010d4: 75 71        	addi	sp, sp, -144
802010d6: 06 e5        	sd	ra, 136(sp)
802010d8: 22 e1        	sd	s0, 128(sp)
802010da: a6 fc        	sd	s1, 120(sp)
802010dc: ca f8        	sd	s2, 112(sp)
802010de: ce f4        	sd	s3, 104(sp)
802010e0: d2 f0        	sd	s4, 96(sp)
802010e2: d6 ec        	sd	s5, 88(sp)
802010e4: da e8        	sd	s6, 80(sp)
802010e6: de e4        	sd	s7, 72(sp)
802010e8: e2 e0        	sd	s8, 64(sp)
802010ea: 66 fc        	sd	s9, 56(sp)
802010ec: 6a f8        	sd	s10, 48(sp)
802010ee: 6e f4        	sd	s11, 40(sp)
802010f0: b2 8b        	mv	s7, a2
802010f2: 13 57 45 00  	srli	a4, a0, 4
802010f6: 93 06 70 02  	li	a3, 39
802010fa: 93 07 10 27  	li	a5, 625

00000000802010fe <.LBB5_45>:
802010fe: 97 13 00 00  	auipc	t2, 1
80201102: 93 83 13 f6  	addi	t2, t2, -159
80201106: 63 72 f7 04  	bgeu	a4, a5, 0x8020114a <.LBB5_45+0x4c>
8020110a: 13 07 30 06  	li	a4, 99
8020110e: 63 66 a7 0c  	bltu	a4, a0, 0x802011da <.LBB5_46+0x8e>
80201112: 29 46        	li	a2, 10
80201114: 63 74 c5 10  	bgeu	a0, a2, 0x8020121c <.LBB5_46+0xd0>
80201118: fd 16        	addi	a3, a3, -1
8020111a: 13 06 11 00  	addi	a2, sp, 1
8020111e: 36 96        	add	a2, a2, a3
80201120: 1b 05 05 03  	addiw	a0, a0, 48
80201124: 23 00 a6 00  	sb	a0, 0(a2)
80201128: 13 06 11 00  	addi	a2, sp, 1
8020112c: 13 05 70 02  	li	a0, 39
80201130: b3 09 d5 40  	sub	s3, a0, a3
80201134: 63 9a 05 10  	bnez	a1, 0x80201248 <.LBB5_46+0xfc>
80201138: 03 a5 0b 03  	lw	a0, 48(s7)
8020113c: 93 05 80 02  	li	a1, 40
80201140: 33 8c d5 40  	sub	s8, a1, a3
80201144: 13 0a d0 02  	li	s4, 45
80201148: 19 aa        	j	0x8020125e <.LBB5_46+0x112>
8020114a: 81 46        	li	a3, 0

000000008020114c <.LBB5_46>:
8020114c: 17 37 00 00  	auipc	a4, 3
80201150: 13 07 c7 05  	addi	a4, a4, 92
80201154: 83 32 07 00  	ld	t0, 0(a4)
80201158: b9 67        	lui	a5, 14
8020115a: 1b 83 07 8f  	addiw	t1, a5, -1808
8020115e: 85 64        	lui	s1, 1
80201160: 1b 8e b4 47  	addiw	t3, s1, 1147
80201164: 13 08 c0 f9  	li	a6, -100
80201168: 93 08 11 00  	addi	a7, sp, 1
8020116c: 37 e4 f5 05  	lui	s0, 24414
80201170: 9b 0e f4 0f  	addiw	t4, s0, 255
80201174: 2a 87        	mv	a4, a0
80201176: 33 35 55 02  	mulhu	a0, a0, t0
8020117a: 2d 81        	srli	a0, a0, 11
8020117c: bb 07 65 02  	mulw	a5, a0, t1
80201180: b9 9f        	addw	a5, a5, a4
80201182: 13 96 07 03  	slli	a2, a5, 48
80201186: 49 92        	srli	a2, a2, 50
80201188: 33 06 c6 03  	mul	a2, a2, t3
8020118c: 93 54 16 01  	srli	s1, a2, 17
80201190: 41 82        	srli	a2, a2, 16
80201192: 13 76 e6 7f  	andi	a2, a2, 2046
80201196: bb 84 04 03  	mulw	s1, s1, a6
8020119a: a5 9f        	addw	a5, a5, s1
8020119c: c6 17        	slli	a5, a5, 49
8020119e: c1 93        	srli	a5, a5, 48
802011a0: 1e 96        	add	a2, a2, t2
802011a2: b3 84 d8 00  	add	s1, a7, a3
802011a6: 03 4f 06 00  	lbu	t5, 0(a2)
802011aa: 03 06 16 00  	lb	a2, 1(a2)
802011ae: 9e 97        	add	a5, a5, t2
802011b0: 03 84 17 00  	lb	s0, 1(a5)
802011b4: 83 c7 07 00  	lbu	a5, 0(a5)
802011b8: 23 82 c4 02  	sb	a2, 36(s1)
802011bc: a3 81 e4 03  	sb	t5, 35(s1)
802011c0: 23 83 84 02  	sb	s0, 38(s1)
802011c4: a3 82 f4 02  	sb	a5, 37(s1)
802011c8: f1 16        	addi	a3, a3, -4
802011ca: e3 e5 ee fa  	bltu	t4, a4, 0x80201174 <.LBB5_46+0x28>
802011ce: 93 86 76 02  	addi	a3, a3, 39
802011d2: 13 07 30 06  	li	a4, 99
802011d6: e3 7e a7 f2  	bgeu	a4, a0, 0x80201112 <.LBB5_45+0x14>
802011da: 13 16 05 03  	slli	a2, a0, 48
802011de: 49 92        	srli	a2, a2, 50
802011e0: 05 67        	lui	a4, 1
802011e2: 1b 07 b7 47  	addiw	a4, a4, 1147
802011e6: 33 06 e6 02  	mul	a2, a2, a4
802011ea: 45 82        	srli	a2, a2, 17
802011ec: 13 07 c0 f9  	li	a4, -100
802011f0: 3b 07 e6 02  	mulw	a4, a2, a4
802011f4: 39 9d        	addw	a0, a0, a4
802011f6: 46 15        	slli	a0, a0, 49
802011f8: 41 91        	srli	a0, a0, 48
802011fa: f9 16        	addi	a3, a3, -2
802011fc: 1e 95        	add	a0, a0, t2
802011fe: 03 07 15 00  	lb	a4, 1(a0)
80201202: 03 45 05 00  	lbu	a0, 0(a0)
80201206: 93 07 11 00  	addi	a5, sp, 1
8020120a: b6 97        	add	a5, a5, a3
8020120c: a3 80 e7 00  	sb	a4, 1(a5)
80201210: 23 80 a7 00  	sb	a0, 0(a5)
80201214: 32 85        	mv	a0, a2
80201216: 29 46        	li	a2, 10
80201218: e3 60 c5 f0  	bltu	a0, a2, 0x80201118 <.LBB5_45+0x1a>
8020121c: 06 05        	slli	a0, a0, 1
8020121e: f9 16        	addi	a3, a3, -2
80201220: 1e 95        	add	a0, a0, t2
80201222: 03 06 15 00  	lb	a2, 1(a0)
80201226: 03 45 05 00  	lbu	a0, 0(a0)
8020122a: 13 07 11 00  	addi	a4, sp, 1
8020122e: 36 97        	add	a4, a4, a3
80201230: a3 00 c7 00  	sb	a2, 1(a4)
80201234: 23 00 a7 00  	sb	a0, 0(a4)
80201238: 13 06 11 00  	addi	a2, sp, 1
8020123c: 13 05 70 02  	li	a0, 39
80201240: b3 09 d5 40  	sub	s3, a0, a3
80201244: e3 8a 05 ee  	beqz	a1, 0x80201138 <.LBB5_45+0x3a>
80201248: 03 e5 0b 03  	lwu	a0, 48(s7)
8020124c: 93 75 15 00  	andi	a1, a0, 1
80201250: 37 0a 11 00  	lui	s4, 272
80201254: 99 c1        	beqz	a1, 0x8020125a <.LBB5_46+0x10e>
80201256: 13 0a b0 02  	li	s4, 43
8020125a: 33 8c b9 00  	add	s8, s3, a1
8020125e: 33 09 d6 00  	add	s2, a2, a3
80201262: 83 b5 0b 00  	ld	a1, 0(s7)
80201266: 13 16 d5 03  	slli	a2, a0, 61
8020126a: 7d 96        	srai	a2, a2, 63

000000008020126c <.LBB5_47>:
8020126c: 97 16 00 00  	auipc	a3, 1
80201270: 93 86 46 f4  	addi	a3, a3, -188
80201274: b3 7a d6 00  	and	s5, a2, a3
80201278: 85 c9        	beqz	a1, 0x802012a8 <.LBB5_47+0x3c>
8020127a: 83 bd 8b 00  	ld	s11, 8(s7)
8020127e: 63 75 bc 03  	bgeu	s8, s11, 0x802012a8 <.LBB5_47+0x3c>
80201282: 21 89        	andi	a0, a0, 8
80201284: 35 e5        	bnez	a0, 0x802012f0 <.LBB5_47+0x84>
80201286: 83 c5 8b 03  	lbu	a1, 56(s7)
8020128a: 0d 46        	li	a2, 3
8020128c: 05 45        	li	a0, 1
8020128e: 63 83 c5 00  	beq	a1, a2, 0x80201294 <.LBB5_47+0x28>
80201292: 2e 85        	mv	a0, a1
80201294: 93 75 35 00  	andi	a1, a0, 3
80201298: 33 85 8d 41  	sub	a0, s11, s8
8020129c: c5 c1        	beqz	a1, 0x8020133c <.LBB5_47+0xd0>
8020129e: 05 46        	li	a2, 1
802012a0: 63 91 c5 0a  	bne	a1, a2, 0x80201342 <.LBB5_47+0xd6>
802012a4: 81 4c        	li	s9, 0
802012a6: 5d a0        	j	0x8020134c <.LBB5_47+0xe0>
802012a8: 03 b4 0b 02  	ld	s0, 32(s7)
802012ac: 83 b4 8b 02  	ld	s1, 40(s7)
802012b0: 22 85        	mv	a0, s0
802012b2: a6 85        	mv	a1, s1
802012b4: 52 86        	mv	a2, s4
802012b6: d6 86        	mv	a3, s5
802012b8: 97 00 00 00  	auipc	ra, 0
802012bc: e7 80 c0 11  	jalr	284(ra)
802012c0: 05 4b        	li	s6, 1
802012c2: 19 e5        	bnez	a0, 0x802012d0 <.LBB5_47+0x64>
802012c4: 94 6c        	ld	a3, 24(s1)
802012c6: 22 85        	mv	a0, s0
802012c8: ca 85        	mv	a1, s2
802012ca: 4e 86        	mv	a2, s3
802012cc: 82 96        	jalr	a3
802012ce: 2a 8b        	mv	s6, a0
802012d0: 5a 85        	mv	a0, s6
802012d2: aa 60        	ld	ra, 136(sp)
802012d4: 0a 64        	ld	s0, 128(sp)
802012d6: e6 74        	ld	s1, 120(sp)
802012d8: 46 79        	ld	s2, 112(sp)
802012da: a6 79        	ld	s3, 104(sp)
802012dc: 06 7a        	ld	s4, 96(sp)
802012de: e6 6a        	ld	s5, 88(sp)
802012e0: 46 6b        	ld	s6, 80(sp)
802012e2: a6 6b        	ld	s7, 72(sp)
802012e4: 06 6c        	ld	s8, 64(sp)
802012e6: e2 7c        	ld	s9, 56(sp)
802012e8: 42 7d        	ld	s10, 48(sp)
802012ea: a2 7d        	ld	s11, 40(sp)
802012ec: 49 61        	addi	sp, sp, 144
802012ee: 82 80        	ret
802012f0: 03 a4 4b 03  	lw	s0, 52(s7)
802012f4: 13 05 00 03  	li	a0, 48
802012f8: 03 cd 8b 03  	lbu	s10, 56(s7)
802012fc: 83 bc 0b 02  	ld	s9, 32(s7)
80201300: 83 b4 8b 02  	ld	s1, 40(s7)
80201304: 23 aa ab 02  	sw	a0, 52(s7)
80201308: 05 4b        	li	s6, 1
8020130a: 23 8c 6b 03  	sb	s6, 56(s7)
8020130e: 66 85        	mv	a0, s9
80201310: a6 85        	mv	a1, s1
80201312: 52 86        	mv	a2, s4
80201314: d6 86        	mv	a3, s5
80201316: 97 00 00 00  	auipc	ra, 0
8020131a: e7 80 e0 0b  	jalr	190(ra)
8020131e: 4d f9        	bnez	a0, 0x802012d0 <.LBB5_47+0x64>
80201320: 22 8a        	mv	s4, s0
80201322: 33 85 8d 41  	sub	a0, s11, s8
80201326: 13 04 15 00  	addi	s0, a0, 1
8020132a: 7d 14        	addi	s0, s0, -1
8020132c: 41 c4        	beqz	s0, 0x802013b4 <.LBB5_47+0x148>
8020132e: 90 70        	ld	a2, 32(s1)
80201330: 93 05 00 03  	li	a1, 48
80201334: 66 85        	mv	a0, s9
80201336: 02 96        	jalr	a2
80201338: 6d d9        	beqz	a0, 0x8020132a <.LBB5_47+0xbe>
8020133a: 59 bf        	j	0x802012d0 <.LBB5_47+0x64>
8020133c: aa 8c        	mv	s9, a0
8020133e: 2e 85        	mv	a0, a1
80201340: 31 a0        	j	0x8020134c <.LBB5_47+0xe0>
80201342: 93 05 15 00  	addi	a1, a0, 1
80201346: 05 81        	srli	a0, a0, 1
80201348: 93 dc 15 00  	srli	s9, a1, 1
8020134c: 03 bc 0b 02  	ld	s8, 32(s7)
80201350: 03 bd 8b 02  	ld	s10, 40(s7)
80201354: 83 a4 4b 03  	lw	s1, 52(s7)
80201358: 13 04 15 00  	addi	s0, a0, 1
8020135c: 7d 14        	addi	s0, s0, -1
8020135e: 09 c8        	beqz	s0, 0x80201370 <.LBB5_47+0x104>
80201360: 03 36 0d 02  	ld	a2, 32(s10)
80201364: 62 85        	mv	a0, s8
80201366: a6 85        	mv	a1, s1
80201368: 02 96        	jalr	a2
8020136a: 6d d9        	beqz	a0, 0x8020135c <.LBB5_47+0xf0>
8020136c: 05 4b        	li	s6, 1
8020136e: 8d b7        	j	0x802012d0 <.LBB5_47+0x64>
80201370: 37 05 11 00  	lui	a0, 272
80201374: 05 4b        	li	s6, 1
80201376: e3 8d a4 f4  	beq	s1, a0, 0x802012d0 <.LBB5_47+0x64>
8020137a: 62 85        	mv	a0, s8
8020137c: ea 85        	mv	a1, s10
8020137e: 52 86        	mv	a2, s4
80201380: d6 86        	mv	a3, s5
80201382: 97 00 00 00  	auipc	ra, 0
80201386: e7 80 20 05  	jalr	82(ra)
8020138a: 39 f1        	bnez	a0, 0x802012d0 <.LBB5_47+0x64>
8020138c: 83 36 8d 01  	ld	a3, 24(s10)
80201390: 62 85        	mv	a0, s8
80201392: ca 85        	mv	a1, s2
80201394: 4e 86        	mv	a2, s3
80201396: 82 96        	jalr	a3
80201398: 05 fd        	bnez	a0, 0x802012d0 <.LBB5_47+0x64>
8020139a: 01 44        	li	s0, 0
8020139c: 63 88 8c 02  	beq	s9, s0, 0x802013cc <.LBB5_47+0x160>
802013a0: 03 36 0d 02  	ld	a2, 32(s10)
802013a4: 05 04        	addi	s0, s0, 1
802013a6: 62 85        	mv	a0, s8
802013a8: a6 85        	mv	a1, s1
802013aa: 02 96        	jalr	a2
802013ac: 65 d9        	beqz	a0, 0x8020139c <.LBB5_47+0x130>
802013ae: 13 05 f4 ff  	addi	a0, s0, -1
802013b2: 31 a8        	j	0x802013ce <.LBB5_47+0x162>
802013b4: 94 6c        	ld	a3, 24(s1)
802013b6: 66 85        	mv	a0, s9
802013b8: ca 85        	mv	a1, s2
802013ba: 4e 86        	mv	a2, s3
802013bc: 82 96        	jalr	a3
802013be: 09 f9        	bnez	a0, 0x802012d0 <.LBB5_47+0x64>
802013c0: 01 4b        	li	s6, 0
802013c2: 23 aa 4b 03  	sw	s4, 52(s7)
802013c6: 23 8c ab 03  	sb	s10, 56(s7)
802013ca: 19 b7        	j	0x802012d0 <.LBB5_47+0x64>
802013cc: 66 85        	mv	a0, s9
802013ce: 33 3b 95 01  	sltu	s6, a0, s9
802013d2: fd bd        	j	0x802012d0 <.LBB5_47+0x64>

00000000802013d4 <core::fmt::Formatter::pad_integral::write_prefix::h97f69e81dd8af6b5>:
802013d4: 01 11        	addi	sp, sp, -32
802013d6: 06 ec        	sd	ra, 24(sp)
802013d8: 22 e8        	sd	s0, 16(sp)
802013da: 26 e4        	sd	s1, 8(sp)
802013dc: 4a e0        	sd	s2, 0(sp)
802013de: 1b 07 06 00  	sext.w	a4, a2
802013e2: b7 07 11 00  	lui	a5, 272
802013e6: 36 84        	mv	s0, a3
802013e8: ae 84        	mv	s1, a1
802013ea: 2a 89        	mv	s2, a0
802013ec: 63 09 f7 00  	beq	a4, a5, 0x802013fe <core::fmt::Formatter::pad_integral::write_prefix::h97f69e81dd8af6b5+0x2a>
802013f0: 94 70        	ld	a3, 32(s1)
802013f2: 4a 85        	mv	a0, s2
802013f4: b2 85        	mv	a1, a2
802013f6: 82 96        	jalr	a3
802013f8: aa 85        	mv	a1, a0
802013fa: 05 45        	li	a0, 1
802013fc: 89 ed        	bnez	a1, 0x80201416 <core::fmt::Formatter::pad_integral::write_prefix::h97f69e81dd8af6b5+0x42>
802013fe: 19 c8        	beqz	s0, 0x80201414 <core::fmt::Formatter::pad_integral::write_prefix::h97f69e81dd8af6b5+0x40>
80201400: 9c 6c        	ld	a5, 24(s1)
80201402: 4a 85        	mv	a0, s2
80201404: a2 85        	mv	a1, s0
80201406: 01 46        	li	a2, 0
80201408: e2 60        	ld	ra, 24(sp)
8020140a: 42 64        	ld	s0, 16(sp)
8020140c: a2 64        	ld	s1, 8(sp)
8020140e: 02 69        	ld	s2, 0(sp)
80201410: 05 61        	addi	sp, sp, 32
80201412: 82 87        	jr	a5
80201414: 01 45        	li	a0, 0
80201416: e2 60        	ld	ra, 24(sp)
80201418: 42 64        	ld	s0, 16(sp)
8020141a: a2 64        	ld	s1, 8(sp)
8020141c: 02 69        	ld	s2, 0(sp)
8020141e: 05 61        	addi	sp, sp, 32
80201420: 82 80        	ret

0000000080201422 <core::fmt::Formatter::pad::h50c02eee4442023f>:
80201422: 5d 71        	addi	sp, sp, -80
80201424: 86 e4        	sd	ra, 72(sp)
80201426: a2 e0        	sd	s0, 64(sp)
80201428: 26 fc        	sd	s1, 56(sp)
8020142a: 4a f8        	sd	s2, 48(sp)
8020142c: 4e f4        	sd	s3, 40(sp)
8020142e: 52 f0        	sd	s4, 32(sp)
80201430: 56 ec        	sd	s5, 24(sp)
80201432: 5a e8        	sd	s6, 16(sp)
80201434: 5e e4        	sd	s7, 8(sp)
80201436: 83 32 05 00  	ld	t0, 0(a0)
8020143a: 14 69        	ld	a3, 16(a0)
8020143c: 13 87 f2 ff  	addi	a4, t0, -1
80201440: 33 37 e0 00  	snez	a4, a4
80201444: 93 87 f6 ff  	addi	a5, a3, -1
80201448: b3 37 f0 00  	snez	a5, a5
8020144c: 7d 8f        	and	a4, a4, a5
8020144e: 32 89        	mv	s2, a2
80201450: ae 89        	mv	s3, a1
80201452: 63 17 07 1a  	bnez	a4, 0x80201600 <core::fmt::Formatter::pad::h50c02eee4442023f+0x1de>
80201456: 85 45        	li	a1, 1
80201458: 63 9b b6 10  	bne	a3, a1, 0x8020156e <core::fmt::Formatter::pad::h50c02eee4442023f+0x14c>
8020145c: 10 6d        	ld	a2, 24(a0)
8020145e: 81 45        	li	a1, 0
80201460: 33 8e 29 01  	add	t3, s3, s2
80201464: 93 07 16 00  	addi	a5, a2, 1
80201468: 37 03 11 00  	lui	t1, 272
8020146c: 93 08 f0 0d  	li	a7, 223
80201470: 13 08 00 0f  	li	a6, 240
80201474: 4e 86        	mv	a2, s3
80201476: 01 a8        	j	0x80201486 <core::fmt::Formatter::pad::h50c02eee4442023f+0x64>
80201478: 93 06 16 00  	addi	a3, a2, 1
8020147c: 91 8d        	sub	a1, a1, a2
8020147e: b6 95        	add	a1, a1, a3
80201480: 36 86        	mv	a2, a3
80201482: 63 06 64 0e  	beq	s0, t1, 0x8020156e <core::fmt::Formatter::pad::h50c02eee4442023f+0x14c>
80201486: fd 17        	addi	a5, a5, -1
80201488: a5 cb        	beqz	a5, 0x802014f8 <core::fmt::Formatter::pad::h50c02eee4442023f+0xd6>
8020148a: 63 02 c6 0f  	beq	a2, t3, 0x8020156e <core::fmt::Formatter::pad::h50c02eee4442023f+0x14c>
8020148e: 83 06 06 00  	lb	a3, 0(a2)
80201492: 13 f4 f6 0f  	andi	s0, a3, 255
80201496: e3 d1 06 fe  	bgez	a3, 0x80201478 <core::fmt::Formatter::pad::h50c02eee4442023f+0x56>
8020149a: 83 46 16 00  	lbu	a3, 1(a2)
8020149e: 93 74 f4 01  	andi	s1, s0, 31
802014a2: 13 f7 f6 03  	andi	a4, a3, 63
802014a6: 63 fc 88 02  	bgeu	a7, s0, 0x802014de <core::fmt::Formatter::pad::h50c02eee4442023f+0xbc>
802014aa: 83 46 26 00  	lbu	a3, 2(a2)
802014ae: 1a 07        	slli	a4, a4, 6
802014b0: 93 f6 f6 03  	andi	a3, a3, 63
802014b4: b3 63 d7 00  	or	t2, a4, a3
802014b8: 63 69 04 03  	bltu	s0, a6, 0x802014ea <core::fmt::Formatter::pad::h50c02eee4442023f+0xc8>
802014bc: 83 46 36 00  	lbu	a3, 3(a2)
802014c0: 13 97 d4 03  	slli	a4, s1, 61
802014c4: 2d 93        	srli	a4, a4, 43
802014c6: 93 94 63 00  	slli	s1, t2, 6
802014ca: 93 f6 f6 03  	andi	a3, a3, 63
802014ce: c5 8e        	or	a3, a3, s1
802014d0: 33 e4 e6 00  	or	s0, a3, a4
802014d4: 63 0d 64 08  	beq	s0, t1, 0x8020156e <core::fmt::Formatter::pad::h50c02eee4442023f+0x14c>
802014d8: 93 06 46 00  	addi	a3, a2, 4
802014dc: 45 b7        	j	0x8020147c <core::fmt::Formatter::pad::h50c02eee4442023f+0x5a>
802014de: 93 06 26 00  	addi	a3, a2, 2
802014e2: 9a 04        	slli	s1, s1, 6
802014e4: 33 e4 e4 00  	or	s0, s1, a4
802014e8: 51 bf        	j	0x8020147c <core::fmt::Formatter::pad::h50c02eee4442023f+0x5a>
802014ea: 93 06 36 00  	addi	a3, a2, 3
802014ee: 13 97 c4 00  	slli	a4, s1, 12
802014f2: 33 e4 e3 00  	or	s0, t2, a4
802014f6: 59 b7        	j	0x8020147c <core::fmt::Formatter::pad::h50c02eee4442023f+0x5a>
802014f8: 63 0b c6 07  	beq	a2, t3, 0x8020156e <core::fmt::Formatter::pad::h50c02eee4442023f+0x14c>
802014fc: 83 06 06 00  	lb	a3, 0(a2)
80201500: 63 d3 06 04  	bgez	a3, 0x80201546 <core::fmt::Formatter::pad::h50c02eee4442023f+0x124>
80201504: 93 f6 f6 0f  	andi	a3, a3, 255
80201508: 13 07 00 0e  	li	a4, 224
8020150c: 63 ed e6 02  	bltu	a3, a4, 0x80201546 <core::fmt::Formatter::pad::h50c02eee4442023f+0x124>
80201510: 13 07 00 0f  	li	a4, 240
80201514: 63 e9 e6 02  	bltu	a3, a4, 0x80201546 <core::fmt::Formatter::pad::h50c02eee4442023f+0x124>
80201518: 03 47 16 00  	lbu	a4, 1(a2)
8020151c: 83 47 26 00  	lbu	a5, 2(a2)
80201520: 13 77 f7 03  	andi	a4, a4, 63
80201524: 93 f7 f7 03  	andi	a5, a5, 63
80201528: 03 46 36 00  	lbu	a2, 3(a2)
8020152c: f6 16        	slli	a3, a3, 61
8020152e: ad 92        	srli	a3, a3, 43
80201530: 32 07        	slli	a4, a4, 12
80201532: 9a 07        	slli	a5, a5, 6
80201534: 5d 8f        	or	a4, a4, a5
80201536: 13 76 f6 03  	andi	a2, a2, 63
8020153a: 59 8e        	or	a2, a2, a4
8020153c: 55 8e        	or	a2, a2, a3
8020153e: b7 06 11 00  	lui	a3, 272
80201542: 63 06 d6 02  	beq	a2, a3, 0x8020156e <core::fmt::Formatter::pad::h50c02eee4442023f+0x14c>
80201546: 85 c1        	beqz	a1, 0x80201566 <core::fmt::Formatter::pad::h50c02eee4442023f+0x144>
80201548: 63 fd 25 01  	bgeu	a1, s2, 0x80201562 <core::fmt::Formatter::pad::h50c02eee4442023f+0x140>
8020154c: 33 86 b9 00  	add	a2, s3, a1
80201550: 03 06 06 00  	lb	a2, 0(a2)
80201554: 93 06 00 fc  	li	a3, -64
80201558: 63 57 d6 00  	bge	a2, a3, 0x80201566 <core::fmt::Formatter::pad::h50c02eee4442023f+0x144>
8020155c: 01 46        	li	a2, 0
8020155e: 11 e6        	bnez	a2, 0x8020156a <core::fmt::Formatter::pad::h50c02eee4442023f+0x148>
80201560: 39 a0        	j	0x8020156e <core::fmt::Formatter::pad::h50c02eee4442023f+0x14c>
80201562: e3 9d 25 ff  	bne	a1, s2, 0x8020155c <core::fmt::Formatter::pad::h50c02eee4442023f+0x13a>
80201566: 4e 86        	mv	a2, s3
80201568: 19 c2        	beqz	a2, 0x8020156e <core::fmt::Formatter::pad::h50c02eee4442023f+0x14c>
8020156a: 2e 89        	mv	s2, a1
8020156c: b2 89        	mv	s3, a2
8020156e: 63 89 02 08  	beqz	t0, 0x80201600 <core::fmt::Formatter::pad::h50c02eee4442023f+0x1de>
80201572: 03 38 85 00  	ld	a6, 8(a0)
80201576: 93 05 00 02  	li	a1, 32
8020157a: 63 72 b9 02  	bgeu	s2, a1, 0x8020159e <core::fmt::Formatter::pad::h50c02eee4442023f+0x17c>
8020157e: 01 46        	li	a2, 0
80201580: 63 0e 09 04  	beqz	s2, 0x802015dc <core::fmt::Formatter::pad::h50c02eee4442023f+0x1ba>
80201584: ca 85        	mv	a1, s2
80201586: ce 86        	mv	a3, s3
80201588: 03 87 06 00  	lb	a4, 0(a3)
8020158c: 85 06        	addi	a3, a3, 1
8020158e: 13 27 07 fc  	slti	a4, a4, -64
80201592: 13 47 17 00  	xori	a4, a4, 1
80201596: fd 15        	addi	a1, a1, -1
80201598: 3a 96        	add	a2, a2, a4
8020159a: fd f5        	bnez	a1, 0x80201588 <core::fmt::Formatter::pad::h50c02eee4442023f+0x166>
8020159c: 81 a0        	j	0x802015dc <core::fmt::Formatter::pad::h50c02eee4442023f+0x1ba>
8020159e: 93 85 79 00  	addi	a1, s3, 7
802015a2: 93 f7 85 ff  	andi	a5, a1, -8
802015a6: 33 87 37 41  	sub	a4, a5, s3
802015aa: 63 6c e9 00  	bltu	s2, a4, 0x802015c2 <core::fmt::Formatter::pad::h50c02eee4442023f+0x1a0>
802015ae: b3 05 e9 40  	sub	a1, s2, a4
802015b2: 13 b6 85 00  	sltiu	a2, a1, 8
802015b6: 93 36 97 00  	sltiu	a3, a4, 9
802015ba: 93 c6 16 00  	xori	a3, a3, 1
802015be: 55 8e        	or	a2, a2, a3
802015c0: 79 c2        	beqz	a2, 0x80201686 <core::fmt::Formatter::pad::h50c02eee4442023f+0x264>
802015c2: 01 46        	li	a2, 0
802015c4: ca 85        	mv	a1, s2
802015c6: ce 86        	mv	a3, s3
802015c8: 03 87 06 00  	lb	a4, 0(a3)
802015cc: 85 06        	addi	a3, a3, 1
802015ce: 13 27 07 fc  	slti	a4, a4, -64
802015d2: 13 47 17 00  	xori	a4, a4, 1
802015d6: fd 15        	addi	a1, a1, -1
802015d8: 3a 96        	add	a2, a2, a4
802015da: fd f5        	bnez	a1, 0x802015c8 <core::fmt::Formatter::pad::h50c02eee4442023f+0x1a6>
802015dc: 63 72 06 03  	bgeu	a2, a6, 0x80201600 <core::fmt::Formatter::pad::h50c02eee4442023f+0x1de>
802015e0: 83 45 85 03  	lbu	a1, 56(a0)
802015e4: 0d 47        	li	a4, 3
802015e6: 81 46        	li	a3, 0
802015e8: 63 83 e5 00  	beq	a1, a4, 0x802015ee <core::fmt::Formatter::pad::h50c02eee4442023f+0x1cc>
802015ec: ae 86        	mv	a3, a1
802015ee: 8d 8a        	andi	a3, a3, 3
802015f0: b3 05 c8 40  	sub	a1, a6, a2
802015f4: 95 c6        	beqz	a3, 0x80201620 <core::fmt::Formatter::pad::h50c02eee4442023f+0x1fe>
802015f6: 05 46        	li	a2, 1
802015f8: 63 97 c6 02  	bne	a3, a2, 0x80201626 <core::fmt::Formatter::pad::h50c02eee4442023f+0x204>
802015fc: 81 4a        	li	s5, 0
802015fe: 0d a8        	j	0x80201630 <core::fmt::Formatter::pad::h50c02eee4442023f+0x20e>
80201600: 0c 75        	ld	a1, 40(a0)
80201602: 08 71        	ld	a0, 32(a0)
80201604: 9c 6d        	ld	a5, 24(a1)
80201606: ce 85        	mv	a1, s3
80201608: 4a 86        	mv	a2, s2
8020160a: a6 60        	ld	ra, 72(sp)
8020160c: 06 64        	ld	s0, 64(sp)
8020160e: e2 74        	ld	s1, 56(sp)
80201610: 42 79        	ld	s2, 48(sp)
80201612: a2 79        	ld	s3, 40(sp)
80201614: 02 7a        	ld	s4, 32(sp)
80201616: e2 6a        	ld	s5, 24(sp)
80201618: 42 6b        	ld	s6, 16(sp)
8020161a: a2 6b        	ld	s7, 8(sp)
8020161c: 61 61        	addi	sp, sp, 80
8020161e: 82 87        	jr	a5
80201620: ae 8a        	mv	s5, a1
80201622: b6 85        	mv	a1, a3
80201624: 31 a0        	j	0x80201630 <core::fmt::Formatter::pad::h50c02eee4442023f+0x20e>
80201626: 13 86 15 00  	addi	a2, a1, 1
8020162a: 85 81        	srli	a1, a1, 1
8020162c: 93 5a 16 00  	srli	s5, a2, 1
80201630: 03 3b 05 02  	ld	s6, 32(a0)
80201634: 83 3b 85 02  	ld	s7, 40(a0)
80201638: 44 59        	lw	s1, 52(a0)
8020163a: 13 84 15 00  	addi	s0, a1, 1
8020163e: 7d 14        	addi	s0, s0, -1
80201640: 09 c8        	beqz	s0, 0x80201652 <core::fmt::Formatter::pad::h50c02eee4442023f+0x230>
80201642: 03 b6 0b 02  	ld	a2, 32(s7)
80201646: 5a 85        	mv	a0, s6
80201648: a6 85        	mv	a1, s1
8020164a: 02 96        	jalr	a2
8020164c: 6d d9        	beqz	a0, 0x8020163e <core::fmt::Formatter::pad::h50c02eee4442023f+0x21c>
8020164e: 05 4a        	li	s4, 1
80201650: bd aa        	j	0x802017ce <.LBB7_80+0xf6>
80201652: 37 05 11 00  	lui	a0, 272
80201656: 05 4a        	li	s4, 1
80201658: 63 8b a4 16  	beq	s1, a0, 0x802017ce <.LBB7_80+0xf6>
8020165c: 83 b6 8b 01  	ld	a3, 24(s7)
80201660: 5a 85        	mv	a0, s6
80201662: ce 85        	mv	a1, s3
80201664: 4a 86        	mv	a2, s2
80201666: 82 96        	jalr	a3
80201668: 63 13 05 16  	bnez	a0, 0x802017ce <.LBB7_80+0xf6>
8020166c: 01 44        	li	s0, 0
8020166e: 63 8d 8a 14  	beq	s5, s0, 0x802017c8 <.LBB7_80+0xf0>
80201672: 03 b6 0b 02  	ld	a2, 32(s7)
80201676: 05 04        	addi	s0, s0, 1
80201678: 5a 85        	mv	a0, s6
8020167a: a6 85        	mv	a1, s1
8020167c: 02 96        	jalr	a2
8020167e: 65 d9        	beqz	a0, 0x8020166e <core::fmt::Formatter::pad::h50c02eee4442023f+0x24c>
80201680: 13 05 f4 ff  	addi	a0, s0, -1
80201684: 99 a2        	j	0x802017ca <.LBB7_80+0xf2>
80201686: 93 f6 75 00  	andi	a3, a1, 7
8020168a: 01 46        	li	a2, 0
8020168c: 63 8f 37 01  	beq	a5, s3, 0x802016aa <core::fmt::Formatter::pad::h50c02eee4442023f+0x288>
80201690: b3 87 f9 40  	sub	a5, s3, a5
80201694: ce 84        	mv	s1, s3
80201696: 03 84 04 00  	lb	s0, 0(s1)
8020169a: 85 04        	addi	s1, s1, 1
8020169c: 13 24 04 fc  	slti	s0, s0, -64
802016a0: 13 44 14 00  	xori	s0, s0, 1
802016a4: 85 07        	addi	a5, a5, 1
802016a6: 22 96        	add	a2, a2, s0
802016a8: fd f7        	bnez	a5, 0x80201696 <core::fmt::Formatter::pad::h50c02eee4442023f+0x274>
802016aa: 4e 97        	add	a4, a4, s3
802016ac: 81 44        	li	s1, 0
802016ae: 91 ce        	beqz	a3, 0x802016ca <core::fmt::Formatter::pad::h50c02eee4442023f+0x2a8>
802016b0: 93 f7 85 ff  	andi	a5, a1, -8
802016b4: ba 97        	add	a5, a5, a4
802016b6: 03 84 07 00  	lb	s0, 0(a5)
802016ba: 85 07        	addi	a5, a5, 1
802016bc: 13 24 04 fc  	slti	s0, s0, -64
802016c0: 13 44 14 00  	xori	s0, s0, 1
802016c4: fd 16        	addi	a3, a3, -1
802016c6: a2 94        	add	s1, s1, s0
802016c8: fd f6        	bnez	a3, 0x802016b6 <core::fmt::Formatter::pad::h50c02eee4442023f+0x294>
802016ca: 93 d6 35 00  	srli	a3, a1, 3

00000000802016ce <.LBB7_79>:
802016ce: 97 35 00 00  	auipc	a1, 3
802016d2: 93 85 25 ae  	addi	a1, a1, -1310
802016d6: 9c 61        	ld	a5, 0(a1)

00000000802016d8 <.LBB7_80>:
802016d8: 97 35 00 00  	auipc	a1, 3
802016dc: 93 85 05 ae  	addi	a1, a1, -1312
802016e0: 83 b2 05 00  	ld	t0, 0(a1)
802016e4: b7 15 00 10  	lui	a1, 65537
802016e8: 92 05        	slli	a1, a1, 4
802016ea: 85 05        	addi	a1, a1, 1
802016ec: c2 05        	slli	a1, a1, 16
802016ee: 93 88 15 00  	addi	a7, a1, 1
802016f2: 26 96        	add	a2, a2, s1
802016f4: 25 a0        	j	0x8020171c <.LBB7_80+0x44>
802016f6: 93 16 3e 00  	slli	a3, t3, 3
802016fa: 33 07 d3 00  	add	a4, t1, a3
802016fe: b3 86 c3 41  	sub	a3, t2, t3
80201702: 93 74 3e 00  	andi	s1, t3, 3
80201706: 33 f4 55 00  	and	s0, a1, t0
8020170a: a1 81        	srli	a1, a1, 8
8020170c: b3 f5 55 00  	and	a1, a1, t0
80201710: a2 95        	add	a1, a1, s0
80201712: b3 85 15 03  	mul	a1, a1, a7
80201716: c1 91        	srli	a1, a1, 48
80201718: 2e 96        	add	a2, a2, a1
8020171a: b5 ec        	bnez	s1, 0x80201796 <.LBB7_80+0xbe>
8020171c: e3 80 06 ec  	beqz	a3, 0x802015dc <core::fmt::Formatter::pad::h50c02eee4442023f+0x1ba>
80201720: b6 83        	mv	t2, a3
80201722: 3a 83        	mv	t1, a4
80201724: 93 05 00 0c  	li	a1, 192
80201728: 36 8e        	mv	t3, a3
8020172a: 63 e4 b6 00  	bltu	a3, a1, 0x80201732 <.LBB7_80+0x5a>
8020172e: 13 0e 00 0c  	li	t3, 192
80201732: 93 75 ce 0f  	andi	a1, t3, 252
80201736: 93 96 35 00  	slli	a3, a1, 3
8020173a: b3 0e d3 00  	add	t4, t1, a3
8020173e: c5 dd        	beqz	a1, 0x802016f6 <.LBB7_80+0x1e>
80201740: 81 45        	li	a1, 0
80201742: 1a 87        	mv	a4, t1
80201744: 4d db        	beqz	a4, 0x802016f6 <.LBB7_80+0x1e>
80201746: 14 63        	ld	a3, 0(a4)
80201748: 93 c4 f6 ff  	not	s1, a3
8020174c: 9d 80        	srli	s1, s1, 7
8020174e: 99 82        	srli	a3, a3, 6
80201750: 00 67        	ld	s0, 8(a4)
80201752: c5 8e        	or	a3, a3, s1
80201754: fd 8e        	and	a3, a3, a5
80201756: b6 95        	add	a1, a1, a3
80201758: 93 46 f4 ff  	not	a3, s0
8020175c: 9d 82        	srli	a3, a3, 7
8020175e: 93 54 64 00  	srli	s1, s0, 6
80201762: 00 6b        	ld	s0, 16(a4)
80201764: c5 8e        	or	a3, a3, s1
80201766: fd 8e        	and	a3, a3, a5
80201768: b6 95        	add	a1, a1, a3
8020176a: 93 46 f4 ff  	not	a3, s0
8020176e: 9d 82        	srli	a3, a3, 7
80201770: 93 54 64 00  	srli	s1, s0, 6
80201774: 00 6f        	ld	s0, 24(a4)
80201776: c5 8e        	or	a3, a3, s1
80201778: fd 8e        	and	a3, a3, a5
8020177a: b6 95        	add	a1, a1, a3
8020177c: 93 46 f4 ff  	not	a3, s0
80201780: 9d 82        	srli	a3, a3, 7
80201782: 93 54 64 00  	srli	s1, s0, 6
80201786: c5 8e        	or	a3, a3, s1
80201788: fd 8e        	and	a3, a3, a5
8020178a: 13 07 07 02  	addi	a4, a4, 32
8020178e: b6 95        	add	a1, a1, a3
80201790: e3 1a d7 fb  	bne	a4, t4, 0x80201744 <.LBB7_80+0x6c>
80201794: 8d b7        	j	0x802016f6 <.LBB7_80+0x1e>
80201796: 63 08 03 04  	beqz	t1, 0x802017e6 <.LBB7_80+0x10e>
8020179a: 93 05 00 0c  	li	a1, 192
8020179e: 63 e4 b3 00  	bltu	t2, a1, 0x802017a6 <.LBB7_80+0xce>
802017a2: 93 03 00 0c  	li	t2, 192
802017a6: 81 45        	li	a1, 0
802017a8: 93 f6 33 00  	andi	a3, t2, 3
802017ac: 8e 06        	slli	a3, a3, 3
802017ae: 03 b7 0e 00  	ld	a4, 0(t4)
802017b2: a1 0e        	addi	t4, t4, 8
802017b4: 93 44 f7 ff  	not	s1, a4
802017b8: 9d 80        	srli	s1, s1, 7
802017ba: 19 83        	srli	a4, a4, 6
802017bc: 45 8f        	or	a4, a4, s1
802017be: 7d 8f        	and	a4, a4, a5
802017c0: e1 16        	addi	a3, a3, -8
802017c2: ba 95        	add	a1, a1, a4
802017c4: ed f6        	bnez	a3, 0x802017ae <.LBB7_80+0xd6>
802017c6: 0d a0        	j	0x802017e8 <.LBB7_80+0x110>
802017c8: 56 85        	mv	a0, s5
802017ca: 33 3a 55 01  	sltu	s4, a0, s5
802017ce: 52 85        	mv	a0, s4
802017d0: a6 60        	ld	ra, 72(sp)
802017d2: 06 64        	ld	s0, 64(sp)
802017d4: e2 74        	ld	s1, 56(sp)
802017d6: 42 79        	ld	s2, 48(sp)
802017d8: a2 79        	ld	s3, 40(sp)
802017da: 02 7a        	ld	s4, 32(sp)
802017dc: e2 6a        	ld	s5, 24(sp)
802017de: 42 6b        	ld	s6, 16(sp)
802017e0: a2 6b        	ld	s7, 8(sp)
802017e2: 61 61        	addi	sp, sp, 80
802017e4: 82 80        	ret
802017e6: 81 45        	li	a1, 0
802017e8: b3 f6 55 00  	and	a3, a1, t0
802017ec: a1 81        	srli	a1, a1, 8
802017ee: b3 f5 55 00  	and	a1, a1, t0
802017f2: b6 95        	add	a1, a1, a3
802017f4: b3 85 15 03  	mul	a1, a1, a7
802017f8: c1 91        	srli	a1, a1, 48
802017fa: 2e 96        	add	a2, a2, a1
802017fc: c5 b3        	j	0x802015dc <core::fmt::Formatter::pad::h50c02eee4442023f+0x1ba>

00000000802017fe <core::panicking::panic::h0ff26cd8d0ce55ef>:
802017fe: 5d 71        	addi	sp, sp, -80
80201800: 86 e4        	sd	ra, 72(sp)

0000000080201802 <.LBB8_1>:
80201802: 17 05 00 00  	auipc	a0, 0
80201806: 13 05 f5 7f  	addi	a0, a0, 2047
8020180a: 2a fc        	sd	a0, 56(sp)
8020180c: 13 05 b0 02  	li	a0, 43
80201810: aa e0        	sd	a0, 64(sp)
80201812: 28 18        	addi	a0, sp, 56
80201814: 2a e4        	sd	a0, 8(sp)
80201816: 05 45        	li	a0, 1
80201818: 2a e8        	sd	a0, 16(sp)
8020181a: 02 ec        	sd	zero, 24(sp)

000000008020181c <.LBB8_2>:
8020181c: 17 15 00 00  	auipc	a0, 1
80201820: 13 05 45 99  	addi	a0, a0, -1644
80201824: 2a f4        	sd	a0, 40(sp)
80201826: 02 f8        	sd	zero, 48(sp)

0000000080201828 <.LBB8_3>:
80201828: 97 35 00 00  	auipc	a1, 3
8020182c: 93 85 85 81  	addi	a1, a1, -2024
80201830: 28 00        	addi	a0, sp, 8
80201832: 97 00 00 00  	auipc	ra, 0
80201836: e7 80 60 86  	jalr	-1946(ra)
8020183a: 00 00        	unimp	

000000008020183c <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::h227e6b0a726d359c>:
8020183c: 14 61        	ld	a3, 0(a0)
8020183e: 10 65        	ld	a2, 8(a0)
80201840: 2e 85        	mv	a0, a1
80201842: b6 85        	mv	a1, a3
80201844: 17 03 00 00  	auipc	t1, 0
80201848: 67 00 e3 bd  	jr	-1058(t1)

000000008020184c <_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$::fmt::h433666a6d4d1673d>:
8020184c: 10 65        	ld	a2, 8(a0)
8020184e: 08 61        	ld	a0, 0(a0)
80201850: 1c 6e        	ld	a5, 24(a2)
80201852: 82 87        	jr	a5

0000000080201854 <_$LT$core..fmt..Arguments$u20$as$u20$core..fmt..Display$GT$::fmt::h890bdd0990d2562b>:
80201854: 39 71        	addi	sp, sp, -64
80201856: 06 fc        	sd	ra, 56(sp)
80201858: 10 75        	ld	a2, 40(a0)
8020185a: 18 71        	ld	a4, 32(a0)
8020185c: 1c 6d        	ld	a5, 24(a0)
8020185e: 32 f8        	sd	a2, 48(sp)
80201860: 94 71        	ld	a3, 32(a1)
80201862: 3a f4        	sd	a4, 40(sp)
80201864: 3e f0        	sd	a5, 32(sp)
80201866: 10 69        	ld	a2, 16(a0)
80201868: 18 65        	ld	a4, 8(a0)
8020186a: 08 61        	ld	a0, 0(a0)
8020186c: 8c 75        	ld	a1, 40(a1)
8020186e: 32 ec        	sd	a2, 24(sp)
80201870: 3a e8        	sd	a4, 16(sp)
80201872: 2a e4        	sd	a0, 8(sp)
80201874: 30 00        	addi	a2, sp, 8
80201876: 36 85        	mv	a0, a3
80201878: 97 00 00 00  	auipc	ra, 0
8020187c: e7 80 e0 00  	jalr	14(ra)
80201880: e2 70        	ld	ra, 56(sp)
80201882: 21 61        	addi	sp, sp, 64
80201884: 82 80        	ret

0000000080201886 <core::fmt::write::h75a52a574ce046ad>:
80201886: 19 71        	addi	sp, sp, -128
80201888: 86 fc        	sd	ra, 120(sp)
8020188a: a2 f8        	sd	s0, 112(sp)
8020188c: a6 f4        	sd	s1, 104(sp)
8020188e: ca f0        	sd	s2, 96(sp)
80201890: ce ec        	sd	s3, 88(sp)
80201892: d2 e8        	sd	s4, 80(sp)
80201894: d6 e4        	sd	s5, 72(sp)
80201896: da e0        	sd	s6, 64(sp)
80201898: b2 89        	mv	s3, a2
8020189a: 05 46        	li	a2, 1
8020189c: 16 16        	slli	a2, a2, 37
8020189e: 32 f8        	sd	a2, 48(sp)
802018a0: 0d 46        	li	a2, 3
802018a2: 23 0c c1 02  	sb	a2, 56(sp)
802018a6: 03 b6 09 01  	ld	a2, 16(s3)
802018aa: 02 e0        	sd	zero, 0(sp)
802018ac: 02 e8        	sd	zero, 16(sp)
802018ae: 2a f0        	sd	a0, 32(sp)
802018b0: 2e f4        	sd	a1, 40(sp)
802018b2: 69 c6        	beqz	a2, 0x8020197c <.LBB12_32+0x9e>
802018b4: 03 b5 89 01  	ld	a0, 24(s3)
802018b8: 63 0a 05 10  	beqz	a0, 0x802019cc <.LBB12_32+0xee>
802018bc: 83 b5 09 00  	ld	a1, 0(s3)
802018c0: 93 06 f5 ff  	addi	a3, a0, -1
802018c4: 8e 06        	slli	a3, a3, 3
802018c6: 8d 82        	srli	a3, a3, 3
802018c8: 13 89 16 00  	addi	s2, a3, 1
802018cc: 93 84 85 00  	addi	s1, a1, 8
802018d0: 93 05 80 03  	li	a1, 56
802018d4: 33 0a b5 02  	mul	s4, a0, a1
802018d8: 13 04 86 01  	addi	s0, a2, 24
802018dc: 85 4a        	li	s5, 1

00000000802018de <.LBB12_32>:
802018de: 17 fb ff ff  	auipc	s6, 1048575
802018e2: 13 0b 6b 7b  	addi	s6, s6, 1974
802018e6: 90 60        	ld	a2, 0(s1)
802018e8: 09 ca        	beqz	a2, 0x802018fa <.LBB12_32+0x1c>
802018ea: a2 76        	ld	a3, 40(sp)
802018ec: 02 75        	ld	a0, 32(sp)
802018ee: 83 b5 84 ff  	ld	a1, -8(s1)
802018f2: 94 6e        	ld	a3, 24(a3)
802018f4: 82 96        	jalr	a3
802018f6: 63 13 05 10  	bnez	a0, 0x802019fc <.LBB12_32+0x11e>
802018fa: 08 48        	lw	a0, 16(s0)
802018fc: 2a da        	sw	a0, 52(sp)
802018fe: 03 05 84 01  	lb	a0, 24(s0)
80201902: 23 0c a1 02  	sb	a0, 56(sp)
80201906: 4c 48        	lw	a1, 20(s0)
80201908: 03 b5 09 02  	ld	a0, 32(s3)
8020190c: 2e d8        	sw	a1, 48(sp)
8020190e: 14 60        	ld	a3, 0(s0)
80201910: 0c 64        	ld	a1, 8(s0)
80201912: 89 ce        	beqz	a3, 0x8020192c <.LBB12_32+0x4e>
80201914: 01 46        	li	a2, 0
80201916: 63 9c 56 01  	bne	a3, s5, 0x8020192e <.LBB12_32+0x50>
8020191a: 92 05        	slli	a1, a1, 4
8020191c: aa 95        	add	a1, a1, a0
8020191e: 90 65        	ld	a2, 8(a1)
80201920: 63 04 66 01  	beq	a2, s6, 0x80201928 <.LBB12_32+0x4a>
80201924: 01 46        	li	a2, 0
80201926: 21 a0        	j	0x8020192e <.LBB12_32+0x50>
80201928: 8c 61        	ld	a1, 0(a1)
8020192a: 8c 61        	ld	a1, 0(a1)
8020192c: 05 46        	li	a2, 1
8020192e: 32 e0        	sd	a2, 0(sp)
80201930: 2e e4        	sd	a1, 8(sp)
80201932: 83 36 04 ff  	ld	a3, -16(s0)
80201936: 83 35 84 ff  	ld	a1, -8(s0)
8020193a: 89 ce        	beqz	a3, 0x80201954 <.LBB12_32+0x76>
8020193c: 01 46        	li	a2, 0
8020193e: 63 9c 56 01  	bne	a3, s5, 0x80201956 <.LBB12_32+0x78>
80201942: 92 05        	slli	a1, a1, 4
80201944: aa 95        	add	a1, a1, a0
80201946: 90 65        	ld	a2, 8(a1)
80201948: 63 04 66 01  	beq	a2, s6, 0x80201950 <.LBB12_32+0x72>
8020194c: 01 46        	li	a2, 0
8020194e: 21 a0        	j	0x80201956 <.LBB12_32+0x78>
80201950: 8c 61        	ld	a1, 0(a1)
80201952: 8c 61        	ld	a1, 0(a1)
80201954: 05 46        	li	a2, 1
80201956: 32 e8        	sd	a2, 16(sp)
80201958: 2e ec        	sd	a1, 24(sp)
8020195a: 83 35 84 fe  	ld	a1, -24(s0)
8020195e: 92 05        	slli	a1, a1, 4
80201960: 2e 95        	add	a0, a0, a1
80201962: 10 65        	ld	a2, 8(a0)
80201964: 08 61        	ld	a0, 0(a0)
80201966: 8a 85        	mv	a1, sp
80201968: 02 96        	jalr	a2
8020196a: 49 e9        	bnez	a0, 0x802019fc <.LBB12_32+0x11e>
8020196c: c1 04        	addi	s1, s1, 16
8020196e: 13 0a 8a fc  	addi	s4, s4, -56
80201972: 13 04 84 03  	addi	s0, s0, 56
80201976: e3 18 0a f6  	bnez	s4, 0x802018e6 <.LBB12_32+0x8>
8020197a: 91 a8        	j	0x802019ce <.LBB12_32+0xf0>
8020197c: 03 b5 89 02  	ld	a0, 40(s3)
80201980: 21 cd        	beqz	a0, 0x802019d8 <.LBB12_32+0xfa>
80201982: 83 b5 09 02  	ld	a1, 32(s3)
80201986: 03 b6 09 00  	ld	a2, 0(s3)
8020198a: 93 06 f5 ff  	addi	a3, a0, -1
8020198e: 92 06        	slli	a3, a3, 4
80201990: 91 82        	srli	a3, a3, 4
80201992: 13 89 16 00  	addi	s2, a3, 1
80201996: 13 04 86 00  	addi	s0, a2, 8
8020199a: 93 84 85 00  	addi	s1, a1, 8
8020199e: 13 1a 45 00  	slli	s4, a0, 4
802019a2: 10 60        	ld	a2, 0(s0)
802019a4: 01 ca        	beqz	a2, 0x802019b4 <.LBB12_32+0xd6>
802019a6: a2 76        	ld	a3, 40(sp)
802019a8: 02 75        	ld	a0, 32(sp)
802019aa: 83 35 84 ff  	ld	a1, -8(s0)
802019ae: 94 6e        	ld	a3, 24(a3)
802019b0: 82 96        	jalr	a3
802019b2: 29 e5        	bnez	a0, 0x802019fc <.LBB12_32+0x11e>
802019b4: 90 60        	ld	a2, 0(s1)
802019b6: 03 b5 84 ff  	ld	a0, -8(s1)
802019ba: 8a 85        	mv	a1, sp
802019bc: 02 96        	jalr	a2
802019be: 1d ed        	bnez	a0, 0x802019fc <.LBB12_32+0x11e>
802019c0: 41 04        	addi	s0, s0, 16
802019c2: 41 1a        	addi	s4, s4, -16
802019c4: c1 04        	addi	s1, s1, 16
802019c6: e3 1e 0a fc  	bnez	s4, 0x802019a2 <.LBB12_32+0xc4>
802019ca: 11 a0        	j	0x802019ce <.LBB12_32+0xf0>
802019cc: 01 49        	li	s2, 0
802019ce: 03 b5 89 00  	ld	a0, 8(s3)
802019d2: 63 68 a9 00  	bltu	s2, a0, 0x802019e2 <.LBB12_32+0x104>
802019d6: 2d a0        	j	0x80201a00 <.LBB12_32+0x122>
802019d8: 01 49        	li	s2, 0
802019da: 03 b5 89 00  	ld	a0, 8(s3)
802019de: 63 71 a9 02  	bgeu	s2, a0, 0x80201a00 <.LBB12_32+0x122>
802019e2: 03 b5 09 00  	ld	a0, 0(s3)
802019e6: 93 15 49 00  	slli	a1, s2, 4
802019ea: 33 06 b5 00  	add	a2, a0, a1
802019ee: a2 76        	ld	a3, 40(sp)
802019f0: 02 75        	ld	a0, 32(sp)
802019f2: 0c 62        	ld	a1, 0(a2)
802019f4: 10 66        	ld	a2, 8(a2)
802019f6: 94 6e        	ld	a3, 24(a3)
802019f8: 82 96        	jalr	a3
802019fa: 19 c1        	beqz	a0, 0x80201a00 <.LBB12_32+0x122>
802019fc: 05 45        	li	a0, 1
802019fe: 11 a0        	j	0x80201a02 <.LBB12_32+0x124>
80201a00: 01 45        	li	a0, 0
80201a02: e6 70        	ld	ra, 120(sp)
80201a04: 46 74        	ld	s0, 112(sp)
80201a06: a6 74        	ld	s1, 104(sp)
80201a08: 06 79        	ld	s2, 96(sp)
80201a0a: e6 69        	ld	s3, 88(sp)
80201a0c: 46 6a        	ld	s4, 80(sp)
80201a0e: a6 6a        	ld	s5, 72(sp)
80201a10: 06 6b        	ld	s6, 64(sp)
80201a12: 09 61        	addi	sp, sp, 128
80201a14: 82 80        	ret

0000000080201a16 <core::fmt::num::imp::_$LT$impl$u20$core..fmt..Display$u20$for$u20$u32$GT$::fmt::h58d65ce956bca932>:
80201a16: 03 65 05 00  	lwu	a0, 0(a0)
80201a1a: 2e 86        	mv	a2, a1
80201a1c: 85 45        	li	a1, 1
80201a1e: 17 f3 ff ff  	auipc	t1, 1048575
80201a22: 67 00 63 6b  	jr	1718(t1)

0000000080201a26 <core::result::unwrap_failed::hee5147f800a43702>:
80201a26: 19 71        	addi	sp, sp, -128
80201a28: 86 fc        	sd	ra, 120(sp)

0000000080201a2a <.LBB14_1>:
80201a2a: 97 05 00 00  	auipc	a1, 0
80201a2e: 93 85 95 73  	addi	a1, a1, 1849
80201a32: 2e e4        	sd	a1, 8(sp)
80201a34: 93 05 b0 02  	li	a1, 43
80201a38: 2e e8        	sd	a1, 16(sp)
80201a3a: 2a ec        	sd	a0, 24(sp)

0000000080201a3c <.LBB14_2>:
80201a3c: 17 25 00 00  	auipc	a0, 2
80201a40: 13 05 45 6b  	addi	a0, a0, 1716
80201a44: 2a f0        	sd	a0, 32(sp)
80201a46: 28 00        	addi	a0, sp, 8
80201a48: aa ec        	sd	a0, 88(sp)

0000000080201a4a <.LBB14_3>:
80201a4a: 17 05 00 00  	auipc	a0, 0
80201a4e: 13 05 25 df  	addi	a0, a0, -526
80201a52: aa f0        	sd	a0, 96(sp)
80201a54: 28 08        	addi	a0, sp, 24
80201a56: aa f4        	sd	a0, 104(sp)

0000000080201a58 <.LBB14_4>:
80201a58: 17 05 00 00  	auipc	a0, 0
80201a5c: 13 05 45 df  	addi	a0, a0, -524
80201a60: aa f8        	sd	a0, 112(sp)

0000000080201a62 <.LBB14_5>:
80201a62: 17 25 00 00  	auipc	a0, 2
80201a66: 13 05 65 61  	addi	a0, a0, 1558
80201a6a: 2a f4        	sd	a0, 40(sp)
80201a6c: 09 45        	li	a0, 2
80201a6e: 2a f8        	sd	a0, 48(sp)
80201a70: 02 fc        	sd	zero, 56(sp)
80201a72: ac 08        	addi	a1, sp, 88
80201a74: ae e4        	sd	a1, 72(sp)
80201a76: aa e8        	sd	a0, 80(sp)

0000000080201a78 <.LBB14_6>:
80201a78: 97 25 00 00  	auipc	a1, 2
80201a7c: 93 85 85 69  	addi	a1, a1, 1688
80201a80: 28 10        	addi	a0, sp, 40
80201a82: 97 f0 ff ff  	auipc	ra, 1048575
80201a86: e7 80 60 61  	jalr	1558(ra)
80201a8a: 00 00        	unimp	

0000000080201a8c <core::fmt::num::imp::_$LT$impl$u20$core..fmt..Display$u20$for$u20$i32$GT$::fmt::h00fdee7e6883c7ce>:
80201a8c: 03 65 05 00  	lwu	a0, 0(a0)
80201a90: 2e 86        	mv	a2, a1
80201a92: 9b 06 05 00  	sext.w	a3, a0
80201a96: 93 a5 06 00  	slti	a1, a3, 0
80201a9a: 93 c5 15 00  	xori	a1, a1, 1
80201a9e: 63 d4 06 00  	bgez	a3, 0x80201aa6 <core::fmt::num::imp::_$LT$impl$u20$core..fmt..Display$u20$for$u20$i32$GT$::fmt::h00fdee7e6883c7ce+0x1a>
80201aa2: 33 05 d0 40  	neg	a0, a3
80201aa6: 17 f3 ff ff  	auipc	t1, 1048575
80201aaa: 67 00 e3 62  	jr	1582(t1)

0000000080201aae <_$LT$core..fmt..Error$u20$as$u20$core..fmt..Debug$GT$::fmt::h0b17fabb65f8ba8a>:
80201aae: 90 75        	ld	a2, 40(a1)
80201ab0: 88 71        	ld	a0, 32(a1)
80201ab2: 1c 6e        	ld	a5, 24(a2)

0000000080201ab4 <.LBB16_1>:
80201ab4: 97 05 00 00  	auipc	a1, 0
80201ab8: 93 85 35 67  	addi	a1, a1, 1651
80201abc: 15 46        	li	a2, 5
80201abe: 82 87        	jr	a5

0000000080201ac0 <klog::sbi::shutdown::ha1bcbc1d089e079d>:
80201ac0: 59 71        	addi	sp, sp, -112
80201ac2: a1 48        	li	a7, 8
80201ac4: 81 45        	li	a1, 0
80201ac6: 01 46        	li	a2, 0
80201ac8: 01 45        	li	a0, 0
80201aca: 73 00 00 00  	ecall	

0000000080201ace <.LBB17_1>:
80201ace: 17 25 00 00  	auipc	a0, 2
80201ad2: 13 05 a5 5c  	addi	a0, a0, 1482
80201ad6: aa e0        	sd	a0, 64(sp)
80201ad8: 05 45        	li	a0, 1
80201ada: aa e4        	sd	a0, 72(sp)
80201adc: 82 e8        	sd	zero, 80(sp)

0000000080201ade <.LBB17_2>:
80201ade: 97 05 00 00  	auipc	a1, 0
80201ae2: 93 85 25 6d  	addi	a1, a1, 1746
80201ae6: ae f0        	sd	a1, 96(sp)
80201ae8: 82 f4        	sd	zero, 104(sp)
80201aea: 8c 00        	addi	a1, sp, 64
80201aec: 2e f8        	sd	a1, 48(sp)

0000000080201aee <.LBB17_3>:
80201aee: 97 05 00 00  	auipc	a1, 0
80201af2: 93 85 65 d6  	addi	a1, a1, -666
80201af6: 2e fc        	sd	a1, 56(sp)

0000000080201af8 <.LBB17_4>:
80201af8: 97 25 00 00  	auipc	a1, 2
80201afc: 93 85 05 67  	addi	a1, a1, 1648
80201b00: 2e e0        	sd	a1, 0(sp)
80201b02: 2a e4        	sd	a0, 8(sp)
80201b04: 02 e8        	sd	zero, 16(sp)
80201b06: 0c 18        	addi	a1, sp, 48
80201b08: 2e f0        	sd	a1, 32(sp)
80201b0a: 2a f4        	sd	a0, 40(sp)

0000000080201b0c <.LBB17_5>:
80201b0c: 97 25 00 00  	auipc	a1, 2
80201b10: 93 85 c5 59  	addi	a1, a1, 1436
80201b14: 0a 85        	mv	a0, sp
80201b16: 97 f0 ff ff  	auipc	ra, 1048575
80201b1a: e7 80 20 58  	jalr	1410(ra)
80201b1e: 00 00        	unimp	

0000000080201b20 <klog::imp::print::h93a63fab78139d26>:
80201b20: 5d 71        	addi	sp, sp, -80
80201b22: 86 e4        	sd	ra, 72(sp)
80201b24: 0c 75        	ld	a1, 40(a0)
80201b26: 10 71        	ld	a2, 32(a0)
80201b28: 94 00        	addi	a3, sp, 64
80201b2a: 36 e4        	sd	a3, 8(sp)
80201b2c: 2e fc        	sd	a1, 56(sp)
80201b2e: 32 f8        	sd	a2, 48(sp)
80201b30: 0c 6d        	ld	a1, 24(a0)
80201b32: 10 69        	ld	a2, 16(a0)
80201b34: 14 65        	ld	a3, 8(a0)
80201b36: 08 61        	ld	a0, 0(a0)
80201b38: 2e f4        	sd	a1, 40(sp)
80201b3a: 32 f0        	sd	a2, 32(sp)
80201b3c: 36 ec        	sd	a3, 24(sp)
80201b3e: 2a e8        	sd	a0, 16(sp)

0000000080201b40 <.LBB18_3>:
80201b40: 97 25 00 00  	auipc	a1, 2
80201b44: 93 85 05 58  	addi	a1, a1, 1408
80201b48: 28 00        	addi	a0, sp, 8
80201b4a: 10 08        	addi	a2, sp, 16
80201b4c: 97 00 00 00  	auipc	ra, 0
80201b50: e7 80 a0 d3  	jalr	-710(ra)
80201b54: 01 e5        	bnez	a0, 0x80201b5c <.LBB18_3+0x1c>
80201b56: a6 60        	ld	ra, 72(sp)
80201b58: 61 61        	addi	sp, sp, 80
80201b5a: 82 80        	ret
80201b5c: 88 00        	addi	a0, sp, 64
80201b5e: 97 00 00 00  	auipc	ra, 0
80201b62: e7 80 80 ec  	jalr	-312(ra)
80201b66: 00 00        	unimp	

0000000080201b68 <core::ptr::drop_in_place$LT$core..fmt..Error$GT$::h838c981707631e68>:
80201b68: 82 80        	ret

0000000080201b6a <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_str::hd194dff6ea4e7a5d>:
80201b6a: 41 c2        	beqz	a2, 0x80201bea <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_str::hd194dff6ea4e7a5d+0x80>
80201b6c: ae 86        	mv	a3, a1
80201b6e: 33 87 c5 00  	add	a4, a1, a2
80201b72: 13 03 f0 0d  	li	t1, 223
80201b76: 13 08 00 0f  	li	a6, 240
80201b7a: b7 02 11 00  	lui	t0, 272
80201b7e: 85 48        	li	a7, 1
80201b80: 01 a8        	j	0x80201b90 <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_str::hd194dff6ea4e7a5d+0x26>
80201b82: 85 06        	addi	a3, a3, 1
80201b84: 81 45        	li	a1, 0
80201b86: 01 46        	li	a2, 0
80201b88: 73 00 00 00  	ecall	
80201b8c: 63 8f e6 04  	beq	a3, a4, 0x80201bea <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_str::hd194dff6ea4e7a5d+0x80>
80201b90: 83 85 06 00  	lb	a1, 0(a3)
80201b94: 13 f5 f5 0f  	andi	a0, a1, 255
80201b98: e3 d5 05 fe  	bgez	a1, 0x80201b82 <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_str::hd194dff6ea4e7a5d+0x18>
80201b9c: 03 c6 16 00  	lbu	a2, 1(a3)
80201ba0: 93 75 f5 01  	andi	a1, a0, 31
80201ba4: 13 76 f6 03  	andi	a2, a2, 63
80201ba8: 63 77 a3 02  	bgeu	t1, a0, 0x80201bd6 <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_str::hd194dff6ea4e7a5d+0x6c>
80201bac: 83 c7 26 00  	lbu	a5, 2(a3)
80201bb0: 1a 06        	slli	a2, a2, 6
80201bb2: 93 f7 f7 03  	andi	a5, a5, 63
80201bb6: 5d 8e        	or	a2, a2, a5
80201bb8: 63 64 05 03  	bltu	a0, a6, 0x80201be0 <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_str::hd194dff6ea4e7a5d+0x76>
80201bbc: 03 c5 36 00  	lbu	a0, 3(a3)
80201bc0: f6 15        	slli	a1, a1, 61
80201bc2: ad 91        	srli	a1, a1, 43
80201bc4: 1a 06        	slli	a2, a2, 6
80201bc6: 13 75 f5 03  	andi	a0, a0, 63
80201bca: 51 8d        	or	a0, a0, a2
80201bcc: 4d 8d        	or	a0, a0, a1
80201bce: 63 0e 55 00  	beq	a0, t0, 0x80201bea <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_str::hd194dff6ea4e7a5d+0x80>
80201bd2: 91 06        	addi	a3, a3, 4
80201bd4: 45 bf        	j	0x80201b84 <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_str::hd194dff6ea4e7a5d+0x1a>
80201bd6: 89 06        	addi	a3, a3, 2
80201bd8: 13 95 65 00  	slli	a0, a1, 6
80201bdc: 51 8d        	or	a0, a0, a2
80201bde: 5d b7        	j	0x80201b84 <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_str::hd194dff6ea4e7a5d+0x1a>
80201be0: 8d 06        	addi	a3, a3, 3
80201be2: 13 95 c5 00  	slli	a0, a1, 12
80201be6: 51 8d        	or	a0, a0, a2
80201be8: 71 bf        	j	0x80201b84 <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_str::hd194dff6ea4e7a5d+0x1a>
80201bea: 01 45        	li	a0, 0
80201bec: 82 80        	ret

0000000080201bee <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_char::hfd1b88306e1d7ec8>:
80201bee: 41 11        	addi	sp, sp, -16
80201bf0: 1b 85 05 00  	sext.w	a0, a1
80201bf4: 13 06 00 08  	li	a2, 128
80201bf8: 02 c6        	sw	zero, 12(sp)
80201bfa: 63 76 c5 00  	bgeu	a0, a2, 0x80201c06 <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_char::hfd1b88306e1d7ec8+0x18>
80201bfe: 23 06 b1 00  	sb	a1, 12(sp)
80201c02: 05 45        	li	a0, 1
80201c04: 51 a8        	j	0x80201c98 <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_char::hfd1b88306e1d7ec8+0xaa>
80201c06: 1b d5 b5 00  	srliw	a0, a1, 11
80201c0a: 19 ed        	bnez	a0, 0x80201c28 <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_char::hfd1b88306e1d7ec8+0x3a>
80201c0c: 13 d5 65 00  	srli	a0, a1, 6
80201c10: 13 65 05 0c  	ori	a0, a0, 192
80201c14: 23 06 a1 00  	sb	a0, 12(sp)
80201c18: 13 f5 f5 03  	andi	a0, a1, 63
80201c1c: 13 65 05 08  	ori	a0, a0, 128
80201c20: a3 06 a1 00  	sb	a0, 13(sp)
80201c24: 09 45        	li	a0, 2
80201c26: 8d a8        	j	0x80201c98 <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_char::hfd1b88306e1d7ec8+0xaa>
80201c28: 1b d5 05 01  	srliw	a0, a1, 16
80201c2c: 05 e9        	bnez	a0, 0x80201c5c <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_char::hfd1b88306e1d7ec8+0x6e>
80201c2e: 13 95 05 02  	slli	a0, a1, 32
80201c32: 01 91        	srli	a0, a0, 32
80201c34: 1b d6 c5 00  	srliw	a2, a1, 12
80201c38: 13 66 06 0e  	ori	a2, a2, 224
80201c3c: 23 06 c1 00  	sb	a2, 12(sp)
80201c40: 52 15        	slli	a0, a0, 52
80201c42: 69 91        	srli	a0, a0, 58
80201c44: 13 65 05 08  	ori	a0, a0, 128
80201c48: a3 06 a1 00  	sb	a0, 13(sp)
80201c4c: 13 f5 f5 03  	andi	a0, a1, 63
80201c50: 13 65 05 08  	ori	a0, a0, 128
80201c54: 23 07 a1 00  	sb	a0, 14(sp)
80201c58: 0d 45        	li	a0, 3
80201c5a: 3d a8        	j	0x80201c98 <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_char::hfd1b88306e1d7ec8+0xaa>
80201c5c: 13 95 05 02  	slli	a0, a1, 32
80201c60: 01 91        	srli	a0, a0, 32
80201c62: 13 16 b5 02  	slli	a2, a0, 43
80201c66: 75 92        	srli	a2, a2, 61
80201c68: 13 66 06 0f  	ori	a2, a2, 240
80201c6c: 23 06 c1 00  	sb	a2, 12(sp)
80201c70: 13 16 e5 02  	slli	a2, a0, 46
80201c74: 69 92        	srli	a2, a2, 58
80201c76: 13 66 06 08  	ori	a2, a2, 128
80201c7a: a3 06 c1 00  	sb	a2, 13(sp)
80201c7e: 52 15        	slli	a0, a0, 52
80201c80: 69 91        	srli	a0, a0, 58
80201c82: 13 65 05 08  	ori	a0, a0, 128
80201c86: 23 07 a1 00  	sb	a0, 14(sp)
80201c8a: 13 f5 f5 03  	andi	a0, a1, 63
80201c8e: 13 65 05 08  	ori	a0, a0, 128
80201c92: a3 07 a1 00  	sb	a0, 15(sp)
80201c96: 11 45        	li	a0, 4
80201c98: 74 00        	addi	a3, sp, 12
80201c9a: 33 87 a6 00  	add	a4, a3, a0
80201c9e: 13 03 f0 0d  	li	t1, 223
80201ca2: 13 08 00 0f  	li	a6, 240
80201ca6: b7 02 11 00  	lui	t0, 272
80201caa: 85 48        	li	a7, 1
80201cac: 01 a8        	j	0x80201cbc <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_char::hfd1b88306e1d7ec8+0xce>
80201cae: 85 06        	addi	a3, a3, 1
80201cb0: 81 45        	li	a1, 0
80201cb2: 01 46        	li	a2, 0
80201cb4: 73 00 00 00  	ecall	
80201cb8: 63 8f e6 04  	beq	a3, a4, 0x80201d16 <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_char::hfd1b88306e1d7ec8+0x128>
80201cbc: 83 85 06 00  	lb	a1, 0(a3)
80201cc0: 13 f5 f5 0f  	andi	a0, a1, 255
80201cc4: e3 d5 05 fe  	bgez	a1, 0x80201cae <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_char::hfd1b88306e1d7ec8+0xc0>
80201cc8: 03 c6 16 00  	lbu	a2, 1(a3)
80201ccc: 93 75 f5 01  	andi	a1, a0, 31
80201cd0: 13 76 f6 03  	andi	a2, a2, 63
80201cd4: 63 77 a3 02  	bgeu	t1, a0, 0x80201d02 <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_char::hfd1b88306e1d7ec8+0x114>
80201cd8: 83 c7 26 00  	lbu	a5, 2(a3)
80201cdc: 1a 06        	slli	a2, a2, 6
80201cde: 93 f7 f7 03  	andi	a5, a5, 63
80201ce2: 5d 8e        	or	a2, a2, a5
80201ce4: 63 64 05 03  	bltu	a0, a6, 0x80201d0c <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_char::hfd1b88306e1d7ec8+0x11e>
80201ce8: 03 c5 36 00  	lbu	a0, 3(a3)
80201cec: f6 15        	slli	a1, a1, 61
80201cee: ad 91        	srli	a1, a1, 43
80201cf0: 1a 06        	slli	a2, a2, 6
80201cf2: 13 75 f5 03  	andi	a0, a0, 63
80201cf6: 51 8d        	or	a0, a0, a2
80201cf8: 4d 8d        	or	a0, a0, a1
80201cfa: 63 0e 55 00  	beq	a0, t0, 0x80201d16 <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_char::hfd1b88306e1d7ec8+0x128>
80201cfe: 91 06        	addi	a3, a3, 4
80201d00: 45 bf        	j	0x80201cb0 <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_char::hfd1b88306e1d7ec8+0xc2>
80201d02: 89 06        	addi	a3, a3, 2
80201d04: 13 95 65 00  	slli	a0, a1, 6
80201d08: 51 8d        	or	a0, a0, a2
80201d0a: 5d b7        	j	0x80201cb0 <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_char::hfd1b88306e1d7ec8+0xc2>
80201d0c: 8d 06        	addi	a3, a3, 3
80201d0e: 13 95 c5 00  	slli	a0, a1, 12
80201d12: 51 8d        	or	a0, a0, a2
80201d14: 71 bf        	j	0x80201cb0 <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_char::hfd1b88306e1d7ec8+0xc2>
80201d16: 01 45        	li	a0, 0
80201d18: 41 01        	addi	sp, sp, 16
80201d1a: 82 80        	ret

0000000080201d1c <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_fmt::h22bc6ec4a92dd196>:
80201d1c: 39 71        	addi	sp, sp, -64
80201d1e: 06 fc        	sd	ra, 56(sp)
80201d20: 08 61        	ld	a0, 0(a0)
80201d22: 90 75        	ld	a2, 40(a1)
80201d24: 94 71        	ld	a3, 32(a1)
80201d26: 2a e0        	sd	a0, 0(sp)
80201d28: 32 f8        	sd	a2, 48(sp)
80201d2a: 36 f4        	sd	a3, 40(sp)
80201d2c: 88 6d        	ld	a0, 24(a1)
80201d2e: 90 69        	ld	a2, 16(a1)
80201d30: 94 65        	ld	a3, 8(a1)
80201d32: 8c 61        	ld	a1, 0(a1)
80201d34: 2a f0        	sd	a0, 32(sp)
80201d36: 32 ec        	sd	a2, 24(sp)
80201d38: 36 e8        	sd	a3, 16(sp)
80201d3a: 2e e4        	sd	a1, 8(sp)

0000000080201d3c <.LBB22_1>:
80201d3c: 97 25 00 00  	auipc	a1, 2
80201d40: 93 85 45 38  	addi	a1, a1, 900
80201d44: 0a 85        	mv	a0, sp
80201d46: 30 00        	addi	a2, sp, 8
80201d48: 97 00 00 00  	auipc	ra, 0
80201d4c: e7 80 e0 b3  	jalr	-1218(ra)
80201d50: e2 70        	ld	ra, 56(sp)
80201d52: 21 61        	addi	sp, sp, 64
80201d54: 82 80        	ret

0000000080201d56 <fake_main>:
80201d56: 7d 55        	li	a0, -1
80201d58: 1a 15        	slli	a0, a0, 38
80201d5a: 2a 91        	add	sp, sp, a0

0000000080201d5c <.Lpcrel_hi2>:
80201d5c: 97 02 00 00  	auipc	t0, 0
80201d60: 83 b2 42 71  	ld	t0, 1812(t0)
80201d64: aa 92        	add	t0, t0, a0
80201d66: 82 82        	jr	t0
80201d68: 82 80        	ret

0000000080201d6a <rust_main>:
80201d6a: 75 71        	addi	sp, sp, -144
80201d6c: 06 e5        	sd	ra, 136(sp)
80201d6e: 22 e1        	sd	s0, 128(sp)
80201d70: a6 fc        	sd	s1, 120(sp)
80201d72: ca f8        	sd	s2, 112(sp)

0000000080201d74 <.LBB24_1>:
80201d74: 17 25 00 00  	auipc	a0, 2
80201d78: 13 05 45 3b  	addi	a0, a0, 948
80201d7c: aa e0        	sd	a0, 64(sp)
80201d7e: 05 44        	li	s0, 1
80201d80: a2 e4        	sd	s0, 72(sp)
80201d82: 82 e8        	sd	zero, 80(sp)

0000000080201d84 <.LBB24_2>:
80201d84: 97 04 00 00  	auipc	s1, 0
80201d88: 93 84 c4 42  	addi	s1, s1, 1068
80201d8c: a6 f0        	sd	s1, 96(sp)
80201d8e: 82 f4        	sd	zero, 104(sp)
80201d90: 88 00        	addi	a0, sp, 64
80201d92: 97 00 00 00  	auipc	ra, 0
80201d96: e7 80 e0 d8  	jalr	-626(ra)

0000000080201d9a <.LBB24_3>:
80201d9a: 17 25 00 00  	auipc	a0, 2
80201d9e: 13 05 e5 39  	addi	a0, a0, 926
80201da2: aa e0        	sd	a0, 64(sp)
80201da4: a2 e4        	sd	s0, 72(sp)
80201da6: 82 e8        	sd	zero, 80(sp)
80201da8: a6 f0        	sd	s1, 96(sp)
80201daa: 82 f4        	sd	zero, 104(sp)
80201dac: 88 00        	addi	a0, sp, 64
80201dae: 97 00 00 00  	auipc	ra, 0
80201db2: e7 80 20 d7  	jalr	-654(ra)

0000000080201db6 <.LBB24_4>:
80201db6: 17 05 00 00  	auipc	a0, 0
80201dba: 13 05 25 58  	addi	a0, a0, 1410
80201dbe: 2a e0        	sd	a0, 0(sp)

0000000080201dc0 <.LBB24_5>:
80201dc0: 17 05 00 00  	auipc	a0, 0
80201dc4: 13 05 c5 cc  	addi	a0, a0, -820
80201dc8: 2a e4        	sd	a0, 8(sp)

0000000080201dca <.LBB24_6>:
80201dca: 17 25 00 00  	auipc	a0, 2
80201dce: 13 05 e5 37  	addi	a0, a0, 894
80201dd2: aa e0        	sd	a0, 64(sp)
80201dd4: 09 45        	li	a0, 2
80201dd6: aa e4        	sd	a0, 72(sp)
80201dd8: 82 e8        	sd	zero, 80(sp)
80201dda: 0a 85        	mv	a0, sp
80201ddc: aa f0        	sd	a0, 96(sp)
80201dde: a2 f4        	sd	s0, 104(sp)
80201de0: 88 00        	addi	a0, sp, 64
80201de2: 13 09 01 04  	addi	s2, sp, 64
80201de6: 97 00 00 00  	auipc	ra, 0
80201dea: e7 80 a0 d3  	jalr	-710(ra)

0000000080201dee <.LBB24_7>:
80201dee: 17 25 00 00  	auipc	a0, 2
80201df2: 13 05 a5 38  	addi	a0, a0, 906
80201df6: aa e0        	sd	a0, 64(sp)
80201df8: a2 e4        	sd	s0, 72(sp)
80201dfa: 82 e8        	sd	zero, 80(sp)
80201dfc: a6 f0        	sd	s1, 96(sp)
80201dfe: 82 f4        	sd	zero, 104(sp)
80201e00: 4a f8        	sd	s2, 48(sp)

0000000080201e02 <.LBB24_8>:
80201e02: 17 05 00 00  	auipc	a0, 0
80201e06: 13 05 25 a5  	addi	a0, a0, -1454
80201e0a: 2a fc        	sd	a0, 56(sp)

0000000080201e0c <.LBB24_9>:
80201e0c: 17 25 00 00  	auipc	a0, 2
80201e10: 13 05 c5 35  	addi	a0, a0, 860
80201e14: 2a e0        	sd	a0, 0(sp)
80201e16: 22 e4        	sd	s0, 8(sp)
80201e18: 02 e8        	sd	zero, 16(sp)
80201e1a: 08 18        	addi	a0, sp, 48
80201e1c: 2a f0        	sd	a0, 32(sp)
80201e1e: 22 f4        	sd	s0, 40(sp)

0000000080201e20 <.LBB24_10>:
80201e20: 97 25 00 00  	auipc	a1, 2
80201e24: 93 85 85 36  	addi	a1, a1, 872
80201e28: 0a 85        	mv	a0, sp
80201e2a: 97 f0 ff ff  	auipc	ra, 1048575
80201e2e: e7 80 e0 26  	jalr	622(ra)
80201e32: 00 00        	unimp	

0000000080201e34 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::h5c9dcb679f18effe>:
80201e34: 14 61        	ld	a3, 0(a0)
80201e36: 10 65        	ld	a2, 8(a0)
80201e38: 2e 85        	mv	a0, a1
80201e3a: b6 85        	mv	a1, a3
80201e3c: 17 f3 ff ff  	auipc	t1, 1048575
80201e40: 67 00 63 5e  	jr	1510(t1)

0000000080201e44 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hc597fe16327bcfbb>:
80201e44: 39 71        	addi	sp, sp, -64
80201e46: 06 fc        	sd	ra, 56(sp)
80201e48: 10 61        	ld	a2, 0(a0)
80201e4a: 08 76        	ld	a0, 40(a2)
80201e4c: 2a f8        	sd	a0, 48(sp)
80201e4e: 08 72        	ld	a0, 32(a2)
80201e50: 2a f4        	sd	a0, 40(sp)
80201e52: 08 6e        	ld	a0, 24(a2)
80201e54: 2a f0        	sd	a0, 32(sp)
80201e56: 08 6a        	ld	a0, 16(a2)
80201e58: 2a ec        	sd	a0, 24(sp)
80201e5a: 14 66        	ld	a3, 8(a2)
80201e5c: 88 71        	ld	a0, 32(a1)
80201e5e: 36 e8        	sd	a3, 16(sp)
80201e60: 10 62        	ld	a2, 0(a2)
80201e62: 8c 75        	ld	a1, 40(a1)
80201e64: 32 e4        	sd	a2, 8(sp)
80201e66: 30 00        	addi	a2, sp, 8
80201e68: 97 00 00 00  	auipc	ra, 0
80201e6c: e7 80 e0 a1  	jalr	-1506(ra)
80201e70: e2 70        	ld	ra, 56(sp)
80201e72: 21 61        	addi	sp, sp, 64
80201e74: 82 80        	ret
