
/home/kawaii/WorkSpace/Pantheon/kernel-qemu:	file format elf64-littleriscv

Disassembly of section .text:

0000000080200000 <stext>:
80200000: 2a 82        	mv	tp, a0

0000000080200002 <.Lpcrel_hi0>:
80200002: 17 31 00 00  	auipc	sp, 3
80200006: 03 31 61 53  	ld	sp, 1334(sp)
8020000a: 41 65        	lui	a0, 16
8020000c: 93 05 12 00  	addi	a1, tp, 1
80200010: 33 05 b5 02  	mul	a0, a0, a1
80200014: 2a 91        	add	sp, sp, a0

0000000080200016 <.Lpcrel_hi1>:
80200016: 97 32 00 00  	auipc	t0, 3
8020001a: 83 b2 22 54  	ld	t0, 1346(t0)
8020001e: 93 d2 c2 00  	srli	t0, t0, 12
80200022: 7d 53        	li	t1, -1
80200024: 7e 13        	slli	t1, t1, 63
80200026: b3 e2 62 00  	or	t0, t0, t1
8020002a: 73 90 02 18  	csrw	satp, t0
8020002e: 73 00 00 12  	sfence.vma
80200032: 97 10 00 00  	auipc	ra, 1
80200036: e7 80 e0 fc  	jalr	-50(ra)
		...
80200ffe: 00 00        	unimp	

0000000080201000 <strampoline>:
80201000: 7d 55        	li	a0, -1
80201002: 1a 15        	slli	a0, a0, 38
80201004: 2a 91        	add	sp, sp, a0

0000000080201006 <.Lpcrel_hi2>:
80201006: 97 22 00 00  	auipc	t0, 2
8020100a: 83 b2 a2 52  	ld	t0, 1322(t0)
8020100e: aa 92        	add	t0, t0, a0
80201010: 82 82        	jr	t0
80201012: 82 80        	ret

0000000080201014 <rust_main>:
80201014: 75 71        	addi	sp, sp, -144
80201016: 06 e5        	sd	ra, 136(sp)
80201018: 22 e1        	sd	s0, 128(sp)
8020101a: a6 fc        	sd	s1, 120(sp)
8020101c: ca f8        	sd	s2, 112(sp)

000000008020101e <.LBB1_1>:
8020101e: 17 45 00 00  	auipc	a0, 4
80201022: 13 05 25 fe  	addi	a0, a0, -30
80201026: aa e0        	sd	a0, 64(sp)
80201028: 05 44        	li	s0, 1
8020102a: a2 e4        	sd	s0, 72(sp)
8020102c: 82 e8        	sd	zero, 80(sp)

000000008020102e <.LBB1_2>:
8020102e: 97 24 00 00  	auipc	s1, 2
80201032: 93 84 24 fd  	addi	s1, s1, -46
80201036: a6 f0        	sd	s1, 96(sp)
80201038: 82 f4        	sd	zero, 104(sp)
8020103a: 88 00        	addi	a0, sp, 64
8020103c: 97 00 00 00  	auipc	ra, 0
80201040: e7 80 40 41  	jalr	1044(ra)

0000000080201044 <.LBB1_3>:
80201044: 17 45 00 00  	auipc	a0, 4
80201048: 13 05 c5 fc  	addi	a0, a0, -52
8020104c: aa e0        	sd	a0, 64(sp)
8020104e: a2 e4        	sd	s0, 72(sp)
80201050: 82 e8        	sd	zero, 80(sp)
80201052: a6 f0        	sd	s1, 96(sp)
80201054: 82 f4        	sd	zero, 104(sp)
80201056: 88 00        	addi	a0, sp, 64
80201058: 97 00 00 00  	auipc	ra, 0
8020105c: e7 80 80 3f  	jalr	1016(ra)

0000000080201060 <.LBB1_4>:
80201060: 17 25 00 00  	auipc	a0, 2
80201064: 03 35 05 4e  	ld	a0, 1248(a0)

0000000080201068 <.LBB1_5>:
80201068: 97 25 00 00  	auipc	a1, 2
8020106c: 93 85 05 12  	addi	a1, a1, 288
80201070: 2e e0        	sd	a1, 0(sp)
80201072: 2a e4        	sd	a0, 8(sp)

0000000080201074 <.LBB1_6>:
80201074: 17 45 00 00  	auipc	a0, 4
80201078: 13 05 c5 fa  	addi	a0, a0, -84
8020107c: aa e0        	sd	a0, 64(sp)
8020107e: 09 45        	li	a0, 2
80201080: aa e4        	sd	a0, 72(sp)
80201082: 82 e8        	sd	zero, 80(sp)
80201084: 0a 85        	mv	a0, sp
80201086: aa f0        	sd	a0, 96(sp)
80201088: a2 f4        	sd	s0, 104(sp)
8020108a: 88 00        	addi	a0, sp, 64
8020108c: 13 09 01 04  	addi	s2, sp, 64
80201090: 97 00 00 00  	auipc	ra, 0
80201094: e7 80 00 3c  	jalr	960(ra)

0000000080201098 <.LBB1_7>:
80201098: 17 45 00 00  	auipc	a0, 4
8020109c: 13 05 85 fb  	addi	a0, a0, -72
802010a0: aa e0        	sd	a0, 64(sp)
802010a2: a2 e4        	sd	s0, 72(sp)
802010a4: 82 e8        	sd	zero, 80(sp)

00000000802010a6 <.LBB1_8>:
802010a6: 17 25 00 00  	auipc	a0, 2
802010aa: 03 35 25 4a  	ld	a0, 1186(a0)
802010ae: a6 f0        	sd	s1, 96(sp)
802010b0: 82 f4        	sd	zero, 104(sp)
802010b2: 4a f8        	sd	s2, 48(sp)
802010b4: 2a fc        	sd	a0, 56(sp)

00000000802010b6 <.LBB1_9>:
802010b6: 17 45 00 00  	auipc	a0, 4
802010ba: 13 05 a5 f8  	addi	a0, a0, -118
802010be: 2a e0        	sd	a0, 0(sp)
802010c0: 22 e4        	sd	s0, 8(sp)
802010c2: 02 e8        	sd	zero, 16(sp)
802010c4: 08 18        	addi	a0, sp, 48
802010c6: 2a f0        	sd	a0, 32(sp)
802010c8: 22 f4        	sd	s0, 40(sp)

00000000802010ca <.LBB1_10>:
802010ca: 97 45 00 00  	auipc	a1, 4
802010ce: 93 85 65 f9  	addi	a1, a1, -106
802010d2: 0a 85        	mv	a0, sp
802010d4: 97 00 00 00  	auipc	ra, 0
802010d8: e7 80 a0 3f  	jalr	1018(ra)
802010dc: 00 00        	unimp	

00000000802010de <rust_begin_unwind>:
802010de: 75 71        	addi	sp, sp, -144
802010e0: 06 e5        	sd	ra, 136(sp)
802010e2: 22 e1        	sd	s0, 128(sp)
802010e4: 2a 84        	mv	s0, a0
802010e6: 97 00 00 00  	auipc	ra, 0
802010ea: e7 80 40 3e  	jalr	996(ra)
802010ee: 15 e5        	bnez	a0, 0x8020111a <.LBB0_8+0x16>
802010f0: 22 85        	mv	a0, s0
802010f2: 97 00 00 00  	auipc	ra, 0
802010f6: e7 80 40 3d  	jalr	980(ra)
802010fa: 39 e9        	bnez	a0, 0x80201150 <.LBB0_10+0x16>

00000000802010fc <.LBB0_7>:
802010fc: 17 25 00 00  	auipc	a0, 2
80201100: 13 05 e5 10  	addi	a0, a0, 270

0000000080201104 <.LBB0_8>:
80201104: 17 46 00 00  	auipc	a2, 4
80201108: 13 06 46 f9  	addi	a2, a2, -108
8020110c: 93 05 b0 02  	li	a1, 43
80201110: 97 00 00 00  	auipc	ra, 0
80201114: e7 80 c0 3e  	jalr	1004(ra)
80201118: 00 00        	unimp	
8020111a: 0c 61        	ld	a1, 0(a0)
8020111c: 10 65        	ld	a2, 8(a0)
8020111e: 2e f8        	sd	a1, 48(sp)
80201120: 32 fc        	sd	a2, 56(sp)
80201122: 08 49        	lw	a0, 16(a0)
80201124: aa c2        	sw	a0, 68(sp)
80201126: 22 85        	mv	a0, s0
80201128: 97 00 00 00  	auipc	ra, 0
8020112c: e7 80 e0 39  	jalr	926(ra)
80201130: 31 ed        	bnez	a0, 0x8020118c <.LBB0_12+0x2c>

0000000080201132 <.LBB0_9>:
80201132: 17 25 00 00  	auipc	a0, 2
80201136: 13 05 85 0d  	addi	a0, a0, 216

000000008020113a <.LBB0_10>:
8020113a: 17 46 00 00  	auipc	a2, 4
8020113e: 13 06 66 fb  	addi	a2, a2, -74
80201142: 93 05 b0 02  	li	a1, 43
80201146: 97 00 00 00  	auipc	ra, 0
8020114a: e7 80 60 3b  	jalr	950(ra)
8020114e: 00 00        	unimp	
80201150: 2a f8        	sd	a0, 48(sp)
80201152: 08 18        	addi	a0, sp, 48
80201154: 2a e0        	sd	a0, 0(sp)

0000000080201156 <.LBB0_11>:
80201156: 17 05 00 00  	auipc	a0, 0
8020115a: 13 05 25 0a  	addi	a0, a0, 162
8020115e: 2a e4        	sd	a0, 8(sp)

0000000080201160 <.LBB0_12>:
80201160: 17 45 00 00  	auipc	a0, 4
80201164: 13 05 85 f1  	addi	a0, a0, -232
80201168: aa e8        	sd	a0, 80(sp)
8020116a: 09 45        	li	a0, 2
8020116c: aa ec        	sd	a0, 88(sp)
8020116e: 82 f0        	sd	zero, 96(sp)
80201170: 0a 85        	mv	a0, sp
80201172: aa f8        	sd	a0, 112(sp)
80201174: 05 45        	li	a0, 1
80201176: aa fc        	sd	a0, 120(sp)
80201178: 88 08        	addi	a0, sp, 80
8020117a: 97 00 00 00  	auipc	ra, 0
8020117e: e7 80 60 2d  	jalr	726(ra)
80201182: 97 00 00 00  	auipc	ra, 0
80201186: e7 80 00 08  	jalr	128(ra)
8020118a: 00 00        	unimp	
8020118c: aa e4        	sd	a0, 72(sp)
8020118e: 08 18        	addi	a0, sp, 48
80201190: aa e8        	sd	a0, 80(sp)

0000000080201192 <.LBB0_13>:
80201192: 17 05 00 00  	auipc	a0, 0
80201196: 13 05 25 05  	addi	a0, a0, 82

000000008020119a <.LBB0_14>:
8020119a: 97 25 00 00  	auipc	a1, 2
8020119e: 83 b5 65 3b  	ld	a1, 950(a1)
802011a2: aa ec        	sd	a0, 88(sp)
802011a4: c8 00        	addi	a0, sp, 68
802011a6: aa f0        	sd	a0, 96(sp)
802011a8: ae f4        	sd	a1, 104(sp)
802011aa: a8 00        	addi	a0, sp, 72
802011ac: aa f8        	sd	a0, 112(sp)

00000000802011ae <.LBB0_15>:
802011ae: 17 05 00 00  	auipc	a0, 0
802011b2: 13 05 a5 04  	addi	a0, a0, 74
802011b6: aa fc        	sd	a0, 120(sp)

00000000802011b8 <.LBB0_16>:
802011b8: 17 45 00 00  	auipc	a0, 4
802011bc: 13 05 85 ef  	addi	a0, a0, -264
802011c0: 2a e0        	sd	a0, 0(sp)
802011c2: 11 45        	li	a0, 4
802011c4: 2a e4        	sd	a0, 8(sp)
802011c6: 02 e8        	sd	zero, 16(sp)
802011c8: 88 08        	addi	a0, sp, 80
802011ca: 2a f0        	sd	a0, 32(sp)
802011cc: 0d 45        	li	a0, 3
802011ce: 2a f4        	sd	a0, 40(sp)
802011d0: 0a 85        	mv	a0, sp
802011d2: 97 00 00 00  	auipc	ra, 0
802011d6: e7 80 e0 27  	jalr	638(ra)
802011da: 97 00 00 00  	auipc	ra, 0
802011de: e7 80 80 02  	jalr	40(ra)
802011e2: 00 00        	unimp	

00000000802011e4 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hb66c48316c3cea58>:
802011e4: 10 61        	ld	a2, 0(a0)
802011e6: 14 65        	ld	a3, 8(a0)
802011e8: 2e 87        	mv	a4, a1
802011ea: 32 85        	mv	a0, a2
802011ec: b6 85        	mv	a1, a3
802011ee: 3a 86        	mv	a2, a4
802011f0: 17 13 00 00  	auipc	t1, 1
802011f4: 67 00 e3 a0  	jr	-1522(t1)

00000000802011f8 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hc1641af4301757d0>:
802011f8: 08 61        	ld	a0, 0(a0)
802011fa: 17 03 00 00  	auipc	t1, 0
802011fe: 67 00 a3 37  	jr	890(t1)

0000000080201202 <klog::sbi::shutdown::h97fb5a9a2c53eb11>:
80201202: 59 71        	addi	sp, sp, -112
80201204: a1 48        	li	a7, 8
80201206: 81 45        	li	a1, 0
80201208: 01 46        	li	a2, 0
8020120a: 01 45        	li	a0, 0
8020120c: 73 00 00 00  	ecall	

0000000080201210 <.LBB3_1>:
80201210: 17 45 00 00  	auipc	a0, 4
80201214: 13 05 85 f0  	addi	a0, a0, -248
80201218: aa e0        	sd	a0, 64(sp)
8020121a: 05 45        	li	a0, 1
8020121c: aa e4        	sd	a0, 72(sp)
8020121e: 82 e8        	sd	zero, 80(sp)

0000000080201220 <.LBB3_2>:
80201220: 97 25 00 00  	auipc	a1, 2
80201224: 93 85 85 04  	addi	a1, a1, 72
80201228: ae f0        	sd	a1, 96(sp)

000000008020122a <.LBB3_3>:
8020122a: 97 25 00 00  	auipc	a1, 2
8020122e: 83 b5 e5 31  	ld	a1, 798(a1)
80201232: 82 f4        	sd	zero, 104(sp)
80201234: 90 00        	addi	a2, sp, 64
80201236: 32 f8        	sd	a2, 48(sp)
80201238: 2e fc        	sd	a1, 56(sp)

000000008020123a <.LBB3_4>:
8020123a: 97 45 00 00  	auipc	a1, 4
8020123e: 93 85 e5 ec  	addi	a1, a1, -306
80201242: 2e e0        	sd	a1, 0(sp)
80201244: 2a e4        	sd	a0, 8(sp)
80201246: 02 e8        	sd	zero, 16(sp)
80201248: 0c 18        	addi	a1, sp, 48
8020124a: 2e f0        	sd	a1, 32(sp)
8020124c: 2a f4        	sd	a0, 40(sp)

000000008020124e <.LBB3_5>:
8020124e: 97 45 00 00  	auipc	a1, 4
80201252: 93 85 a5 ed  	addi	a1, a1, -294
80201256: 0a 85        	mv	a0, sp
80201258: 97 00 00 00  	auipc	ra, 0
8020125c: e7 80 60 27  	jalr	630(ra)
80201260: 00 00        	unimp	

0000000080201262 <core::ptr::drop_in_place$LT$core..fmt..Error$GT$::h11f8925afa70f0d7>:
80201262: 82 80        	ret

0000000080201264 <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_char::h7c2b16c759a0994e>:
80201264: 41 11        	addi	sp, sp, -16
80201266: 1b 85 05 00  	sext.w	a0, a1
8020126a: 13 06 00 08  	li	a2, 128
8020126e: 02 c6        	sw	zero, 12(sp)
80201270: 63 76 c5 00  	bgeu	a0, a2, 0x8020127c <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_char::h7c2b16c759a0994e+0x18>
80201274: 23 06 b1 00  	sb	a1, 12(sp)
80201278: 05 45        	li	a0, 1
8020127a: 51 a8        	j	0x8020130e <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_char::h7c2b16c759a0994e+0xaa>
8020127c: 1b d5 b5 00  	srliw	a0, a1, 11
80201280: 19 ed        	bnez	a0, 0x8020129e <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_char::h7c2b16c759a0994e+0x3a>
80201282: 13 d5 65 00  	srli	a0, a1, 6
80201286: 13 65 05 0c  	ori	a0, a0, 192
8020128a: 23 06 a1 00  	sb	a0, 12(sp)
8020128e: 13 f5 f5 03  	andi	a0, a1, 63
80201292: 13 65 05 08  	ori	a0, a0, 128
80201296: a3 06 a1 00  	sb	a0, 13(sp)
8020129a: 09 45        	li	a0, 2
8020129c: 8d a8        	j	0x8020130e <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_char::h7c2b16c759a0994e+0xaa>
8020129e: 1b d5 05 01  	srliw	a0, a1, 16
802012a2: 05 e9        	bnez	a0, 0x802012d2 <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_char::h7c2b16c759a0994e+0x6e>
802012a4: 13 95 05 02  	slli	a0, a1, 32
802012a8: 01 91        	srli	a0, a0, 32
802012aa: 1b d6 c5 00  	srliw	a2, a1, 12
802012ae: 13 66 06 0e  	ori	a2, a2, 224
802012b2: 23 06 c1 00  	sb	a2, 12(sp)
802012b6: 52 15        	slli	a0, a0, 52
802012b8: 69 91        	srli	a0, a0, 58
802012ba: 13 65 05 08  	ori	a0, a0, 128
802012be: a3 06 a1 00  	sb	a0, 13(sp)
802012c2: 13 f5 f5 03  	andi	a0, a1, 63
802012c6: 13 65 05 08  	ori	a0, a0, 128
802012ca: 23 07 a1 00  	sb	a0, 14(sp)
802012ce: 0d 45        	li	a0, 3
802012d0: 3d a8        	j	0x8020130e <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_char::h7c2b16c759a0994e+0xaa>
802012d2: 13 95 05 02  	slli	a0, a1, 32
802012d6: 01 91        	srli	a0, a0, 32
802012d8: 13 16 b5 02  	slli	a2, a0, 43
802012dc: 75 92        	srli	a2, a2, 61
802012de: 13 66 06 0f  	ori	a2, a2, 240
802012e2: 23 06 c1 00  	sb	a2, 12(sp)
802012e6: 13 16 e5 02  	slli	a2, a0, 46
802012ea: 69 92        	srli	a2, a2, 58
802012ec: 13 66 06 08  	ori	a2, a2, 128
802012f0: a3 06 c1 00  	sb	a2, 13(sp)
802012f4: 52 15        	slli	a0, a0, 52
802012f6: 69 91        	srli	a0, a0, 58
802012f8: 13 65 05 08  	ori	a0, a0, 128
802012fc: 23 07 a1 00  	sb	a0, 14(sp)
80201300: 13 f5 f5 03  	andi	a0, a1, 63
80201304: 13 65 05 08  	ori	a0, a0, 128
80201308: a3 07 a1 00  	sb	a0, 15(sp)
8020130c: 11 45        	li	a0, 4
8020130e: 74 00        	addi	a3, sp, 12
80201310: 33 87 a6 00  	add	a4, a3, a0
80201314: 13 03 f0 0d  	li	t1, 223
80201318: 13 08 00 0f  	li	a6, 240
8020131c: b7 02 11 00  	lui	t0, 272
80201320: 85 48        	li	a7, 1
80201322: 01 a8        	j	0x80201332 <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_char::h7c2b16c759a0994e+0xce>
80201324: 85 06        	addi	a3, a3, 1
80201326: 81 45        	li	a1, 0
80201328: 01 46        	li	a2, 0
8020132a: 73 00 00 00  	ecall	
8020132e: 63 8f e6 04  	beq	a3, a4, 0x8020138c <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_char::h7c2b16c759a0994e+0x128>
80201332: 83 85 06 00  	lb	a1, 0(a3)
80201336: 13 f5 f5 0f  	andi	a0, a1, 255
8020133a: e3 d5 05 fe  	bgez	a1, 0x80201324 <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_char::h7c2b16c759a0994e+0xc0>
8020133e: 03 c6 16 00  	lbu	a2, 1(a3)
80201342: 93 75 f5 01  	andi	a1, a0, 31
80201346: 13 76 f6 03  	andi	a2, a2, 63
8020134a: 63 77 a3 02  	bgeu	t1, a0, 0x80201378 <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_char::h7c2b16c759a0994e+0x114>
8020134e: 83 c7 26 00  	lbu	a5, 2(a3)
80201352: 1a 06        	slli	a2, a2, 6
80201354: 93 f7 f7 03  	andi	a5, a5, 63
80201358: 5d 8e        	or	a2, a2, a5
8020135a: 63 64 05 03  	bltu	a0, a6, 0x80201382 <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_char::h7c2b16c759a0994e+0x11e>
8020135e: 03 c5 36 00  	lbu	a0, 3(a3)
80201362: f6 15        	slli	a1, a1, 61
80201364: ad 91        	srli	a1, a1, 43
80201366: 1a 06        	slli	a2, a2, 6
80201368: 13 75 f5 03  	andi	a0, a0, 63
8020136c: 51 8d        	or	a0, a0, a2
8020136e: 4d 8d        	or	a0, a0, a1
80201370: 63 0e 55 00  	beq	a0, t0, 0x8020138c <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_char::h7c2b16c759a0994e+0x128>
80201374: 91 06        	addi	a3, a3, 4
80201376: 45 bf        	j	0x80201326 <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_char::h7c2b16c759a0994e+0xc2>
80201378: 89 06        	addi	a3, a3, 2
8020137a: 13 95 65 00  	slli	a0, a1, 6
8020137e: 51 8d        	or	a0, a0, a2
80201380: 5d b7        	j	0x80201326 <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_char::h7c2b16c759a0994e+0xc2>
80201382: 8d 06        	addi	a3, a3, 3
80201384: 13 95 c5 00  	slli	a0, a1, 12
80201388: 51 8d        	or	a0, a0, a2
8020138a: 71 bf        	j	0x80201326 <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_char::h7c2b16c759a0994e+0xc2>
8020138c: 01 45        	li	a0, 0
8020138e: 41 01        	addi	sp, sp, 16
80201390: 82 80        	ret

0000000080201392 <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_fmt::hb779e8756cbf06d2>:
80201392: 39 71        	addi	sp, sp, -64
80201394: 06 fc        	sd	ra, 56(sp)
80201396: 08 61        	ld	a0, 0(a0)
80201398: 90 75        	ld	a2, 40(a1)
8020139a: 94 71        	ld	a3, 32(a1)
8020139c: 2a e0        	sd	a0, 0(sp)
8020139e: 32 f8        	sd	a2, 48(sp)
802013a0: 36 f4        	sd	a3, 40(sp)
802013a2: 88 6d        	ld	a0, 24(a1)
802013a4: 90 69        	ld	a2, 16(a1)
802013a6: 94 65        	ld	a3, 8(a1)
802013a8: 8c 61        	ld	a1, 0(a1)
802013aa: 2a f0        	sd	a0, 32(sp)
802013ac: 32 ec        	sd	a2, 24(sp)
802013ae: 36 e8        	sd	a3, 16(sp)
802013b0: 2e e4        	sd	a1, 8(sp)

00000000802013b2 <.LBB2_1>:
802013b2: 97 45 00 00  	auipc	a1, 4
802013b6: 93 85 e5 d8  	addi	a1, a1, -626
802013ba: 0a 85        	mv	a0, sp
802013bc: 30 00        	addi	a2, sp, 8
802013be: 97 00 00 00  	auipc	ra, 0
802013c2: e7 80 80 1e  	jalr	488(ra)
802013c6: e2 70        	ld	ra, 56(sp)
802013c8: 21 61        	addi	sp, sp, 64
802013ca: 82 80        	ret

00000000802013cc <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_str::hc419cb1188278781>:
802013cc: 41 c2        	beqz	a2, 0x8020144c <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_str::hc419cb1188278781+0x80>
802013ce: ae 86        	mv	a3, a1
802013d0: 33 87 c5 00  	add	a4, a1, a2
802013d4: 13 03 f0 0d  	li	t1, 223
802013d8: 13 08 00 0f  	li	a6, 240
802013dc: b7 02 11 00  	lui	t0, 272
802013e0: 85 48        	li	a7, 1
802013e2: 01 a8        	j	0x802013f2 <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_str::hc419cb1188278781+0x26>
802013e4: 85 06        	addi	a3, a3, 1
802013e6: 81 45        	li	a1, 0
802013e8: 01 46        	li	a2, 0
802013ea: 73 00 00 00  	ecall	
802013ee: 63 8f e6 04  	beq	a3, a4, 0x8020144c <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_str::hc419cb1188278781+0x80>
802013f2: 83 85 06 00  	lb	a1, 0(a3)
802013f6: 13 f5 f5 0f  	andi	a0, a1, 255
802013fa: e3 d5 05 fe  	bgez	a1, 0x802013e4 <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_str::hc419cb1188278781+0x18>
802013fe: 03 c6 16 00  	lbu	a2, 1(a3)
80201402: 93 75 f5 01  	andi	a1, a0, 31
80201406: 13 76 f6 03  	andi	a2, a2, 63
8020140a: 63 77 a3 02  	bgeu	t1, a0, 0x80201438 <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_str::hc419cb1188278781+0x6c>
8020140e: 83 c7 26 00  	lbu	a5, 2(a3)
80201412: 1a 06        	slli	a2, a2, 6
80201414: 93 f7 f7 03  	andi	a5, a5, 63
80201418: 5d 8e        	or	a2, a2, a5
8020141a: 63 64 05 03  	bltu	a0, a6, 0x80201442 <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_str::hc419cb1188278781+0x76>
8020141e: 03 c5 36 00  	lbu	a0, 3(a3)
80201422: f6 15        	slli	a1, a1, 61
80201424: ad 91        	srli	a1, a1, 43
80201426: 1a 06        	slli	a2, a2, 6
80201428: 13 75 f5 03  	andi	a0, a0, 63
8020142c: 51 8d        	or	a0, a0, a2
8020142e: 4d 8d        	or	a0, a0, a1
80201430: 63 0e 55 00  	beq	a0, t0, 0x8020144c <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_str::hc419cb1188278781+0x80>
80201434: 91 06        	addi	a3, a3, 4
80201436: 45 bf        	j	0x802013e6 <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_str::hc419cb1188278781+0x1a>
80201438: 89 06        	addi	a3, a3, 2
8020143a: 13 95 65 00  	slli	a0, a1, 6
8020143e: 51 8d        	or	a0, a0, a2
80201440: 5d b7        	j	0x802013e6 <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_str::hc419cb1188278781+0x1a>
80201442: 8d 06        	addi	a3, a3, 3
80201444: 13 95 c5 00  	slli	a0, a1, 12
80201448: 51 8d        	or	a0, a0, a2
8020144a: 71 bf        	j	0x802013e6 <_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$::write_str::hc419cb1188278781+0x1a>
8020144c: 01 45        	li	a0, 0
8020144e: 82 80        	ret

0000000080201450 <klog::imp::print::h86020fb8220b5311>:
80201450: 5d 71        	addi	sp, sp, -80
80201452: 86 e4        	sd	ra, 72(sp)
80201454: 0c 75        	ld	a1, 40(a0)
80201456: 10 71        	ld	a2, 32(a0)
80201458: 94 00        	addi	a3, sp, 64
8020145a: 36 e4        	sd	a3, 8(sp)
8020145c: 2e fc        	sd	a1, 56(sp)
8020145e: 32 f8        	sd	a2, 48(sp)
80201460: 0c 6d        	ld	a1, 24(a0)
80201462: 10 69        	ld	a2, 16(a0)
80201464: 14 65        	ld	a3, 8(a0)
80201466: 08 61        	ld	a0, 0(a0)
80201468: 2e f4        	sd	a1, 40(sp)
8020146a: 32 f0        	sd	a2, 32(sp)
8020146c: 36 ec        	sd	a3, 24(sp)
8020146e: 2a e8        	sd	a0, 16(sp)

0000000080201470 <.LBB5_3>:
80201470: 97 45 00 00  	auipc	a1, 4
80201474: 93 85 05 cd  	addi	a1, a1, -816
80201478: 28 00        	addi	a0, sp, 8
8020147a: 10 08        	addi	a2, sp, 16
8020147c: 97 00 00 00  	auipc	ra, 0
80201480: e7 80 a0 12  	jalr	298(ra)
80201484: 01 e5        	bnez	a0, 0x8020148c <.LBB5_4>
80201486: a6 60        	ld	ra, 72(sp)
80201488: 61 61        	addi	sp, sp, 80
8020148a: 82 80        	ret

000000008020148c <.LBB5_4>:
8020148c: 17 25 00 00  	auipc	a0, 2
80201490: 13 05 d5 e3  	addi	a0, a0, -451

0000000080201494 <.LBB5_5>:
80201494: 97 46 00 00  	auipc	a3, 4
80201498: 93 86 c6 cd  	addi	a3, a3, -804

000000008020149c <.LBB5_6>:
8020149c: 17 47 00 00  	auipc	a4, 4
802014a0: 13 07 47 cf  	addi	a4, a4, -780
802014a4: 93 05 b0 02  	li	a1, 43
802014a8: 90 00        	addi	a2, sp, 64
802014aa: 97 00 00 00  	auipc	ra, 0
802014ae: e7 80 e0 07  	jalr	126(ra)
802014b2: 00 00        	unimp	

00000000802014b4 <core::ops::function::FnOnce::call_once::h17c4ae1b02f4a04b>:
802014b4: 08 61        	ld	a0, 0(a0)
802014b6: 01 a0        	j	0x802014b6 <core::ops::function::FnOnce::call_once::h17c4ae1b02f4a04b+0x2>
802014b8: 82 80        	ret

00000000802014ba <.LBB97_1>:
802014ba: 17 45 00 00  	auipc	a0, 4
802014be: 13 05 65 dd  	addi	a0, a0, -554
802014c2: 08 61        	ld	a0, 0(a0)
802014c4: 82 80        	ret

00000000802014c6 <core::panic::panic_info::PanicInfo::message::h33803f97a760f758>:
802014c6: 08 69        	ld	a0, 16(a0)
802014c8: 82 80        	ret

00000000802014ca <core::panic::panic_info::PanicInfo::location::he27d96e12f94a65d>:
802014ca: 08 6d        	ld	a0, 24(a0)
802014cc: 82 80        	ret

00000000802014ce <core::panicking::panic_fmt::h0bed8dab6338d42a>:
802014ce: 79 71        	addi	sp, sp, -48
802014d0: 06 f4        	sd	ra, 40(sp)

00000000802014d2 <.LBB169_1>:
802014d2: 17 26 00 00  	auipc	a2, 2
802014d6: 13 06 e6 e3  	addi	a2, a2, -450
802014da: 32 e0        	sd	a2, 0(sp)

00000000802014dc <.LBB169_2>:
802014dc: 17 26 00 00  	auipc	a2, 2
802014e0: 13 06 46 e3  	addi	a2, a2, -460
802014e4: 32 e4        	sd	a2, 8(sp)
802014e6: 2a e8        	sd	a0, 16(sp)
802014e8: 2e ec        	sd	a1, 24(sp)
802014ea: 05 45        	li	a0, 1
802014ec: 23 00 a1 02  	sb	a0, 32(sp)
802014f0: 0a 85        	mv	a0, sp
802014f2: 97 00 00 00  	auipc	ra, 0
802014f6: e7 80 c0 be  	jalr	-1044(ra)
802014fa: 00 00        	unimp	

00000000802014fc <core::panicking::panic::h0ff26cd8d0ce55ef>:
802014fc: 5d 71        	addi	sp, sp, -80
802014fe: 86 e4        	sd	ra, 72(sp)
80201500: 2a fc        	sd	a0, 56(sp)
80201502: ae e0        	sd	a1, 64(sp)
80201504: 28 18        	addi	a0, sp, 56
80201506: 2a e4        	sd	a0, 8(sp)
80201508: 05 45        	li	a0, 1
8020150a: 2a e8        	sd	a0, 16(sp)
8020150c: 02 ec        	sd	zero, 24(sp)

000000008020150e <.LBB171_1>:
8020150e: 17 25 00 00  	auipc	a0, 2
80201512: 13 05 25 e0  	addi	a0, a0, -510
80201516: 2a f4        	sd	a0, 40(sp)
80201518: 02 f8        	sd	zero, 48(sp)
8020151a: 28 00        	addi	a0, sp, 8
8020151c: b2 85        	mv	a1, a2
8020151e: 97 00 00 00  	auipc	ra, 0
80201522: e7 80 00 fb  	jalr	-80(ra)
80201526: 00 00        	unimp	

0000000080201528 <core::result::unwrap_failed::hee5147f800a43702>:
80201528: 19 71        	addi	sp, sp, -128
8020152a: 86 fc        	sd	ra, 120(sp)
8020152c: 2a e4        	sd	a0, 8(sp)
8020152e: 2e e8        	sd	a1, 16(sp)
80201530: 32 ec        	sd	a2, 24(sp)
80201532: 36 f0        	sd	a3, 32(sp)
80201534: 28 00        	addi	a0, sp, 8
80201536: aa ec        	sd	a0, 88(sp)

0000000080201538 <.LBB181_1>:
80201538: 17 15 00 00  	auipc	a0, 1
8020153c: 13 05 e5 a2  	addi	a0, a0, -1490
80201540: aa f0        	sd	a0, 96(sp)
80201542: 28 08        	addi	a0, sp, 24
80201544: aa f4        	sd	a0, 104(sp)

0000000080201546 <.LBB181_2>:
80201546: 17 15 00 00  	auipc	a0, 1
8020154a: 13 05 85 a1  	addi	a0, a0, -1512
8020154e: aa f8        	sd	a0, 112(sp)

0000000080201550 <.LBB181_3>:
80201550: 17 25 00 00  	auipc	a0, 2
80201554: 13 05 85 de  	addi	a0, a0, -536
80201558: 2a f4        	sd	a0, 40(sp)
8020155a: 09 45        	li	a0, 2
8020155c: 2a f8        	sd	a0, 48(sp)
8020155e: 02 fc        	sd	zero, 56(sp)
80201560: ac 08        	addi	a1, sp, 88
80201562: ae e4        	sd	a1, 72(sp)
80201564: aa e8        	sd	a0, 80(sp)
80201566: 28 10        	addi	a0, sp, 40
80201568: ba 85        	mv	a1, a4
8020156a: 97 00 00 00  	auipc	ra, 0
8020156e: e7 80 40 f6  	jalr	-156(ra)
80201572: 00 00        	unimp	

0000000080201574 <_$LT$core..fmt..Arguments$u20$as$u20$core..fmt..Display$GT$::fmt::h890bdd0990d2562b>:
80201574: 39 71        	addi	sp, sp, -64
80201576: 06 fc        	sd	ra, 56(sp)
80201578: 10 75        	ld	a2, 40(a0)
8020157a: 18 71        	ld	a4, 32(a0)
8020157c: 1c 6d        	ld	a5, 24(a0)
8020157e: 32 f8        	sd	a2, 48(sp)
80201580: 94 71        	ld	a3, 32(a1)
80201582: 3a f4        	sd	a4, 40(sp)
80201584: 3e f0        	sd	a5, 32(sp)
80201586: 10 69        	ld	a2, 16(a0)
80201588: 18 65        	ld	a4, 8(a0)
8020158a: 08 61        	ld	a0, 0(a0)
8020158c: 8c 75        	ld	a1, 40(a1)
8020158e: 32 ec        	sd	a2, 24(sp)
80201590: 3a e8        	sd	a4, 16(sp)
80201592: 2a e4        	sd	a0, 8(sp)
80201594: 30 00        	addi	a2, sp, 8
80201596: 36 85        	mv	a0, a3
80201598: 97 00 00 00  	auipc	ra, 0
8020159c: e7 80 e0 00  	jalr	14(ra)
802015a0: e2 70        	ld	ra, 56(sp)
802015a2: 21 61        	addi	sp, sp, 64
802015a4: 82 80        	ret

00000000802015a6 <core::fmt::write::h75a52a574ce046ad>:
802015a6: 19 71        	addi	sp, sp, -128
802015a8: 86 fc        	sd	ra, 120(sp)
802015aa: a2 f8        	sd	s0, 112(sp)
802015ac: a6 f4        	sd	s1, 104(sp)
802015ae: ca f0        	sd	s2, 96(sp)
802015b0: ce ec        	sd	s3, 88(sp)
802015b2: d2 e8        	sd	s4, 80(sp)
802015b4: d6 e4        	sd	s5, 72(sp)
802015b6: da e0        	sd	s6, 64(sp)
802015b8: b2 89        	mv	s3, a2
802015ba: 05 46        	li	a2, 1
802015bc: 16 16        	slli	a2, a2, 37
802015be: 32 f8        	sd	a2, 48(sp)
802015c0: 0d 46        	li	a2, 3
802015c2: 23 0c c1 02  	sb	a2, 56(sp)
802015c6: 03 b6 09 01  	ld	a2, 16(s3)
802015ca: 02 e0        	sd	zero, 0(sp)
802015cc: 02 e8        	sd	zero, 16(sp)
802015ce: 2a f0        	sd	a0, 32(sp)
802015d0: 2e f4        	sd	a1, 40(sp)
802015d2: 69 c6        	beqz	a2, 0x8020169c <.LBB218_32+0x9e>
802015d4: 03 b5 89 01  	ld	a0, 24(s3)
802015d8: 63 0a 05 10  	beqz	a0, 0x802016ec <.LBB218_32+0xee>
802015dc: 83 b5 09 00  	ld	a1, 0(s3)
802015e0: 93 06 f5 ff  	addi	a3, a0, -1
802015e4: 8e 06        	slli	a3, a3, 3
802015e6: 8d 82        	srli	a3, a3, 3
802015e8: 13 89 16 00  	addi	s2, a3, 1
802015ec: 93 84 85 00  	addi	s1, a1, 8
802015f0: 93 05 80 03  	li	a1, 56
802015f4: 33 0a b5 02  	mul	s4, a0, a1
802015f8: 13 04 86 01  	addi	s0, a2, 24
802015fc: 85 4a        	li	s5, 1

00000000802015fe <.LBB218_32>:
802015fe: 17 0b 00 00  	auipc	s6, 0
80201602: 13 0b 6b eb  	addi	s6, s6, -330
80201606: 90 60        	ld	a2, 0(s1)
80201608: 09 ca        	beqz	a2, 0x8020161a <.LBB218_32+0x1c>
8020160a: a2 76        	ld	a3, 40(sp)
8020160c: 02 75        	ld	a0, 32(sp)
8020160e: 83 b5 84 ff  	ld	a1, -8(s1)
80201612: 94 6e        	ld	a3, 24(a3)
80201614: 82 96        	jalr	a3
80201616: 63 13 05 10  	bnez	a0, 0x8020171c <.LBB218_32+0x11e>
8020161a: 08 48        	lw	a0, 16(s0)
8020161c: 2a da        	sw	a0, 52(sp)
8020161e: 03 05 84 01  	lb	a0, 24(s0)
80201622: 23 0c a1 02  	sb	a0, 56(sp)
80201626: 4c 48        	lw	a1, 20(s0)
80201628: 03 b5 09 02  	ld	a0, 32(s3)
8020162c: 2e d8        	sw	a1, 48(sp)
8020162e: 14 60        	ld	a3, 0(s0)
80201630: 0c 64        	ld	a1, 8(s0)
80201632: 89 ce        	beqz	a3, 0x8020164c <.LBB218_32+0x4e>
80201634: 01 46        	li	a2, 0
80201636: 63 9c 56 01  	bne	a3, s5, 0x8020164e <.LBB218_32+0x50>
8020163a: 92 05        	slli	a1, a1, 4
8020163c: aa 95        	add	a1, a1, a0
8020163e: 90 65        	ld	a2, 8(a1)
80201640: 63 04 66 01  	beq	a2, s6, 0x80201648 <.LBB218_32+0x4a>
80201644: 01 46        	li	a2, 0
80201646: 21 a0        	j	0x8020164e <.LBB218_32+0x50>
80201648: 8c 61        	ld	a1, 0(a1)
8020164a: 8c 61        	ld	a1, 0(a1)
8020164c: 05 46        	li	a2, 1
8020164e: 32 e0        	sd	a2, 0(sp)
80201650: 2e e4        	sd	a1, 8(sp)
80201652: 83 36 04 ff  	ld	a3, -16(s0)
80201656: 83 35 84 ff  	ld	a1, -8(s0)
8020165a: 89 ce        	beqz	a3, 0x80201674 <.LBB218_32+0x76>
8020165c: 01 46        	li	a2, 0
8020165e: 63 9c 56 01  	bne	a3, s5, 0x80201676 <.LBB218_32+0x78>
80201662: 92 05        	slli	a1, a1, 4
80201664: aa 95        	add	a1, a1, a0
80201666: 90 65        	ld	a2, 8(a1)
80201668: 63 04 66 01  	beq	a2, s6, 0x80201670 <.LBB218_32+0x72>
8020166c: 01 46        	li	a2, 0
8020166e: 21 a0        	j	0x80201676 <.LBB218_32+0x78>
80201670: 8c 61        	ld	a1, 0(a1)
80201672: 8c 61        	ld	a1, 0(a1)
80201674: 05 46        	li	a2, 1
80201676: 32 e8        	sd	a2, 16(sp)
80201678: 2e ec        	sd	a1, 24(sp)
8020167a: 83 35 84 fe  	ld	a1, -24(s0)
8020167e: 92 05        	slli	a1, a1, 4
80201680: 2e 95        	add	a0, a0, a1
80201682: 10 65        	ld	a2, 8(a0)
80201684: 08 61        	ld	a0, 0(a0)
80201686: 8a 85        	mv	a1, sp
80201688: 02 96        	jalr	a2
8020168a: 49 e9        	bnez	a0, 0x8020171c <.LBB218_32+0x11e>
8020168c: c1 04        	addi	s1, s1, 16
8020168e: 13 0a 8a fc  	addi	s4, s4, -56
80201692: 13 04 84 03  	addi	s0, s0, 56
80201696: e3 18 0a f6  	bnez	s4, 0x80201606 <.LBB218_32+0x8>
8020169a: 91 a8        	j	0x802016ee <.LBB218_32+0xf0>
8020169c: 03 b5 89 02  	ld	a0, 40(s3)
802016a0: 21 cd        	beqz	a0, 0x802016f8 <.LBB218_32+0xfa>
802016a2: 83 b5 09 02  	ld	a1, 32(s3)
802016a6: 03 b6 09 00  	ld	a2, 0(s3)
802016aa: 93 06 f5 ff  	addi	a3, a0, -1
802016ae: 92 06        	slli	a3, a3, 4
802016b0: 91 82        	srli	a3, a3, 4
802016b2: 13 89 16 00  	addi	s2, a3, 1
802016b6: 13 04 86 00  	addi	s0, a2, 8
802016ba: 13 1a 45 00  	slli	s4, a0, 4
802016be: 93 84 85 00  	addi	s1, a1, 8
802016c2: 10 60        	ld	a2, 0(s0)
802016c4: 01 ca        	beqz	a2, 0x802016d4 <.LBB218_32+0xd6>
802016c6: a2 76        	ld	a3, 40(sp)
802016c8: 02 75        	ld	a0, 32(sp)
802016ca: 83 35 84 ff  	ld	a1, -8(s0)
802016ce: 94 6e        	ld	a3, 24(a3)
802016d0: 82 96        	jalr	a3
802016d2: 29 e5        	bnez	a0, 0x8020171c <.LBB218_32+0x11e>
802016d4: 90 60        	ld	a2, 0(s1)
802016d6: 03 b5 84 ff  	ld	a0, -8(s1)
802016da: 8a 85        	mv	a1, sp
802016dc: 02 96        	jalr	a2
802016de: 1d ed        	bnez	a0, 0x8020171c <.LBB218_32+0x11e>
802016e0: 41 04        	addi	s0, s0, 16
802016e2: 41 1a        	addi	s4, s4, -16
802016e4: c1 04        	addi	s1, s1, 16
802016e6: e3 1e 0a fc  	bnez	s4, 0x802016c2 <.LBB218_32+0xc4>
802016ea: 11 a0        	j	0x802016ee <.LBB218_32+0xf0>
802016ec: 01 49        	li	s2, 0
802016ee: 03 b5 89 00  	ld	a0, 8(s3)
802016f2: 63 68 a9 00  	bltu	s2, a0, 0x80201702 <.LBB218_32+0x104>
802016f6: 2d a0        	j	0x80201720 <.LBB218_32+0x122>
802016f8: 01 49        	li	s2, 0
802016fa: 03 b5 89 00  	ld	a0, 8(s3)
802016fe: 63 71 a9 02  	bgeu	s2, a0, 0x80201720 <.LBB218_32+0x122>
80201702: 03 b5 09 00  	ld	a0, 0(s3)
80201706: 93 15 49 00  	slli	a1, s2, 4
8020170a: 33 06 b5 00  	add	a2, a0, a1
8020170e: a2 76        	ld	a3, 40(sp)
80201710: 02 75        	ld	a0, 32(sp)
80201712: 0c 62        	ld	a1, 0(a2)
80201714: 10 66        	ld	a2, 8(a2)
80201716: 94 6e        	ld	a3, 24(a3)
80201718: 82 96        	jalr	a3
8020171a: 19 c1        	beqz	a0, 0x80201720 <.LBB218_32+0x122>
8020171c: 05 45        	li	a0, 1
8020171e: 11 a0        	j	0x80201722 <.LBB218_32+0x124>
80201720: 01 45        	li	a0, 0
80201722: e6 70        	ld	ra, 120(sp)
80201724: 46 74        	ld	s0, 112(sp)
80201726: a6 74        	ld	s1, 104(sp)
80201728: 06 79        	ld	s2, 96(sp)
8020172a: e6 69        	ld	s3, 88(sp)
8020172c: 46 6a        	ld	s4, 80(sp)
8020172e: a6 6a        	ld	s5, 72(sp)
80201730: 06 6b        	ld	s6, 64(sp)
80201732: 09 61        	addi	sp, sp, 128
80201734: 82 80        	ret

0000000080201736 <core::fmt::Formatter::pad_integral::h1c295b2672e34046>:
80201736: 59 71        	addi	sp, sp, -112
80201738: 86 f4        	sd	ra, 104(sp)
8020173a: a2 f0        	sd	s0, 96(sp)
8020173c: a6 ec        	sd	s1, 88(sp)
8020173e: ca e8        	sd	s2, 80(sp)
80201740: ce e4        	sd	s3, 72(sp)
80201742: d2 e0        	sd	s4, 64(sp)
80201744: 56 fc        	sd	s5, 56(sp)
80201746: 5a f8        	sd	s6, 48(sp)
80201748: 5e f4        	sd	s7, 40(sp)
8020174a: 62 f0        	sd	s8, 32(sp)
8020174c: 66 ec        	sd	s9, 24(sp)
8020174e: 6a e8        	sd	s10, 16(sp)
80201750: 6e e4        	sd	s11, 8(sp)
80201752: be 89        	mv	s3, a5
80201754: 3a 89        	mv	s2, a4
80201756: 36 8b        	mv	s6, a3
80201758: 32 8a        	mv	s4, a2
8020175a: 2a 8c        	mv	s8, a0
8020175c: b9 c1        	beqz	a1, 0x802017a2 <core::fmt::Formatter::pad_integral::h1c295b2672e34046+0x6c>
8020175e: 03 64 0c 03  	lwu	s0, 48(s8)
80201762: 13 75 14 00  	andi	a0, s0, 1
80201766: b7 0a 11 00  	lui	s5, 272
8020176a: 19 c1        	beqz	a0, 0x80201770 <core::fmt::Formatter::pad_integral::h1c295b2672e34046+0x3a>
8020176c: 93 0a b0 02  	li	s5, 43
80201770: b3 0c 35 01  	add	s9, a0, s3
80201774: 13 75 44 00  	andi	a0, s0, 4
80201778: 15 cd        	beqz	a0, 0x802017b4 <core::fmt::Formatter::pad_integral::h1c295b2672e34046+0x7e>
8020177a: 13 05 00 02  	li	a0, 32
8020177e: 63 70 ab 04  	bgeu	s6, a0, 0x802017be <core::fmt::Formatter::pad_integral::h1c295b2672e34046+0x88>
80201782: 01 45        	li	a0, 0
80201784: 63 03 0b 04  	beqz	s6, 0x802017ca <core::fmt::Formatter::pad_integral::h1c295b2672e34046+0x94>
80201788: da 85        	mv	a1, s6
8020178a: 52 86        	mv	a2, s4
8020178c: 83 06 06 00  	lb	a3, 0(a2)
80201790: 05 06        	addi	a2, a2, 1
80201792: 93 a6 06 fc  	slti	a3, a3, -64
80201796: 93 c6 16 00  	xori	a3, a3, 1
8020179a: fd 15        	addi	a1, a1, -1
8020179c: 36 95        	add	a0, a0, a3
8020179e: fd f5        	bnez	a1, 0x8020178c <core::fmt::Formatter::pad_integral::h1c295b2672e34046+0x56>
802017a0: 2d a0        	j	0x802017ca <core::fmt::Formatter::pad_integral::h1c295b2672e34046+0x94>
802017a2: 03 24 0c 03  	lw	s0, 48(s8)
802017a6: 93 8c 19 00  	addi	s9, s3, 1
802017aa: 93 0a d0 02  	li	s5, 45
802017ae: 13 75 44 00  	andi	a0, s0, 4
802017b2: 61 f5        	bnez	a0, 0x8020177a <core::fmt::Formatter::pad_integral::h1c295b2672e34046+0x44>
802017b4: 01 4a        	li	s4, 0
802017b6: 03 35 0c 00  	ld	a0, 0(s8)
802017ba: 01 ed        	bnez	a0, 0x802017d2 <core::fmt::Formatter::pad_integral::h1c295b2672e34046+0x9c>
802017bc: 99 a0        	j	0x80201802 <core::fmt::Formatter::pad_integral::h1c295b2672e34046+0xcc>
802017be: 52 85        	mv	a0, s4
802017c0: da 85        	mv	a1, s6
802017c2: 97 00 00 00  	auipc	ra, 0
802017c6: e7 80 c0 44  	jalr	1100(ra)
802017ca: aa 9c        	add	s9, s9, a0
802017cc: 03 35 0c 00  	ld	a0, 0(s8)
802017d0: 0d c9        	beqz	a0, 0x80201802 <core::fmt::Formatter::pad_integral::h1c295b2672e34046+0xcc>
802017d2: 03 3d 8c 00  	ld	s10, 8(s8)
802017d6: 63 f6 ac 03  	bgeu	s9, s10, 0x80201802 <core::fmt::Formatter::pad_integral::h1c295b2672e34046+0xcc>
802017da: 13 75 84 00  	andi	a0, s0, 8
802017de: 41 e5        	bnez	a0, 0x80201866 <core::fmt::Formatter::pad_integral::h1c295b2672e34046+0x130>
802017e0: 83 45 8c 03  	lbu	a1, 56(s8)
802017e4: 0d 46        	li	a2, 3
802017e6: 05 45        	li	a0, 1
802017e8: 63 83 c5 00  	beq	a1, a2, 0x802017ee <core::fmt::Formatter::pad_integral::h1c295b2672e34046+0xb8>
802017ec: 2e 85        	mv	a0, a1
802017ee: 93 75 35 00  	andi	a1, a0, 3
802017f2: 33 05 9d 41  	sub	a0, s10, s9
802017f6: e1 c1        	beqz	a1, 0x802018b6 <core::fmt::Formatter::pad_integral::h1c295b2672e34046+0x180>
802017f8: 05 46        	li	a2, 1
802017fa: 63 91 c5 0c  	bne	a1, a2, 0x802018bc <core::fmt::Formatter::pad_integral::h1c295b2672e34046+0x186>
802017fe: 01 4d        	li	s10, 0
80201800: d9 a0        	j	0x802018c6 <core::fmt::Formatter::pad_integral::h1c295b2672e34046+0x190>
80201802: 03 34 0c 02  	ld	s0, 32(s8)
80201806: 83 34 8c 02  	ld	s1, 40(s8)
8020180a: 22 85        	mv	a0, s0
8020180c: a6 85        	mv	a1, s1
8020180e: 56 86        	mv	a2, s5
80201810: d2 86        	mv	a3, s4
80201812: 5a 87        	mv	a4, s6
80201814: 97 00 00 00  	auipc	ra, 0
80201818: e7 80 00 14  	jalr	320(ra)
8020181c: 85 4b        	li	s7, 1
8020181e: 0d c1        	beqz	a0, 0x80201840 <core::fmt::Formatter::pad_integral::h1c295b2672e34046+0x10a>
80201820: 5e 85        	mv	a0, s7
80201822: a6 70        	ld	ra, 104(sp)
80201824: 06 74        	ld	s0, 96(sp)
80201826: e6 64        	ld	s1, 88(sp)
80201828: 46 69        	ld	s2, 80(sp)
8020182a: a6 69        	ld	s3, 72(sp)
8020182c: 06 6a        	ld	s4, 64(sp)
8020182e: e2 7a        	ld	s5, 56(sp)
80201830: 42 7b        	ld	s6, 48(sp)
80201832: a2 7b        	ld	s7, 40(sp)
80201834: 02 7c        	ld	s8, 32(sp)
80201836: e2 6c        	ld	s9, 24(sp)
80201838: 42 6d        	ld	s10, 16(sp)
8020183a: a2 6d        	ld	s11, 8(sp)
8020183c: 65 61        	addi	sp, sp, 112
8020183e: 82 80        	ret
80201840: 9c 6c        	ld	a5, 24(s1)
80201842: 22 85        	mv	a0, s0
80201844: ca 85        	mv	a1, s2
80201846: 4e 86        	mv	a2, s3
80201848: a6 70        	ld	ra, 104(sp)
8020184a: 06 74        	ld	s0, 96(sp)
8020184c: e6 64        	ld	s1, 88(sp)
8020184e: 46 69        	ld	s2, 80(sp)
80201850: a6 69        	ld	s3, 72(sp)
80201852: 06 6a        	ld	s4, 64(sp)
80201854: e2 7a        	ld	s5, 56(sp)
80201856: 42 7b        	ld	s6, 48(sp)
80201858: a2 7b        	ld	s7, 40(sp)
8020185a: 02 7c        	ld	s8, 32(sp)
8020185c: e2 6c        	ld	s9, 24(sp)
8020185e: 42 6d        	ld	s10, 16(sp)
80201860: a2 6d        	ld	s11, 8(sp)
80201862: 65 61        	addi	sp, sp, 112
80201864: 82 87        	jr	a5
80201866: 03 24 4c 03  	lw	s0, 52(s8)
8020186a: 13 05 00 03  	li	a0, 48
8020186e: 83 45 8c 03  	lbu	a1, 56(s8)
80201872: 2e e0        	sd	a1, 0(sp)
80201874: 83 3d 0c 02  	ld	s11, 32(s8)
80201878: 83 34 8c 02  	ld	s1, 40(s8)
8020187c: 23 2a ac 02  	sw	a0, 52(s8)
80201880: 85 4b        	li	s7, 1
80201882: 23 0c 7c 03  	sb	s7, 56(s8)
80201886: 6e 85        	mv	a0, s11
80201888: a6 85        	mv	a1, s1
8020188a: 56 86        	mv	a2, s5
8020188c: d2 86        	mv	a3, s4
8020188e: 5a 87        	mv	a4, s6
80201890: 97 00 00 00  	auipc	ra, 0
80201894: e7 80 40 0c  	jalr	196(ra)
80201898: 41 f5        	bnez	a0, 0x80201820 <core::fmt::Formatter::pad_integral::h1c295b2672e34046+0xea>
8020189a: 22 8a        	mv	s4, s0
8020189c: 33 05 9d 41  	sub	a0, s10, s9
802018a0: 13 04 15 00  	addi	s0, a0, 1
802018a4: 7d 14        	addi	s0, s0, -1
802018a6: 49 c4        	beqz	s0, 0x80201930 <core::fmt::Formatter::pad_integral::h1c295b2672e34046+0x1fa>
802018a8: 90 70        	ld	a2, 32(s1)
802018aa: 93 05 00 03  	li	a1, 48
802018ae: 6e 85        	mv	a0, s11
802018b0: 02 96        	jalr	a2
802018b2: 6d d9        	beqz	a0, 0x802018a4 <core::fmt::Formatter::pad_integral::h1c295b2672e34046+0x16e>
802018b4: b5 b7        	j	0x80201820 <core::fmt::Formatter::pad_integral::h1c295b2672e34046+0xea>
802018b6: 2a 8d        	mv	s10, a0
802018b8: 2e 85        	mv	a0, a1
802018ba: 31 a0        	j	0x802018c6 <core::fmt::Formatter::pad_integral::h1c295b2672e34046+0x190>
802018bc: 93 05 15 00  	addi	a1, a0, 1
802018c0: 05 81        	srli	a0, a0, 1
802018c2: 13 dd 15 00  	srli	s10, a1, 1
802018c6: 83 3c 0c 02  	ld	s9, 32(s8)
802018ca: 83 3d 8c 02  	ld	s11, 40(s8)
802018ce: 03 24 4c 03  	lw	s0, 52(s8)
802018d2: 93 04 15 00  	addi	s1, a0, 1
802018d6: fd 14        	addi	s1, s1, -1
802018d8: 89 c8        	beqz	s1, 0x802018ea <core::fmt::Formatter::pad_integral::h1c295b2672e34046+0x1b4>
802018da: 03 b6 0d 02  	ld	a2, 32(s11)
802018de: 66 85        	mv	a0, s9
802018e0: a2 85        	mv	a1, s0
802018e2: 02 96        	jalr	a2
802018e4: 6d d9        	beqz	a0, 0x802018d6 <core::fmt::Formatter::pad_integral::h1c295b2672e34046+0x1a0>
802018e6: 85 4b        	li	s7, 1
802018e8: 25 bf        	j	0x80201820 <core::fmt::Formatter::pad_integral::h1c295b2672e34046+0xea>
802018ea: 37 05 11 00  	lui	a0, 272
802018ee: 85 4b        	li	s7, 1
802018f0: e3 08 a4 f2  	beq	s0, a0, 0x80201820 <core::fmt::Formatter::pad_integral::h1c295b2672e34046+0xea>
802018f4: 66 85        	mv	a0, s9
802018f6: ee 85        	mv	a1, s11
802018f8: 56 86        	mv	a2, s5
802018fa: d2 86        	mv	a3, s4
802018fc: 5a 87        	mv	a4, s6
802018fe: 97 00 00 00  	auipc	ra, 0
80201902: e7 80 60 05  	jalr	86(ra)
80201906: 09 fd        	bnez	a0, 0x80201820 <core::fmt::Formatter::pad_integral::h1c295b2672e34046+0xea>
80201908: 83 b6 8d 01  	ld	a3, 24(s11)
8020190c: 66 85        	mv	a0, s9
8020190e: ca 85        	mv	a1, s2
80201910: 4e 86        	mv	a2, s3
80201912: 82 96        	jalr	a3
80201914: 11 f5        	bnez	a0, 0x80201820 <core::fmt::Formatter::pad_integral::h1c295b2672e34046+0xea>
80201916: 81 44        	li	s1, 0
80201918: 63 0a 9d 02  	beq	s10, s1, 0x8020194c <core::fmt::Formatter::pad_integral::h1c295b2672e34046+0x216>
8020191c: 03 b6 0d 02  	ld	a2, 32(s11)
80201920: 85 04        	addi	s1, s1, 1
80201922: 66 85        	mv	a0, s9
80201924: a2 85        	mv	a1, s0
80201926: 02 96        	jalr	a2
80201928: 65 d9        	beqz	a0, 0x80201918 <core::fmt::Formatter::pad_integral::h1c295b2672e34046+0x1e2>
8020192a: 13 85 f4 ff  	addi	a0, s1, -1
8020192e: 05 a0        	j	0x8020194e <core::fmt::Formatter::pad_integral::h1c295b2672e34046+0x218>
80201930: 94 6c        	ld	a3, 24(s1)
80201932: 6e 85        	mv	a0, s11
80201934: ca 85        	mv	a1, s2
80201936: 4e 86        	mv	a2, s3
80201938: 82 96        	jalr	a3
8020193a: e3 13 05 ee  	bnez	a0, 0x80201820 <core::fmt::Formatter::pad_integral::h1c295b2672e34046+0xea>
8020193e: 81 4b        	li	s7, 0
80201940: 23 2a 4c 03  	sw	s4, 52(s8)
80201944: 02 65        	ld	a0, 0(sp)
80201946: 23 0c ac 02  	sb	a0, 56(s8)
8020194a: d9 bd        	j	0x80201820 <core::fmt::Formatter::pad_integral::h1c295b2672e34046+0xea>
8020194c: 6a 85        	mv	a0, s10
8020194e: b3 3b a5 01  	sltu	s7, a0, s10
80201952: f9 b5        	j	0x80201820 <core::fmt::Formatter::pad_integral::h1c295b2672e34046+0xea>

0000000080201954 <core::fmt::Formatter::pad_integral::write_prefix::h97f69e81dd8af6b5>:
80201954: 79 71        	addi	sp, sp, -48
80201956: 06 f4        	sd	ra, 40(sp)
80201958: 22 f0        	sd	s0, 32(sp)
8020195a: 26 ec        	sd	s1, 24(sp)
8020195c: 4a e8        	sd	s2, 16(sp)
8020195e: 4e e4        	sd	s3, 8(sp)
80201960: 9b 07 06 00  	sext.w	a5, a2
80201964: 37 08 11 00  	lui	a6, 272
80201968: 3a 89        	mv	s2, a4
8020196a: b6 84        	mv	s1, a3
8020196c: 2e 84        	mv	s0, a1
8020196e: aa 89        	mv	s3, a0
80201970: 63 89 07 01  	beq	a5, a6, 0x80201982 <core::fmt::Formatter::pad_integral::write_prefix::h97f69e81dd8af6b5+0x2e>
80201974: 14 70        	ld	a3, 32(s0)
80201976: 4e 85        	mv	a0, s3
80201978: b2 85        	mv	a1, a2
8020197a: 82 96        	jalr	a3
8020197c: aa 85        	mv	a1, a0
8020197e: 05 45        	li	a0, 1
80201980: 91 ed        	bnez	a1, 0x8020199c <core::fmt::Formatter::pad_integral::write_prefix::h97f69e81dd8af6b5+0x48>
80201982: 81 cc        	beqz	s1, 0x8020199a <core::fmt::Formatter::pad_integral::write_prefix::h97f69e81dd8af6b5+0x46>
80201984: 1c 6c        	ld	a5, 24(s0)
80201986: 4e 85        	mv	a0, s3
80201988: a6 85        	mv	a1, s1
8020198a: 4a 86        	mv	a2, s2
8020198c: a2 70        	ld	ra, 40(sp)
8020198e: 02 74        	ld	s0, 32(sp)
80201990: e2 64        	ld	s1, 24(sp)
80201992: 42 69        	ld	s2, 16(sp)
80201994: a2 69        	ld	s3, 8(sp)
80201996: 45 61        	addi	sp, sp, 48
80201998: 82 87        	jr	a5
8020199a: 01 45        	li	a0, 0
8020199c: a2 70        	ld	ra, 40(sp)
8020199e: 02 74        	ld	s0, 32(sp)
802019a0: e2 64        	ld	s1, 24(sp)
802019a2: 42 69        	ld	s2, 16(sp)
802019a4: a2 69        	ld	s3, 8(sp)
802019a6: 45 61        	addi	sp, sp, 48
802019a8: 82 80        	ret

00000000802019aa <core::fmt::Formatter::pad::h50c02eee4442023f>:
802019aa: 5d 71        	addi	sp, sp, -80
802019ac: 86 e4        	sd	ra, 72(sp)
802019ae: a2 e0        	sd	s0, 64(sp)
802019b0: 26 fc        	sd	s1, 56(sp)
802019b2: 4a f8        	sd	s2, 48(sp)
802019b4: 4e f4        	sd	s3, 40(sp)
802019b6: 52 f0        	sd	s4, 32(sp)
802019b8: 56 ec        	sd	s5, 24(sp)
802019ba: 5a e8        	sd	s6, 16(sp)
802019bc: 5e e4        	sd	s7, 8(sp)
802019be: 2a 8a        	mv	s4, a0
802019c0: 83 32 05 00  	ld	t0, 0(a0)
802019c4: 08 69        	ld	a0, 16(a0)
802019c6: 93 86 f2 ff  	addi	a3, t0, -1
802019ca: b3 36 d0 00  	snez	a3, a3
802019ce: 13 07 f5 ff  	addi	a4, a0, -1
802019d2: 33 37 e0 00  	snez	a4, a4
802019d6: f9 8e        	and	a3, a3, a4
802019d8: b2 89        	mv	s3, a2
802019da: 2e 89        	mv	s2, a1
802019dc: 63 9d 06 16  	bnez	a3, 0x80201b56 <core::fmt::Formatter::pad::h50c02eee4442023f+0x1ac>
802019e0: 85 45        	li	a1, 1
802019e2: 63 18 b5 10  	bne	a0, a1, 0x80201af2 <core::fmt::Formatter::pad::h50c02eee4442023f+0x148>
802019e6: 03 35 8a 01  	ld	a0, 24(s4)
802019ea: 81 45        	li	a1, 0
802019ec: b3 06 39 01  	add	a3, s2, s3
802019f0: 13 07 15 00  	addi	a4, a0, 1
802019f4: 37 03 11 00  	lui	t1, 272
802019f8: 93 08 f0 0d  	li	a7, 223
802019fc: 13 08 00 0f  	li	a6, 240
80201a00: 4a 86        	mv	a2, s2
80201a02: 01 a8        	j	0x80201a12 <core::fmt::Formatter::pad::h50c02eee4442023f+0x68>
80201a04: 13 05 16 00  	addi	a0, a2, 1
80201a08: 91 8d        	sub	a1, a1, a2
80201a0a: aa 95        	add	a1, a1, a0
80201a0c: 2a 86        	mv	a2, a0
80201a0e: 63 02 64 0e  	beq	s0, t1, 0x80201af2 <core::fmt::Formatter::pad::h50c02eee4442023f+0x148>
80201a12: 7d 17        	addi	a4, a4, -1
80201a14: 25 c7        	beqz	a4, 0x80201a7c <core::fmt::Formatter::pad::h50c02eee4442023f+0xd2>
80201a16: 63 0e d6 0c  	beq	a2, a3, 0x80201af2 <core::fmt::Formatter::pad::h50c02eee4442023f+0x148>
80201a1a: 03 05 06 00  	lb	a0, 0(a2)
80201a1e: 13 74 f5 0f  	andi	s0, a0, 255
80201a22: e3 51 05 fe  	bgez	a0, 0x80201a04 <core::fmt::Formatter::pad::h50c02eee4442023f+0x5a>
80201a26: 03 45 16 00  	lbu	a0, 1(a2)
80201a2a: 93 77 f4 01  	andi	a5, s0, 31
80201a2e: 93 74 f5 03  	andi	s1, a0, 63
80201a32: 63 f9 88 02  	bgeu	a7, s0, 0x80201a64 <core::fmt::Formatter::pad::h50c02eee4442023f+0xba>
80201a36: 03 45 26 00  	lbu	a0, 2(a2)
80201a3a: 9a 04        	slli	s1, s1, 6
80201a3c: 13 75 f5 03  	andi	a0, a0, 63
80201a40: c9 8c        	or	s1, s1, a0
80201a42: 63 67 04 03  	bltu	s0, a6, 0x80201a70 <core::fmt::Formatter::pad::h50c02eee4442023f+0xc6>
80201a46: 03 45 36 00  	lbu	a0, 3(a2)
80201a4a: f6 17        	slli	a5, a5, 61
80201a4c: ad 93        	srli	a5, a5, 43
80201a4e: 9a 04        	slli	s1, s1, 6
80201a50: 13 75 f5 03  	andi	a0, a0, 63
80201a54: 45 8d        	or	a0, a0, s1
80201a56: 33 64 f5 00  	or	s0, a0, a5
80201a5a: 63 0c 64 08  	beq	s0, t1, 0x80201af2 <core::fmt::Formatter::pad::h50c02eee4442023f+0x148>
80201a5e: 13 05 46 00  	addi	a0, a2, 4
80201a62: 5d b7        	j	0x80201a08 <core::fmt::Formatter::pad::h50c02eee4442023f+0x5e>
80201a64: 13 05 26 00  	addi	a0, a2, 2
80201a68: 9a 07        	slli	a5, a5, 6
80201a6a: 33 e4 97 00  	or	s0, a5, s1
80201a6e: 69 bf        	j	0x80201a08 <core::fmt::Formatter::pad::h50c02eee4442023f+0x5e>
80201a70: 13 05 36 00  	addi	a0, a2, 3
80201a74: b2 07        	slli	a5, a5, 12
80201a76: 33 e4 f4 00  	or	s0, s1, a5
80201a7a: 79 b7        	j	0x80201a08 <core::fmt::Formatter::pad::h50c02eee4442023f+0x5e>
80201a7c: 63 0b d6 06  	beq	a2, a3, 0x80201af2 <core::fmt::Formatter::pad::h50c02eee4442023f+0x148>
80201a80: 03 05 06 00  	lb	a0, 0(a2)
80201a84: 63 53 05 04  	bgez	a0, 0x80201aca <core::fmt::Formatter::pad::h50c02eee4442023f+0x120>
80201a88: 13 75 f5 0f  	andi	a0, a0, 255
80201a8c: 93 06 00 0e  	li	a3, 224
80201a90: 63 6d d5 02  	bltu	a0, a3, 0x80201aca <core::fmt::Formatter::pad::h50c02eee4442023f+0x120>
80201a94: 93 06 00 0f  	li	a3, 240
80201a98: 63 69 d5 02  	bltu	a0, a3, 0x80201aca <core::fmt::Formatter::pad::h50c02eee4442023f+0x120>
80201a9c: 83 46 16 00  	lbu	a3, 1(a2)
80201aa0: 03 47 26 00  	lbu	a4, 2(a2)
80201aa4: 93 f6 f6 03  	andi	a3, a3, 63
80201aa8: 13 77 f7 03  	andi	a4, a4, 63
80201aac: 03 46 36 00  	lbu	a2, 3(a2)
80201ab0: 76 15        	slli	a0, a0, 61
80201ab2: 2d 91        	srli	a0, a0, 43
80201ab4: b2 06        	slli	a3, a3, 12
80201ab6: 1a 07        	slli	a4, a4, 6
80201ab8: d9 8e        	or	a3, a3, a4
80201aba: 13 76 f6 03  	andi	a2, a2, 63
80201abe: 55 8e        	or	a2, a2, a3
80201ac0: 51 8d        	or	a0, a0, a2
80201ac2: 37 06 11 00  	lui	a2, 272
80201ac6: 63 06 c5 02  	beq	a0, a2, 0x80201af2 <core::fmt::Formatter::pad::h50c02eee4442023f+0x148>
80201aca: 85 c1        	beqz	a1, 0x80201aea <core::fmt::Formatter::pad::h50c02eee4442023f+0x140>
80201acc: 63 fd 35 01  	bgeu	a1, s3, 0x80201ae6 <core::fmt::Formatter::pad::h50c02eee4442023f+0x13c>
80201ad0: 33 05 b9 00  	add	a0, s2, a1
80201ad4: 03 05 05 00  	lb	a0, 0(a0)
80201ad8: 13 06 00 fc  	li	a2, -64
80201adc: 63 57 c5 00  	bge	a0, a2, 0x80201aea <core::fmt::Formatter::pad::h50c02eee4442023f+0x140>
80201ae0: 01 45        	li	a0, 0
80201ae2: 11 e5        	bnez	a0, 0x80201aee <core::fmt::Formatter::pad::h50c02eee4442023f+0x144>
80201ae4: 39 a0        	j	0x80201af2 <core::fmt::Formatter::pad::h50c02eee4442023f+0x148>
80201ae6: e3 9d 35 ff  	bne	a1, s3, 0x80201ae0 <core::fmt::Formatter::pad::h50c02eee4442023f+0x136>
80201aea: 4a 85        	mv	a0, s2
80201aec: 19 c1        	beqz	a0, 0x80201af2 <core::fmt::Formatter::pad::h50c02eee4442023f+0x148>
80201aee: ae 89        	mv	s3, a1
80201af0: 2a 89        	mv	s2, a0
80201af2: 63 82 02 06  	beqz	t0, 0x80201b56 <core::fmt::Formatter::pad::h50c02eee4442023f+0x1ac>
80201af6: 03 34 8a 00  	ld	s0, 8(s4)
80201afa: 13 05 00 02  	li	a0, 32
80201afe: 63 f4 a9 04  	bgeu	s3, a0, 0x80201b46 <core::fmt::Formatter::pad::h50c02eee4442023f+0x19c>
80201b02: 01 45        	li	a0, 0
80201b04: 63 8e 09 00  	beqz	s3, 0x80201b20 <core::fmt::Formatter::pad::h50c02eee4442023f+0x176>
80201b08: ce 85        	mv	a1, s3
80201b0a: 4a 86        	mv	a2, s2
80201b0c: 83 06 06 00  	lb	a3, 0(a2)
80201b10: 05 06        	addi	a2, a2, 1
80201b12: 93 a6 06 fc  	slti	a3, a3, -64
80201b16: 93 c6 16 00  	xori	a3, a3, 1
80201b1a: fd 15        	addi	a1, a1, -1
80201b1c: 36 95        	add	a0, a0, a3
80201b1e: fd f5        	bnez	a1, 0x80201b0c <core::fmt::Formatter::pad::h50c02eee4442023f+0x162>
80201b20: 63 7b 85 02  	bgeu	a0, s0, 0x80201b56 <core::fmt::Formatter::pad::h50c02eee4442023f+0x1ac>
80201b24: 83 45 8a 03  	lbu	a1, 56(s4)
80201b28: 8d 46        	li	a3, 3
80201b2a: 01 46        	li	a2, 0
80201b2c: 63 83 d5 00  	beq	a1, a3, 0x80201b32 <core::fmt::Formatter::pad::h50c02eee4442023f+0x188>
80201b30: 2e 86        	mv	a2, a1
80201b32: 93 75 36 00  	andi	a1, a2, 3
80201b36: 33 05 a4 40  	sub	a0, s0, a0
80201b3a: a1 c1        	beqz	a1, 0x80201b7a <core::fmt::Formatter::pad::h50c02eee4442023f+0x1d0>
80201b3c: 05 46        	li	a2, 1
80201b3e: 63 91 c5 04  	bne	a1, a2, 0x80201b80 <core::fmt::Formatter::pad::h50c02eee4442023f+0x1d6>
80201b42: 81 4a        	li	s5, 0
80201b44: 99 a0        	j	0x80201b8a <core::fmt::Formatter::pad::h50c02eee4442023f+0x1e0>
80201b46: 4a 85        	mv	a0, s2
80201b48: ce 85        	mv	a1, s3
80201b4a: 97 00 00 00  	auipc	ra, 0
80201b4e: e7 80 40 0c  	jalr	196(ra)
80201b52: e3 69 85 fc  	bltu	a0, s0, 0x80201b24 <core::fmt::Formatter::pad::h50c02eee4442023f+0x17a>
80201b56: 83 35 8a 02  	ld	a1, 40(s4)
80201b5a: 03 35 0a 02  	ld	a0, 32(s4)
80201b5e: 9c 6d        	ld	a5, 24(a1)
80201b60: ca 85        	mv	a1, s2
80201b62: 4e 86        	mv	a2, s3
80201b64: a6 60        	ld	ra, 72(sp)
80201b66: 06 64        	ld	s0, 64(sp)
80201b68: e2 74        	ld	s1, 56(sp)
80201b6a: 42 79        	ld	s2, 48(sp)
80201b6c: a2 79        	ld	s3, 40(sp)
80201b6e: 02 7a        	ld	s4, 32(sp)
80201b70: e2 6a        	ld	s5, 24(sp)
80201b72: 42 6b        	ld	s6, 16(sp)
80201b74: a2 6b        	ld	s7, 8(sp)
80201b76: 61 61        	addi	sp, sp, 80
80201b78: 82 87        	jr	a5
80201b7a: aa 8a        	mv	s5, a0
80201b7c: 2e 85        	mv	a0, a1
80201b7e: 31 a0        	j	0x80201b8a <core::fmt::Formatter::pad::h50c02eee4442023f+0x1e0>
80201b80: 93 05 15 00  	addi	a1, a0, 1
80201b84: 05 81        	srli	a0, a0, 1
80201b86: 93 da 15 00  	srli	s5, a1, 1
80201b8a: 03 3b 0a 02  	ld	s6, 32(s4)
80201b8e: 83 3b 8a 02  	ld	s7, 40(s4)
80201b92: 83 24 4a 03  	lw	s1, 52(s4)
80201b96: 13 04 15 00  	addi	s0, a0, 1
80201b9a: 7d 14        	addi	s0, s0, -1
80201b9c: 09 c8        	beqz	s0, 0x80201bae <core::fmt::Formatter::pad::h50c02eee4442023f+0x204>
80201b9e: 03 b6 0b 02  	ld	a2, 32(s7)
80201ba2: 5a 85        	mv	a0, s6
80201ba4: a6 85        	mv	a1, s1
80201ba6: 02 96        	jalr	a2
80201ba8: 6d d9        	beqz	a0, 0x80201b9a <core::fmt::Formatter::pad::h50c02eee4442023f+0x1f0>
80201baa: 05 4a        	li	s4, 1
80201bac: 2d a8        	j	0x80201be6 <core::fmt::Formatter::pad::h50c02eee4442023f+0x23c>
80201bae: 37 05 11 00  	lui	a0, 272
80201bb2: 05 4a        	li	s4, 1
80201bb4: 63 89 a4 02  	beq	s1, a0, 0x80201be6 <core::fmt::Formatter::pad::h50c02eee4442023f+0x23c>
80201bb8: 83 b6 8b 01  	ld	a3, 24(s7)
80201bbc: 5a 85        	mv	a0, s6
80201bbe: ca 85        	mv	a1, s2
80201bc0: 4e 86        	mv	a2, s3
80201bc2: 82 96        	jalr	a3
80201bc4: 0d e1        	bnez	a0, 0x80201be6 <core::fmt::Formatter::pad::h50c02eee4442023f+0x23c>
80201bc6: 01 44        	li	s0, 0
80201bc8: 63 8c 8a 00  	beq	s5, s0, 0x80201be0 <core::fmt::Formatter::pad::h50c02eee4442023f+0x236>
80201bcc: 03 b6 0b 02  	ld	a2, 32(s7)
80201bd0: 05 04        	addi	s0, s0, 1
80201bd2: 5a 85        	mv	a0, s6
80201bd4: a6 85        	mv	a1, s1
80201bd6: 02 96        	jalr	a2
80201bd8: 65 d9        	beqz	a0, 0x80201bc8 <core::fmt::Formatter::pad::h50c02eee4442023f+0x21e>
80201bda: 13 05 f4 ff  	addi	a0, s0, -1
80201bde: 11 a0        	j	0x80201be2 <core::fmt::Formatter::pad::h50c02eee4442023f+0x238>
80201be0: 56 85        	mv	a0, s5
80201be2: 33 3a 55 01  	sltu	s4, a0, s5
80201be6: 52 85        	mv	a0, s4
80201be8: a6 60        	ld	ra, 72(sp)
80201bea: 06 64        	ld	s0, 64(sp)
80201bec: e2 74        	ld	s1, 56(sp)
80201bee: 42 79        	ld	s2, 48(sp)
80201bf0: a2 79        	ld	s3, 40(sp)
80201bf2: 02 7a        	ld	s4, 32(sp)
80201bf4: e2 6a        	ld	s5, 24(sp)
80201bf6: 42 6b        	ld	s6, 16(sp)
80201bf8: a2 6b        	ld	s7, 8(sp)
80201bfa: 61 61        	addi	sp, sp, 80
80201bfc: 82 80        	ret

0000000080201bfe <_$LT$str$u20$as$u20$core..fmt..Display$GT$::fmt::h360b04eb9aa47e33>:
80201bfe: ae 86        	mv	a3, a1
80201c00: aa 85        	mv	a1, a0
80201c02: 32 85        	mv	a0, a2
80201c04: 36 86        	mv	a2, a3
80201c06: 17 03 00 00  	auipc	t1, 0
80201c0a: 67 00 43 da  	jr	-604(t1)

0000000080201c0e <core::str::count::do_count_chars::h4fced5ed13aa9a8d>:
80201c0e: 2a 86        	mv	a2, a0
80201c10: 1d 05        	addi	a0, a0, 7
80201c12: 13 77 85 ff  	andi	a4, a0, -8
80201c16: b3 08 c7 40  	sub	a7, a4, a2
80201c1a: 63 ec 15 01  	bltu	a1, a7, 0x80201c32 <core::str::count::do_count_chars::h4fced5ed13aa9a8d+0x24>
80201c1e: 33 88 15 41  	sub	a6, a1, a7
80201c22: 13 35 88 00  	sltiu	a0, a6, 8
80201c26: 93 b7 98 00  	sltiu	a5, a7, 9
80201c2a: 93 c7 17 00  	xori	a5, a5, 1
80201c2e: 5d 8d        	or	a0, a0, a5
80201c30: 11 cd        	beqz	a0, 0x80201c4c <core::str::count::do_count_chars::h4fced5ed13aa9a8d+0x3e>
80201c32: 01 45        	li	a0, 0
80201c34: 99 c9        	beqz	a1, 0x80201c4a <core::str::count::do_count_chars::h4fced5ed13aa9a8d+0x3c>
80201c36: 83 06 06 00  	lb	a3, 0(a2)
80201c3a: 05 06        	addi	a2, a2, 1
80201c3c: 93 a6 06 fc  	slti	a3, a3, -64
80201c40: 93 c6 16 00  	xori	a3, a3, 1
80201c44: fd 15        	addi	a1, a1, -1
80201c46: 36 95        	add	a0, a0, a3
80201c48: fd f5        	bnez	a1, 0x80201c36 <core::str::count::do_count_chars::h4fced5ed13aa9a8d+0x28>
80201c4a: 82 80        	ret
80201c4c: 93 75 78 00  	andi	a1, a6, 7
80201c50: 81 47        	li	a5, 0
80201c52: 63 0f c7 00  	beq	a4, a2, 0x80201c70 <core::str::count::do_count_chars::h4fced5ed13aa9a8d+0x62>
80201c56: 33 07 e6 40  	sub	a4, a2, a4
80201c5a: 32 85        	mv	a0, a2
80201c5c: 83 06 05 00  	lb	a3, 0(a0)
80201c60: 05 05        	addi	a0, a0, 1
80201c62: 93 a6 06 fc  	slti	a3, a3, -64
80201c66: 93 c6 16 00  	xori	a3, a3, 1
80201c6a: 05 07        	addi	a4, a4, 1
80201c6c: b6 97        	add	a5, a5, a3
80201c6e: 7d f7        	bnez	a4, 0x80201c5c <core::str::count::do_count_chars::h4fced5ed13aa9a8d+0x4e>
80201c70: b3 02 16 01  	add	t0, a2, a7
80201c74: 01 46        	li	a2, 0
80201c76: 99 cd        	beqz	a1, 0x80201c94 <core::str::count::do_count_chars::h4fced5ed13aa9a8d+0x86>
80201c78: 13 75 88 ff  	andi	a0, a6, -8
80201c7c: b3 86 a2 00  	add	a3, t0, a0
80201c80: 03 85 06 00  	lb	a0, 0(a3)
80201c84: 85 06        	addi	a3, a3, 1
80201c86: 13 25 05 fc  	slti	a0, a0, -64
80201c8a: 13 45 15 00  	xori	a0, a0, 1
80201c8e: fd 15        	addi	a1, a1, -1
80201c90: 2a 96        	add	a2, a2, a0
80201c92: fd f5        	bnez	a1, 0x80201c80 <core::str::count::do_count_chars::h4fced5ed13aa9a8d+0x72>
80201c94: 13 57 38 00  	srli	a4, a6, 3

0000000080201c98 <.LBB293_27>:
80201c98: 17 35 00 00  	auipc	a0, 3
80201c9c: 13 05 05 6d  	addi	a0, a0, 1744
80201ca0: 03 3f 05 00  	ld	t5, 0(a0)

0000000080201ca4 <.LBB293_28>:
80201ca4: 17 35 00 00  	auipc	a0, 3
80201ca8: 13 05 c5 6c  	addi	a0, a0, 1740
80201cac: 83 38 05 00  	ld	a7, 0(a0)
80201cb0: 37 15 00 10  	lui	a0, 65537
80201cb4: 12 05        	slli	a0, a0, 4
80201cb6: 05 05        	addi	a0, a0, 1
80201cb8: 42 05        	slli	a0, a0, 16
80201cba: 13 08 15 00  	addi	a6, a0, 1
80201cbe: 33 05 f6 00  	add	a0, a2, a5
80201cc2: 25 a0        	j	0x80201cea <.LBB293_28+0x46>
80201cc4: 13 16 3e 00  	slli	a2, t3, 3
80201cc8: b3 02 c3 00  	add	t0, t1, a2
80201ccc: 33 87 c3 41  	sub	a4, t2, t3
80201cd0: 13 76 3e 00  	andi	a2, t3, 3
80201cd4: b3 f6 15 01  	and	a3, a1, a7
80201cd8: a1 81        	srli	a1, a1, 8
80201cda: b3 f5 15 01  	and	a1, a1, a7
80201cde: b6 95        	add	a1, a1, a3
80201ce0: b3 85 05 03  	mul	a1, a1, a6
80201ce4: c1 91        	srli	a1, a1, 48
80201ce6: 2e 95        	add	a0, a0, a1
80201ce8: 41 e2        	bnez	a2, 0x80201d68 <.LBB293_28+0xc4>
80201cea: 25 d3        	beqz	a4, 0x80201c4a <core::str::count::do_count_chars::h4fced5ed13aa9a8d+0x3c>
80201cec: ba 83        	mv	t2, a4
80201cee: 16 83        	mv	t1, t0
80201cf0: 93 05 00 0c  	li	a1, 192
80201cf4: 3a 8e        	mv	t3, a4
80201cf6: 63 64 b7 00  	bltu	a4, a1, 0x80201cfe <.LBB293_28+0x5a>
80201cfa: 13 0e 00 0c  	li	t3, 192
80201cfe: 93 75 ce 0f  	andi	a1, t3, 252
80201d02: 13 96 35 00  	slli	a2, a1, 3
80201d06: b3 0e c3 00  	add	t4, t1, a2
80201d0a: cd dd        	beqz	a1, 0x80201cc4 <.LBB293_28+0x20>
80201d0c: 81 45        	li	a1, 0
80201d0e: 1a 86        	mv	a2, t1
80201d10: 55 da        	beqz	a2, 0x80201cc4 <.LBB293_28+0x20>
80201d12: 18 62        	ld	a4, 0(a2)
80201d14: 93 47 f7 ff  	not	a5, a4
80201d18: 9d 83        	srli	a5, a5, 7
80201d1a: 19 83        	srli	a4, a4, 6
80201d1c: 14 66        	ld	a3, 8(a2)
80201d1e: 5d 8f        	or	a4, a4, a5
80201d20: 33 77 e7 01  	and	a4, a4, t5
80201d24: ba 95        	add	a1, a1, a4
80201d26: 13 c7 f6 ff  	not	a4, a3
80201d2a: 1d 83        	srli	a4, a4, 7
80201d2c: 99 82        	srli	a3, a3, 6
80201d2e: 1c 6a        	ld	a5, 16(a2)
80201d30: d9 8e        	or	a3, a3, a4
80201d32: b3 f6 e6 01  	and	a3, a3, t5
80201d36: b6 95        	add	a1, a1, a3
80201d38: 93 c6 f7 ff  	not	a3, a5
80201d3c: 9d 82        	srli	a3, a3, 7
80201d3e: 13 d7 67 00  	srli	a4, a5, 6
80201d42: 1c 6e        	ld	a5, 24(a2)
80201d44: d9 8e        	or	a3, a3, a4
80201d46: b3 f6 e6 01  	and	a3, a3, t5
80201d4a: b6 95        	add	a1, a1, a3
80201d4c: 93 c6 f7 ff  	not	a3, a5
80201d50: 9d 82        	srli	a3, a3, 7
80201d52: 13 d7 67 00  	srli	a4, a5, 6
80201d56: d9 8e        	or	a3, a3, a4
80201d58: b3 f6 e6 01  	and	a3, a3, t5
80201d5c: 13 06 06 02  	addi	a2, a2, 32
80201d60: b6 95        	add	a1, a1, a3
80201d62: e3 17 d6 fb  	bne	a2, t4, 0x80201d10 <.LBB293_28+0x6c>
80201d66: b9 bf        	j	0x80201cc4 <.LBB293_28+0x20>
80201d68: 63 0a 03 02  	beqz	t1, 0x80201d9c <.LBB293_28+0xf8>
80201d6c: 93 05 00 0c  	li	a1, 192
80201d70: 63 e4 b3 00  	bltu	t2, a1, 0x80201d78 <.LBB293_28+0xd4>
80201d74: 93 03 00 0c  	li	t2, 192
80201d78: 81 45        	li	a1, 0
80201d7a: 13 f6 33 00  	andi	a2, t2, 3
80201d7e: 0e 06        	slli	a2, a2, 3
80201d80: 83 b6 0e 00  	ld	a3, 0(t4)
80201d84: a1 0e        	addi	t4, t4, 8
80201d86: 13 c7 f6 ff  	not	a4, a3
80201d8a: 1d 83        	srli	a4, a4, 7
80201d8c: 99 82        	srli	a3, a3, 6
80201d8e: d9 8e        	or	a3, a3, a4
80201d90: b3 f6 e6 01  	and	a3, a3, t5
80201d94: 61 16        	addi	a2, a2, -8
80201d96: b6 95        	add	a1, a1, a3
80201d98: 65 f6        	bnez	a2, 0x80201d80 <.LBB293_28+0xdc>
80201d9a: 11 a0        	j	0x80201d9e <.LBB293_28+0xfa>
80201d9c: 81 45        	li	a1, 0
80201d9e: 33 f6 15 01  	and	a2, a1, a7
80201da2: a1 81        	srli	a1, a1, 8
80201da4: b3 f5 15 01  	and	a1, a1, a7
80201da8: b2 95        	add	a1, a1, a2
80201daa: b3 85 05 03  	mul	a1, a1, a6
80201dae: c1 91        	srli	a1, a1, 48
80201db0: 2e 95        	add	a0, a0, a1
80201db2: 82 80        	ret

0000000080201db4 <core::fmt::num::imp::fmt_u64::h80f0e7019e8edac3>:
80201db4: 39 71        	addi	sp, sp, -64
80201db6: 06 fc        	sd	ra, 56(sp)
80201db8: 22 f8        	sd	s0, 48(sp)
80201dba: 26 f4        	sd	s1, 40(sp)
80201dbc: 32 88        	mv	a6, a2
80201dbe: 93 56 45 00  	srli	a3, a0, 4
80201dc2: 13 07 70 02  	li	a4, 39
80201dc6: 93 07 10 27  	li	a5, 625

0000000080201dca <.LBB570_10>:
80201dca: 97 1e 00 00  	auipc	t4, 1
80201dce: 93 8e ee 58  	addi	t4, t4, 1422
80201dd2: 63 f3 f6 02  	bgeu	a3, a5, 0x80201df8 <.LBB570_10+0x2e>
80201dd6: 93 06 30 06  	li	a3, 99
80201dda: 63 e9 a6 0a  	bltu	a3, a0, 0x80201e8c <.LBB570_11+0x92>
80201dde: 29 46        	li	a2, 10
80201de0: 63 77 c5 0e  	bgeu	a0, a2, 0x80201ece <.LBB570_11+0xd4>
80201de4: 93 06 f7 ff  	addi	a3, a4, -1
80201de8: 13 06 11 00  	addi	a2, sp, 1
80201dec: 36 96        	add	a2, a2, a3
80201dee: 1b 05 05 03  	addiw	a0, a0, 48
80201df2: 23 00 a6 00  	sb	a0, 0(a2)
80201df6: dd a8        	j	0x80201eec <.LBB570_11+0xf2>
80201df8: 01 47        	li	a4, 0

0000000080201dfa <.LBB570_11>:
80201dfa: 97 36 00 00  	auipc	a3, 3
80201dfe: 93 86 e6 5d  	addi	a3, a3, 1502
80201e02: 83 b8 06 00  	ld	a7, 0(a3)
80201e06: 89 66        	lui	a3, 2
80201e08: 9b 83 06 71  	addiw	t2, a3, 1808
80201e0c: 85 66        	lui	a3, 1
80201e0e: 1b 8e b6 47  	addiw	t3, a3, 1147
80201e12: 93 02 40 06  	li	t0, 100
80201e16: 13 03 11 00  	addi	t1, sp, 1
80201e1a: b7 e6 f5 05  	lui	a3, 24414
80201e1e: 1b 8f f6 0f  	addiw	t5, a3, 255
80201e22: aa 87        	mv	a5, a0
80201e24: 33 35 15 03  	mulhu	a0, a0, a7
80201e28: 2d 81        	srli	a0, a0, 11
80201e2a: 3b 06 75 02  	mulw	a2, a0, t2
80201e2e: 3b 86 c7 40  	subw	a2, a5, a2
80201e32: 93 16 06 03  	slli	a3, a2, 48
80201e36: c9 92        	srli	a3, a3, 50
80201e38: b3 86 c6 03  	mul	a3, a3, t3
80201e3c: 93 df 16 01  	srli	t6, a3, 17
80201e40: c1 82        	srli	a3, a3, 16
80201e42: 13 f4 e6 7f  	andi	s0, a3, 2046
80201e46: bb 86 5f 02  	mulw	a3, t6, t0
80201e4a: 15 9e        	subw	a2, a2, a3
80201e4c: 46 16        	slli	a2, a2, 49
80201e4e: 41 92        	srli	a2, a2, 48
80201e50: b3 86 8e 00  	add	a3, t4, s0
80201e54: 33 04 e3 00  	add	s0, t1, a4
80201e58: 83 cf 06 00  	lbu	t6, 0(a3)
80201e5c: 83 86 16 00  	lb	a3, 1(a3)
80201e60: 76 96        	add	a2, a2, t4
80201e62: 83 04 16 00  	lb	s1, 1(a2)
80201e66: 03 46 06 00  	lbu	a2, 0(a2)
80201e6a: 23 02 d4 02  	sb	a3, 36(s0)
80201e6e: a3 01 f4 03  	sb	t6, 35(s0)
80201e72: 23 03 94 02  	sb	s1, 38(s0)
80201e76: a3 02 c4 02  	sb	a2, 37(s0)
80201e7a: 71 17        	addi	a4, a4, -4
80201e7c: e3 63 ff fa  	bltu	t5, a5, 0x80201e22 <.LBB570_11+0x28>
80201e80: 13 07 77 02  	addi	a4, a4, 39
80201e84: 93 06 30 06  	li	a3, 99
80201e88: e3 fb a6 f4  	bgeu	a3, a0, 0x80201dde <.LBB570_10+0x14>
80201e8c: 13 16 05 03  	slli	a2, a0, 48
80201e90: 49 92        	srli	a2, a2, 50
80201e92: 85 66        	lui	a3, 1
80201e94: 9b 86 b6 47  	addiw	a3, a3, 1147
80201e98: 33 06 d6 02  	mul	a2, a2, a3
80201e9c: 45 82        	srli	a2, a2, 17
80201e9e: 93 06 40 06  	li	a3, 100
80201ea2: bb 06 d6 02  	mulw	a3, a2, a3
80201ea6: 15 9d        	subw	a0, a0, a3
80201ea8: 46 15        	slli	a0, a0, 49
80201eaa: 41 91        	srli	a0, a0, 48
80201eac: 79 17        	addi	a4, a4, -2
80201eae: 76 95        	add	a0, a0, t4
80201eb0: 83 06 15 00  	lb	a3, 1(a0)
80201eb4: 03 45 05 00  	lbu	a0, 0(a0)
80201eb8: 93 07 11 00  	addi	a5, sp, 1
80201ebc: ba 97        	add	a5, a5, a4
80201ebe: a3 80 d7 00  	sb	a3, 1(a5)
80201ec2: 23 80 a7 00  	sb	a0, 0(a5)
80201ec6: 32 85        	mv	a0, a2
80201ec8: 29 46        	li	a2, 10
80201eca: e3 6d c5 f0  	bltu	a0, a2, 0x80201de4 <.LBB570_10+0x1a>
80201ece: 06 05        	slli	a0, a0, 1
80201ed0: 93 06 e7 ff  	addi	a3, a4, -2
80201ed4: 76 95        	add	a0, a0, t4
80201ed6: 03 06 15 00  	lb	a2, 1(a0)
80201eda: 03 45 05 00  	lbu	a0, 0(a0)
80201ede: 13 07 11 00  	addi	a4, sp, 1
80201ee2: 36 97        	add	a4, a4, a3
80201ee4: a3 00 c7 00  	sb	a2, 1(a4)
80201ee8: 23 00 a7 00  	sb	a0, 0(a4)
80201eec: 13 05 11 00  	addi	a0, sp, 1
80201ef0: 33 07 d5 00  	add	a4, a0, a3
80201ef4: 13 05 70 02  	li	a0, 39
80201ef8: b3 07 d5 40  	sub	a5, a0, a3

0000000080201efc <.LBB570_12>:
80201efc: 17 16 00 00  	auipc	a2, 1
80201f00: 13 06 46 41  	addi	a2, a2, 1044
80201f04: 42 85        	mv	a0, a6
80201f06: 81 46        	li	a3, 0
80201f08: 97 00 00 00  	auipc	ra, 0
80201f0c: e7 80 e0 82  	jalr	-2002(ra)
80201f10: e2 70        	ld	ra, 56(sp)
80201f12: 42 74        	ld	s0, 48(sp)
80201f14: a2 74        	ld	s1, 40(sp)
80201f16: 21 61        	addi	sp, sp, 64
80201f18: 82 80        	ret

0000000080201f1a <core::fmt::num::imp::_$LT$impl$u20$core..fmt..Display$u20$for$u20$i32$GT$::fmt::h00fdee7e6883c7ce>:
80201f1a: 03 65 05 00  	lwu	a0, 0(a0)
80201f1e: 2e 86        	mv	a2, a1
80201f20: 9b 06 05 00  	sext.w	a3, a0
80201f24: 93 a5 06 00  	slti	a1, a3, 0
80201f28: 93 c5 15 00  	xori	a1, a1, 1
80201f2c: 63 d4 06 00  	bgez	a3, 0x80201f34 <core::fmt::num::imp::_$LT$impl$u20$core..fmt..Display$u20$for$u20$i32$GT$::fmt::h00fdee7e6883c7ce+0x1a>
80201f30: 33 05 d0 40  	neg	a0, a3
80201f34: 17 03 00 00  	auipc	t1, 0
80201f38: 67 00 03 e8  	jr	-384(t1)

0000000080201f3c <core::fmt::num::imp::_$LT$impl$u20$core..fmt..Display$u20$for$u20$u32$GT$::fmt::h58d65ce956bca932>:
80201f3c: 03 65 05 00  	lwu	a0, 0(a0)
80201f40: 2e 86        	mv	a2, a1
80201f42: 85 45        	li	a1, 1
80201f44: 17 03 00 00  	auipc	t1, 0
80201f48: 67 00 03 e7  	jr	-400(t1)

0000000080201f4c <_$LT$core..fmt..Error$u20$as$u20$core..fmt..Debug$GT$::fmt::h0b17fabb65f8ba8a>:
80201f4c: 90 75        	ld	a2, 40(a1)
80201f4e: 88 71        	ld	a0, 32(a1)
80201f50: 1c 6e        	ld	a5, 24(a2)

0000000080201f52 <.LBB602_1>:
80201f52: 97 15 00 00  	auipc	a1, 1
80201f56: 93 85 e5 4c  	addi	a1, a1, 1230
80201f5a: 15 46        	li	a2, 5
80201f5c: 82 87        	jr	a5

0000000080201f5e <_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$::fmt::h433666a6d4d1673d>:
80201f5e: 10 65        	ld	a2, 8(a0)
80201f60: 08 61        	ld	a0, 0(a0)
80201f62: 1c 6e        	ld	a5, 24(a2)
80201f64: 82 87        	jr	a5

0000000080201f66 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::h227e6b0a726d359c>:
80201f66: 14 61        	ld	a3, 0(a0)
80201f68: 10 65        	ld	a2, 8(a0)
80201f6a: 2e 85        	mv	a0, a1
80201f6c: b6 85        	mv	a1, a3
80201f6e: 17 03 00 00  	auipc	t1, 0
80201f72: 67 00 c3 a3  	jr	-1476(t1)

Disassembly of section .plt:

0000000080201f80 <.plt>:
80201f80: 97 33 00 00  	auipc	t2, 3
80201f84: 33 03 c3 41  	sub	t1, t1, t3
80201f88: 03 be 03 4e  	ld	t3, 1248(t2)
80201f8c: 13 03 43 fd  	addi	t1, t1, -44
80201f90: 93 82 03 4e  	addi	t0, t2, 1248
80201f94: 13 53 13 00  	srli	t1, t1, 1
80201f98: 83 b2 82 00  	ld	t0, 8(t0)
80201f9c: 67 00 0e 00  	jr	t3
80201fa0: 17 3e 00 00  	auipc	t3, 3
80201fa4: 03 3e 0e 4d  	ld	t3, 1232(t3)
80201fa8: 67 03 0e 00  	jalr	t1, t3
80201fac: 13 00 00 00  	nop
80201fb0: 17 3e 00 00  	auipc	t3, 3
80201fb4: 03 3e 8e 4c  	ld	t3, 1224(t3)
80201fb8: 67 03 0e 00  	jalr	t1, t3
80201fbc: 13 00 00 00  	nop
