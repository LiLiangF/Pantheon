
/home/kawaii/WorkSpace/Pantheon/kernel-qemu:	file format elf64-littleriscv

Disassembly of section .text:

ffffffc080200000 <stext>:
ffffffc080200000: 93 12 05 01  	slli	t0, a0, 16

ffffffc080200004 <.Lpcrel_hi0>:
ffffffc080200004: 17 e1 02 00  	auipc	sp, 46
ffffffc080200008: 13 01 c1 ff  	addi	sp, sp, -4
ffffffc08020000c: 33 01 51 40  	sub	sp, sp, t0

ffffffc080200010 <.Lpcrel_hi1>:
ffffffc080200010: 97 c2 00 00  	auipc	t0, 12
ffffffc080200014: 93 82 02 ff  	addi	t0, t0, -16
ffffffc080200018: 93 d2 c2 00  	srli	t0, t0, 12
ffffffc08020001c: 7d 53	li	t1, -1
ffffffc08020001e: 7e 13	slli	t1, t1, 63
ffffffc080200020: b3 e2 62 00  	or	t0, t0, t1
ffffffc080200024: 73 90 02 18  	csrw	satp, t0
ffffffc080200028: 73 00 00 12  	sfence.vma
ffffffc08020002c: 97 10 00 00  	auipc	ra, 1
ffffffc080200030: e7 80 00 47  	jalr	1136(ra)
		...

ffffffc080201000 <strampoline>:
ffffffc080201000: 41 11	addi	sp, sp, -16
ffffffc080201002: 06 e4	sd	ra, 8(sp)
ffffffc080201004: 22 e0	sd	s0, 0(sp)
ffffffc080201006: 00 08	addi	s0, sp, 16
ffffffc080201008: 08 61	ld	a0, 0(a0)
ffffffc08020100a: 03 46 05 00  	lbu	a2, 0(a0)
ffffffc08020100e: 2e 85	mv	a0, a1
ffffffc080201010: 09 ce	beqz	a2, 0xffffffc08020102a <.Lpcrel_hi2>

ffffffc080201012 <.Lpcrel_hi3>:
ffffffc080201012: 97 85 00 00  	auipc	a1, 8
ffffffc080201016: 93 85 45 11  	addi	a1, a1, 276
ffffffc08020101a: 11 46	li	a2, 4
ffffffc08020101c: a2 60	ld	ra, 8(sp)
ffffffc08020101e: 02 64	ld	s0, 0(sp)
ffffffc080201020: 41 01	addi	sp, sp, 16
ffffffc080201022: 17 23 00 00  	auipc	t1, 2
ffffffc080201026: 67 00 a3 9d  	jr	-1574(t1)

ffffffc08020102a <.Lpcrel_hi2>:
ffffffc08020102a: 97 95 00 00  	auipc	a1, 9
ffffffc08020102e: 93 85 65 8d  	addi	a1, a1, -1834
ffffffc080201032: 15 46	li	a2, 5
ffffffc080201034: a2 60	ld	ra, 8(sp)
ffffffc080201036: 02 64	ld	s0, 0(sp)
ffffffc080201038: 41 01	addi	sp, sp, 16
ffffffc08020103a: 17 23 00 00  	auipc	t1, 2
ffffffc08020103e: 67 00 23 9c  	jr	-1598(t1)

ffffffc080201042 <_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$::fmt::hd9a902dcb3baa1e8>:
ffffffc080201042: 59 71	addi	sp, sp, -112
ffffffc080201044: 86 f4	sd	ra, 104(sp)
ffffffc080201046: a2 f0	sd	s0, 96(sp)
ffffffc080201048: 80 18	addi	s0, sp, 112
ffffffc08020104a: 08 61	ld	a0, 0(a0)
ffffffc08020104c: 08 61	ld	a0, 0(a0)

ffffffc08020104e <.Lpcrel_hi4>:
ffffffc08020104e: 17 c6 00 00  	auipc	a2, 12
ffffffc080201052: 03 36 a6 13  	ld	a2, 314(a2)
ffffffc080201056: b3 06 a0 40  	neg	a3, a0
ffffffc08020105a: e9 8e	and	a3, a3, a0
ffffffc08020105c: 33 86 c6 02  	mul	a2, a3, a2
ffffffc080201060: 69 92	srli	a2, a2, 58

ffffffc080201062 <.Lpcrel_hi5>:
ffffffc080201062: 97 86 00 00  	auipc	a3, 8
ffffffc080201066: 93 86 e6 f9  	addi	a3, a3, -98
ffffffc08020106a: 36 96	add	a2, a2, a3
ffffffc08020106c: 03 46 06 00  	lbu	a2, 0(a2)
ffffffc080201070: 23 30 a4 fe  	sd	a0, -32(s0)
ffffffc080201074: 23 26 c4 fe  	sw	a2, -20(s0)
ffffffc080201078: 13 05 04 fe  	addi	a0, s0, -32
ffffffc08020107c: 23 30 a4 fc  	sd	a0, -64(s0)

ffffffc080201080 <.Lpcrel_hi6>:
ffffffc080201080: 17 25 00 00  	auipc	a0, 2
ffffffc080201084: 13 05 a5 6e  	addi	a0, a0, 1770
ffffffc080201088: 23 34 a4 fc  	sd	a0, -56(s0)
ffffffc08020108c: 13 05 c4 fe  	addi	a0, s0, -20
ffffffc080201090: 23 38 a4 fc  	sd	a0, -48(s0)

ffffffc080201094 <.Lpcrel_hi7>:
ffffffc080201094: 17 25 00 00  	auipc	a0, 2
ffffffc080201098: 13 05 45 7c  	addi	a0, a0, 1988
ffffffc08020109c: 23 3c a4 fc  	sd	a0, -40(s0)

ffffffc0802010a0 <.Lpcrel_hi8>:
ffffffc0802010a0: 17 95 00 00  	auipc	a0, 9
ffffffc0802010a4: 13 05 85 a1  	addi	a0, a0, -1512
ffffffc0802010a8: 23 38 a4 f8  	sd	a0, -112(s0)
ffffffc0802010ac: 0d 45	li	a0, 3
ffffffc0802010ae: 23 3c a4 f8  	sd	a0, -104(s0)
ffffffc0802010b2: 23 38 04 fa  	sd	zero, -80(s0)
ffffffc0802010b6: 13 06 04 fc  	addi	a2, s0, -64
ffffffc0802010ba: 88 71	ld	a0, 32(a1)
ffffffc0802010bc: 8c 75	ld	a1, 40(a1)
ffffffc0802010be: 23 30 c4 fa  	sd	a2, -96(s0)
ffffffc0802010c2: 09 46	li	a2, 2
ffffffc0802010c4: 23 34 c4 fa  	sd	a2, -88(s0)
ffffffc0802010c8: 13 06 04 f9  	addi	a2, s0, -112
ffffffc0802010cc: 97 10 00 00  	auipc	ra, 1
ffffffc0802010d0: e7 80 40 4e  	jalr	1252(ra)
ffffffc0802010d4: a6 70	ld	ra, 104(sp)
ffffffc0802010d6: 06 74	ld	s0, 96(sp)
ffffffc0802010d8: 65 61	addi	sp, sp, 112
ffffffc0802010da: 82 80	ret

ffffffc0802010dc <core::fmt::num::_$LT$impl$u20$core..fmt..Debug$u20$for$u20$usize$GT$::fmt::hf86f0cbe94e56729>:
ffffffc0802010dc: 75 71	addi	sp, sp, -144
ffffffc0802010de: 06 e5	sd	ra, 136(sp)
ffffffc0802010e0: 22 e1	sd	s0, 128(sp)
ffffffc0802010e2: 00 09	addi	s0, sp, 144
ffffffc0802010e4: 2e 88	mv	a6, a1
ffffffc0802010e6: 83 e5 45 03  	lwu	a1, 52(a1)
ffffffc0802010ea: 13 f6 05 01  	andi	a2, a1, 16
ffffffc0802010ee: 11 ee	bnez	a2, 0xffffffc08020110a <core::fmt::num::_$LT$impl$u20$core..fmt..Debug$u20$for$u20$usize$GT$::fmt::hf86f0cbe94e56729+0x2e>
ffffffc0802010f0: 93 f5 05 02  	andi	a1, a1, 32
ffffffc0802010f4: ad e5	bnez	a1, 0xffffffc08020115e <.Lpcrel_hi9+0xa>
ffffffc0802010f6: 08 61	ld	a0, 0(a0)
ffffffc0802010f8: 85 45	li	a1, 1
ffffffc0802010fa: 42 86	mv	a2, a6
ffffffc0802010fc: aa 60	ld	ra, 136(sp)
ffffffc0802010fe: 0a 64	ld	s0, 128(sp)
ffffffc080201100: 49 61	addi	sp, sp, 144
ffffffc080201102: 17 23 00 00  	auipc	t1, 2
ffffffc080201106: 67 00 63 df  	jr	-522(t1)
ffffffc08020110a: 08 61	ld	a0, 0(a0)
ffffffc08020110c: 93 06 10 08  	li	a3, 129
ffffffc080201110: 93 05 f4 fe  	addi	a1, s0, -17
ffffffc080201114: 29 46	li	a2, 10
ffffffc080201116: 09 a8	j	0xffffffc080201128 <core::fmt::num::_$LT$impl$u20$core..fmt..Debug$u20$for$u20$usize$GT$::fmt::hf86f0cbe94e56729+0x4c>
ffffffc080201118: 11 81	srli	a0, a0, 4
ffffffc08020111a: be 96	add	a3, a3, a5
ffffffc08020111c: 23 80 d5 00  	sb	a3, 0(a1)
ffffffc080201120: fd 15	addi	a1, a1, -1
ffffffc080201122: 93 06 f7 ff  	addi	a3, a4, -1
ffffffc080201126: 19 c9	beqz	a0, 0xffffffc08020113c <core::fmt::num::_$LT$impl$u20$core..fmt..Debug$u20$for$u20$usize$GT$::fmt::hf86f0cbe94e56729+0x60>
ffffffc080201128: 36 87	mv	a4, a3
ffffffc08020112a: 93 76 f5 00  	andi	a3, a0, 15
ffffffc08020112e: 93 07 00 03  	li	a5, 48
ffffffc080201132: e3 e3 c6 fe  	bltu	a3, a2, 0xffffffc080201118 <core::fmt::num::_$LT$impl$u20$core..fmt..Debug$u20$for$u20$usize$GT$::fmt::hf86f0cbe94e56729+0x3c>
ffffffc080201136: 93 07 70 05  	li	a5, 87
ffffffc08020113a: f9 bf	j	0xffffffc080201118 <core::fmt::num::_$LT$impl$u20$core..fmt..Debug$u20$for$u20$usize$GT$::fmt::hf86f0cbe94e56729+0x3c>
ffffffc08020113c: 13 05 e7 ff  	addi	a0, a4, -2
ffffffc080201140: 93 05 00 08  	li	a1, 128
ffffffc080201144: 63 e1 a5 08  	bltu	a1, a0, 0xffffffc0802011c6 <.Lpcrel_hi10+0x1e>
ffffffc080201148: 93 07 10 08  	li	a5, 129
ffffffc08020114c: 95 8f	sub	a5, a5, a3
ffffffc08020114e: 13 07 04 f7  	addi	a4, s0, -144
ffffffc080201152: 2a 97	add	a4, a4, a0

ffffffc080201154 <.Lpcrel_hi9>:
ffffffc080201154: 17 85 00 00  	auipc	a0, 8
ffffffc080201158: 13 06 85 69  	addi	a2, a0, 1688
ffffffc08020115c: 91 a8	j	0xffffffc0802011b0 <.Lpcrel_hi10+0x8>
ffffffc08020115e: 08 61	ld	a0, 0(a0)
ffffffc080201160: 93 06 10 08  	li	a3, 129
ffffffc080201164: 93 05 f4 fe  	addi	a1, s0, -17
ffffffc080201168: 29 46	li	a2, 10
ffffffc08020116a: 09 a8	j	0xffffffc08020117c <.Lpcrel_hi9+0x28>
ffffffc08020116c: 11 81	srli	a0, a0, 4
ffffffc08020116e: be 96	add	a3, a3, a5
ffffffc080201170: 23 80 d5 00  	sb	a3, 0(a1)
ffffffc080201174: fd 15	addi	a1, a1, -1
ffffffc080201176: 93 06 f7 ff  	addi	a3, a4, -1
ffffffc08020117a: 19 c9	beqz	a0, 0xffffffc080201190 <.Lpcrel_hi9+0x3c>
ffffffc08020117c: 36 87	mv	a4, a3
ffffffc08020117e: 93 76 f5 00  	andi	a3, a0, 15
ffffffc080201182: 93 07 00 03  	li	a5, 48
ffffffc080201186: e3 e3 c6 fe  	bltu	a3, a2, 0xffffffc08020116c <.Lpcrel_hi9+0x18>
ffffffc08020118a: 93 07 70 03  	li	a5, 55
ffffffc08020118e: f9 bf	j	0xffffffc08020116c <.Lpcrel_hi9+0x18>
ffffffc080201190: 13 05 e7 ff  	addi	a0, a4, -2
ffffffc080201194: 93 05 00 08  	li	a1, 128
ffffffc080201198: 63 e7 a5 02  	bltu	a1, a0, 0xffffffc0802011c6 <.Lpcrel_hi10+0x1e>
ffffffc08020119c: 93 07 10 08  	li	a5, 129
ffffffc0802011a0: 95 8f	sub	a5, a5, a3
ffffffc0802011a2: 13 07 04 f7  	addi	a4, s0, -144
ffffffc0802011a6: 2a 97	add	a4, a4, a0

ffffffc0802011a8 <.Lpcrel_hi10>:
ffffffc0802011a8: 17 85 00 00  	auipc	a0, 8
ffffffc0802011ac: 13 06 45 64  	addi	a2, a0, 1604
ffffffc0802011b0: 85 45	li	a1, 1
ffffffc0802011b2: 89 46	li	a3, 2
ffffffc0802011b4: 42 85	mv	a0, a6
ffffffc0802011b6: 97 10 00 00  	auipc	ra, 1
ffffffc0802011ba: e7 80 80 5d  	jalr	1496(ra)
ffffffc0802011be: aa 60	ld	ra, 136(sp)
ffffffc0802011c0: 0a 64	ld	s0, 128(sp)
ffffffc0802011c2: 49 61	addi	sp, sp, 144
ffffffc0802011c4: 82 80	ret
ffffffc0802011c6: 97 20 00 00  	auipc	ra, 2
ffffffc0802011ca: e7 80 60 79  	jalr	1942(ra)

ffffffc0802011ce <core::ops::function::FnOnce::call_once::h9cc863573d2366ae>:
ffffffc0802011ce: 41 11	addi	sp, sp, -16
ffffffc0802011d0: 06 e4	sd	ra, 8(sp)
ffffffc0802011d2: 22 e0	sd	s0, 0(sp)
ffffffc0802011d4: 00 08	addi	s0, sp, 16
ffffffc0802011d6: 01 45	li	a0, 0
ffffffc0802011d8: a2 60	ld	ra, 8(sp)
ffffffc0802011da: 02 64	ld	s0, 0(sp)
ffffffc0802011dc: 41 01	addi	sp, sp, 16
ffffffc0802011de: 82 80	ret
ffffffc0802011e0: 41 11	addi	sp, sp, -16
ffffffc0802011e2: 06 e4	sd	ra, 8(sp)
ffffffc0802011e4: 22 e0	sd	s0, 0(sp)
ffffffc0802011e6: 00 08	addi	s0, sp, 16
ffffffc0802011e8: a2 60	ld	ra, 8(sp)
ffffffc0802011ea: 02 64	ld	s0, 0(sp)
ffffffc0802011ec: 41 01	addi	sp, sp, 16
ffffffc0802011ee: 82 80	ret

ffffffc0802011f0 <core::panicking::assert_failed::h1f8578baede3eb16>:
ffffffc0802011f0: 01 11	addi	sp, sp, -32
ffffffc0802011f2: 06 ec	sd	ra, 24(sp)
ffffffc0802011f4: 22 e8	sd	s0, 16(sp)
ffffffc0802011f6: 00 10	addi	s0, sp, 32
ffffffc0802011f8: b2 87	mv	a5, a2
ffffffc0802011fa: 2e 87	mv	a4, a1
ffffffc0802011fc: 23 30 a4 fe  	sd	a0, -32(s0)

ffffffc080201200 <.Lpcrel_hi11>:
ffffffc080201200: 17 85 00 00  	auipc	a0, 8
ffffffc080201204: 13 05 85 ff  	addi	a0, a0, -8
ffffffc080201208: 23 34 a4 fe  	sd	a0, -24(s0)

ffffffc08020120c <.Lpcrel_hi12>:
ffffffc08020120c: 17 85 00 00  	auipc	a0, 8
ffffffc080201210: 93 05 45 ef  	addi	a1, a0, -268
ffffffc080201214: 13 05 04 fe  	addi	a0, s0, -32
ffffffc080201218: 13 06 84 fe  	addi	a2, s0, -24
ffffffc08020121c: ae 86	mv	a3, a1
ffffffc08020121e: 97 20 00 00  	auipc	ra, 2
ffffffc080201222: e7 80 20 f7  	jalr	-142(ra)

ffffffc080201226 <spin::once::Once$LT$T$C$R$GT$::try_call_once_slow::h1c6364eec29e0853>:
ffffffc080201226: 01 11	addi	sp, sp, -32
ffffffc080201228: 06 ec	sd	ra, 24(sp)
ffffffc08020122a: 22 e8	sd	s0, 16(sp)
ffffffc08020122c: 26 e4	sd	s1, 8(sp)
ffffffc08020122e: 00 10	addi	s0, sp, 32

ffffffc080201230 <.Lpcrel_hi13>:
ffffffc080201230: 97 c5 00 00  	auipc	a1, 12
ffffffc080201234: 93 84 05 dd  	addi	s1, a1, -560
ffffffc080201238: 93 85 84 00  	addi	a1, s1, 8
ffffffc08020123c: f1 99	andi	a1, a1, -4
ffffffc08020123e: 13 06 f0 0f  	li	a2, 255
ffffffc080201242: 85 46	li	a3, 1
ffffffc080201244: 2f a7 05 14  	lr.w.aq	a4, (a1)
ffffffc080201248: b3 77 c7 00  	and	a5, a4, a2
ffffffc08020124c: 81 eb	bnez	a5, 0xffffffc08020125c <.Lpcrel_hi13+0x2c>
ffffffc08020124e: b3 47 d7 00  	xor	a5, a4, a3
ffffffc080201252: f1 8f	and	a5, a5, a2
ffffffc080201254: b9 8f	xor	a5, a5, a4
ffffffc080201256: af a7 f5 18  	sc.w	a5, a5, (a1)
ffffffc08020125a: ed f7	bnez	a5, 0xffffffc080201244 <.Lpcrel_hi13+0x14>
ffffffc08020125c: 93 77 f7 0f  	andi	a5, a4, 255
ffffffc080201260: a9 cb	beqz	a5, 0xffffffc0802012b2 <.Lpcrel_hi17+0x14>
ffffffc080201262: 13 77 f7 0f  	andi	a4, a4, 255
ffffffc080201266: e3 5f e0 fc  	blez	a4, 0xffffffc080201244 <.Lpcrel_hi13+0x14>
ffffffc08020126a: 63 16 d7 06  	bne	a4, a3, 0xffffffc0802012d6 <.Lpcrel_hi17+0x38>
ffffffc08020126e: 03 87 84 00  	lb	a4, 8(s1)
ffffffc080201272: 0f 00 30 02  	fence	r, rw
ffffffc080201276: 63 1a d7 00  	bne	a4, a3, 0xffffffc08020128a <.Lpcrel_hi13+0x5a>
ffffffc08020127a: 0f 00 00 01  	fence	w, 0
ffffffc08020127e: 03 87 84 00  	lb	a4, 8(s1)
ffffffc080201282: 0f 00 30 02  	fence	r, rw
ffffffc080201286: e3 0a d7 fe  	beq	a4, a3, 0xffffffc08020127a <.Lpcrel_hi13+0x4a>
ffffffc08020128a: 13 77 f7 0f  	andi	a4, a4, 255
ffffffc08020128e: 5d db	beqz	a4, 0xffffffc080201244 <.Lpcrel_hi13+0x14>
ffffffc080201290: 09 45	li	a0, 2
ffffffc080201292: 63 0d a7 02  	beq	a4, a0, 0xffffffc0802012cc <.Lpcrel_hi17+0x2e>

ffffffc080201296 <.Lpcrel_hi16>:
ffffffc080201296: 17 95 00 00  	auipc	a0, 9
ffffffc08020129a: 13 05 a5 7f  	addi	a0, a0, 2042

ffffffc08020129e <.Lpcrel_hi17>:
ffffffc08020129e: 97 a5 00 00  	auipc	a1, 10
ffffffc0802012a2: 13 86 a5 81  	addi	a2, a1, -2022
ffffffc0802012a6: 93 05 60 02  	li	a1, 38
ffffffc0802012aa: 97 20 00 00  	auipc	ra, 2
ffffffc0802012ae: e7 80 60 e4  	jalr	-442(ra)
ffffffc0802012b2: 0c 61	ld	a1, 0(a0)
ffffffc0802012b4: 88 61	ld	a0, 0(a1)
ffffffc0802012b6: 23 b0 05 00  	sd	zero, 0(a1)
ffffffc0802012ba: 15 cd	beqz	a0, 0xffffffc0802012f6 <.Lpcrel_hi14>
ffffffc0802012bc: 02 95	jalr	a0
ffffffc0802012be: a3 84 a4 00  	sb	a0, 9(s1)
ffffffc0802012c2: 0f 00 10 03  	fence	rw, w
ffffffc0802012c6: 09 45	li	a0, 2
ffffffc0802012c8: 23 84 a4 00  	sb	a0, 8(s1)
ffffffc0802012cc: e2 60	ld	ra, 24(sp)
ffffffc0802012ce: 42 64	ld	s0, 16(sp)
ffffffc0802012d0: a2 64	ld	s1, 8(sp)
ffffffc0802012d2: 05 61	addi	sp, sp, 32
ffffffc0802012d4: 82 80	ret
ffffffc0802012d6: 09 45	li	a0, 2
ffffffc0802012d8: e3 0a a7 fe  	beq	a4, a0, 0xffffffc0802012cc <.Lpcrel_hi17+0x2e>

ffffffc0802012dc <.Lpcrel_hi18>:
ffffffc0802012dc: 17 95 00 00  	auipc	a0, 9
ffffffc0802012e0: 13 05 c5 74  	addi	a0, a0, 1868

ffffffc0802012e4 <.Lpcrel_hi19>:
ffffffc0802012e4: 97 95 00 00  	auipc	a1, 9
ffffffc0802012e8: 13 86 45 79  	addi	a2, a1, 1940
ffffffc0802012ec: b5 45	li	a1, 13
ffffffc0802012ee: 97 20 00 00  	auipc	ra, 2
ffffffc0802012f2: e7 80 20 e0  	jalr	-510(ra)

ffffffc0802012f6 <.Lpcrel_hi14>:
ffffffc0802012f6: 17 95 00 00  	auipc	a0, 9
ffffffc0802012fa: 13 05 a5 6a  	addi	a0, a0, 1706

ffffffc0802012fe <.Lpcrel_hi15>:
ffffffc0802012fe: 97 95 00 00  	auipc	a1, 9
ffffffc080201302: 13 86 25 71  	addi	a2, a1, 1810
ffffffc080201306: 93 05 a0 02  	li	a1, 42
ffffffc08020130a: 97 20 00 00  	auipc	ra, 2
ffffffc08020130e: e7 80 60 de  	jalr	-538(ra)

ffffffc080201312 <_$LT$core..alloc..layout..Layout$u20$as$u20$core..fmt..Debug$GT$::fmt::he5a9e7d8982324fb>:
ffffffc080201312: 39 71	addi	sp, sp, -64
ffffffc080201314: 06 fc	sd	ra, 56(sp)
ffffffc080201316: 22 f8	sd	s0, 48(sp)
ffffffc080201318: 26 f4	sd	s1, 40(sp)
ffffffc08020131a: 4a f0	sd	s2, 32(sp)
ffffffc08020131c: 80 00	addi	s0, sp, 64
ffffffc08020131e: ae 84	mv	s1, a1
ffffffc080201320: 8c 75	ld	a1, 40(a1)
ffffffc080201322: 23 34 a4 fc  	sd	a0, -56(s0)
ffffffc080201326: 94 70	ld	a3, 32(s1)
ffffffc080201328: 98 6d	ld	a4, 24(a1)
ffffffc08020132a: 13 09 85 00  	addi	s2, a0, 8

ffffffc08020132e <.Lpcrel_hi20>:
ffffffc08020132e: 17 85 00 00  	auipc	a0, 8
ffffffc080201332: 93 05 25 df  	addi	a1, a0, -526
ffffffc080201336: 19 46	li	a2, 6
ffffffc080201338: 36 85	mv	a0, a3
ffffffc08020133a: 02 97	jalr	a4
ffffffc08020133c: 23 38 94 fc  	sd	s1, -48(s0)
ffffffc080201340: 23 0c a4 fc  	sb	a0, -40(s0)
ffffffc080201344: a3 0c 04 fc  	sb	zero, -39(s0)

ffffffc080201348 <.Lpcrel_hi21>:
ffffffc080201348: 17 85 00 00  	auipc	a0, 8
ffffffc08020134c: 93 05 a5 de  	addi	a1, a0, -534

ffffffc080201350 <.Lpcrel_hi22>:
ffffffc080201350: 17 05 00 00  	auipc	a0, 0
ffffffc080201354: 13 07 c5 d8  	addi	a4, a0, -628
ffffffc080201358: 13 05 04 fd  	addi	a0, s0, -48
ffffffc08020135c: 11 46	li	a2, 4
ffffffc08020135e: ca 86	mv	a3, s2
ffffffc080201360: 97 20 00 00  	auipc	ra, 2
ffffffc080201364: e7 80 e0 f3  	jalr	-194(ra)

ffffffc080201368 <.Lpcrel_hi23>:
ffffffc080201368: 17 85 00 00  	auipc	a0, 8
ffffffc08020136c: 93 05 25 dd  	addi	a1, a0, -558

ffffffc080201370 <.Lpcrel_hi24>:
ffffffc080201370: 17 05 00 00  	auipc	a0, 0
ffffffc080201374: 13 07 25 cd  	addi	a4, a0, -814
ffffffc080201378: 13 05 04 fd  	addi	a0, s0, -48
ffffffc08020137c: 15 46	li	a2, 5
ffffffc08020137e: 93 06 84 fc  	addi	a3, s0, -56
ffffffc080201382: 97 20 00 00  	auipc	ra, 2
ffffffc080201386: e7 80 c0 f1  	jalr	-228(ra)
ffffffc08020138a: 03 45 94 fd  	lbu	a0, -39(s0)
ffffffc08020138e: 83 45 84 fd  	lbu	a1, -40(s0)
ffffffc080201392: 15 c1	beqz	a0, 0xffffffc0802013b6 <.Lpcrel_hi25+0xc>
ffffffc080201394: 05 45	li	a0, 1
ffffffc080201396: 85 ed	bnez	a1, 0xffffffc0802013ce <.Lpcrel_hi26+0xc>
ffffffc080201398: 03 35 04 fd  	ld	a0, -48(s0)
ffffffc08020139c: 83 45 45 03  	lbu	a1, 52(a0)
ffffffc0802013a0: 91 89	andi	a1, a1, 4
ffffffc0802013a2: 89 ed	bnez	a1, 0xffffffc0802013bc <.Lpcrel_hi25+0x12>
ffffffc0802013a4: 0c 75	ld	a1, 40(a0)
ffffffc0802013a6: 08 71	ld	a0, 32(a0)
ffffffc0802013a8: 94 6d	ld	a3, 24(a1)

ffffffc0802013aa <.Lpcrel_hi25>:
ffffffc0802013aa: 97 85 00 00  	auipc	a1, 8
ffffffc0802013ae: 93 85 f5 6c  	addi	a1, a1, 1743
ffffffc0802013b2: 09 46	li	a2, 2
ffffffc0802013b4: 21 a8	j	0xffffffc0802013cc <.Lpcrel_hi26+0xa>
ffffffc0802013b6: 33 35 b0 00  	snez	a0, a1
ffffffc0802013ba: 11 a8	j	0xffffffc0802013ce <.Lpcrel_hi26+0xc>
ffffffc0802013bc: 0c 75	ld	a1, 40(a0)
ffffffc0802013be: 08 71	ld	a0, 32(a0)
ffffffc0802013c0: 94 6d	ld	a3, 24(a1)

ffffffc0802013c2 <.Lpcrel_hi26>:
ffffffc0802013c2: 97 85 00 00  	auipc	a1, 8
ffffffc0802013c6: 93 85 65 6b  	addi	a1, a1, 1718
ffffffc0802013ca: 05 46	li	a2, 1
ffffffc0802013cc: 82 96	jalr	a3
ffffffc0802013ce: e2 70	ld	ra, 56(sp)
ffffffc0802013d0: 42 74	ld	s0, 48(sp)
ffffffc0802013d2: a2 74	ld	s1, 40(sp)
ffffffc0802013d4: 02 79	ld	s2, 32(sp)
ffffffc0802013d6: 21 61	addi	sp, sp, 64
ffffffc0802013d8: 82 80	ret

ffffffc0802013da <rust_begin_unwind>:
ffffffc0802013da: 71 71	addi	sp, sp, -176
ffffffc0802013dc: 06 f5	sd	ra, 168(sp)
ffffffc0802013de: 22 f1	sd	s0, 160(sp)
ffffffc0802013e0: 00 19	addi	s0, sp, 176
ffffffc0802013e2: 0c 6d	ld	a1, 24(a0)
ffffffc0802013e4: 12 86	mv	a2, tp
ffffffc0802013e6: 23 34 c4 fc  	sd	a2, -56(s0)
ffffffc0802013ea: 90 61	ld	a2, 0(a1)
ffffffc0802013ec: 94 65	ld	a3, 8(a1)
ffffffc0802013ee: 23 38 c4 fc  	sd	a2, -48(s0)
ffffffc0802013f2: 23 3c d4 fc  	sd	a3, -40(s0)
ffffffc0802013f6: 8c 49	lw	a1, 16(a1)
ffffffc0802013f8: 08 69	ld	a0, 16(a0)
ffffffc0802013fa: 23 22 b4 fe  	sw	a1, -28(s0)
ffffffc0802013fe: 09 e9	bnez	a0, 0xffffffc080201410 <.Lpcrel_hi27+0x10>

ffffffc080201400 <.Lpcrel_hi27>:
ffffffc080201400: 17 85 00 00  	auipc	a0, 8
ffffffc080201404: 13 05 05 f3  	addi	a0, a0, -208
ffffffc080201408: 97 20 00 00  	auipc	ra, 2
ffffffc08020140c: e7 80 40 68  	jalr	1668(ra)
ffffffc080201410: 23 34 a4 fe  	sd	a0, -24(s0)
ffffffc080201414: 13 05 84 fc  	addi	a0, s0, -56
ffffffc080201418: 23 34 a4 f8  	sd	a0, -120(s0)

ffffffc08020141c <.Lpcrel_hi28>:
ffffffc08020141c: 17 25 00 00  	auipc	a0, 2
ffffffc080201420: 13 05 e5 c7  	addi	a0, a0, -898
ffffffc080201424: 23 38 a4 f8  	sd	a0, -112(s0)
ffffffc080201428: 13 05 04 fd  	addi	a0, s0, -48
ffffffc08020142c: 23 3c a4 f8  	sd	a0, -104(s0)

ffffffc080201430 <.Lpcrel_hi29>:
ffffffc080201430: 17 25 00 00  	auipc	a0, 2
ffffffc080201434: 13 05 a5 a8  	addi	a0, a0, -1398
ffffffc080201438: 23 30 a4 fa  	sd	a0, -96(s0)
ffffffc08020143c: 13 05 44 fe  	addi	a0, s0, -28
ffffffc080201440: 23 34 a4 fa  	sd	a0, -88(s0)

ffffffc080201444 <.Lpcrel_hi30>:
ffffffc080201444: 17 25 00 00  	auipc	a0, 2
ffffffc080201448: 13 05 85 c3  	addi	a0, a0, -968
ffffffc08020144c: 23 38 a4 fa  	sd	a0, -80(s0)
ffffffc080201450: 13 05 84 fe  	addi	a0, s0, -24
ffffffc080201454: 23 3c a4 fa  	sd	a0, -72(s0)

ffffffc080201458 <.Lpcrel_hi31>:
ffffffc080201458: 17 35 00 00  	auipc	a0, 3
ffffffc08020145c: 13 05 e5 fb  	addi	a0, a0, -66
ffffffc080201460: 23 30 a4 fc  	sd	a0, -64(s0)

ffffffc080201464 <.Lpcrel_hi32>:
ffffffc080201464: 17 85 00 00  	auipc	a0, 8
ffffffc080201468: 13 05 c5 e5  	addi	a0, a0, -420
ffffffc08020146c: 23 3c a4 f4  	sd	a0, -168(s0)
ffffffc080201470: 15 45	li	a0, 5
ffffffc080201472: 23 30 a4 f6  	sd	a0, -160(s0)
ffffffc080201476: 23 3c 04 f6  	sd	zero, -136(s0)
ffffffc08020147a: 13 05 84 f8  	addi	a0, s0, -120
ffffffc08020147e: 23 34 a4 f6  	sd	a0, -152(s0)
ffffffc080201482: 11 45	li	a0, 4
ffffffc080201484: 23 38 a4 f6  	sd	a0, -144(s0)
ffffffc080201488: 13 05 84 f5  	addi	a0, s0, -168
ffffffc08020148c: 97 30 00 00  	auipc	ra, 3
ffffffc080201490: e7 80 e0 bf  	jalr	-1026(ra)
ffffffc080201494: 97 30 00 00  	auipc	ra, 3
ffffffc080201498: e7 80 c0 04  	jalr	76(ra)

ffffffc08020149c <fake_main>:
ffffffc08020149c: 41 11	addi	sp, sp, -16
ffffffc08020149e: 06 e4	sd	ra, 8(sp)
ffffffc0802014a0: 22 e0	sd	s0, 0(sp)
ffffffc0802014a2: 00 08	addi	s0, sp, 16
ffffffc0802014a4: 7d 55	li	a0, -1
ffffffc0802014a6: 1a 15	slli	a0, a0, 38
ffffffc0802014a8: 2a 91	add	sp, sp, a0

ffffffc0802014aa <.Lpcrel_hi484>:
ffffffc0802014aa: 97 02 00 00  	auipc	t0, 0
ffffffc0802014ae: 93 82 42 01  	addi	t0, t0, 20
ffffffc0802014b2: aa 92	add	t0, t0, a0
ffffffc0802014b4: 82 82	jr	t0
ffffffc0802014b6: a2 60	ld	ra, 8(sp)
ffffffc0802014b8: 02 64	ld	s0, 0(sp)
ffffffc0802014ba: 41 01	addi	sp, sp, 16
ffffffc0802014bc: 82 80	ret

ffffffc0802014be <rust_main>:
ffffffc0802014be: 41 71	addi	sp, sp, -496
ffffffc0802014c0: 86 f7	sd	ra, 488(sp)
ffffffc0802014c2: a2 f3	sd	s0, 480(sp)
ffffffc0802014c4: a6 ef	sd	s1, 472(sp)
ffffffc0802014c6: ca eb	sd	s2, 464(sp)
ffffffc0802014c8: ce e7	sd	s3, 456(sp)
ffffffc0802014ca: d2 e3	sd	s4, 448(sp)
ffffffc0802014cc: 56 ff	sd	s5, 440(sp)
ffffffc0802014ce: 5a fb	sd	s6, 432(sp)
ffffffc0802014d0: 5e f7	sd	s7, 424(sp)
ffffffc0802014d2: 62 f3	sd	s8, 416(sp)
ffffffc0802014d4: 66 ef	sd	s9, 408(sp)
ffffffc0802014d6: 6a eb	sd	s10, 400(sp)
ffffffc0802014d8: 6e e7	sd	s11, 392(sp)
ffffffc0802014da: 80 1b	addi	s0, sp, 496

ffffffc0802014dc <.Lpcrel_hi33>:
ffffffc0802014dc: 17 c5 00 00  	auipc	a0, 12
ffffffc0802014e0: 13 09 45 b2  	addi	s2, a0, -1244
ffffffc0802014e4: 23 34 24 e7  	sd	s2, -408(s0)
ffffffc0802014e8: 03 05 89 00  	lb	a0, 8(s2)
ffffffc0802014ec: 89 45	li	a1, 2
ffffffc0802014ee: 0f 00 30 02  	fence	r, rw
ffffffc0802014f2: e3 11 b5 4a  	bne	a0, a1, 0xffffffc080202194 <.Lpcrel_hi135+0x5a>
ffffffc0802014f6: 0f 00 30 03  	fence	rw, rw
ffffffc0802014fa: 03 05 99 00  	lb	a0, 9(s2)
ffffffc0802014fe: 0f 00 30 02  	fence	r, rw
ffffffc080201502: e3 17 05 4a  	bnez	a0, 0xffffffc0802021b0 <.Lpcrel_hi99>

ffffffc080201506 <.Lpcrel_hi34>:
ffffffc080201506: 17 d5 02 00  	auipc	a0, 45
ffffffc08020150a: 13 05 a5 af  	addi	a0, a0, -1286

ffffffc08020150e <.Lpcrel_hi35>:
ffffffc08020150e: 97 e5 02 02  	auipc	a1, 8238
ffffffc080201512: 93 85 25 af  	addi	a1, a1, -1294
ffffffc080201516: 23 30 b4 e2  	sd	a1, -480(s0)
ffffffc08020151a: 89 8d	sub	a1, a1, a0
ffffffc08020151c: 81 c9	beqz	a1, 0xffffffc08020152c <.Lpcrel_hi36>
ffffffc08020151e: 13 06 15 00  	addi	a2, a0, 1
ffffffc080201522: fd 15	addi	a1, a1, -1
ffffffc080201524: 23 00 05 00  	sb	zero, 0(a0)
ffffffc080201528: 32 85	mv	a0, a2
ffffffc08020152a: f5 f9	bnez	a1, 0xffffffc08020151e <.Lpcrel_hi35+0x10>

ffffffc08020152c <.Lpcrel_hi36>:
ffffffc08020152c: 17 d5 02 02  	auipc	a0, 8237
ffffffc080201530: 93 09 45 bf  	addi	s3, a0, -1036
ffffffc080201534: 05 45	li	a0, 1
ffffffc080201536: af b5 09 16  	lr.d.aqrl	a1, (s3)
ffffffc08020153a: e3 94 05 4e  	bnez	a1, 0xffffffc080202222 <.Lpcrel_hi48+0x2a>
ffffffc08020153e: 2f b6 a9 1a  	sc.d.rl	a2, a0, (s3)
ffffffc080201542: 75 fa	bnez	a2, 0xffffffc080201536 <.Lpcrel_hi36+0xa>

ffffffc080201544 <.Lpcrel_hi39>:
ffffffc080201544: 17 cb 00 00  	auipc	s6, 12

ffffffc080201548 <.Lpcrel_hi40>:
ffffffc080201548: 17 95 00 00  	auipc	a0, 9
ffffffc08020154c: 13 05 85 af  	addi	a0, a0, -1288
ffffffc080201550: 23 36 ab c8  	sd	a0, -884(s6)
ffffffc080201554: 0f 00 10 03  	fence	rw, w
ffffffc080201558: 09 45	li	a0, 2
ffffffc08020155a: 23 b0 a9 00  	sd	a0, 0(s3)

ffffffc08020155e <.Lpcrel_hi41>:
ffffffc08020155e: 97 da 02 02  	auipc	s5, 8237
ffffffc080201562: 8d 45	li	a1, 3
ffffffc080201564: 23 b5 ba bc  	sd	a1, -1078(s5)
ffffffc080201568: 73 30 05 10  	csrc	sstatus, a0
ffffffc08020156c: 73 25 00 10  	csrr	a0, sstatus
ffffffc080201570: 09 89	andi	a0, a0, 2
ffffffc080201572: 01 c5	beqz	a0, 0xffffffc08020157a <.Lpcrel_hi42>
ffffffc080201574: 09 45	li	a0, 2
ffffffc080201576: 73 20 05 10  	csrs	sstatus, a0

ffffffc08020157a <.Lpcrel_hi42>:
ffffffc08020157a: 17 d5 02 02  	auipc	a0, 8237
ffffffc08020157e: 13 0a 65 a8  	addi	s4, a0, -1402
ffffffc080201582: 13 7c ca ff  	andi	s8, s4, -4
ffffffc080201586: 05 45	li	a0, 1
ffffffc080201588: af 25 ac 44  	amoor.w.aq	a1, a0, (s8)
ffffffc08020158c: 93 f5 f5 0f  	andi	a1, a1, 255
ffffffc080201590: 81 e5	bnez	a1, 0xffffffc080201598 <.Lpcrel_hi42+0x1e>
ffffffc080201592: 39 a0	j	0xffffffc0802015a0 <.Lpcrel_hi43>
ffffffc080201594: 0f 00 00 01  	fence	w, 0
ffffffc080201598: 83 05 0a 00  	lb	a1, 0(s4)
ffffffc08020159c: e5 fd	bnez	a1, 0xffffffc080201594 <.Lpcrel_hi42+0x1a>
ffffffc08020159e: ed b7	j	0xffffffc080201588 <.Lpcrel_hi42+0xe>

ffffffc0802015a0 <.Lpcrel_hi43>:
ffffffc0802015a0: 17 d5 02 00  	auipc	a0, 45
ffffffc0802015a4: 13 05 05 a6  	addi	a0, a0, -1440
ffffffc0802015a8: b7 05 00 02  	lui	a1, 8192
ffffffc0802015ac: aa 95	add	a1, a1, a0
ffffffc0802015ae: e1 99	andi	a1, a1, -8
ffffffc0802015b0: 13 07 75 00  	addi	a4, a0, 7
ffffffc0802015b4: 61 9b	andi	a4, a4, -8
ffffffc0802015b6: e3 e9 e5 4a  	bltu	a1, a4, 0xffffffc080202268 <.Lpcrel_hi46>
ffffffc0802015ba: 13 06 87 00  	addi	a2, a4, 8
ffffffc0802015be: 63 f4 c5 00  	bgeu	a1, a2, 0xffffffc0802015c6 <.Lpcrel_hi43+0x26>
ffffffc0802015c2: 01 46	li	a2, 0
ffffffc0802015c4: 01 a2	j	0xffffffc0802016c4 <.Lpcrel_hi45+0xae>
ffffffc0802015c6: 01 46	li	a2, 0
ffffffc0802015c8: b7 05 00 02  	lui	a1, 8192
ffffffc0802015cc: 2e 95	add	a0, a0, a1
ffffffc0802015ce: 93 76 85 ff  	andi	a3, a0, -8
ffffffc0802015d2: 05 48	li	a6, 1
ffffffc0802015d4: fd 48	li	a7, 31

ffffffc0802015d6 <.Lpcrel_hi44>:
ffffffc0802015d6: 17 c5 00 00  	auipc	a0, 12
ffffffc0802015da: 83 32 a5 bb  	ld	t0, -1094(a0)
ffffffc0802015de: 37 55 55 55  	lui	a0, 349525
ffffffc0802015e2: 1b 03 55 55  	addiw	t1, a0, 1365
ffffffc0802015e6: 13 15 03 02  	slli	a0, t1, 32
ffffffc0802015ea: 2a 93	add	t1, t1, a0
ffffffc0802015ec: 37 35 33 33  	lui	a0, 209715
ffffffc0802015f0: 9b 07 35 33  	addiw	a5, a0, 819
ffffffc0802015f4: 13 95 07 02  	slli	a0, a5, 32
ffffffc0802015f8: aa 97	add	a5, a5, a0
ffffffc0802015fa: 37 15 0f 0f  	lui	a0, 61681
ffffffc0802015fe: 9b 03 f5 f0  	addiw	t2, a0, -241
ffffffc080201602: 13 95 03 02  	slli	a0, t2, 32
ffffffc080201606: aa 93	add	t2, t2, a0
ffffffc080201608: 37 05 01 01  	lui	a0, 4112
ffffffc08020160c: 1b 0e 15 10  	addiw	t3, a0, 257
ffffffc080201610: 13 15 0e 02  	slli	a0, t3, 32
ffffffc080201614: 2a 9e	add	t3, t3, a0

ffffffc080201616 <.Lpcrel_hi45>:
ffffffc080201616: 17 85 00 00  	auipc	a0, 8
ffffffc08020161a: 93 0e a5 a2  	addi	t4, a0, -1494
ffffffc08020161e: 33 85 e6 40  	sub	a0, a3, a4
ffffffc080201622: 21 c9	beqz	a0, 0xffffffc080201672 <.Lpcrel_hi45+0x5c>
ffffffc080201624: 93 55 15 00  	srli	a1, a0, 1
ffffffc080201628: 4d 8d	or	a0, a0, a1
ffffffc08020162a: 93 55 25 00  	srli	a1, a0, 2
ffffffc08020162e: 4d 8d	or	a0, a0, a1
ffffffc080201630: 93 55 45 00  	srli	a1, a0, 4
ffffffc080201634: 4d 8d	or	a0, a0, a1
ffffffc080201636: 93 55 85 00  	srli	a1, a0, 8
ffffffc08020163a: 4d 8d	or	a0, a0, a1
ffffffc08020163c: 93 55 05 01  	srli	a1, a0, 16
ffffffc080201640: 4d 8d	or	a0, a0, a1
ffffffc080201642: 93 55 05 02  	srli	a1, a0, 32
ffffffc080201646: 4d 8d	or	a0, a0, a1
ffffffc080201648: 13 45 f5 ff  	not	a0, a0
ffffffc08020164c: 93 55 15 00  	srli	a1, a0, 1
ffffffc080201650: b3 f5 65 00  	and	a1, a1, t1
ffffffc080201654: 0d 8d	sub	a0, a0, a1
ffffffc080201656: b3 75 f5 00  	and	a1, a0, a5
ffffffc08020165a: 09 81	srli	a0, a0, 2
ffffffc08020165c: 7d 8d	and	a0, a0, a5
ffffffc08020165e: 2e 95	add	a0, a0, a1
ffffffc080201660: 93 55 45 00  	srli	a1, a0, 4
ffffffc080201664: 2e 95	add	a0, a0, a1
ffffffc080201666: 33 75 75 00  	and	a0, a0, t2
ffffffc08020166a: 33 05 c5 03  	mul	a0, a0, t3
ffffffc08020166e: 61 91	srli	a0, a0, 56
ffffffc080201670: 19 a0	j	0xffffffc080201676 <.Lpcrel_hi45+0x60>
ffffffc080201672: 13 05 00 04  	li	a0, 64
ffffffc080201676: b3 05 e0 40  	neg	a1, a4
ffffffc08020167a: f9 8d	and	a1, a1, a4
ffffffc08020167c: 13 45 f5 ff  	not	a0, a0
ffffffc080201680: 33 15 a8 00  	sll	a0, a6, a0
ffffffc080201684: 63 e3 a5 00  	bltu	a1, a0, 0xffffffc08020168a <.Lpcrel_hi45+0x74>
ffffffc080201688: aa 85	mv	a1, a0
ffffffc08020168a: 91 cd	beqz	a1, 0xffffffc0802016a6 <.Lpcrel_hi45+0x90>
ffffffc08020168c: 33 05 b0 40  	neg	a0, a1
ffffffc080201690: 6d 8d	and	a0, a0, a1
ffffffc080201692: 33 05 55 02  	mul	a0, a0, t0
ffffffc080201696: 69 91	srli	a0, a0, 58
ffffffc080201698: 76 95	add	a0, a0, t4
ffffffc08020169a: 03 45 05 00  	lbu	a0, 0(a0)
ffffffc08020169e: 63 f8 a8 00  	bgeu	a7, a0, 0xffffffc0802016ae <.Lpcrel_hi45+0x98>
ffffffc0802016a2: 6f 00 70 35  	j	0xffffffc0802021f8 <.Lpcrel_hi48>
ffffffc0802016a6: 13 05 00 04  	li	a0, 64
ffffffc0802016aa: e3 e7 a8 34  	bltu	a7, a0, 0xffffffc0802021f8 <.Lpcrel_hi48>
ffffffc0802016ae: 0e 05	slli	a0, a0, 3
ffffffc0802016b0: 52 95	add	a0, a0, s4
ffffffc0802016b2: 04 65	ld	s1, 8(a0)
ffffffc0802016b4: 04 e3	sd	s1, 0(a4)
ffffffc0802016b6: 18 e5	sd	a4, 8(a0)
ffffffc0802016b8: 2e 97	add	a4, a4, a1
ffffffc0802016ba: 13 05 87 00  	addi	a0, a4, 8
ffffffc0802016be: 2e 96	add	a2, a2, a1
ffffffc0802016c0: e3 ff a6 f4  	bgeu	a3, a0, 0xffffffc08020161e <.Lpcrel_hi45+0x8>
ffffffc0802016c4: 03 35 8a 11  	ld	a0, 280(s4)
ffffffc0802016c8: 32 95	add	a0, a0, a2
ffffffc0802016ca: 23 3c aa 10  	sd	a0, 280(s4)
ffffffc0802016ce: 0f 00 10 03  	fence	rw, w
ffffffc0802016d2: 23 00 0a 00  	sb	zero, 0(s4)
ffffffc0802016d6: 09 45	li	a0, 2
ffffffc0802016d8: 73 30 05 10  	csrc	sstatus, a0
ffffffc0802016dc: 73 25 00 10  	csrr	a0, sstatus
ffffffc0802016e0: 09 89	andi	a0, a0, 2
ffffffc0802016e2: 01 c5	beqz	a0, 0xffffffc0802016ea <.Lpcrel_hi49>
ffffffc0802016e4: 09 45	li	a0, 2
ffffffc0802016e6: 73 20 05 10  	csrs	sstatus, a0

ffffffc0802016ea <.Lpcrel_hi49>:
ffffffc0802016ea: 17 c5 00 00  	auipc	a0, 12
ffffffc0802016ee: 13 05 65 92  	addi	a0, a0, -1754
ffffffc0802016f2: 93 75 c5 ff  	andi	a1, a0, -4
ffffffc0802016f6: 05 46	li	a2, 1
ffffffc0802016f8: af a6 c5 44  	amoor.w.aq	a3, a2, (a1)
ffffffc0802016fc: 93 f6 f6 0f  	andi	a3, a3, 255
ffffffc080201700: 91 ca	beqz	a3, 0xffffffc080201714 <.Lpcrel_hi50>
ffffffc080201702: 83 06 05 00  	lb	a3, 0(a0)
ffffffc080201706: ed da	beqz	a3, 0xffffffc0802016f8 <.Lpcrel_hi49+0xe>
ffffffc080201708: 0f 00 00 01  	fence	w, 0
ffffffc08020170c: 83 06 05 00  	lb	a3, 0(a0)
ffffffc080201710: e5 fe	bnez	a3, 0xffffffc080201708 <.Lpcrel_hi49+0x1e>
ffffffc080201712: dd b7	j	0xffffffc0802016f8 <.Lpcrel_hi49+0xe>

ffffffc080201714 <.Lpcrel_hi50>:
ffffffc080201714: 97 e5 02 02  	auipc	a1, 8238
ffffffc080201718: 93 85 c5 8e  	addi	a1, a1, -1812
ffffffc08020171c: 1a 16	slli	a2, a2, 38
ffffffc08020171e: 2e 96	add	a2, a2, a1
ffffffc080201720: 61 96	srai	a2, a2, 56
ffffffc080201722: 05 06	addi	a2, a2, 1
ffffffc080201724: 89 46	li	a3, 2
ffffffc080201726: e3 74 d6 4a  	bgeu	a2, a3, 0xffffffc0802023ce <.Lpcrel_hi51>
ffffffc08020172a: 37 06 00 04  	lui	a2, 16384
ffffffc08020172e: 05 26	addiw	a2, a2, 1
ffffffc080201730: 32 06	slli	a2, a2, 12
ffffffc080201732: 7d 16	addi	a2, a2, -1
ffffffc080201734: 2e 96	add	a2, a2, a1
ffffffc080201736: 31 82	srli	a2, a2, 12
ffffffc080201738: 10 f9	sd	a2, 48(a0)
ffffffc08020173a: b7 86 08 00  	lui	a3, 136
ffffffc08020173e: 14 f5	sd	a3, 40(a0)
ffffffc080201740: 10 f1	sd	a2, 32(a0)
ffffffc080201742: 0f 00 10 03  	fence	rw, w
ffffffc080201746: 23 00 05 00  	sb	zero, 0(a0)
ffffffc08020174a: 03 b5 aa bc  	ld	a0, -1078(s5)
ffffffc08020174e: 13 36 45 00  	sltiu	a2, a0, 4
ffffffc080201752: 75 15	addi	a0, a0, -3
ffffffc080201754: 33 35 a0 00  	snez	a0, a0
ffffffc080201758: 7d 16	addi	a2, a2, -1
ffffffc08020175a: 51 8d	or	a0, a0, a2
ffffffc08020175c: 7d 56	li	a2, -1

ffffffc08020175e <.Lpcrel_hi53>:
ffffffc08020175e: 97 16 00 00  	auipc	a3, 1
ffffffc080201762: 93 8d 86 dd  	addi	s11, a3, -552
ffffffc080201766: 63 05 c5 00  	beq	a0, a2, 0xffffffc080201770 <.Lpcrel_hi53+0x12>
ffffffc08020176a: 13 75 f5 0f  	andi	a0, a0, 255
ffffffc08020176e: 65 ed	bnez	a0, 0xffffffc080201866 <.Lpcrel_hi61>
ffffffc080201770: 23 38 b4 f0  	sd	a1, -240(s0)
ffffffc080201774: 13 05 04 f1  	addi	a0, s0, -240
ffffffc080201778: 23 3c a4 e2  	sd	a0, -456(s0)
ffffffc08020177c: 23 30 b4 e5  	sd	s11, -448(s0)

ffffffc080201780 <.Lpcrel_hi54>:
ffffffc080201780: 17 85 00 00  	auipc	a0, 8
ffffffc080201784: 13 05 85 dd  	addi	a0, a0, -552
ffffffc080201788: 23 34 a4 e4  	sd	a0, -440(s0)
ffffffc08020178c: 23 38 b4 e5  	sd	s11, -432(s0)
ffffffc080201790: 89 45	li	a1, 2
ffffffc080201792: 23 3c b4 f0  	sd	a1, -232(s0)
ffffffc080201796: 23 34 b4 f2  	sd	a1, -216(s0)
ffffffc08020179a: 23 3c 04 f2  	sd	zero, -200(s0)
ffffffc08020179e: 05 45	li	a0, 1
ffffffc0802017a0: 13 16 25 02  	slli	a2, a0, 34
ffffffc0802017a4: 13 06 06 02  	addi	a2, a2, 32
ffffffc0802017a8: 23 30 c4 f4  	sd	a2, -192(s0)
ffffffc0802017ac: 8d 46	li	a3, 3
ffffffc0802017ae: 23 04 d4 f4  	sb	a3, -184(s0)
ffffffc0802017b2: 23 38 b4 f4  	sd	a1, -176(s0)
ffffffc0802017b6: 23 30 b4 f6  	sd	a1, -160(s0)
ffffffc0802017ba: 23 38 a4 f6  	sd	a0, -144(s0)
ffffffc0802017be: 23 3c c4 f6  	sd	a2, -136(s0)
ffffffc0802017c2: 23 00 d4 f8  	sb	a3, -128(s0)
ffffffc0802017c6: 03 b5 09 00  	ld	a0, 0(s3)
ffffffc0802017ca: 0f 00 30 02  	fence	r, rw
ffffffc0802017ce: 63 0b b5 00  	beq	a0, a1, 0xffffffc0802017e4 <.Lpcrel_hi57+0xa>

ffffffc0802017d2 <.Lpcrel_hi56>:
ffffffc0802017d2: 17 95 00 00  	auipc	a0, 9
ffffffc0802017d6: 13 06 e5 66  	addi	a2, a0, 1646

ffffffc0802017da <.Lpcrel_hi57>:
ffffffc0802017da: 17 95 00 00  	auipc	a0, 9
ffffffc0802017de: 13 05 e5 70  	addi	a0, a0, 1806
ffffffc0802017e2: 39 a0	j	0xffffffc0802017f0 <.Lpcrel_hi55+0x8>
ffffffc0802017e4: 03 36 cb c8  	ld	a2, -884(s6)

ffffffc0802017e8 <.Lpcrel_hi55>:
ffffffc0802017e8: 17 95 00 00  	auipc	a0, 9
ffffffc0802017ec: 13 05 85 65  	addi	a0, a0, 1624
ffffffc0802017f0: 23 3c d4 e8  	sd	a3, -360(s0)

ffffffc0802017f4 <.Lpcrel_hi58>:
ffffffc0802017f4: 97 96 00 00  	auipc	a3, 9
ffffffc0802017f8: 93 86 c6 f2  	addi	a3, a3, -212
ffffffc0802017fc: 23 30 d4 ea  	sd	a3, -352(s0)
ffffffc080201800: 55 47	li	a4, 21
ffffffc080201802: 23 34 e4 ea  	sd	a4, -344(s0)

ffffffc080201806 <.Lpcrel_hi59>:
ffffffc080201806: 97 97 00 00  	auipc	a5, 9
ffffffc08020180a: 93 87 a7 ef  	addi	a5, a5, -262
ffffffc08020180e: 23 3c f4 ea  	sd	a5, -328(s0)
ffffffc080201812: 23 30 b4 ec  	sd	a1, -320(s0)
ffffffc080201816: 93 07 84 e3  	addi	a5, s0, -456
ffffffc08020181a: 23 34 f4 ec  	sd	a5, -312(s0)
ffffffc08020181e: 23 38 b4 ec  	sd	a1, -304(s0)
ffffffc080201822: 93 07 84 f1  	addi	a5, s0, -232
ffffffc080201826: 23 3c f4 ec  	sd	a5, -296(s0)
ffffffc08020182a: 23 30 b4 ee  	sd	a1, -288(s0)
ffffffc08020182e: 23 34 04 e6  	sd	zero, -408(s0)
ffffffc080201832: 23 38 d4 e6  	sd	a3, -400(s0)
ffffffc080201836: 23 3c e4 e6  	sd	a4, -392(s0)
ffffffc08020183a: 23 30 04 e8  	sd	zero, -384(s0)

ffffffc08020183e <.Lpcrel_hi60>:
ffffffc08020183e: 97 95 00 00  	auipc	a1, 9
ffffffc080201842: 93 85 a5 d5  	addi	a1, a1, -678
ffffffc080201846: 23 34 b4 e8  	sd	a1, -376(s0)
ffffffc08020184a: 93 05 80 02  	li	a1, 40
ffffffc08020184e: 23 38 b4 e8  	sd	a1, -368(s0)
ffffffc080201852: 93 05 d0 02  	li	a1, 45
ffffffc080201856: 8a 15	slli	a1, a1, 34
ffffffc080201858: 85 05	addi	a1, a1, 1
ffffffc08020185a: 23 38 b4 ea  	sd	a1, -336(s0)
ffffffc08020185e: 10 72	ld	a2, 32(a2)
ffffffc080201860: 93 05 84 e6  	addi	a1, s0, -408
ffffffc080201864: 02 96	jalr	a2

ffffffc080201866 <.Lpcrel_hi61>:
ffffffc080201866: 17 b5 00 00  	auipc	a0, 11
ffffffc08020186a: 93 04 a5 7f  	addi	s1, a0, 2042
ffffffc08020186e: 23 34 94 e6  	sd	s1, -408(s0)
ffffffc080201872: 03 85 84 11  	lb	a0, 280(s1)
ffffffc080201876: 89 45	li	a1, 2
ffffffc080201878: 0f 00 30 02  	fence	r, rw
ffffffc08020187c: e3 17 b5 14  	bne	a0, a1, 0xffffffc0802021ca <.Lpcrel_hi100+0x12>
ffffffc080201880: 09 45	li	a0, 2
ffffffc080201882: 73 30 05 10  	csrc	sstatus, a0
ffffffc080201886: 73 25 00 10  	csrr	a0, sstatus
ffffffc08020188a: 09 89	andi	a0, a0, 2
ffffffc08020188c: 01 c5	beqz	a0, 0xffffffc080201894 <.Lpcrel_hi61+0x2e>
ffffffc08020188e: 09 45	li	a0, 2
ffffffc080201890: 73 20 05 10  	csrs	sstatus, a0
ffffffc080201894: 93 fb c4 ff  	andi	s7, s1, -4
ffffffc080201898: 05 45	li	a0, 1
ffffffc08020189a: af a5 ab 44  	amoor.w.aq	a1, a0, (s7)
ffffffc08020189e: 93 f5 f5 0f  	andi	a1, a1, 255
ffffffc0802018a2: 91 c9	beqz	a1, 0xffffffc0802018b6 <.Lpcrel_hi61+0x50>
ffffffc0802018a4: 83 85 04 00  	lb	a1, 0(s1)
ffffffc0802018a8: ed d9	beqz	a1, 0xffffffc08020189a <.Lpcrel_hi61+0x34>
ffffffc0802018aa: 0f 00 00 01  	fence	w, 0
ffffffc0802018ae: 83 85 04 00  	lb	a1, 0(s1)
ffffffc0802018b2: e5 fd	bnez	a1, 0xffffffc0802018aa <.Lpcrel_hi61+0x44>
ffffffc0802018b4: dd b7	j	0xffffffc08020189a <.Lpcrel_hi61+0x34>
ffffffc0802018b6: c8 78	ld	a0, 176(s1)
ffffffc0802018b8: 08 75	ld	a0, 40(a0)
ffffffc0802018ba: fd 55	li	a1, -1
ffffffc0802018bc: 13 96 f5 03  	slli	a2, a1, 63
ffffffc0802018c0: 51 8d	or	a0, a0, a2
ffffffc0802018c2: 73 10 05 18  	csrw	satp, a0
ffffffc0802018c6: 0f 00 10 03  	fence	rw, w
ffffffc0802018ca: 23 80 04 00  	sb	zero, 0(s1)
ffffffc0802018ce: 73 00 00 12  	sfence.vma
ffffffc0802018d2: 03 b5 aa bc  	ld	a0, -1078(s5)
ffffffc0802018d6: 13 36 45 00  	sltiu	a2, a0, 4
ffffffc0802018da: 75 15	addi	a0, a0, -3
ffffffc0802018dc: 33 35 a0 00  	snez	a0, a0
ffffffc0802018e0: 7d 16	addi	a2, a2, -1
ffffffc0802018e2: 51 8d	or	a0, a0, a2

ffffffc0802018e4 <.Lpcrel_hi62>:
ffffffc0802018e4: 17 86 00 00  	auipc	a2, 8
ffffffc0802018e8: 13 0d 46 88  	addi	s10, a2, -1916

ffffffc0802018ec <.Lpcrel_hi63>:
ffffffc0802018ec: 17 86 00 00  	auipc	a2, 8
ffffffc0802018f0: 93 0c 96 88  	addi	s9, a2, -1911
ffffffc0802018f4: 63 05 b5 00  	beq	a0, a1, 0xffffffc0802018fe <.Lpcrel_hi63+0x12>
ffffffc0802018f8: 13 75 f5 0f  	andi	a0, a0, 255
ffffffc0802018fc: 49 e5	bnez	a0, 0xffffffc080201986 <.Lpcrel_hi67+0x4a>
ffffffc0802018fe: 03 b5 09 00  	ld	a0, 0(s3)
ffffffc080201902: 0f 00 30 02  	fence	r, rw
ffffffc080201906: 89 45	li	a1, 2

ffffffc080201908 <.Lpcrel_hi64>:
ffffffc080201908: 17 96 00 00  	auipc	a2, 9
ffffffc08020190c: 13 06 86 53  	addi	a2, a2, 1336
ffffffc080201910: 63 0b b5 00  	beq	a0, a1, 0xffffffc080201926 <.Lpcrel_hi66+0xa>

ffffffc080201914 <.Lpcrel_hi65>:
ffffffc080201914: 17 95 00 00  	auipc	a0, 9
ffffffc080201918: 93 05 c5 52  	addi	a1, a0, 1324

ffffffc08020191c <.Lpcrel_hi66>:
ffffffc08020191c: 17 95 00 00  	auipc	a0, 9
ffffffc080201920: 13 05 c5 5c  	addi	a0, a0, 1484
ffffffc080201924: 21 a0	j	0xffffffc08020192c <.Lpcrel_hi66+0x10>
ffffffc080201926: 83 35 cb c8  	ld	a1, -884(s6)
ffffffc08020192a: 32 85	mv	a0, a2
ffffffc08020192c: 8d 46	li	a3, 3
ffffffc08020192e: 23 3c d4 e8  	sd	a3, -360(s0)
ffffffc080201932: 23 30 a4 eb  	sd	s10, -352(s0)
ffffffc080201936: b5 46	li	a3, 13
ffffffc080201938: 23 34 d4 ea  	sd	a3, -344(s0)

ffffffc08020193c <.Lpcrel_hi67>:
ffffffc08020193c: 17 87 00 00  	auipc	a4, 8
ffffffc080201940: 13 07 c7 81  	addi	a4, a4, -2020
ffffffc080201944: 23 3c e4 ea  	sd	a4, -328(s0)
ffffffc080201948: 05 47	li	a4, 1
ffffffc08020194a: 23 30 e4 ec  	sd	a4, -320(s0)
ffffffc08020194e: 23 34 c4 ec  	sd	a2, -312(s0)
ffffffc080201952: 23 38 04 ec  	sd	zero, -304(s0)
ffffffc080201956: 23 3c 04 ec  	sd	zero, -296(s0)
ffffffc08020195a: 23 34 04 e6  	sd	zero, -408(s0)
ffffffc08020195e: 23 38 a4 e7  	sd	s10, -400(s0)
ffffffc080201962: 23 3c d4 e6  	sd	a3, -392(s0)
ffffffc080201966: 23 30 04 e8  	sd	zero, -384(s0)
ffffffc08020196a: 23 34 94 e9  	sd	s9, -376(s0)
ffffffc08020196e: 69 46	li	a2, 26
ffffffc080201970: 23 38 c4 e8  	sd	a2, -368(s0)
ffffffc080201974: 65 46	li	a2, 25
ffffffc080201976: 0a 16	slli	a2, a2, 34
ffffffc080201978: 05 06	addi	a2, a2, 1
ffffffc08020197a: 23 38 c4 ea  	sd	a2, -336(s0)
ffffffc08020197e: 90 71	ld	a2, 32(a1)
ffffffc080201980: 93 05 84 e6  	addi	a1, s0, -408
ffffffc080201984: 02 96	jalr	a2
ffffffc080201986: 23 34 94 e6  	sd	s1, -408(s0)
ffffffc08020198a: 03 85 84 11  	lb	a0, 280(s1)
ffffffc08020198e: 89 45	li	a1, 2
ffffffc080201990: 0f 00 30 02  	fence	r, rw
ffffffc080201994: e3 13 b5 04  	bne	a0, a1, 0xffffffc0802021da <.Lpcrel_hi100+0x22>
ffffffc080201998: 09 45	li	a0, 2
ffffffc08020199a: 73 30 05 10  	csrc	sstatus, a0
ffffffc08020199e: 73 25 00 10  	csrr	a0, sstatus
ffffffc0802019a2: 09 89	andi	a0, a0, 2
ffffffc0802019a4: 01 c5	beqz	a0, 0xffffffc0802019ac <.Lpcrel_hi67+0x70>
ffffffc0802019a6: 09 45	li	a0, 2
ffffffc0802019a8: 73 20 05 10  	csrs	sstatus, a0
ffffffc0802019ac: 05 45	li	a0, 1
ffffffc0802019ae: af a5 ab 44  	amoor.w.aq	a1, a0, (s7)
ffffffc0802019b2: 93 f5 f5 0f  	andi	a1, a1, 255
ffffffc0802019b6: 91 c9	beqz	a1, 0xffffffc0802019ca <.Lpcrel_hi67+0x8e>
ffffffc0802019b8: 83 85 04 00  	lb	a1, 0(s1)
ffffffc0802019bc: ed d9	beqz	a1, 0xffffffc0802019ae <.Lpcrel_hi67+0x72>
ffffffc0802019be: 0f 00 00 01  	fence	w, 0
ffffffc0802019c2: 83 85 04 00  	lb	a1, 0(s1)
ffffffc0802019c6: e5 fd	bnez	a1, 0xffffffc0802019be <.Lpcrel_hi67+0x82>
ffffffc0802019c8: dd b7	j	0xffffffc0802019ae <.Lpcrel_hi67+0x72>
ffffffc0802019ca: c8 78	ld	a0, 176(s1)
ffffffc0802019cc: 08 75	ld	a0, 40(a0)
ffffffc0802019ce: 0f 00 10 03  	fence	rw, w

ffffffc0802019d2 <.Lpcrel_hi68>:
ffffffc0802019d2: 97 e5 ff ff  	auipc	a1, 1048574
ffffffc0802019d6: 13 86 e5 62  	addi	a2, a1, 1582

ffffffc0802019da <.Lpcrel_hi69>:
ffffffc0802019da: 97 75 00 00  	auipc	a1, 7
ffffffc0802019de: 93 85 65 62  	addi	a1, a1, 1574
ffffffc0802019e2: 91 8d	sub	a1, a1, a2
ffffffc0802019e4: 85 81	srli	a1, a1, 1
ffffffc0802019e6: 2e 96	add	a2, a2, a1
ffffffc0802019e8: 93 55 76 42  	srai	a1, a2, 39
ffffffc0802019ec: 85 05	addi	a1, a1, 1
ffffffc0802019ee: 89 46	li	a3, 2
ffffffc0802019f0: 23 80 04 00  	sb	zero, 0(s1)
ffffffc0802019f4: e3 fb d5 1e  	bgeu	a1, a3, 0xffffffc0802023ea <.Lpcrel_hi70>

ffffffc0802019f8 <.Lpcrel_hi72>:
ffffffc0802019f8: 97 75 00 00  	auipc	a1, 7
ffffffc0802019fc: 93 85 85 60  	addi	a1, a1, 1544

ffffffc080201a00 <.Lpcrel_hi73>:
ffffffc080201a00: 17 a7 00 00  	auipc	a4, 10
ffffffc080201a04: 13 07 07 60  	addi	a4, a4, 1536
ffffffc080201a08: 0d 8f	sub	a4, a4, a1
ffffffc080201a0a: 05 83	srli	a4, a4, 1
ffffffc080201a0c: ba 95	add	a1, a1, a4
ffffffc080201a0e: 13 d7 75 42  	srai	a4, a1, 39
ffffffc080201a12: 05 07	addi	a4, a4, 1
ffffffc080201a14: 23 34 c4 e2  	sd	a2, -472(s0)
ffffffc080201a18: e3 77 d7 1e  	bgeu	a4, a3, 0xffffffc080202406 <.Lpcrel_hi74>

ffffffc080201a1c <.Lpcrel_hi76>:
ffffffc080201a1c: 97 a6 00 00  	auipc	a3, 10
ffffffc080201a20: 93 86 46 5e  	addi	a3, a3, 1508

ffffffc080201a24 <.Lpcrel_hi77>:
ffffffc080201a24: 17 c7 00 00  	auipc	a4, 12
ffffffc080201a28: 13 07 c7 5d  	addi	a4, a4, 1500
ffffffc080201a2c: 15 8f	sub	a4, a4, a3
ffffffc080201a2e: 05 83	srli	a4, a4, 1
ffffffc080201a30: ba 96	add	a3, a3, a4
ffffffc080201a32: 13 d7 76 42  	srai	a4, a3, 39
ffffffc080201a36: 05 07	addi	a4, a4, 1
ffffffc080201a38: 89 47	li	a5, 2
ffffffc080201a3a: 23 38 b4 e2  	sd	a1, -464(s0)
ffffffc080201a3e: e3 72 f7 1e  	bgeu	a4, a5, 0xffffffc080202422 <.Lpcrel_hi78>
ffffffc080201a42: 23 38 d4 f0  	sd	a3, -240(s0)
ffffffc080201a46: 83 b5 aa bc  	ld	a1, -1078(s5)
ffffffc080201a4a: 93 16 45 01  	slli	a3, a0, 20
ffffffc080201a4e: 13 b5 55 00  	sltiu	a0, a1, 5
ffffffc080201a52: f1 15	addi	a1, a1, -4
ffffffc080201a54: b3 35 b0 00  	snez	a1, a1
ffffffc080201a58: 7d 15	addi	a0, a0, -1
ffffffc080201a5a: 4d 8d	or	a0, a0, a1
ffffffc080201a5c: 93 db 46 01  	srli	s7, a3, 20
ffffffc080201a60: 19 c5	beqz	a0, 0xffffffc080201a6e <.Lpcrel_hi77+0x4a>
ffffffc080201a62: 13 75 f5 0f  	andi	a0, a0, 255
ffffffc080201a66: 93 05 f0 0f  	li	a1, 255
ffffffc080201a6a: 63 13 b5 10  	bne	a0, a1, 0xffffffc080201b70 <.Lpcrel_hi83+0x5a>
ffffffc080201a6e: 13 05 84 e2  	addi	a0, s0, -472
ffffffc080201a72: 23 3c a4 e2  	sd	a0, -456(s0)
ffffffc080201a76: 23 30 b4 e5  	sd	s11, -448(s0)
ffffffc080201a7a: 13 05 04 e3  	addi	a0, s0, -464
ffffffc080201a7e: 23 34 a4 e4  	sd	a0, -440(s0)
ffffffc080201a82: 23 38 b4 e5  	sd	s11, -432(s0)
ffffffc080201a86: 13 05 04 f1  	addi	a0, s0, -240
ffffffc080201a8a: 23 3c a4 e4  	sd	a0, -424(s0)
ffffffc080201a8e: 23 30 b4 e7  	sd	s11, -416(s0)
ffffffc080201a92: 09 45	li	a0, 2
ffffffc080201a94: 23 34 a4 e6  	sd	a0, -408(s0)
ffffffc080201a98: 23 3c a4 e6  	sd	a0, -392(s0)
ffffffc080201a9c: 23 34 04 e8  	sd	zero, -376(s0)
ffffffc080201aa0: 05 46	li	a2, 1
ffffffc080201aa2: 93 15 26 02  	slli	a1, a2, 34
ffffffc080201aa6: 93 86 05 02  	addi	a3, a1, 32
ffffffc080201aaa: 23 38 d4 e8  	sd	a3, -368(s0)
ffffffc080201aae: 8d 45	li	a1, 3
ffffffc080201ab0: 23 0c b4 e8  	sb	a1, -360(s0)
ffffffc080201ab4: 23 30 a4 ea  	sd	a0, -352(s0)
ffffffc080201ab8: 23 38 a4 ea  	sd	a0, -336(s0)
ffffffc080201abc: 23 30 c4 ec  	sd	a2, -320(s0)
ffffffc080201ac0: 23 34 d4 ec  	sd	a3, -312(s0)
ffffffc080201ac4: 23 08 b4 ec  	sb	a1, -304(s0)
ffffffc080201ac8: 23 3c a4 ec  	sd	a0, -296(s0)
ffffffc080201acc: 23 34 a4 ee  	sd	a0, -280(s0)
ffffffc080201ad0: 23 3c a4 ee  	sd	a0, -264(s0)
ffffffc080201ad4: 23 30 d4 f0  	sd	a3, -256(s0)
ffffffc080201ad8: 23 04 b4 f0  	sb	a1, -248(s0)
ffffffc080201adc: 03 b6 09 00  	ld	a2, 0(s3)
ffffffc080201ae0: 0f 00 30 02  	fence	r, rw
ffffffc080201ae4: 63 0b a6 00  	beq	a2, a0, 0xffffffc080201afa <.Lpcrel_hi82+0xa>

ffffffc080201ae8 <.Lpcrel_hi81>:
ffffffc080201ae8: 17 95 00 00  	auipc	a0, 9
ffffffc080201aec: 13 06 85 35  	addi	a2, a0, 856

ffffffc080201af0 <.Lpcrel_hi82>:
ffffffc080201af0: 17 95 00 00  	auipc	a0, 9
ffffffc080201af4: 13 05 85 3f  	addi	a0, a0, 1016
ffffffc080201af8: 39 a0	j	0xffffffc080201b06 <.Lpcrel_hi80+0x8>
ffffffc080201afa: 03 36 cb c8  	ld	a2, -884(s6)

ffffffc080201afe <.Lpcrel_hi80>:
ffffffc080201afe: 17 95 00 00  	auipc	a0, 9
ffffffc080201b02: 13 05 25 34  	addi	a0, a0, 834
ffffffc080201b06: 91 46	li	a3, 4
ffffffc080201b08: 23 34 d4 f4  	sd	a3, -184(s0)
ffffffc080201b0c: 23 38 a4 f5  	sd	s10, -176(s0)
ffffffc080201b10: b5 46	li	a3, 13
ffffffc080201b12: 23 3c d4 f4  	sd	a3, -168(s0)

ffffffc080201b16 <.Lpcrel_hi83>:
ffffffc080201b16: 17 77 00 00  	auipc	a4, 7
ffffffc080201b1a: 13 07 a7 69  	addi	a4, a4, 1690
ffffffc080201b1e: 23 34 e4 f6  	sd	a4, -152(s0)
ffffffc080201b22: 23 38 b4 f6  	sd	a1, -144(s0)
ffffffc080201b26: 13 07 84 e3  	addi	a4, s0, -456
ffffffc080201b2a: 23 3c e4 f6  	sd	a4, -136(s0)
ffffffc080201b2e: 23 30 b4 f8  	sd	a1, -128(s0)
ffffffc080201b32: 13 07 84 e6  	addi	a4, s0, -408
ffffffc080201b36: 23 34 e4 f8  	sd	a4, -120(s0)
ffffffc080201b3a: 23 38 b4 f8  	sd	a1, -112(s0)
ffffffc080201b3e: 23 3c 04 f0  	sd	zero, -232(s0)
ffffffc080201b42: 23 30 a4 f3  	sd	s10, -224(s0)
ffffffc080201b46: 23 34 d4 f2  	sd	a3, -216(s0)
ffffffc080201b4a: 23 38 04 f2  	sd	zero, -208(s0)
ffffffc080201b4e: 23 3c 94 f3  	sd	s9, -200(s0)
ffffffc080201b52: e9 45	li	a1, 26
ffffffc080201b54: 23 30 b4 f4  	sd	a1, -192(s0)
ffffffc080201b58: 93 05 50 03  	li	a1, 53
ffffffc080201b5c: 86 15	slli	a1, a1, 33
ffffffc080201b5e: 85 05	addi	a1, a1, 1
ffffffc080201b60: 23 30 b4 f6  	sd	a1, -160(s0)
ffffffc080201b64: 10 72	ld	a2, 32(a2)
ffffffc080201b66: 93 05 84 f1  	addi	a1, s0, -232
ffffffc080201b6a: 02 96	jalr	a2
ffffffc080201b6c: 03 36 84 e2  	ld	a2, -472(s0)
ffffffc080201b70: 31 82	srli	a2, a2, 12
ffffffc080201b72: 13 05 84 e6  	addi	a0, s0, -408
ffffffc080201b76: de 85	mv	a1, s7
ffffffc080201b78: 97 40 00 00  	auipc	ra, 4
ffffffc080201b7c: e7 80 60 4a  	jalr	1190(ra)
ffffffc080201b80: 03 35 84 e6  	ld	a0, -408(s0)
ffffffc080201b84: 63 0f 05 6e  	beqz	a0, 0xffffffc080202282 <.Lpcrel_hi84>
ffffffc080201b88: 03 35 04 e7  	ld	a0, -400(s0)
ffffffc080201b8c: 93 75 05 20  	andi	a1, a0, 512
ffffffc080201b90: 63 91 05 70  	bnez	a1, 0xffffffc080202292 <.Lpcrel_hi85>
ffffffc080201b94: 11 89	andi	a0, a0, 4
ffffffc080201b96: 93 55 25 00  	srli	a1, a0, 2
ffffffc080201b9a: 23 0c b4 f0  	sb	a1, -232(s0)
ffffffc080201b9e: 63 12 05 70  	bnez	a0, 0xffffffc0802022a2 <.Lpcrel_hi85+0x10>
ffffffc080201ba2: 03 36 04 e3  	ld	a2, -464(s0)
ffffffc080201ba6: 31 82	srli	a2, a2, 12
ffffffc080201ba8: 13 05 84 e6  	addi	a0, s0, -408
ffffffc080201bac: de 85	mv	a1, s7
ffffffc080201bae: 97 40 00 00  	auipc	ra, 4
ffffffc080201bb2: e7 80 00 47  	jalr	1136(ra)
ffffffc080201bb6: 03 35 84 e6  	ld	a0, -408(s0)
ffffffc080201bba: 63 02 05 70  	beqz	a0, 0xffffffc0802022be <.Lpcrel_hi87>
ffffffc080201bbe: 03 35 04 e7  	ld	a0, -400(s0)
ffffffc080201bc2: 93 75 05 20  	andi	a1, a0, 512
ffffffc080201bc6: 63 94 05 70  	bnez	a1, 0xffffffc0802022ce <.Lpcrel_hi88>
ffffffc080201bca: 11 89	andi	a0, a0, 4
ffffffc080201bcc: 93 55 25 00  	srli	a1, a0, 2
ffffffc080201bd0: 23 0c b4 f0  	sb	a1, -232(s0)
ffffffc080201bd4: 63 15 05 70  	bnez	a0, 0xffffffc0802022de <.Lpcrel_hi88+0x10>
ffffffc080201bd8: 03 36 04 f1  	ld	a2, -240(s0)
ffffffc080201bdc: 31 82	srli	a2, a2, 12
ffffffc080201bde: 13 05 84 e6  	addi	a0, s0, -408
ffffffc080201be2: de 85	mv	a1, s7
ffffffc080201be4: 97 40 00 00  	auipc	ra, 4
ffffffc080201be8: e7 80 a0 43  	jalr	1082(ra)
ffffffc080201bec: 03 35 84 e6  	ld	a0, -408(s0)
ffffffc080201bf0: 63 05 05 70  	beqz	a0, 0xffffffc0802022fa <.Lpcrel_hi90>
ffffffc080201bf4: 03 35 04 e7  	ld	a0, -400(s0)
ffffffc080201bf8: 93 75 05 20  	andi	a1, a0, 512
ffffffc080201bfc: 63 97 05 70  	bnez	a1, 0xffffffc08020230a <.Lpcrel_hi91>
ffffffc080201c00: 21 89	andi	a0, a0, 8
ffffffc080201c02: 93 55 35 00  	srli	a1, a0, 3
ffffffc080201c06: 23 0c b4 f0  	sb	a1, -232(s0)
ffffffc080201c0a: 63 18 05 70  	bnez	a0, 0xffffffc08020231a <.Lpcrel_hi91+0x10>
ffffffc080201c0e: 03 b5 aa bc  	ld	a0, -1078(s5)
ffffffc080201c12: 93 35 45 00  	sltiu	a1, a0, 4
ffffffc080201c16: 75 15	addi	a0, a0, -3
ffffffc080201c18: 33 35 a0 00  	snez	a0, a0
ffffffc080201c1c: fd 15	addi	a1, a1, -1
ffffffc080201c1e: 4d 8d	or	a0, a0, a1
ffffffc080201c20: 19 c5	beqz	a0, 0xffffffc080201c2e <.Lpcrel_hi83+0x118>
ffffffc080201c22: 13 75 f5 0f  	andi	a0, a0, 255
ffffffc080201c26: 93 05 f0 0f  	li	a1, 255
ffffffc080201c2a: 63 17 b5 08  	bne	a0, a1, 0xffffffc080201cb8 <.Lpcrel_hi98+0x4c>
ffffffc080201c2e: 03 b5 09 00  	ld	a0, 0(s3)
ffffffc080201c32: 0f 00 30 02  	fence	r, rw
ffffffc080201c36: 89 45	li	a1, 2

ffffffc080201c38 <.Lpcrel_hi95>:
ffffffc080201c38: 17 96 00 00  	auipc	a2, 9
ffffffc080201c3c: 13 06 86 20  	addi	a2, a2, 520
ffffffc080201c40: 63 0b b5 00  	beq	a0, a1, 0xffffffc080201c56 <.Lpcrel_hi97+0xa>

ffffffc080201c44 <.Lpcrel_hi96>:
ffffffc080201c44: 17 95 00 00  	auipc	a0, 9
ffffffc080201c48: 93 05 c5 1f  	addi	a1, a0, 508

ffffffc080201c4c <.Lpcrel_hi97>:
ffffffc080201c4c: 17 95 00 00  	auipc	a0, 9
ffffffc080201c50: 13 05 c5 29  	addi	a0, a0, 668
ffffffc080201c54: 21 a0	j	0xffffffc080201c5c <.Lpcrel_hi97+0x10>
ffffffc080201c56: 83 35 cb c8  	ld	a1, -884(s6)
ffffffc080201c5a: 32 85	mv	a0, a2
ffffffc080201c5c: 8d 46	li	a3, 3
ffffffc080201c5e: 23 3c d4 e8  	sd	a3, -360(s0)
ffffffc080201c62: 23 30 a4 eb  	sd	s10, -352(s0)
ffffffc080201c66: b5 46	li	a3, 13
ffffffc080201c68: 23 34 d4 ea  	sd	a3, -344(s0)

ffffffc080201c6c <.Lpcrel_hi98>:
ffffffc080201c6c: 17 77 00 00  	auipc	a4, 7
ffffffc080201c70: 13 07 47 62  	addi	a4, a4, 1572
ffffffc080201c74: 23 3c e4 ea  	sd	a4, -328(s0)
ffffffc080201c78: 05 47	li	a4, 1
ffffffc080201c7a: 23 30 e4 ec  	sd	a4, -320(s0)
ffffffc080201c7e: 23 34 c4 ec  	sd	a2, -312(s0)
ffffffc080201c82: 23 38 04 ec  	sd	zero, -304(s0)
ffffffc080201c86: 23 3c 04 ec  	sd	zero, -296(s0)
ffffffc080201c8a: 23 34 04 e6  	sd	zero, -408(s0)
ffffffc080201c8e: 23 38 a4 e7  	sd	s10, -400(s0)
ffffffc080201c92: 23 3c d4 e6  	sd	a3, -392(s0)
ffffffc080201c96: 23 30 04 e8  	sd	zero, -384(s0)
ffffffc080201c9a: 23 34 94 e9  	sd	s9, -376(s0)
ffffffc080201c9e: 69 46	li	a2, 26
ffffffc080201ca0: 23 38 c4 e8  	sd	a2, -368(s0)
ffffffc080201ca4: 13 06 d0 03  	li	a2, 61
ffffffc080201ca8: 06 16	slli	a2, a2, 33
ffffffc080201caa: 05 06	addi	a2, a2, 1
ffffffc080201cac: 23 38 c4 ea  	sd	a2, -336(s0)
ffffffc080201cb0: 90 71	ld	a2, 32(a1)
ffffffc080201cb2: 93 05 84 e6  	addi	a1, s0, -408
ffffffc080201cb6: 02 96	jalr	a2
ffffffc080201cb8: 03 b5 aa bc  	ld	a0, -1078(s5)
ffffffc080201cbc: 93 35 45 00  	sltiu	a1, a0, 4
ffffffc080201cc0: 75 15	addi	a0, a0, -3
ffffffc080201cc2: 33 35 a0 00  	snez	a0, a0
ffffffc080201cc6: fd 15	addi	a1, a1, -1
ffffffc080201cc8: 4d 8d	or	a0, a0, a1

ffffffc080201cca <.Lpcrel_hi93>:
ffffffc080201cca: 97 85 00 00  	auipc	a1, 8
ffffffc080201cce: 93 8d 65 09  	addi	s11, a1, 150

ffffffc080201cd2 <.Lpcrel_hi94>:
ffffffc080201cd2: 97 85 00 00  	auipc	a1, 8
ffffffc080201cd6: 13 8d 45 09  	addi	s10, a1, 148
ffffffc080201cda: 19 c5	beqz	a0, 0xffffffc080201ce8 <.Lpcrel_hi94+0x16>
ffffffc080201cdc: 13 75 f5 0f  	andi	a0, a0, 255
ffffffc080201ce0: 93 05 f0 0f  	li	a1, 255
ffffffc080201ce4: 63 16 b5 08  	bne	a0, a1, 0xffffffc080201d70 <.Lpcrel_hi106+0x4a>
ffffffc080201ce8: 03 b5 09 00  	ld	a0, 0(s3)
ffffffc080201cec: 0f 00 30 02  	fence	r, rw
ffffffc080201cf0: 89 45	li	a1, 2

ffffffc080201cf2 <.Lpcrel_hi103>:
ffffffc080201cf2: 17 96 00 00  	auipc	a2, 9
ffffffc080201cf6: 13 06 e6 14  	addi	a2, a2, 334
ffffffc080201cfa: 63 0b b5 00  	beq	a0, a1, 0xffffffc080201d10 <.Lpcrel_hi105+0xa>

ffffffc080201cfe <.Lpcrel_hi104>:
ffffffc080201cfe: 17 95 00 00  	auipc	a0, 9
ffffffc080201d02: 93 05 25 14  	addi	a1, a0, 322

ffffffc080201d06 <.Lpcrel_hi105>:
ffffffc080201d06: 17 95 00 00  	auipc	a0, 9
ffffffc080201d0a: 13 05 25 1e  	addi	a0, a0, 482
ffffffc080201d0e: 21 a0	j	0xffffffc080201d16 <.Lpcrel_hi105+0x10>
ffffffc080201d10: 83 35 cb c8  	ld	a1, -884(s6)
ffffffc080201d14: 32 85	mv	a0, a2
ffffffc080201d16: 8d 46	li	a3, 3
ffffffc080201d18: 23 3c d4 e8  	sd	a3, -360(s0)
ffffffc080201d1c: 23 30 b4 eb  	sd	s11, -352(s0)
ffffffc080201d20: 99 46	li	a3, 6
ffffffc080201d22: 23 34 d4 ea  	sd	a3, -344(s0)

ffffffc080201d26 <.Lpcrel_hi106>:
ffffffc080201d26: 17 87 00 00  	auipc	a4, 8
ffffffc080201d2a: 13 07 a7 02  	addi	a4, a4, 42
ffffffc080201d2e: 23 3c e4 ea  	sd	a4, -328(s0)
ffffffc080201d32: 05 47	li	a4, 1
ffffffc080201d34: 23 30 e4 ec  	sd	a4, -320(s0)
ffffffc080201d38: 23 34 c4 ec  	sd	a2, -312(s0)
ffffffc080201d3c: 23 38 04 ec  	sd	zero, -304(s0)
ffffffc080201d40: 23 3c 04 ec  	sd	zero, -296(s0)
ffffffc080201d44: 23 34 04 e6  	sd	zero, -408(s0)
ffffffc080201d48: 23 38 b4 e7  	sd	s11, -400(s0)
ffffffc080201d4c: 23 3c d4 e6  	sd	a3, -392(s0)
ffffffc080201d50: 23 30 04 e8  	sd	zero, -384(s0)
ffffffc080201d54: 23 34 a4 e9  	sd	s10, -376(s0)
ffffffc080201d58: 79 46	li	a2, 30
ffffffc080201d5a: 23 38 c4 e8  	sd	a2, -368(s0)
ffffffc080201d5e: 15 46	li	a2, 5
ffffffc080201d60: 06 16	slli	a2, a2, 33
ffffffc080201d62: 05 06	addi	a2, a2, 1
ffffffc080201d64: 23 38 c4 ea  	sd	a2, -336(s0)
ffffffc080201d68: 90 71	ld	a2, 32(a1)
ffffffc080201d6a: 93 05 84 e6  	addi	a1, s0, -408
ffffffc080201d6e: 02 96	jalr	a2
ffffffc080201d70: ca 8b	mv	s7, s2

ffffffc080201d72 <.Lpcrel_hi101>:
ffffffc080201d72: 17 c5 02 02  	auipc	a0, 8236
ffffffc080201d76: 03 45 e5 3b  	lbu	a0, 958(a0)
ffffffc080201d7a: 11 45	li	a0, 4
ffffffc080201d7c: 91 45	li	a1, 4
ffffffc080201d7e: 97 20 00 00  	auipc	ra, 2
ffffffc080201d82: e7 80 00 d8  	jalr	-640(ra)
ffffffc080201d86: 63 08 05 5a  	beqz	a0, 0xffffffc080202336 <.Lpcrel_hi92+0x18>

ffffffc080201d8a <.Lpcrel_hi102>:
ffffffc080201d8a: 97 c5 00 00  	auipc	a1, 12
ffffffc080201d8e: 13 89 65 27  	addi	s2, a1, 630
ffffffc080201d92: b3 35 25 01  	sltu	a1, a0, s2
ffffffc080201d96: 93 c5 f5 ff  	not	a1, a1
ffffffc080201d9a: 03 36 04 e2  	ld	a2, -480(s0)
ffffffc080201d9e: 33 36 c5 00  	sltu	a2, a0, a2
ffffffc080201da2: f1 8d	and	a1, a1, a2
ffffffc080201da4: 15 46	li	a2, 5
ffffffc080201da6: 10 c1	sw	a2, 0(a0)
ffffffc080201da8: 63 8d 05 58  	beqz	a1, 0xffffffc080202342 <.Lpcrel_hi107>
ffffffc080201dac: 89 45	li	a1, 2
ffffffc080201dae: 73 b0 05 10  	csrc	sstatus, a1
ffffffc080201db2: f3 25 00 10  	csrr	a1, sstatus
ffffffc080201db6: 89 89	andi	a1, a1, 2
ffffffc080201db8: 81 c5	beqz	a1, 0xffffffc080201dc0 <.Lpcrel_hi102+0x36>
ffffffc080201dba: 89 45	li	a1, 2
ffffffc080201dbc: 73 a0 05 10  	csrs	sstatus, a1
ffffffc080201dc0: 85 42	li	t0, 1
ffffffc080201dc2: af 25 5c 44  	amoor.w.aq	a1, t0, (s8)
ffffffc080201dc6: 93 f5 f5 0f  	andi	a1, a1, 255
ffffffc080201dca: 91 c9	beqz	a1, 0xffffffc080201dde <.Lpcrel_hi102+0x54>
ffffffc080201dcc: 83 05 0a 00  	lb	a1, 0(s4)
ffffffc080201dd0: ed d9	beqz	a1, 0xffffffc080201dc2 <.Lpcrel_hi102+0x38>
ffffffc080201dd2: 0f 00 00 01  	fence	w, 0
ffffffc080201dd6: 83 05 0a 00  	lb	a1, 0(s4)
ffffffc080201dda: e5 fd	bnez	a1, 0xffffffc080201dd2 <.Lpcrel_hi102+0x48>
ffffffc080201ddc: dd b7	j	0xffffffc080201dc2 <.Lpcrel_hi102+0x38>
ffffffc080201dde: 5a 8c	mv	s8, s6

ffffffc080201de0 <.Lpcrel_hi109>:
ffffffc080201de0: 97 95 00 00  	auipc	a1, 9
ffffffc080201de4: 93 85 05 06  	addi	a1, a1, 96
ffffffc080201de8: 23 3c b4 e0  	sd	a1, -488(s0)

ffffffc080201dec <.Lpcrel_hi110>:
ffffffc080201dec: 97 95 00 00  	auipc	a1, 9
ffffffc080201df0: 03 36 0a 02  	ld	a2, 32(s4)
ffffffc080201df4: 93 85 c5 0f  	addi	a1, a1, 252
ffffffc080201df8: 23 38 b4 e0  	sd	a1, -496(s0)

ffffffc080201dfc <.Lpcrel_hi111>:
ffffffc080201dfc: 97 95 00 00  	auipc	a1, 9
ffffffc080201e00: 93 8c 45 04  	addi	s9, a1, 68
ffffffc080201e04: 10 e1	sd	a2, 0(a0)
ffffffc080201e06: 23 30 aa 02  	sd	a0, 32(s4)
ffffffc080201e0a: 8d 47	li	a5, 3
ffffffc080201e0c: 79 48	li	a6, 30
ffffffc080201e0e: be 86	mv	a3, a5
ffffffc080201e10: b3 98 f2 00  	sll	a7, t0, a5
ffffffc080201e14: 93 95 37 00  	slli	a1, a5, 3
ffffffc080201e18: d2 95	add	a1, a1, s4
ffffffc080201e1a: 93 87 85 00  	addi	a5, a1, 8
ffffffc080201e1e: 33 c7 a8 00  	xor	a4, a7, a0
ffffffc080201e22: aa 85	mv	a1, a0
ffffffc080201e24: be 84	mv	s1, a5
ffffffc080201e26: 85 c9	beqz	a1, 0xffffffc080201e56 <.Lpcrel_hi111+0x5a>
ffffffc080201e28: 26 86	mv	a2, s1
ffffffc080201e2a: ae 84	mv	s1, a1
ffffffc080201e2c: 8c 61	ld	a1, 0(a1)
ffffffc080201e2e: e3 1c 97 fe  	bne	a4, s1, 0xffffffc080201e26 <.Lpcrel_hi111+0x2a>
ffffffc080201e32: 0c e2	sd	a1, 0(a2)
ffffffc080201e34: 8c 63	ld	a1, 0(a5)
ffffffc080201e36: 99 c1	beqz	a1, 0xffffffc080201e3c <.Lpcrel_hi111+0x40>
ffffffc080201e38: 8c 61	ld	a1, 0(a1)
ffffffc080201e3a: 8c e3	sd	a1, 0(a5)
ffffffc080201e3c: 93 87 16 00  	addi	a5, a3, 1
ffffffc080201e40: 93 95 37 00  	slli	a1, a5, 3
ffffffc080201e44: d2 95	add	a1, a1, s4
ffffffc080201e46: 90 65	ld	a2, 8(a1)
ffffffc080201e48: 13 c7 f8 ff  	not	a4, a7
ffffffc080201e4c: 79 8d	and	a0, a0, a4
ffffffc080201e4e: 10 e1	sd	a2, 0(a0)
ffffffc080201e50: 88 e5	sd	a0, 8(a1)
ffffffc080201e52: e3 9e 06 fb  	bne	a3, a6, 0xffffffc080201e0e <.Lpcrel_hi111+0x12>
ffffffc080201e56: 03 35 8a 10  	ld	a0, 264(s4)
ffffffc080201e5a: 03 36 0a 11  	ld	a2, 272(s4)
ffffffc080201e5e: 81 45	li	a1, 0
ffffffc080201e60: 01 4b	li	s6, 0
ffffffc080201e62: 71 15	addi	a0, a0, -4
ffffffc080201e64: 23 34 aa 10  	sd	a0, 264(s4)
ffffffc080201e68: 61 16	addi	a2, a2, -8
ffffffc080201e6a: 23 38 ca 10  	sd	a2, 272(s4)
ffffffc080201e6e: 0f 00 10 03  	fence	rw, w
ffffffc080201e72: 23 00 0a 00  	sb	zero, 0(s4)
ffffffc080201e76: 23 3c 04 f0  	sd	zero, -232(s0)
ffffffc080201e7a: 21 45	li	a0, 8
ffffffc080201e7c: 23 30 a4 f2  	sd	a0, -224(s0)
ffffffc080201e80: 23 34 04 f2  	sd	zero, -216(s0)
ffffffc080201e84: 93 04 40 1f  	li	s1, 500
ffffffc080201e88: 39 a8	j	0xffffffc080201ea6 <.Lpcrel_hi111+0xaa>
ffffffc080201e8a: 93 06 1b 00  	addi	a3, s6, 1
ffffffc080201e8e: 13 96 35 00  	slli	a2, a1, 3
ffffffc080201e92: 33 07 c5 00  	add	a4, a0, a2
ffffffc080201e96: 23 30 67 01  	sd	s6, 0(a4)
ffffffc080201e9a: 85 05	addi	a1, a1, 1
ffffffc080201e9c: 23 34 b4 f2  	sd	a1, -216(s0)
ffffffc080201ea0: 36 8b	mv	s6, a3
ffffffc080201ea2: 63 81 96 02  	beq	a3, s1, 0xffffffc080201ec4 <.Lpcrel_hi111+0xc8>
ffffffc080201ea6: 03 36 84 f1  	ld	a2, -232(s0)
ffffffc080201eaa: e3 90 c5 fe  	bne	a1, a2, 0xffffffc080201e8a <.Lpcrel_hi111+0x8e>
ffffffc080201eae: 13 05 84 f1  	addi	a0, s0, -232
ffffffc080201eb2: 97 40 00 00  	auipc	ra, 4
ffffffc080201eb6: e7 80 e0 35  	jalr	862(ra)
ffffffc080201eba: 83 35 84 f2  	ld	a1, -216(s0)
ffffffc080201ebe: 03 35 04 f2  	ld	a0, -224(s0)
ffffffc080201ec2: e1 b7	j	0xffffffc080201e8a <.Lpcrel_hi111+0x8e>
ffffffc080201ec4: 03 35 04 f2  	ld	a0, -224(s0)
ffffffc080201ec8: 81 45	li	a1, 0
ffffffc080201eca: 21 06	addi	a2, a2, 8
ffffffc080201ecc: 13 07 40 1f  	li	a4, 500
ffffffc080201ed0: aa 86	mv	a3, a0
ffffffc080201ed2: 19 ca	beqz	a2, 0xffffffc080201ee8 <.Lpcrel_hi111+0xec>
ffffffc080201ed4: 23 3c b4 e2  	sd	a1, -456(s0)
ffffffc080201ed8: 9c 62	ld	a5, 0(a3)
ffffffc080201eda: 63 99 f5 32  	bne	a1, a5, 0xffffffc08020220c <.Lpcrel_hi48+0x14>
ffffffc080201ede: 85 05	addi	a1, a1, 1
ffffffc080201ee0: a1 06	addi	a3, a3, 8
ffffffc080201ee2: 61 16	addi	a2, a2, -8
ffffffc080201ee4: e3 97 e5 fe  	bne	a1, a4, 0xffffffc080201ed2 <.Lpcrel_hi111+0xd6>
ffffffc080201ee8: b3 35 25 01  	sltu	a1, a0, s2
ffffffc080201eec: 93 c5 f5 ff  	not	a1, a1
ffffffc080201ef0: 03 36 04 e2  	ld	a2, -480(s0)
ffffffc080201ef4: 33 36 c5 00  	sltu	a2, a0, a2
ffffffc080201ef8: f1 8d	and	a1, a1, a2
ffffffc080201efa: 63 82 05 46  	beqz	a1, 0xffffffc08020235e <.Lpcrel_hi112>
ffffffc080201efe: 03 36 84 f1  	ld	a2, -232(s0)
ffffffc080201f02: 19 c6	beqz	a2, 0xffffffc080201f10 <.Lpcrel_hi111+0x114>
ffffffc080201f04: 0e 06	slli	a2, a2, 3
ffffffc080201f06: a1 45	li	a1, 8
ffffffc080201f08: 97 20 00 00  	auipc	ra, 2
ffffffc080201f0c: e7 80 80 df  	jalr	-520(ra)
ffffffc080201f10: 03 b5 aa bc  	ld	a0, -1078(s5)
ffffffc080201f14: 93 35 45 00  	sltiu	a1, a0, 4
ffffffc080201f18: 75 15	addi	a0, a0, -3
ffffffc080201f1a: 33 35 a0 00  	snez	a0, a0
ffffffc080201f1e: fd 15	addi	a1, a1, -1
ffffffc080201f20: 4d 8d	or	a0, a0, a1
ffffffc080201f22: fd 55	li	a1, -1
ffffffc080201f24: 63 05 b5 00  	beq	a0, a1, 0xffffffc080201f2e <.Lpcrel_hi111+0x132>
ffffffc080201f28: 13 75 f5 0f  	andi	a0, a0, 255
ffffffc080201f2c: 49 e5	bnez	a0, 0xffffffc080201fb6 <.Lpcrel_hi118>
ffffffc080201f2e: 03 b5 09 00  	ld	a0, 0(s3)
ffffffc080201f32: 0f 00 30 02  	fence	r, rw
ffffffc080201f36: 89 45	li	a1, 2

ffffffc080201f38 <.Lpcrel_hi114>:
ffffffc080201f38: 17 96 00 00  	auipc	a2, 9
ffffffc080201f3c: 13 06 86 f0  	addi	a2, a2, -248
ffffffc080201f40: 63 0b b5 00  	beq	a0, a1, 0xffffffc080201f56 <.Lpcrel_hi116+0xa>

ffffffc080201f44 <.Lpcrel_hi115>:
ffffffc080201f44: 17 95 00 00  	auipc	a0, 9
ffffffc080201f48: 93 05 c5 ef  	addi	a1, a0, -260

ffffffc080201f4c <.Lpcrel_hi116>:
ffffffc080201f4c: 17 95 00 00  	auipc	a0, 9
ffffffc080201f50: 13 05 c5 f9  	addi	a0, a0, -100
ffffffc080201f54: 21 a0	j	0xffffffc080201f5c <.Lpcrel_hi116+0x10>
ffffffc080201f56: 83 35 cc c8  	ld	a1, -884(s8)
ffffffc080201f5a: 32 85	mv	a0, a2
ffffffc080201f5c: 8d 46	li	a3, 3
ffffffc080201f5e: 23 3c d4 e8  	sd	a3, -360(s0)
ffffffc080201f62: 23 30 b4 eb  	sd	s11, -352(s0)
ffffffc080201f66: 99 46	li	a3, 6
ffffffc080201f68: 23 34 d4 ea  	sd	a3, -344(s0)

ffffffc080201f6c <.Lpcrel_hi117>:
ffffffc080201f6c: 17 87 00 00  	auipc	a4, 8
ffffffc080201f70: 13 07 c7 ee  	addi	a4, a4, -276
ffffffc080201f74: 23 3c e4 ea  	sd	a4, -328(s0)
ffffffc080201f78: 05 47	li	a4, 1
ffffffc080201f7a: 23 30 e4 ec  	sd	a4, -320(s0)
ffffffc080201f7e: 23 34 c4 ec  	sd	a2, -312(s0)
ffffffc080201f82: 23 38 04 ec  	sd	zero, -304(s0)
ffffffc080201f86: 23 3c 04 ec  	sd	zero, -296(s0)
ffffffc080201f8a: 23 34 04 e6  	sd	zero, -408(s0)
ffffffc080201f8e: 23 38 b4 e7  	sd	s11, -400(s0)
ffffffc080201f92: 23 3c d4 e6  	sd	a3, -392(s0)
ffffffc080201f96: 23 30 04 e8  	sd	zero, -384(s0)
ffffffc080201f9a: 23 34 a4 e9  	sd	s10, -376(s0)
ffffffc080201f9e: 79 46	li	a2, 30
ffffffc080201fa0: 23 38 c4 e8  	sd	a2, -368(s0)
ffffffc080201fa4: 7d 46	li	a2, 31
ffffffc080201fa6: 02 16	slli	a2, a2, 32
ffffffc080201fa8: 05 06	addi	a2, a2, 1
ffffffc080201faa: 23 38 c4 ea  	sd	a2, -336(s0)
ffffffc080201fae: 90 71	ld	a2, 32(a1)
ffffffc080201fb0: 93 05 84 e6  	addi	a1, s0, -408
ffffffc080201fb4: 02 96	jalr	a2

ffffffc080201fb6 <.Lpcrel_hi118>:
ffffffc080201fb6: 17 75 00 00  	auipc	a0, 7
ffffffc080201fba: 13 05 a5 4f  	addi	a0, a0, 1274
ffffffc080201fbe: 23 3c a4 f0  	sd	a0, -232(s0)

ffffffc080201fc2 <.Lpcrel_hi119>:
ffffffc080201fc2: 17 15 00 00  	auipc	a0, 1
ffffffc080201fc6: 13 05 85 ef  	addi	a0, a0, -264
ffffffc080201fca: 23 30 a4 f2  	sd	a0, -224(s0)

ffffffc080201fce <.Lpcrel_hi120>:
ffffffc080201fce: 17 75 00 00  	auipc	a0, 7
ffffffc080201fd2: 13 05 a5 37  	addi	a0, a0, 890
ffffffc080201fd6: 23 34 a4 e6  	sd	a0, -408(s0)
ffffffc080201fda: 09 45	li	a0, 2
ffffffc080201fdc: 23 38 a4 e6  	sd	a0, -400(s0)
ffffffc080201fe0: 23 34 04 e8  	sd	zero, -376(s0)
ffffffc080201fe4: 13 05 84 f1  	addi	a0, s0, -232
ffffffc080201fe8: 23 3c a4 e6  	sd	a0, -392(s0)
ffffffc080201fec: 85 44	li	s1, 1
ffffffc080201fee: 23 30 94 e8  	sd	s1, -384(s0)

ffffffc080201ff2 <.Lpcrel_hi121>:
ffffffc080201ff2: 17 85 00 00  	auipc	a0, 8
ffffffc080201ff6: 93 05 65 ea  	addi	a1, a0, -346
ffffffc080201ffa: 13 05 04 f1  	addi	a0, s0, -240
ffffffc080201ffe: 13 06 84 e6  	addi	a2, s0, -408
ffffffc080202002: 97 00 00 00  	auipc	ra, 0
ffffffc080202006: e7 80 e0 5a  	jalr	1454(ra)
ffffffc08020200a: 63 18 05 36  	bnez	a0, 0xffffffc08020237a <.Lpcrel_hi122>

ffffffc08020200e <.Lpcrel_hi124>:
ffffffc08020200e: 17 75 00 00  	auipc	a0, 7
ffffffc080202012: 13 05 a5 4d  	addi	a0, a0, 1242
ffffffc080202016: 23 34 a4 e6  	sd	a0, -408(s0)
ffffffc08020201a: 23 38 94 e6  	sd	s1, -400(s0)
ffffffc08020201e: 23 34 04 e8  	sd	zero, -376(s0)
ffffffc080202022: 23 3c 94 e7  	sd	s9, -392(s0)
ffffffc080202026: 23 30 04 e8  	sd	zero, -384(s0)

ffffffc08020202a <.Lpcrel_hi125>:
ffffffc08020202a: 17 85 00 00  	auipc	a0, 8
ffffffc08020202e: 93 05 e5 e6  	addi	a1, a0, -402
ffffffc080202032: 13 05 04 f1  	addi	a0, s0, -240
ffffffc080202036: 13 06 84 e6  	addi	a2, s0, -408
ffffffc08020203a: 97 00 00 00  	auipc	ra, 0
ffffffc08020203e: e7 80 60 57  	jalr	1398(ra)
ffffffc080202042: 63 1a 05 34  	bnez	a0, 0xffffffc080202396 <.Lpcrel_hi126>
ffffffc080202046: 12 85	mv	a0, tp
ffffffc080202048: 23 3c a4 e2  	sd	a0, -456(s0)
ffffffc08020204c: 13 05 84 e3  	addi	a0, s0, -456
ffffffc080202050: 23 3c a4 f0  	sd	a0, -232(s0)

ffffffc080202054 <.Lpcrel_hi128>:
ffffffc080202054: 17 15 00 00  	auipc	a0, 1
ffffffc080202058: 13 05 65 04  	addi	a0, a0, 70
ffffffc08020205c: 23 30 a4 f2  	sd	a0, -224(s0)

ffffffc080202060 <.Lpcrel_hi129>:
ffffffc080202060: 17 75 00 00  	auipc	a0, 7
ffffffc080202064: 13 05 05 4c  	addi	a0, a0, 1216
ffffffc080202068: 23 34 a4 e6  	sd	a0, -408(s0)
ffffffc08020206c: 09 45	li	a0, 2
ffffffc08020206e: 23 38 a4 e6  	sd	a0, -400(s0)
ffffffc080202072: 23 34 04 e8  	sd	zero, -376(s0)
ffffffc080202076: 13 05 84 f1  	addi	a0, s0, -232
ffffffc08020207a: 23 3c a4 e6  	sd	a0, -392(s0)
ffffffc08020207e: 05 45	li	a0, 1
ffffffc080202080: 23 30 a4 e8  	sd	a0, -384(s0)

ffffffc080202084 <.Lpcrel_hi130>:
ffffffc080202084: 17 85 00 00  	auipc	a0, 8
ffffffc080202088: 93 05 45 e1  	addi	a1, a0, -492
ffffffc08020208c: 13 05 04 f1  	addi	a0, s0, -240
ffffffc080202090: 13 06 84 e6  	addi	a2, s0, -408
ffffffc080202094: 97 00 00 00  	auipc	ra, 0
ffffffc080202098: e7 80 c0 51  	jalr	1308(ra)
ffffffc08020209c: 63 1b 05 30  	bnez	a0, 0xffffffc0802023b2 <.Lpcrel_hi131>
ffffffc0802020a0: 73 25 10 c0  	rdtime	a0
ffffffc0802020a4: fd 65	lui	a1, 31
ffffffc0802020a6: 9b 85 85 84  	addiw	a1, a1, -1976
ffffffc0802020aa: 2e 95	add	a0, a0, a1
ffffffc0802020ac: 81 45	li	a1, 0
ffffffc0802020ae: 01 46	li	a2, 0
ffffffc0802020b0: 81 48	li	a7, 0
ffffffc0802020b2: 73 00 00 00  	ecall
ffffffc0802020b6: 03 b5 aa bc  	ld	a0, -1078(s5)
ffffffc0802020ba: 93 35 45 00  	sltiu	a1, a0, 4
ffffffc0802020be: 75 15	addi	a0, a0, -3
ffffffc0802020c0: 33 35 a0 00  	snez	a0, a0
ffffffc0802020c4: fd 15	addi	a1, a1, -1
ffffffc0802020c6: 4d 8d	or	a0, a0, a1
ffffffc0802020c8: 19 c5	beqz	a0, 0xffffffc0802020d6 <.Lpcrel_hi130+0x52>
ffffffc0802020ca: 13 75 f5 0f  	andi	a0, a0, 255
ffffffc0802020ce: 93 05 f0 0f  	li	a1, 255
ffffffc0802020d2: 63 16 b5 08  	bne	a0, a1, 0xffffffc08020215e <.Lpcrel_hi135+0x24>
ffffffc0802020d6: 03 b5 09 00  	ld	a0, 0(s3)
ffffffc0802020da: 89 45	li	a1, 2
ffffffc0802020dc: 0f 00 30 02  	fence	r, rw
ffffffc0802020e0: 63 07 b5 00  	beq	a0, a1, 0xffffffc0802020ee <.Lpcrel_hi130+0x6a>
ffffffc0802020e4: 83 36 84 e1  	ld	a3, -488(s0)
ffffffc0802020e8: 03 35 04 e1  	ld	a0, -496(s0)
ffffffc0802020ec: 21 a0	j	0xffffffc0802020f4 <.Lpcrel_hi130+0x70>
ffffffc0802020ee: 83 36 cc c8  	ld	a3, -884(s8)
ffffffc0802020f2: 66 85	mv	a0, s9
ffffffc0802020f4: 8d 45	li	a1, 3
ffffffc0802020f6: 23 3c b4 e8  	sd	a1, -360(s0)

ffffffc0802020fa <.Lpcrel_hi133>:
ffffffc0802020fa: 97 75 00 00  	auipc	a1, 7
ffffffc0802020fe: 13 87 65 46  	addi	a4, a1, 1126
ffffffc080202102: 23 30 e4 ea  	sd	a4, -352(s0)
ffffffc080202106: a1 45	li	a1, 8
ffffffc080202108: 23 34 b4 ea  	sd	a1, -344(s0)

ffffffc08020210c <.Lpcrel_hi134>:
ffffffc08020210c: 17 76 00 00  	auipc	a2, 7
ffffffc080202110: 13 06 c6 43  	addi	a2, a2, 1084
ffffffc080202114: 23 3c c4 ea  	sd	a2, -328(s0)
ffffffc080202118: 05 46	li	a2, 1
ffffffc08020211a: 23 30 c4 ec  	sd	a2, -320(s0)
ffffffc08020211e: 23 34 94 ed  	sd	s9, -312(s0)
ffffffc080202122: 23 38 04 ec  	sd	zero, -304(s0)
ffffffc080202126: 23 3c 04 ec  	sd	zero, -296(s0)
ffffffc08020212a: 23 34 04 e6  	sd	zero, -408(s0)
ffffffc08020212e: 23 38 e4 e6  	sd	a4, -400(s0)
ffffffc080202132: 23 3c b4 e6  	sd	a1, -392(s0)
ffffffc080202136: 23 30 04 e8  	sd	zero, -384(s0)

ffffffc08020213a <.Lpcrel_hi135>:
ffffffc08020213a: 97 75 00 00  	auipc	a1, 7
ffffffc08020213e: 93 85 e5 42  	addi	a1, a1, 1070
ffffffc080202142: 23 34 b4 e8  	sd	a1, -376(s0)
ffffffc080202146: ed 45	li	a1, 27
ffffffc080202148: 23 38 b4 e8  	sd	a1, -368(s0)
ffffffc08020214c: 95 45	li	a1, 5
ffffffc08020214e: 92 15	slli	a1, a1, 36
ffffffc080202150: 85 05	addi	a1, a1, 1
ffffffc080202152: 23 38 b4 ea  	sd	a1, -336(s0)
ffffffc080202156: 90 72	ld	a2, 32(a3)
ffffffc080202158: 93 05 84 e6  	addi	a1, s0, -408
ffffffc08020215c: 02 96	jalr	a2
ffffffc08020215e: 23 34 74 e7  	sd	s7, -408(s0)
ffffffc080202162: 03 85 8b 00  	lb	a0, 8(s7)
ffffffc080202166: 89 45	li	a1, 2
ffffffc080202168: 0f 00 30 02  	fence	r, rw
ffffffc08020216c: 63 1f b5 06  	bne	a0, a1, 0xffffffc0802021ea <.Lpcrel_hi100+0x32>
ffffffc080202170: 05 45	li	a0, 1
ffffffc080202172: a3 84 ab 00  	sb	a0, 9(s7)
ffffffc080202176: be 70	ld	ra, 488(sp)
ffffffc080202178: 1e 74	ld	s0, 480(sp)
ffffffc08020217a: fe 64	ld	s1, 472(sp)
ffffffc08020217c: 5e 69	ld	s2, 464(sp)
ffffffc08020217e: be 69	ld	s3, 456(sp)
ffffffc080202180: 1e 6a	ld	s4, 448(sp)
ffffffc080202182: fa 7a	ld	s5, 440(sp)
ffffffc080202184: 5a 7b	ld	s6, 432(sp)
ffffffc080202186: ba 7b	ld	s7, 424(sp)
ffffffc080202188: 1a 7c	ld	s8, 416(sp)
ffffffc08020218a: fa 6c	ld	s9, 408(sp)
ffffffc08020218c: 5a 6d	ld	s10, 400(sp)
ffffffc08020218e: ba 6d	ld	s11, 392(sp)
ffffffc080202190: 7d 61	addi	sp, sp, 496
ffffffc080202192: 82 80	ret
ffffffc080202194: 13 05 84 e6  	addi	a0, s0, -408
ffffffc080202198: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc08020219c: e7 80 e0 08  	jalr	142(ra)
ffffffc0802021a0: 0f 00 30 03  	fence	rw, rw
ffffffc0802021a4: 03 05 99 00  	lb	a0, 9(s2)
ffffffc0802021a8: 0f 00 30 02  	fence	r, rw
ffffffc0802021ac: 63 0d 05 b4  	beqz	a0, 0xffffffc080201506 <.Lpcrel_hi34>

ffffffc0802021b0 <.Lpcrel_hi99>:
ffffffc0802021b0: 17 75 00 00  	auipc	a0, 7
ffffffc0802021b4: 13 05 35 3d  	addi	a0, a0, 979

ffffffc0802021b8 <.Lpcrel_hi100>:
ffffffc0802021b8: 97 75 00 00  	auipc	a1, 7
ffffffc0802021bc: 13 86 05 3e  	addi	a2, a1, 992
ffffffc0802021c0: cd 45	li	a1, 19
ffffffc0802021c2: 97 10 00 00  	auipc	ra, 1
ffffffc0802021c6: e7 80 e0 f2  	jalr	-210(ra)
ffffffc0802021ca: 13 05 84 e6  	addi	a0, s0, -408
ffffffc0802021ce: 97 40 00 00  	auipc	ra, 4
ffffffc0802021d2: e7 80 20 2f  	jalr	754(ra)
ffffffc0802021d6: 6f f0 af ea  	j	0xffffffc080201880 <.Lpcrel_hi61+0x1a>
ffffffc0802021da: 13 05 84 e6  	addi	a0, s0, -408
ffffffc0802021de: 97 40 00 00  	auipc	ra, 4
ffffffc0802021e2: e7 80 20 2e  	jalr	738(ra)
ffffffc0802021e6: 6f f0 2f fb  	j	0xffffffc080201998 <.Lpcrel_hi67+0x5c>
ffffffc0802021ea: 13 05 84 e6  	addi	a0, s0, -408
ffffffc0802021ee: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc0802021f2: e7 80 80 03  	jalr	56(ra)
ffffffc0802021f6: ad bf	j	0xffffffc080202170 <.Lpcrel_hi135+0x36>

ffffffc0802021f8 <.Lpcrel_hi48>:
ffffffc0802021f8: 97 85 00 00  	auipc	a1, 8
ffffffc0802021fc: 13 86 05 a8  	addi	a2, a1, -1408
ffffffc080202200: 93 05 00 02  	li	a1, 32
ffffffc080202204: 97 10 00 00  	auipc	ra, 1
ffffffc080202208: e7 80 c0 f2  	jalr	-212(ra)
ffffffc08020220c: 23 34 04 e6  	sd	zero, -408(s0)
ffffffc080202210: 93 05 84 e3  	addi	a1, s0, -456
ffffffc080202214: 13 06 84 e6  	addi	a2, s0, -408
ffffffc080202218: 36 85	mv	a0, a3
ffffffc08020221a: 97 20 00 00  	auipc	ra, 2
ffffffc08020221e: e7 80 60 cb  	jalr	-842(ra)
ffffffc080202222: 63 95 a5 02  	bne	a1, a0, 0xffffffc08020224c <.Lpcrel_hi37>
ffffffc080202226: 0f 00 30 03  	fence	rw, rw
ffffffc08020222a: 83 b5 09 00  	ld	a1, 0(s3)
ffffffc08020222e: 05 45	li	a0, 1
ffffffc080202230: 0f 00 30 02  	fence	r, rw
ffffffc080202234: 63 9c a5 00  	bne	a1, a0, 0xffffffc08020224c <.Lpcrel_hi37>
ffffffc080202238: 0f 00 00 01  	fence	w, 0
ffffffc08020223c: 0f 00 30 03  	fence	rw, rw
ffffffc080202240: 83 b5 09 00  	ld	a1, 0(s3)
ffffffc080202244: 0f 00 30 02  	fence	r, rw
ffffffc080202248: e3 88 a5 fe  	beq	a1, a0, 0xffffffc080202238 <.Lpcrel_hi48+0x40>

ffffffc08020224c <.Lpcrel_hi37>:
ffffffc08020224c: 17 85 00 00  	auipc	a0, 8
ffffffc080202250: 93 05 45 e2  	addi	a1, a0, -476

ffffffc080202254 <.Lpcrel_hi38>:
ffffffc080202254: 17 85 00 00  	auipc	a0, 8
ffffffc080202258: 13 06 c5 e3  	addi	a2, a0, -452
ffffffc08020225c: 13 05 04 f1  	addi	a0, s0, -240
ffffffc080202260: 97 10 00 00  	auipc	ra, 1
ffffffc080202264: e7 80 a0 1d  	jalr	474(ra)

ffffffc080202268 <.Lpcrel_hi46>:
ffffffc080202268: 17 85 00 00  	auipc	a0, 8
ffffffc08020226c: 13 05 05 98  	addi	a0, a0, -1664

ffffffc080202270 <.Lpcrel_hi47>:
ffffffc080202270: 97 85 00 00  	auipc	a1, 8
ffffffc080202274: 13 86 05 9f  	addi	a2, a1, -1552
ffffffc080202278: f9 45	li	a1, 30
ffffffc08020227a: 97 10 00 00  	auipc	ra, 1
ffffffc08020227e: e7 80 60 e7  	jalr	-394(ra)

ffffffc080202282 <.Lpcrel_hi84>:
ffffffc080202282: 17 75 00 00  	auipc	a0, 7
ffffffc080202286: 13 05 e5 f5  	addi	a0, a0, -162
ffffffc08020228a: 97 20 00 00  	auipc	ra, 2
ffffffc08020228e: e7 80 20 80  	jalr	-2046(ra)

ffffffc080202292 <.Lpcrel_hi85>:
ffffffc080202292: 17 85 00 00  	auipc	a0, 8
ffffffc080202296: 13 05 65 56  	addi	a0, a0, 1382
ffffffc08020229a: 97 10 00 00  	auipc	ra, 1
ffffffc08020229e: e7 80 20 7f  	jalr	2034(ra)
ffffffc0802022a2: 23 34 04 e6  	sd	zero, -408(s0)

ffffffc0802022a6 <.Lpcrel_hi86>:
ffffffc0802022a6: 17 75 00 00  	auipc	a0, 7
ffffffc0802022aa: 13 06 a5 f5  	addi	a2, a0, -166
ffffffc0802022ae: 13 05 84 f1  	addi	a0, s0, -232
ffffffc0802022b2: 93 05 84 e6  	addi	a1, s0, -408
ffffffc0802022b6: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc0802022ba: e7 80 a0 f3  	jalr	-198(ra)

ffffffc0802022be <.Lpcrel_hi87>:
ffffffc0802022be: 17 75 00 00  	auipc	a0, 7
ffffffc0802022c2: 13 05 a5 f5  	addi	a0, a0, -166
ffffffc0802022c6: 97 10 00 00  	auipc	ra, 1
ffffffc0802022ca: e7 80 60 7c  	jalr	1990(ra)

ffffffc0802022ce <.Lpcrel_hi88>:
ffffffc0802022ce: 17 85 00 00  	auipc	a0, 8
ffffffc0802022d2: 13 05 a5 52  	addi	a0, a0, 1322
ffffffc0802022d6: 97 10 00 00  	auipc	ra, 1
ffffffc0802022da: e7 80 60 7b  	jalr	1974(ra)
ffffffc0802022de: 23 34 04 e6  	sd	zero, -408(s0)

ffffffc0802022e2 <.Lpcrel_hi89>:
ffffffc0802022e2: 17 75 00 00  	auipc	a0, 7
ffffffc0802022e6: 13 06 e5 f4  	addi	a2, a0, -178
ffffffc0802022ea: 13 05 84 f1  	addi	a0, s0, -232
ffffffc0802022ee: 93 05 84 e6  	addi	a1, s0, -408
ffffffc0802022f2: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc0802022f6: e7 80 e0 ef  	jalr	-258(ra)

ffffffc0802022fa <.Lpcrel_hi90>:
ffffffc0802022fa: 17 75 00 00  	auipc	a0, 7
ffffffc0802022fe: 13 05 e5 f4  	addi	a0, a0, -178
ffffffc080202302: 97 10 00 00  	auipc	ra, 1
ffffffc080202306: e7 80 a0 78  	jalr	1930(ra)

ffffffc08020230a <.Lpcrel_hi91>:
ffffffc08020230a: 17 85 00 00  	auipc	a0, 8
ffffffc08020230e: 13 05 e5 4e  	addi	a0, a0, 1262
ffffffc080202312: 97 10 00 00  	auipc	ra, 1
ffffffc080202316: e7 80 a0 77  	jalr	1914(ra)
ffffffc08020231a: 23 34 04 e6  	sd	zero, -408(s0)

ffffffc08020231e <.Lpcrel_hi92>:
ffffffc08020231e: 17 75 00 00  	auipc	a0, 7
ffffffc080202322: 13 06 25 f4  	addi	a2, a0, -190
ffffffc080202326: 13 05 84 f1  	addi	a0, s0, -232
ffffffc08020232a: 93 05 84 e6  	addi	a1, s0, -408
ffffffc08020232e: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080202332: e7 80 20 ec  	jalr	-318(ra)
ffffffc080202336: 11 45	li	a0, 4
ffffffc080202338: 91 45	li	a1, 4
ffffffc08020233a: 97 00 00 00  	auipc	ra, 0
ffffffc08020233e: e7 80 40 1a  	jalr	420(ra)

ffffffc080202342 <.Lpcrel_hi107>:
ffffffc080202342: 17 85 00 00  	auipc	a0, 8
ffffffc080202346: 13 05 25 a4  	addi	a0, a0, -1470

ffffffc08020234a <.Lpcrel_hi108>:
ffffffc08020234a: 97 85 00 00  	auipc	a1, 8
ffffffc08020234e: 13 86 65 a8  	addi	a2, a1, -1402
ffffffc080202352: 93 05 80 04  	li	a1, 72
ffffffc080202356: 97 10 00 00  	auipc	ra, 1
ffffffc08020235a: e7 80 a0 d9  	jalr	-614(ra)

ffffffc08020235e <.Lpcrel_hi112>:
ffffffc08020235e: 17 85 00 00  	auipc	a0, 8
ffffffc080202362: 13 05 a5 a8  	addi	a0, a0, -1398

ffffffc080202366 <.Lpcrel_hi113>:
ffffffc080202366: 97 85 00 00  	auipc	a1, 8
ffffffc08020236a: 13 86 25 ac  	addi	a2, a1, -1342
ffffffc08020236e: 93 05 c0 03  	li	a1, 60
ffffffc080202372: 97 10 00 00  	auipc	ra, 1
ffffffc080202376: e7 80 e0 d7  	jalr	-642(ra)

ffffffc08020237a <.Lpcrel_hi122>:
ffffffc08020237a: 17 85 00 00  	auipc	a0, 8
ffffffc08020237e: 93 05 e5 b7  	addi	a1, a0, -1154

ffffffc080202382 <.Lpcrel_hi123>:
ffffffc080202382: 17 85 00 00  	auipc	a0, 8
ffffffc080202386: 13 06 65 b9  	addi	a2, a0, -1130
ffffffc08020238a: 13 05 04 f1  	addi	a0, s0, -240
ffffffc08020238e: 97 10 00 00  	auipc	ra, 1
ffffffc080202392: e7 80 c0 0a  	jalr	172(ra)

ffffffc080202396 <.Lpcrel_hi126>:
ffffffc080202396: 17 85 00 00  	auipc	a0, 8
ffffffc08020239a: 93 05 25 b6  	addi	a1, a0, -1182

ffffffc08020239e <.Lpcrel_hi127>:
ffffffc08020239e: 17 85 00 00  	auipc	a0, 8
ffffffc0802023a2: 13 06 a5 b7  	addi	a2, a0, -1158
ffffffc0802023a6: 13 05 04 f1  	addi	a0, s0, -240
ffffffc0802023aa: 97 10 00 00  	auipc	ra, 1
ffffffc0802023ae: e7 80 00 09  	jalr	144(ra)

ffffffc0802023b2 <.Lpcrel_hi131>:
ffffffc0802023b2: 17 85 00 00  	auipc	a0, 8
ffffffc0802023b6: 93 05 65 b4  	addi	a1, a0, -1210

ffffffc0802023ba <.Lpcrel_hi132>:
ffffffc0802023ba: 17 85 00 00  	auipc	a0, 8
ffffffc0802023be: 13 06 e5 b5  	addi	a2, a0, -1186
ffffffc0802023c2: 13 05 04 f1  	addi	a0, s0, -240
ffffffc0802023c6: 97 10 00 00  	auipc	ra, 1
ffffffc0802023ca: e7 80 40 07  	jalr	116(ra)

ffffffc0802023ce <.Lpcrel_hi51>:
ffffffc0802023ce: 17 85 00 00  	auipc	a0, 8
ffffffc0802023d2: 13 05 55 4a  	addi	a0, a0, 1189

ffffffc0802023d6 <.Lpcrel_hi52>:
ffffffc0802023d6: 97 85 00 00  	auipc	a1, 8
ffffffc0802023da: 13 86 a5 4c  	addi	a2, a1, 1226
ffffffc0802023de: 93 05 70 02  	li	a1, 39
ffffffc0802023e2: 97 10 00 00  	auipc	ra, 1
ffffffc0802023e6: e7 80 e0 d0  	jalr	-754(ra)

ffffffc0802023ea <.Lpcrel_hi70>:
ffffffc0802023ea: 17 85 00 00  	auipc	a0, 8
ffffffc0802023ee: 13 05 95 48  	addi	a0, a0, 1161

ffffffc0802023f2 <.Lpcrel_hi71>:
ffffffc0802023f2: 97 85 00 00  	auipc	a1, 8
ffffffc0802023f6: 13 86 e5 4a  	addi	a2, a1, 1198
ffffffc0802023fa: 93 05 70 02  	li	a1, 39
ffffffc0802023fe: 97 10 00 00  	auipc	ra, 1
ffffffc080202402: e7 80 20 cf  	jalr	-782(ra)

ffffffc080202406 <.Lpcrel_hi74>:
ffffffc080202406: 17 85 00 00  	auipc	a0, 8
ffffffc08020240a: 13 05 d5 46  	addi	a0, a0, 1133

ffffffc08020240e <.Lpcrel_hi75>:
ffffffc08020240e: 97 85 00 00  	auipc	a1, 8
ffffffc080202412: 13 86 25 49  	addi	a2, a1, 1170
ffffffc080202416: 93 05 70 02  	li	a1, 39
ffffffc08020241a: 97 10 00 00  	auipc	ra, 1
ffffffc08020241e: e7 80 60 cd  	jalr	-810(ra)

ffffffc080202422 <.Lpcrel_hi78>:
ffffffc080202422: 17 85 00 00  	auipc	a0, 8
ffffffc080202426: 13 05 15 45  	addi	a0, a0, 1105

ffffffc08020242a <.Lpcrel_hi79>:
ffffffc08020242a: 97 85 00 00  	auipc	a1, 8
ffffffc08020242e: 13 86 65 47  	addi	a2, a1, 1142
ffffffc080202432: 93 05 70 02  	li	a1, 39
ffffffc080202436: 97 10 00 00  	auipc	ra, 1
ffffffc08020243a: e7 80 a0 cb  	jalr	-838(ra)

ffffffc08020243e <pantheon::handle_alloc_error::h356be54f5fb8ee42>:
ffffffc08020243e: 35 71	addi	sp, sp, -160
ffffffc080202440: 06 ed	sd	ra, 152(sp)
ffffffc080202442: 22 e9	sd	s0, 144(sp)
ffffffc080202444: 00 11	addi	s0, sp, 160
ffffffc080202446: 23 34 a4 f6  	sd	a0, -152(s0)
ffffffc08020244a: 23 38 b4 f6  	sd	a1, -144(s0)
ffffffc08020244e: 13 05 84 f6  	addi	a0, s0, -152
ffffffc080202452: 23 34 a4 fa  	sd	a0, -88(s0)

ffffffc080202456 <.Lpcrel_hi136>:
ffffffc080202456: 17 f5 ff ff  	auipc	a0, 1048575
ffffffc08020245a: 13 05 c5 eb  	addi	a0, a0, -324
ffffffc08020245e: 23 38 a4 fa  	sd	a0, -80(s0)
ffffffc080202462: 09 45	li	a0, 2
ffffffc080202464: 23 3c a4 fa  	sd	a0, -72(s0)
ffffffc080202468: 23 34 a4 fc  	sd	a0, -56(s0)
ffffffc08020246c: 23 3c 04 fc  	sd	zero, -40(s0)
ffffffc080202470: 15 45	li	a0, 5
ffffffc080202472: 0a 15	slli	a0, a0, 34
ffffffc080202474: 13 05 05 02  	addi	a0, a0, 32
ffffffc080202478: 23 30 a4 fe  	sd	a0, -32(s0)
ffffffc08020247c: 0d 45	li	a0, 3
ffffffc08020247e: 23 04 a4 fe  	sb	a0, -24(s0)

ffffffc080202482 <.Lpcrel_hi137>:
ffffffc080202482: 17 75 00 00  	auipc	a0, 7
ffffffc080202486: 13 05 e5 20  	addi	a0, a0, 526
ffffffc08020248a: 23 3c a4 f6  	sd	a0, -136(s0)
ffffffc08020248e: 05 45	li	a0, 1
ffffffc080202490: 23 30 a4 f8  	sd	a0, -128(s0)
ffffffc080202494: 93 05 84 fb  	addi	a1, s0, -72
ffffffc080202498: 23 3c b4 f8  	sd	a1, -104(s0)
ffffffc08020249c: 23 30 a4 fa  	sd	a0, -96(s0)
ffffffc0802024a0: 93 05 84 fa  	addi	a1, s0, -88
ffffffc0802024a4: 23 34 b4 f8  	sd	a1, -120(s0)
ffffffc0802024a8: 23 38 a4 f8  	sd	a0, -112(s0)

ffffffc0802024ac <.Lpcrel_hi138>:
ffffffc0802024ac: 17 75 00 00  	auipc	a0, 7
ffffffc0802024b0: 93 05 45 1f  	addi	a1, a0, 500
ffffffc0802024b4: 13 05 84 f7  	addi	a0, s0, -136
ffffffc0802024b8: 97 10 00 00  	auipc	ra, 1
ffffffc0802024bc: e7 80 e0 bf  	jalr	-1026(ra)

ffffffc0802024c0 <__rg_oom>:
ffffffc0802024c0: 41 11	addi	sp, sp, -16
ffffffc0802024c2: 06 e4	sd	ra, 8(sp)
ffffffc0802024c4: 22 e0	sd	s0, 0(sp)
ffffffc0802024c6: 00 08	addi	s0, sp, 16
ffffffc0802024c8: 2a 86	mv	a2, a0
ffffffc0802024ca: 2e 85	mv	a0, a1
ffffffc0802024cc: b2 85	mv	a1, a2
ffffffc0802024ce: 97 00 00 00  	auipc	ra, 0
ffffffc0802024d2: e7 80 00 f7  	jalr	-144(ra)

ffffffc0802024d6 <__rust_alloc_error_handler>:
ffffffc0802024d6: 97 00 00 00  	auipc	ra, 0
ffffffc0802024da: e7 80 a0 fe  	jalr	-22(ra)

ffffffc0802024de <alloc::alloc::handle_alloc_error::hcdefed3c14585751>:
ffffffc0802024de: 41 11	addi	sp, sp, -16
ffffffc0802024e0: 06 e4	sd	ra, 8(sp)
ffffffc0802024e2: 22 e0	sd	s0, 0(sp)
ffffffc0802024e4: 00 08	addi	s0, sp, 16
ffffffc0802024e6: 2a 86	mv	a2, a0
ffffffc0802024e8: 2e 85	mv	a0, a1
ffffffc0802024ea: b2 85	mv	a1, a2
ffffffc0802024ec: 97 00 00 00  	auipc	ra, 0
ffffffc0802024f0: e7 80 a0 fe  	jalr	-22(ra)

ffffffc0802024f4 <alloc::raw_vec::capacity_overflow::h95acc1961a53eb36>:
ffffffc0802024f4: 39 71	addi	sp, sp, -64
ffffffc0802024f6: 06 fc	sd	ra, 56(sp)
ffffffc0802024f8: 22 f8	sd	s0, 48(sp)
ffffffc0802024fa: 80 00	addi	s0, sp, 64

ffffffc0802024fc <.Lpcrel_hi139>:
ffffffc0802024fc: 17 75 00 00  	auipc	a0, 7
ffffffc080202500: 13 05 c5 24  	addi	a0, a0, 588
ffffffc080202504: 23 30 a4 fc  	sd	a0, -64(s0)
ffffffc080202508: 05 45	li	a0, 1
ffffffc08020250a: 23 34 a4 fc  	sd	a0, -56(s0)
ffffffc08020250e: 23 30 04 fe  	sd	zero, -32(s0)

ffffffc080202512 <.Lpcrel_hi140>:
ffffffc080202512: 17 95 00 00  	auipc	a0, 9
ffffffc080202516: 13 05 e5 92  	addi	a0, a0, -1746
ffffffc08020251a: 23 38 a4 fc  	sd	a0, -48(s0)
ffffffc08020251e: 23 3c 04 fc  	sd	zero, -40(s0)

ffffffc080202522 <.Lpcrel_hi141>:
ffffffc080202522: 17 75 00 00  	auipc	a0, 7
ffffffc080202526: 93 05 65 23  	addi	a1, a0, 566
ffffffc08020252a: 13 05 04 fc  	addi	a0, s0, -64
ffffffc08020252e: 97 10 00 00  	auipc	ra, 1
ffffffc080202532: e7 80 80 b8  	jalr	-1144(ra)

ffffffc080202536 <core::fmt::num::_$LT$impl$u20$core..fmt..LowerHex$u20$for$u20$usize$GT$::fmt::hd71e5edff231c65c>:
ffffffc080202536: 75 71	addi	sp, sp, -144
ffffffc080202538: 06 e5	sd	ra, 136(sp)
ffffffc08020253a: 22 e1	sd	s0, 128(sp)
ffffffc08020253c: 00 09	addi	s0, sp, 144
ffffffc08020253e: 2e 88	mv	a6, a1
ffffffc080202540: 08 61	ld	a0, 0(a0)
ffffffc080202542: 93 06 10 08  	li	a3, 129
ffffffc080202546: 93 05 f4 fe  	addi	a1, s0, -17
ffffffc08020254a: 29 46	li	a2, 10
ffffffc08020254c: 09 a8	j	0xffffffc08020255e <core::fmt::num::_$LT$impl$u20$core..fmt..LowerHex$u20$for$u20$usize$GT$::fmt::hd71e5edff231c65c+0x28>
ffffffc08020254e: 11 81	srli	a0, a0, 4
ffffffc080202550: be 96	add	a3, a3, a5
ffffffc080202552: 23 80 d5 00  	sb	a3, 0(a1)
ffffffc080202556: fd 15	addi	a1, a1, -1
ffffffc080202558: 93 06 f7 ff  	addi	a3, a4, -1
ffffffc08020255c: 19 c9	beqz	a0, 0xffffffc080202572 <core::fmt::num::_$LT$impl$u20$core..fmt..LowerHex$u20$for$u20$usize$GT$::fmt::hd71e5edff231c65c+0x3c>
ffffffc08020255e: 36 87	mv	a4, a3
ffffffc080202560: 93 76 f5 00  	andi	a3, a0, 15
ffffffc080202564: 93 07 00 03  	li	a5, 48
ffffffc080202568: e3 e3 c6 fe  	bltu	a3, a2, 0xffffffc08020254e <core::fmt::num::_$LT$impl$u20$core..fmt..LowerHex$u20$for$u20$usize$GT$::fmt::hd71e5edff231c65c+0x18>
ffffffc08020256c: 93 07 70 05  	li	a5, 87
ffffffc080202570: f9 bf	j	0xffffffc08020254e <core::fmt::num::_$LT$impl$u20$core..fmt..LowerHex$u20$for$u20$usize$GT$::fmt::hd71e5edff231c65c+0x18>
ffffffc080202572: 13 05 e7 ff  	addi	a0, a4, -2
ffffffc080202576: 93 05 00 08  	li	a1, 128
ffffffc08020257a: 63 e7 a5 02  	bltu	a1, a0, 0xffffffc0802025a8 <.Lpcrel_hi142+0x1e>
ffffffc08020257e: 93 07 10 08  	li	a5, 129
ffffffc080202582: 95 8f	sub	a5, a5, a3
ffffffc080202584: 13 07 04 f7  	addi	a4, s0, -144
ffffffc080202588: 2a 97	add	a4, a4, a0

ffffffc08020258a <.Lpcrel_hi142>:
ffffffc08020258a: 17 75 00 00  	auipc	a0, 7
ffffffc08020258e: 13 06 25 26  	addi	a2, a0, 610
ffffffc080202592: 85 45	li	a1, 1
ffffffc080202594: 89 46	li	a3, 2
ffffffc080202596: 42 85	mv	a0, a6
ffffffc080202598: 97 00 00 00  	auipc	ra, 0
ffffffc08020259c: e7 80 60 1f  	jalr	502(ra)
ffffffc0802025a0: aa 60	ld	ra, 136(sp)
ffffffc0802025a2: 0a 64	ld	s0, 128(sp)
ffffffc0802025a4: 49 61	addi	sp, sp, 144
ffffffc0802025a6: 82 80	ret
ffffffc0802025a8: 97 10 00 00  	auipc	ra, 1
ffffffc0802025ac: e7 80 40 3b  	jalr	948(ra)

ffffffc0802025b0 <core::fmt::write::h45407d723c838e28>:
ffffffc0802025b0: 35 71	addi	sp, sp, -160
ffffffc0802025b2: 06 ed	sd	ra, 152(sp)
ffffffc0802025b4: 22 e9	sd	s0, 144(sp)
ffffffc0802025b6: 26 e5	sd	s1, 136(sp)
ffffffc0802025b8: 4a e1	sd	s2, 128(sp)
ffffffc0802025ba: ce fc	sd	s3, 120(sp)
ffffffc0802025bc: d2 f8	sd	s4, 112(sp)
ffffffc0802025be: d6 f4	sd	s5, 104(sp)
ffffffc0802025c0: da f0	sd	s6, 96(sp)
ffffffc0802025c2: de ec	sd	s7, 88(sp)
ffffffc0802025c4: e2 e8	sd	s8, 80(sp)
ffffffc0802025c6: e6 e4	sd	s9, 72(sp)
ffffffc0802025c8: 00 11	addi	s0, sp, 160
ffffffc0802025ca: b2 89	mv	s3, a2
ffffffc0802025cc: 13 06 00 02  	li	a2, 32
ffffffc0802025d0: 23 3c c4 f8  	sd	a2, -104(s0)
ffffffc0802025d4: 0d 46	li	a2, 3
ffffffc0802025d6: 23 00 c4 fa  	sb	a2, -96(s0)
ffffffc0802025da: 83 b4 09 02  	ld	s1, 32(s3)
ffffffc0802025de: 23 34 04 f6  	sd	zero, -152(s0)
ffffffc0802025e2: 23 3c 04 f6  	sd	zero, -136(s0)
ffffffc0802025e6: 23 34 a4 f8  	sd	a0, -120(s0)
ffffffc0802025ea: 23 38 b4 f8  	sd	a1, -112(s0)
ffffffc0802025ee: f1 cc	beqz	s1, 0xffffffc0802026ca <.Lpcrel_hi143+0xae>
ffffffc0802025f0: 03 b5 89 02  	ld	a0, 40(s3)
ffffffc0802025f4: 63 09 05 12  	beqz	a0, 0xffffffc080202726 <.Lpcrel_hi143+0x10a>
ffffffc0802025f8: 81 4a	li	s5, 0
ffffffc0802025fa: 83 bb 09 00  	ld	s7, 0(s3)
ffffffc0802025fe: 03 ba 09 01  	ld	s4, 16(s3)
ffffffc080202602: 93 05 f5 ff  	addi	a1, a0, -1
ffffffc080202606: 8e 05	slli	a1, a1, 3
ffffffc080202608: 8d 81	srli	a1, a1, 3
ffffffc08020260a: 13 89 15 00  	addi	s2, a1, 1
ffffffc08020260e: a1 0b	addi	s7, s7, 8
ffffffc080202610: 93 05 80 03  	li	a1, 56
ffffffc080202614: 33 0b b5 02  	mul	s6, a0, a1
ffffffc080202618: e1 04	addi	s1, s1, 24
ffffffc08020261a: 05 4c	li	s8, 1

ffffffc08020261c <.Lpcrel_hi143>:
ffffffc08020261c: 17 15 00 00  	auipc	a0, 1
ffffffc080202620: 93 0c 45 33  	addi	s9, a0, 820
ffffffc080202624: 03 b6 0b 00  	ld	a2, 0(s7)
ffffffc080202628: 19 ca	beqz	a2, 0xffffffc08020263e <.Lpcrel_hi143+0x22>
ffffffc08020262a: 83 36 04 f9  	ld	a3, -112(s0)
ffffffc08020262e: 03 35 84 f8  	ld	a0, -120(s0)
ffffffc080202632: 83 b5 8b ff  	ld	a1, -8(s7)
ffffffc080202636: 94 6e	ld	a3, 24(a3)
ffffffc080202638: 82 96	jalr	a3
ffffffc08020263a: 63 1a 05 10  	bnez	a0, 0xffffffc08020274e <.Lpcrel_hi143+0x132>
ffffffc08020263e: 88 48	lw	a0, 16(s1)
ffffffc080202640: 23 2c a4 f8  	sw	a0, -104(s0)
ffffffc080202644: 03 c5 84 01  	lbu	a0, 24(s1)
ffffffc080202648: 23 00 a4 fa  	sb	a0, -96(s0)
ffffffc08020264c: c8 48	lw	a0, 20(s1)
ffffffc08020264e: 23 2e a4 f8  	sw	a0, -100(s0)
ffffffc080202652: 83 b5 84 ff  	ld	a1, -8(s1)
ffffffc080202656: 88 60	ld	a0, 0(s1)
ffffffc080202658: 81 cd	beqz	a1, 0xffffffc080202670 <.Lpcrel_hi143+0x54>
ffffffc08020265a: 63 97 85 01  	bne	a1, s8, 0xffffffc080202668 <.Lpcrel_hi143+0x4c>
ffffffc08020265e: 12 05	slli	a0, a0, 4
ffffffc080202660: 52 95	add	a0, a0, s4
ffffffc080202662: 0c 65	ld	a1, 8(a0)
ffffffc080202664: 63 84 95 01  	beq	a1, s9, 0xffffffc08020266c <.Lpcrel_hi143+0x50>
ffffffc080202668: 81 45	li	a1, 0
ffffffc08020266a: 21 a0	j	0xffffffc080202672 <.Lpcrel_hi143+0x56>
ffffffc08020266c: 08 61	ld	a0, 0(a0)
ffffffc08020266e: 08 61	ld	a0, 0(a0)
ffffffc080202670: 85 45	li	a1, 1
ffffffc080202672: 23 34 b4 f6  	sd	a1, -152(s0)
ffffffc080202676: 23 38 a4 f6  	sd	a0, -144(s0)
ffffffc08020267a: 83 b5 84 fe  	ld	a1, -24(s1)
ffffffc08020267e: 03 b5 04 ff  	ld	a0, -16(s1)
ffffffc080202682: 81 cd	beqz	a1, 0xffffffc08020269a <.Lpcrel_hi143+0x7e>
ffffffc080202684: 63 97 85 01  	bne	a1, s8, 0xffffffc080202692 <.Lpcrel_hi143+0x76>
ffffffc080202688: 12 05	slli	a0, a0, 4
ffffffc08020268a: 52 95	add	a0, a0, s4
ffffffc08020268c: 0c 65	ld	a1, 8(a0)
ffffffc08020268e: 63 84 95 01  	beq	a1, s9, 0xffffffc080202696 <.Lpcrel_hi143+0x7a>
ffffffc080202692: 81 45	li	a1, 0
ffffffc080202694: 21 a0	j	0xffffffc08020269c <.Lpcrel_hi143+0x80>
ffffffc080202696: 08 61	ld	a0, 0(a0)
ffffffc080202698: 08 61	ld	a0, 0(a0)
ffffffc08020269a: 85 45	li	a1, 1
ffffffc08020269c: 23 3c b4 f6  	sd	a1, -136(s0)
ffffffc0802026a0: 23 30 a4 f8  	sd	a0, -128(s0)
ffffffc0802026a4: 88 64	ld	a0, 8(s1)
ffffffc0802026a6: 12 05	slli	a0, a0, 4
ffffffc0802026a8: b3 05 aa 00  	add	a1, s4, a0
ffffffc0802026ac: 88 61	ld	a0, 0(a1)
ffffffc0802026ae: 90 65	ld	a2, 8(a1)
ffffffc0802026b0: 93 05 84 f6  	addi	a1, s0, -152
ffffffc0802026b4: 02 96	jalr	a2
ffffffc0802026b6: 41 ed	bnez	a0, 0xffffffc08020274e <.Lpcrel_hi143+0x132>
ffffffc0802026b8: c1 0b	addi	s7, s7, 16
ffffffc0802026ba: 13 0b 8b fc  	addi	s6, s6, -56
ffffffc0802026be: 93 84 84 03  	addi	s1, s1, 56
ffffffc0802026c2: 85 0a	addi	s5, s5, 1
ffffffc0802026c4: e3 10 0b f6  	bnez	s6, 0xffffffc080202624 <.Lpcrel_hi143+0x8>
ffffffc0802026c8: 91 a8	j	0xffffffc08020271c <.Lpcrel_hi143+0x100>
ffffffc0802026ca: 03 b5 89 01  	ld	a0, 24(s3)
ffffffc0802026ce: 21 cd	beqz	a0, 0xffffffc080202726 <.Lpcrel_hi143+0x10a>
ffffffc0802026d0: 03 bb 09 01  	ld	s6, 16(s3)
ffffffc0802026d4: 01 4a	li	s4, 0
ffffffc0802026d6: 93 1a 45 00  	slli	s5, a0, 4
ffffffc0802026da: da 9a	add	s5, s5, s6
ffffffc0802026dc: 83 b4 09 00  	ld	s1, 0(s3)
ffffffc0802026e0: 7d 15	addi	a0, a0, -1
ffffffc0802026e2: 12 05	slli	a0, a0, 4
ffffffc0802026e4: 11 81	srli	a0, a0, 4
ffffffc0802026e6: 13 09 15 00  	addi	s2, a0, 1
ffffffc0802026ea: a1 04	addi	s1, s1, 8
ffffffc0802026ec: 90 60	ld	a2, 0(s1)
ffffffc0802026ee: 11 ca	beqz	a2, 0xffffffc080202702 <.Lpcrel_hi143+0xe6>
ffffffc0802026f0: 83 36 04 f9  	ld	a3, -112(s0)
ffffffc0802026f4: 03 35 84 f8  	ld	a0, -120(s0)
ffffffc0802026f8: 83 b5 84 ff  	ld	a1, -8(s1)
ffffffc0802026fc: 94 6e	ld	a3, 24(a3)
ffffffc0802026fe: 82 96	jalr	a3
ffffffc080202700: 39 e5	bnez	a0, 0xffffffc08020274e <.Lpcrel_hi143+0x132>
ffffffc080202702: 03 35 0b 00  	ld	a0, 0(s6)
ffffffc080202706: 03 36 8b 00  	ld	a2, 8(s6)
ffffffc08020270a: 93 05 84 f6  	addi	a1, s0, -152
ffffffc08020270e: 02 96	jalr	a2
ffffffc080202710: 1d ed	bnez	a0, 0xffffffc08020274e <.Lpcrel_hi143+0x132>
ffffffc080202712: c1 04	addi	s1, s1, 16
ffffffc080202714: 41 0b	addi	s6, s6, 16
ffffffc080202716: 05 0a	addi	s4, s4, 1
ffffffc080202718: e3 1a 5b fd  	bne	s6, s5, 0xffffffc0802026ec <.Lpcrel_hi143+0xd0>
ffffffc08020271c: 03 b5 89 00  	ld	a0, 8(s3)
ffffffc080202720: 63 68 a9 00  	bltu	s2, a0, 0xffffffc080202730 <.Lpcrel_hi143+0x114>
ffffffc080202724: 3d a0	j	0xffffffc080202752 <.Lpcrel_hi143+0x136>
ffffffc080202726: 01 49	li	s2, 0
ffffffc080202728: 03 b5 89 00  	ld	a0, 8(s3)
ffffffc08020272c: 63 73 a0 02  	bgeu	zero, a0, 0xffffffc080202752 <.Lpcrel_hi143+0x136>
ffffffc080202730: 03 b5 09 00  	ld	a0, 0(s3)
ffffffc080202734: 12 09	slli	s2, s2, 4
ffffffc080202736: 2a 99	add	s2, s2, a0
ffffffc080202738: 83 36 04 f9  	ld	a3, -112(s0)
ffffffc08020273c: 03 35 84 f8  	ld	a0, -120(s0)
ffffffc080202740: 83 35 09 00  	ld	a1, 0(s2)
ffffffc080202744: 03 36 89 00  	ld	a2, 8(s2)
ffffffc080202748: 94 6e	ld	a3, 24(a3)
ffffffc08020274a: 82 96	jalr	a3
ffffffc08020274c: 19 c1	beqz	a0, 0xffffffc080202752 <.Lpcrel_hi143+0x136>
ffffffc08020274e: 05 45	li	a0, 1
ffffffc080202750: 11 a0	j	0xffffffc080202754 <.Lpcrel_hi143+0x138>
ffffffc080202752: 01 45	li	a0, 0
ffffffc080202754: ea 60	ld	ra, 152(sp)
ffffffc080202756: 4a 64	ld	s0, 144(sp)
ffffffc080202758: aa 64	ld	s1, 136(sp)
ffffffc08020275a: 0a 69	ld	s2, 128(sp)
ffffffc08020275c: e6 79	ld	s3, 120(sp)
ffffffc08020275e: 46 7a	ld	s4, 112(sp)
ffffffc080202760: a6 7a	ld	s5, 104(sp)
ffffffc080202762: 06 7b	ld	s6, 96(sp)
ffffffc080202764: e6 6b	ld	s7, 88(sp)
ffffffc080202766: 46 6c	ld	s8, 80(sp)
ffffffc080202768: a6 6c	ld	s9, 72(sp)
ffffffc08020276a: 0d 61	addi	sp, sp, 160
ffffffc08020276c: 82 80	ret

ffffffc08020276e <_$LT$core..fmt..Arguments$u20$as$u20$core..fmt..Display$GT$::fmt::hda49b4f8e9eb75eb>:
ffffffc08020276e: 41 11	addi	sp, sp, -16
ffffffc080202770: 06 e4	sd	ra, 8(sp)
ffffffc080202772: 22 e0	sd	s0, 0(sp)
ffffffc080202774: 00 08	addi	s0, sp, 16
ffffffc080202776: 90 71	ld	a2, 32(a1)
ffffffc080202778: 8c 75	ld	a1, 40(a1)
ffffffc08020277a: aa 86	mv	a3, a0
ffffffc08020277c: 32 85	mv	a0, a2
ffffffc08020277e: 36 86	mv	a2, a3
ffffffc080202780: a2 60	ld	ra, 8(sp)
ffffffc080202782: 02 64	ld	s0, 0(sp)
ffffffc080202784: 41 01	addi	sp, sp, 16
ffffffc080202786: 17 03 00 00  	auipc	t1, 0
ffffffc08020278a: 67 00 a3 e2  	jr	-470(t1)

ffffffc08020278e <core::fmt::Formatter::pad_integral::hb35777cc89ec6316>:
ffffffc08020278e: 19 71	addi	sp, sp, -128
ffffffc080202790: 86 fc	sd	ra, 120(sp)
ffffffc080202792: a2 f8	sd	s0, 112(sp)
ffffffc080202794: a6 f4	sd	s1, 104(sp)
ffffffc080202796: ca f0	sd	s2, 96(sp)
ffffffc080202798: ce ec	sd	s3, 88(sp)
ffffffc08020279a: d2 e8	sd	s4, 80(sp)
ffffffc08020279c: d6 e4	sd	s5, 72(sp)
ffffffc08020279e: da e0	sd	s6, 64(sp)
ffffffc0802027a0: 5e fc	sd	s7, 56(sp)
ffffffc0802027a2: 62 f8	sd	s8, 48(sp)
ffffffc0802027a4: 66 f4	sd	s9, 40(sp)
ffffffc0802027a6: 6a f0	sd	s10, 32(sp)
ffffffc0802027a8: 6e ec	sd	s11, 24(sp)
ffffffc0802027aa: 00 01	addi	s0, sp, 128
ffffffc0802027ac: be 89	mv	s3, a5
ffffffc0802027ae: 3a 89	mv	s2, a4
ffffffc0802027b0: 36 8a	mv	s4, a3
ffffffc0802027b2: b2 8a	mv	s5, a2
ffffffc0802027b4: 2a 8c	mv	s8, a0
ffffffc0802027b6: b9 c1	beqz	a1, 0xffffffc0802027fc <core::fmt::Formatter::pad_integral::hb35777cc89ec6316+0x6e>
ffffffc0802027b8: 03 65 4c 03  	lwu	a0, 52(s8)
ffffffc0802027bc: 13 7d 15 00  	andi	s10, a0, 1
ffffffc0802027c0: 37 0b 11 00  	lui	s6, 272
ffffffc0802027c4: 63 04 0d 00  	beqz	s10, 0xffffffc0802027cc <core::fmt::Formatter::pad_integral::hb35777cc89ec6316+0x3e>
ffffffc0802027c8: 13 0b b0 02  	li	s6, 43
ffffffc0802027cc: 4e 9d	add	s10, s10, s3
ffffffc0802027ce: 93 75 45 00  	andi	a1, a0, 4
ffffffc0802027d2: 95 cd	beqz	a1, 0xffffffc08020280e <core::fmt::Formatter::pad_integral::hb35777cc89ec6316+0x80>
ffffffc0802027d4: 81 45	li	a1, 0
ffffffc0802027d6: 63 0e 0a 00  	beqz	s4, 0xffffffc0802027f2 <core::fmt::Formatter::pad_integral::hb35777cc89ec6316+0x64>
ffffffc0802027da: 56 86	mv	a2, s5
ffffffc0802027dc: d2 86	mv	a3, s4
ffffffc0802027de: 03 07 06 00  	lb	a4, 0(a2)
ffffffc0802027e2: 13 27 07 fc  	slti	a4, a4, -64
ffffffc0802027e6: 13 47 17 00  	xori	a4, a4, 1
ffffffc0802027ea: ba 95	add	a1, a1, a4
ffffffc0802027ec: fd 16	addi	a3, a3, -1
ffffffc0802027ee: 05 06	addi	a2, a2, 1
ffffffc0802027f0: fd f6	bnez	a3, 0xffffffc0802027de <core::fmt::Formatter::pad_integral::hb35777cc89ec6316+0x50>
ffffffc0802027f2: 2e 9d	add	s10, s10, a1
ffffffc0802027f4: 83 35 0c 00  	ld	a1, 0(s8)
ffffffc0802027f8: 99 ed	bnez	a1, 0xffffffc080202816 <core::fmt::Formatter::pad_integral::hb35777cc89ec6316+0x88>
ffffffc0802027fa: 2d a8	j	0xffffffc080202834 <core::fmt::Formatter::pad_integral::hb35777cc89ec6316+0xa6>
ffffffc0802027fc: 03 25 4c 03  	lw	a0, 52(s8)
ffffffc080202800: 13 8d 19 00  	addi	s10, s3, 1
ffffffc080202804: 13 0b d0 02  	li	s6, 45
ffffffc080202808: 93 75 45 00  	andi	a1, a0, 4
ffffffc08020280c: e1 f5	bnez	a1, 0xffffffc0802027d4 <core::fmt::Formatter::pad_integral::hb35777cc89ec6316+0x46>
ffffffc08020280e: 81 4a	li	s5, 0
ffffffc080202810: 83 35 0c 00  	ld	a1, 0(s8)
ffffffc080202814: 85 c1	beqz	a1, 0xffffffc080202834 <core::fmt::Formatter::pad_integral::hb35777cc89ec6316+0xa6>
ffffffc080202816: 83 3d 8c 00  	ld	s11, 8(s8)
ffffffc08020281a: 63 7d bd 01  	bgeu	s10, s11, 0xffffffc080202834 <core::fmt::Formatter::pad_integral::hb35777cc89ec6316+0xa6>
ffffffc08020281e: 21 89	andi	a0, a0, 8
ffffffc080202820: 25 ed	bnez	a0, 0xffffffc080202898 <core::fmt::Formatter::pad_integral::hb35777cc89ec6316+0x10a>
ffffffc080202822: 03 45 8c 03  	lbu	a0, 56(s8)
ffffffc080202826: 85 45	li	a1, 1
ffffffc080202828: 33 8d ad 41  	sub	s10, s11, s10
ffffffc08020282c: 63 c1 a5 0c  	blt	a1, a0, 0xffffffc0802028ee <core::fmt::Formatter::pad_integral::hb35777cc89ec6316+0x160>
ffffffc080202830: 61 e9	bnez	a0, 0xffffffc080202900 <core::fmt::Formatter::pad_integral::hb35777cc89ec6316+0x172>
ffffffc080202832: c9 a8	j	0xffffffc080202904 <core::fmt::Formatter::pad_integral::hb35777cc89ec6316+0x176>
ffffffc080202834: 83 3c 0c 02  	ld	s9, 32(s8)
ffffffc080202838: 83 34 8c 02  	ld	s1, 40(s8)
ffffffc08020283c: 66 85	mv	a0, s9
ffffffc08020283e: a6 85	mv	a1, s1
ffffffc080202840: 5a 86	mv	a2, s6
ffffffc080202842: d6 86	mv	a3, s5
ffffffc080202844: 52 87	mv	a4, s4
ffffffc080202846: 97 00 00 00  	auipc	ra, 0
ffffffc08020284a: e7 80 40 15  	jalr	340(ra)
ffffffc08020284e: 85 4b	li	s7, 1
ffffffc080202850: 0d c1	beqz	a0, 0xffffffc080202872 <core::fmt::Formatter::pad_integral::hb35777cc89ec6316+0xe4>
ffffffc080202852: 5e 85	mv	a0, s7
ffffffc080202854: e6 70	ld	ra, 120(sp)
ffffffc080202856: 46 74	ld	s0, 112(sp)
ffffffc080202858: a6 74	ld	s1, 104(sp)
ffffffc08020285a: 06 79	ld	s2, 96(sp)
ffffffc08020285c: e6 69	ld	s3, 88(sp)
ffffffc08020285e: 46 6a	ld	s4, 80(sp)
ffffffc080202860: a6 6a	ld	s5, 72(sp)
ffffffc080202862: 06 6b	ld	s6, 64(sp)
ffffffc080202864: e2 7b	ld	s7, 56(sp)
ffffffc080202866: 42 7c	ld	s8, 48(sp)
ffffffc080202868: a2 7c	ld	s9, 40(sp)
ffffffc08020286a: 02 7d	ld	s10, 32(sp)
ffffffc08020286c: e2 6d	ld	s11, 24(sp)
ffffffc08020286e: 09 61	addi	sp, sp, 128
ffffffc080202870: 82 80	ret
ffffffc080202872: 9c 6c	ld	a5, 24(s1)
ffffffc080202874: 66 85	mv	a0, s9
ffffffc080202876: ca 85	mv	a1, s2
ffffffc080202878: 4e 86	mv	a2, s3
ffffffc08020287a: e6 70	ld	ra, 120(sp)
ffffffc08020287c: 46 74	ld	s0, 112(sp)
ffffffc08020287e: a6 74	ld	s1, 104(sp)
ffffffc080202880: 06 79	ld	s2, 96(sp)
ffffffc080202882: e6 69	ld	s3, 88(sp)
ffffffc080202884: 46 6a	ld	s4, 80(sp)
ffffffc080202886: a6 6a	ld	s5, 72(sp)
ffffffc080202888: 06 6b	ld	s6, 64(sp)
ffffffc08020288a: e2 7b	ld	s7, 56(sp)
ffffffc08020288c: 42 7c	ld	s8, 48(sp)
ffffffc08020288e: a2 7c	ld	s9, 40(sp)
ffffffc080202890: 02 7d	ld	s10, 32(sp)
ffffffc080202892: e2 6d	ld	s11, 24(sp)
ffffffc080202894: 09 61	addi	sp, sp, 128
ffffffc080202896: 82 87	jr	a5
ffffffc080202898: 23 38 24 f9  	sd	s2, -112(s0)
ffffffc08020289c: 83 24 0c 03  	lw	s1, 48(s8)
ffffffc0802028a0: 13 05 00 03  	li	a0, 48
ffffffc0802028a4: 83 45 8c 03  	lbu	a1, 56(s8)
ffffffc0802028a8: 23 34 b4 f8  	sd	a1, -120(s0)
ffffffc0802028ac: 83 3c 0c 02  	ld	s9, 32(s8)
ffffffc0802028b0: 03 39 8c 02  	ld	s2, 40(s8)
ffffffc0802028b4: 23 28 ac 02  	sw	a0, 48(s8)
ffffffc0802028b8: 85 4b	li	s7, 1
ffffffc0802028ba: 23 0c 7c 03  	sb	s7, 56(s8)
ffffffc0802028be: 66 85	mv	a0, s9
ffffffc0802028c0: ca 85	mv	a1, s2
ffffffc0802028c2: 5a 86	mv	a2, s6
ffffffc0802028c4: d6 86	mv	a3, s5
ffffffc0802028c6: 52 87	mv	a4, s4
ffffffc0802028c8: 97 00 00 00  	auipc	ra, 0
ffffffc0802028cc: e7 80 20 0d  	jalr	210(ra)
ffffffc0802028d0: 49 f1	bnez	a0, 0xffffffc080202852 <core::fmt::Formatter::pad_integral::hb35777cc89ec6316+0xc4>
ffffffc0802028d2: 26 8a	mv	s4, s1
ffffffc0802028d4: b3 84 ad 41  	sub	s1, s11, s10
ffffffc0802028d8: 85 04	addi	s1, s1, 1
ffffffc0802028da: fd 14	addi	s1, s1, -1
ffffffc0802028dc: d1 c8	beqz	s1, 0xffffffc080202970 <core::fmt::Formatter::pad_integral::hb35777cc89ec6316+0x1e2>
ffffffc0802028de: 03 36 09 02  	ld	a2, 32(s2)
ffffffc0802028e2: 93 05 00 03  	li	a1, 48
ffffffc0802028e6: 66 85	mv	a0, s9
ffffffc0802028e8: 02 96	jalr	a2
ffffffc0802028ea: 65 d9	beqz	a0, 0xffffffc0802028da <core::fmt::Formatter::pad_integral::hb35777cc89ec6316+0x14c>
ffffffc0802028ec: 9d b7	j	0xffffffc080202852 <core::fmt::Formatter::pad_integral::hb35777cc89ec6316+0xc4>
ffffffc0802028ee: 89 45	li	a1, 2
ffffffc0802028f0: 63 18 b5 00  	bne	a0, a1, 0xffffffc080202900 <core::fmt::Formatter::pad_integral::hb35777cc89ec6316+0x172>
ffffffc0802028f4: 13 55 1d 00  	srli	a0, s10, 1
ffffffc0802028f8: 05 0d	addi	s10, s10, 1
ffffffc0802028fa: 13 5d 1d 00  	srli	s10, s10, 1
ffffffc0802028fe: 19 a0	j	0xffffffc080202904 <core::fmt::Formatter::pad_integral::hb35777cc89ec6316+0x176>
ffffffc080202900: 6a 85	mv	a0, s10
ffffffc080202902: 01 4d	li	s10, 0
ffffffc080202904: 83 3c 0c 02  	ld	s9, 32(s8)
ffffffc080202908: 83 3d 8c 02  	ld	s11, 40(s8)
ffffffc08020290c: 03 2c 0c 03  	lw	s8, 48(s8)
ffffffc080202910: 93 04 15 00  	addi	s1, a0, 1
ffffffc080202914: fd 14	addi	s1, s1, -1
ffffffc080202916: 89 c8	beqz	s1, 0xffffffc080202928 <core::fmt::Formatter::pad_integral::hb35777cc89ec6316+0x19a>
ffffffc080202918: 03 b6 0d 02  	ld	a2, 32(s11)
ffffffc08020291c: 66 85	mv	a0, s9
ffffffc08020291e: e2 85	mv	a1, s8
ffffffc080202920: 02 96	jalr	a2
ffffffc080202922: 6d d9	beqz	a0, 0xffffffc080202914 <core::fmt::Formatter::pad_integral::hb35777cc89ec6316+0x186>
ffffffc080202924: 85 4b	li	s7, 1
ffffffc080202926: 35 b7	j	0xffffffc080202852 <core::fmt::Formatter::pad_integral::hb35777cc89ec6316+0xc4>
ffffffc080202928: 66 85	mv	a0, s9
ffffffc08020292a: ee 85	mv	a1, s11
ffffffc08020292c: 5a 86	mv	a2, s6
ffffffc08020292e: d6 86	mv	a3, s5
ffffffc080202930: 52 87	mv	a4, s4
ffffffc080202932: 97 00 00 00  	auipc	ra, 0
ffffffc080202936: e7 80 80 06  	jalr	104(ra)
ffffffc08020293a: 85 4b	li	s7, 1
ffffffc08020293c: 19 f9	bnez	a0, 0xffffffc080202852 <core::fmt::Formatter::pad_integral::hb35777cc89ec6316+0xc4>
ffffffc08020293e: 83 b6 8d 01  	ld	a3, 24(s11)
ffffffc080202942: 66 85	mv	a0, s9
ffffffc080202944: ca 85	mv	a1, s2
ffffffc080202946: 4e 86	mv	a2, s3
ffffffc080202948: 82 96	jalr	a3
ffffffc08020294a: 01 f5	bnez	a0, 0xffffffc080202852 <core::fmt::Formatter::pad_integral::hb35777cc89ec6316+0xc4>
ffffffc08020294c: 33 09 a0 41  	neg	s2, s10
ffffffc080202950: fd 59	li	s3, -1
ffffffc080202952: fd 54	li	s1, -1
ffffffc080202954: 33 05 99 00  	add	a0, s2, s1
ffffffc080202958: 63 0d 35 03  	beq	a0, s3, 0xffffffc080202992 <core::fmt::Formatter::pad_integral::hb35777cc89ec6316+0x204>
ffffffc08020295c: 03 b6 0d 02  	ld	a2, 32(s11)
ffffffc080202960: 66 85	mv	a0, s9
ffffffc080202962: e2 85	mv	a1, s8
ffffffc080202964: 02 96	jalr	a2
ffffffc080202966: 85 04	addi	s1, s1, 1
ffffffc080202968: 75 d5	beqz	a0, 0xffffffc080202954 <core::fmt::Formatter::pad_integral::hb35777cc89ec6316+0x1c6>
ffffffc08020296a: b3 bb a4 01  	sltu	s7, s1, s10
ffffffc08020296e: d5 b5	j	0xffffffc080202852 <core::fmt::Formatter::pad_integral::hb35777cc89ec6316+0xc4>
ffffffc080202970: 83 36 89 01  	ld	a3, 24(s2)
ffffffc080202974: 66 85	mv	a0, s9
ffffffc080202976: 83 35 04 f9  	ld	a1, -112(s0)
ffffffc08020297a: 4e 86	mv	a2, s3
ffffffc08020297c: 82 96	jalr	a3
ffffffc08020297e: e3 1a 05 ec  	bnez	a0, 0xffffffc080202852 <core::fmt::Formatter::pad_integral::hb35777cc89ec6316+0xc4>
ffffffc080202982: 81 4b	li	s7, 0
ffffffc080202984: 23 28 4c 03  	sw	s4, 48(s8)
ffffffc080202988: 03 35 84 f8  	ld	a0, -120(s0)
ffffffc08020298c: 23 0c ac 02  	sb	a0, 56(s8)
ffffffc080202990: c9 b5	j	0xffffffc080202852 <core::fmt::Formatter::pad_integral::hb35777cc89ec6316+0xc4>
ffffffc080202992: ea 84	mv	s1, s10
ffffffc080202994: b3 3b ad 01  	sltu	s7, s10, s10
ffffffc080202998: 6d bd	j	0xffffffc080202852 <core::fmt::Formatter::pad_integral::hb35777cc89ec6316+0xc4>

ffffffc08020299a <core::fmt::Formatter::pad_integral::write_prefix::h2eabe278ce989080>:
ffffffc08020299a: 79 71	addi	sp, sp, -48
ffffffc08020299c: 06 f4	sd	ra, 40(sp)
ffffffc08020299e: 22 f0	sd	s0, 32(sp)
ffffffc0802029a0: 26 ec	sd	s1, 24(sp)
ffffffc0802029a2: 4a e8	sd	s2, 16(sp)
ffffffc0802029a4: 4e e4	sd	s3, 8(sp)
ffffffc0802029a6: 52 e0	sd	s4, 0(sp)
ffffffc0802029a8: 00 18	addi	s0, sp, 48
ffffffc0802029aa: 9b 07 06 00  	sext.w	a5, a2
ffffffc0802029ae: 37 08 11 00  	lui	a6, 272
ffffffc0802029b2: 3a 89	mv	s2, a4
ffffffc0802029b4: b6 84	mv	s1, a3
ffffffc0802029b6: 2e 8a	mv	s4, a1
ffffffc0802029b8: aa 89	mv	s3, a0
ffffffc0802029ba: 63 8a 07 01  	beq	a5, a6, 0xffffffc0802029ce <core::fmt::Formatter::pad_integral::write_prefix::h2eabe278ce989080+0x34>
ffffffc0802029be: 83 36 0a 02  	ld	a3, 32(s4)
ffffffc0802029c2: 4e 85	mv	a0, s3
ffffffc0802029c4: b2 85	mv	a1, a2
ffffffc0802029c6: 82 96	jalr	a3
ffffffc0802029c8: aa 85	mv	a1, a0
ffffffc0802029ca: 05 45	li	a0, 1
ffffffc0802029cc: 85 e1	bnez	a1, 0xffffffc0802029ec <core::fmt::Formatter::pad_integral::write_prefix::h2eabe278ce989080+0x52>
ffffffc0802029ce: 91 cc	beqz	s1, 0xffffffc0802029ea <core::fmt::Formatter::pad_integral::write_prefix::h2eabe278ce989080+0x50>
ffffffc0802029d0: 83 37 8a 01  	ld	a5, 24(s4)
ffffffc0802029d4: 4e 85	mv	a0, s3
ffffffc0802029d6: a6 85	mv	a1, s1
ffffffc0802029d8: 4a 86	mv	a2, s2
ffffffc0802029da: a2 70	ld	ra, 40(sp)
ffffffc0802029dc: 02 74	ld	s0, 32(sp)
ffffffc0802029de: e2 64	ld	s1, 24(sp)
ffffffc0802029e0: 42 69	ld	s2, 16(sp)
ffffffc0802029e2: a2 69	ld	s3, 8(sp)
ffffffc0802029e4: 02 6a	ld	s4, 0(sp)
ffffffc0802029e6: 45 61	addi	sp, sp, 48
ffffffc0802029e8: 82 87	jr	a5
ffffffc0802029ea: 01 45	li	a0, 0
ffffffc0802029ec: a2 70	ld	ra, 40(sp)
ffffffc0802029ee: 02 74	ld	s0, 32(sp)
ffffffc0802029f0: e2 64	ld	s1, 24(sp)
ffffffc0802029f2: 42 69	ld	s2, 16(sp)
ffffffc0802029f4: a2 69	ld	s3, 8(sp)
ffffffc0802029f6: 02 6a	ld	s4, 0(sp)
ffffffc0802029f8: 45 61	addi	sp, sp, 48
ffffffc0802029fa: 82 80	ret

ffffffc0802029fc <core::fmt::Formatter::pad::h46a8f0c9e129fe59>:
ffffffc0802029fc: 5d 71	addi	sp, sp, -80
ffffffc0802029fe: 86 e4	sd	ra, 72(sp)
ffffffc080202a00: a2 e0	sd	s0, 64(sp)
ffffffc080202a02: 26 fc	sd	s1, 56(sp)
ffffffc080202a04: 4a f8	sd	s2, 48(sp)
ffffffc080202a06: 4e f4	sd	s3, 40(sp)
ffffffc080202a08: 52 f0	sd	s4, 32(sp)
ffffffc080202a0a: 56 ec	sd	s5, 24(sp)
ffffffc080202a0c: 5a e8	sd	s6, 16(sp)
ffffffc080202a0e: 5e e4	sd	s7, 8(sp)
ffffffc080202a10: 80 08	addi	s0, sp, 80
ffffffc080202a12: 83 32 05 00  	ld	t0, 0(a0)
ffffffc080202a16: 14 69	ld	a3, 16(a0)
ffffffc080202a18: 33 e7 d2 00  	or	a4, t0, a3
ffffffc080202a1c: 32 89	mv	s2, a2
ffffffc080202a1e: ae 89	mv	s3, a1
ffffffc080202a20: 63 07 07 32  	beqz	a4, 0xffffffc080202d4e <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x352>
ffffffc080202a24: 63 8a 06 10  	beqz	a3, 0xffffffc080202b38 <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x13c>
ffffffc080202a28: 1c 6d	ld	a5, 24(a0)
ffffffc080202a2a: 81 44	li	s1, 0
ffffffc080202a2c: b3 83 29 01  	add	t2, s3, s2
ffffffc080202a30: 85 07	addi	a5, a5, 1
ffffffc080202a32: 37 03 11 00  	lui	t1, 272
ffffffc080202a36: 13 08 f0 0d  	li	a6, 223
ffffffc080202a3a: 93 08 00 0f  	li	a7, 240
ffffffc080202a3e: 4e 86	mv	a2, s3
ffffffc080202a40: 01 a8	j	0xffffffc080202a50 <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x54>
ffffffc080202a42: 93 05 16 00  	addi	a1, a2, 1
ffffffc080202a46: 91 8c	sub	s1, s1, a2
ffffffc080202a48: ae 94	add	s1, s1, a1
ffffffc080202a4a: 2e 86	mv	a2, a1
ffffffc080202a4c: 63 86 66 0e  	beq	a3, t1, 0xffffffc080202b38 <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x13c>
ffffffc080202a50: fd 17	addi	a5, a5, -1
ffffffc080202a52: b5 c7	beqz	a5, 0xffffffc080202abe <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0xc2>
ffffffc080202a54: 63 02 76 0e  	beq	a2, t2, 0xffffffc080202b38 <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x13c>
ffffffc080202a58: 83 05 06 00  	lb	a1, 0(a2)
ffffffc080202a5c: 93 f6 f5 0f  	andi	a3, a1, 255
ffffffc080202a60: e3 d1 05 fe  	bgez	a1, 0xffffffc080202a42 <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x46>
ffffffc080202a64: 83 45 16 00  	lbu	a1, 1(a2)
ffffffc080202a68: 93 fe f6 01  	andi	t4, a3, 31
ffffffc080202a6c: 13 f7 f5 03  	andi	a4, a1, 63
ffffffc080202a70: 63 7b d8 02  	bgeu	a6, a3, 0xffffffc080202aa6 <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0xaa>
ffffffc080202a74: 83 45 26 00  	lbu	a1, 2(a2)
ffffffc080202a78: 1a 07	slli	a4, a4, 6
ffffffc080202a7a: 93 f5 f5 03  	andi	a1, a1, 63
ffffffc080202a7e: 33 6e b7 00  	or	t3, a4, a1
ffffffc080202a82: 63 e8 16 03  	bltu	a3, a7, 0xffffffc080202ab2 <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0xb6>
ffffffc080202a86: 83 45 36 00  	lbu	a1, 3(a2)
ffffffc080202a8a: f6 1e	slli	t4, t4, 61
ffffffc080202a8c: 93 d6 be 02  	srli	a3, t4, 43
ffffffc080202a90: 1a 0e	slli	t3, t3, 6
ffffffc080202a92: 93 f5 f5 03  	andi	a1, a1, 63
ffffffc080202a96: b3 65 be 00  	or	a1, t3, a1
ffffffc080202a9a: cd 8e	or	a3, a3, a1
ffffffc080202a9c: 63 8e 66 08  	beq	a3, t1, 0xffffffc080202b38 <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x13c>
ffffffc080202aa0: 93 05 46 00  	addi	a1, a2, 4
ffffffc080202aa4: 4d b7	j	0xffffffc080202a46 <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x4a>
ffffffc080202aa6: 93 05 26 00  	addi	a1, a2, 2
ffffffc080202aaa: 93 96 6e 00  	slli	a3, t4, 6
ffffffc080202aae: d9 8e	or	a3, a3, a4
ffffffc080202ab0: 59 bf	j	0xffffffc080202a46 <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x4a>
ffffffc080202ab2: 93 05 36 00  	addi	a1, a2, 3
ffffffc080202ab6: b2 0e	slli	t4, t4, 12
ffffffc080202ab8: b3 66 de 01  	or	a3, t3, t4
ffffffc080202abc: 69 b7	j	0xffffffc080202a46 <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x4a>
ffffffc080202abe: 63 0d 76 06  	beq	a2, t2, 0xffffffc080202b38 <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x13c>
ffffffc080202ac2: 83 05 06 00  	lb	a1, 0(a2)
ffffffc080202ac6: 63 d3 05 04  	bgez	a1, 0xffffffc080202b0c <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x110>
ffffffc080202aca: 93 f5 f5 0f  	andi	a1, a1, 255
ffffffc080202ace: 93 06 00 0e  	li	a3, 224
ffffffc080202ad2: 63 ed d5 02  	bltu	a1, a3, 0xffffffc080202b0c <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x110>
ffffffc080202ad6: 93 06 00 0f  	li	a3, 240
ffffffc080202ada: 63 e9 d5 02  	bltu	a1, a3, 0xffffffc080202b0c <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x110>
ffffffc080202ade: 83 46 16 00  	lbu	a3, 1(a2)
ffffffc080202ae2: 03 47 26 00  	lbu	a4, 2(a2)
ffffffc080202ae6: 93 f6 f6 03  	andi	a3, a3, 63
ffffffc080202aea: 13 77 f7 03  	andi	a4, a4, 63
ffffffc080202aee: 03 46 36 00  	lbu	a2, 3(a2)
ffffffc080202af2: f6 15	slli	a1, a1, 61
ffffffc080202af4: ad 91	srli	a1, a1, 43
ffffffc080202af6: b2 06	slli	a3, a3, 12
ffffffc080202af8: 1a 07	slli	a4, a4, 6
ffffffc080202afa: d9 8e	or	a3, a3, a4
ffffffc080202afc: 13 76 f6 03  	andi	a2, a2, 63
ffffffc080202b00: 55 8e	or	a2, a2, a3
ffffffc080202b02: d1 8d	or	a1, a1, a2
ffffffc080202b04: 37 06 11 00  	lui	a2, 272
ffffffc080202b08: 63 88 c5 02  	beq	a1, a2, 0xffffffc080202b38 <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x13c>
ffffffc080202b0c: 8d c0	beqz	s1, 0xffffffc080202b2e <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x132>
ffffffc080202b0e: 63 fe 24 01  	bgeu	s1, s2, 0xffffffc080202b2a <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x12e>
ffffffc080202b12: b3 85 99 00  	add	a1, s3, s1
ffffffc080202b16: 83 85 05 00  	lb	a1, 0(a1)
ffffffc080202b1a: 13 06 00 fc  	li	a2, -64
ffffffc080202b1e: 63 d8 c5 00  	bge	a1, a2, 0xffffffc080202b2e <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x132>
ffffffc080202b22: 81 45	li	a1, 0
ffffffc080202b24: 63 18 00 00  	bnez	zero, 0xffffffc080202b34 <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x138>
ffffffc080202b28: 01 a8	j	0xffffffc080202b38 <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x13c>
ffffffc080202b2a: e3 9c 24 ff  	bne	s1, s2, 0xffffffc080202b22 <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x126>
ffffffc080202b2e: ce 85	mv	a1, s3
ffffffc080202b30: 63 84 09 00  	beqz	s3, 0xffffffc080202b38 <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x13c>
ffffffc080202b34: 26 89	mv	s2, s1
ffffffc080202b36: ae 89	mv	s3, a1
ffffffc080202b38: 63 8b 02 20  	beqz	t0, 0xffffffc080202d4e <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x352>
ffffffc080202b3c: 03 38 85 00  	ld	a6, 8(a0)
ffffffc080202b40: 93 05 00 02  	li	a1, 32
ffffffc080202b44: 63 72 b9 02  	bgeu	s2, a1, 0xffffffc080202b68 <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x16c>
ffffffc080202b48: 81 4e	li	t4, 0
ffffffc080202b4a: 63 07 09 14  	beqz	s2, 0xffffffc080202c98 <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x29c>
ffffffc080202b4e: ce 85	mv	a1, s3
ffffffc080202b50: ca 86	mv	a3, s2
ffffffc080202b52: 03 86 05 00  	lb	a2, 0(a1)
ffffffc080202b56: 13 26 06 fc  	slti	a2, a2, -64
ffffffc080202b5a: 13 46 16 00  	xori	a2, a2, 1
ffffffc080202b5e: b2 9e	add	t4, t4, a2
ffffffc080202b60: fd 16	addi	a3, a3, -1
ffffffc080202b62: 85 05	addi	a1, a1, 1
ffffffc080202b64: fd f6	bnez	a3, 0xffffffc080202b52 <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x156>
ffffffc080202b66: 0d aa	j	0xffffffc080202c98 <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x29c>
ffffffc080202b68: 93 85 79 00  	addi	a1, s3, 7
ffffffc080202b6c: 13 f3 85 ff  	andi	t1, a1, -8
ffffffc080202b70: b3 85 69 40  	sub	a1, s3, t1
ffffffc080202b74: 33 07 b9 00  	add	a4, s2, a1
ffffffc080202b78: 93 53 37 00  	srli	t2, a4, 3
ffffffc080202b7c: 63 81 03 10  	beqz	t2, 0xffffffc080202c7e <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x282>
ffffffc080202b80: 93 76 77 00  	andi	a3, a4, 7
ffffffc080202b84: 01 4e	li	t3, 0
ffffffc080202b86: 63 0d 33 01  	beq	t1, s3, 0xffffffc080202ba0 <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x1a4>
ffffffc080202b8a: ce 87	mv	a5, s3
ffffffc080202b8c: 83 84 07 00  	lb	s1, 0(a5)
ffffffc080202b90: 93 a4 04 fc  	slti	s1, s1, -64
ffffffc080202b94: 13 c6 14 00  	xori	a2, s1, 1
ffffffc080202b98: 32 9e	add	t3, t3, a2
ffffffc080202b9a: 85 05	addi	a1, a1, 1
ffffffc080202b9c: 85 07	addi	a5, a5, 1
ffffffc080202b9e: fd f5	bnez	a1, 0xffffffc080202b8c <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x190>
ffffffc080202ba0: 81 45	li	a1, 0
ffffffc080202ba2: 89 ce	beqz	a3, 0xffffffc080202bbc <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x1c0>
ffffffc080202ba4: 61 9b	andi	a4, a4, -8
ffffffc080202ba6: 1a 97	add	a4, a4, t1
ffffffc080202ba8: 03 06 07 00  	lb	a2, 0(a4)
ffffffc080202bac: 13 26 06 fc  	slti	a2, a2, -64
ffffffc080202bb0: 13 46 16 00  	xori	a2, a2, 1
ffffffc080202bb4: b2 95	add	a1, a1, a2
ffffffc080202bb6: fd 16	addi	a3, a3, -1
ffffffc080202bb8: 05 07	addi	a4, a4, 1
ffffffc080202bba: fd f6	bnez	a3, 0xffffffc080202ba8 <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x1ac>
ffffffc080202bbc: 37 06 01 01  	lui	a2, 4112
ffffffc080202bc0: 9b 07 16 10  	addiw	a5, a2, 257
ffffffc080202bc4: 13 96 07 02  	slli	a2, a5, 32
ffffffc080202bc8: b2 97	add	a5, a5, a2
ffffffc080202bca: 37 06 ff 00  	lui	a2, 4080
ffffffc080202bce: 9b 02 f6 0f  	addiw	t0, a2, 255
ffffffc080202bd2: 13 96 02 02  	slli	a2, t0, 32
ffffffc080202bd6: b2 92	add	t0, t0, a2
ffffffc080202bd8: 41 66	lui	a2, 16
ffffffc080202bda: 05 26	addiw	a2, a2, 1
ffffffc080202bdc: 93 18 06 02  	slli	a7, a2, 32
ffffffc080202be0: b2 98	add	a7, a7, a2
ffffffc080202be2: b3 8e c5 01  	add	t4, a1, t3
ffffffc080202be6: 25 a0	j	0xffffffc080202c0e <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x212>
ffffffc080202be8: 93 15 3e 00  	slli	a1, t3, 3
ffffffc080202bec: 2e 93	add	t1, t1, a1
ffffffc080202bee: b3 83 c3 41  	sub	t2, t2, t3
ffffffc080202bf2: 13 77 3e 00  	andi	a4, t3, 3
ffffffc080202bf6: b3 f5 54 00  	and	a1, s1, t0
ffffffc080202bfa: a1 80	srli	s1, s1, 8
ffffffc080202bfc: 33 f6 54 00  	and	a2, s1, t0
ffffffc080202c00: b2 95	add	a1, a1, a2
ffffffc080202c02: b3 85 15 03  	mul	a1, a1, a7
ffffffc080202c06: c1 91	srli	a1, a1, 48
ffffffc080202c08: ae 9e	add	t4, t4, a1
ffffffc080202c0a: 63 18 07 10  	bnez	a4, 0xffffffc080202d1a <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x31e>
ffffffc080202c0e: 63 85 03 08  	beqz	t2, 0xffffffc080202c98 <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x29c>
ffffffc080202c12: 93 05 00 0c  	li	a1, 192
ffffffc080202c16: 1e 8e	mv	t3, t2
ffffffc080202c18: 63 e4 b3 00  	bltu	t2, a1, 0xffffffc080202c20 <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x224>
ffffffc080202c1c: 13 0e 00 0c  	li	t3, 192
ffffffc080202c20: 93 75 ce 0f  	andi	a1, t3, 252
ffffffc080202c24: 93 96 35 00  	slli	a3, a1, 3
ffffffc080202c28: 33 0f d3 00  	add	t5, t1, a3
ffffffc080202c2c: 81 44	li	s1, 0
ffffffc080202c2e: cd dd	beqz	a1, 0xffffffc080202be8 <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x1ec>
ffffffc080202c30: 9a 85	mv	a1, t1
ffffffc080202c32: 98 61	ld	a4, 0(a1)
ffffffc080202c34: 13 46 f7 ff  	not	a2, a4
ffffffc080202c38: 1d 82	srli	a2, a2, 7
ffffffc080202c3a: 19 83	srli	a4, a4, 6
ffffffc080202c3c: 94 65	ld	a3, 8(a1)
ffffffc080202c3e: 59 8e	or	a2, a2, a4
ffffffc080202c40: 7d 8e	and	a2, a2, a5
ffffffc080202c42: 26 96	add	a2, a2, s1
ffffffc080202c44: 13 c7 f6 ff  	not	a4, a3
ffffffc080202c48: 1d 83	srli	a4, a4, 7
ffffffc080202c4a: 84 69	ld	s1, 16(a1)
ffffffc080202c4c: 99 82	srli	a3, a3, 6
ffffffc080202c4e: d9 8e	or	a3, a3, a4
ffffffc080202c50: fd 8e	and	a3, a3, a5
ffffffc080202c52: 13 c7 f4 ff  	not	a4, s1
ffffffc080202c56: 1d 83	srli	a4, a4, 7
ffffffc080202c58: 99 80	srli	s1, s1, 6
ffffffc080202c5a: 45 8f	or	a4, a4, s1
ffffffc080202c5c: 84 6d	ld	s1, 24(a1)
ffffffc080202c5e: 7d 8f	and	a4, a4, a5
ffffffc080202c60: ba 96	add	a3, a3, a4
ffffffc080202c62: 36 96	add	a2, a2, a3
ffffffc080202c64: 93 c6 f4 ff  	not	a3, s1
ffffffc080202c68: 9d 82	srli	a3, a3, 7
ffffffc080202c6a: 99 80	srli	s1, s1, 6
ffffffc080202c6c: c5 8e	or	a3, a3, s1
ffffffc080202c6e: fd 8e	and	a3, a3, a5
ffffffc080202c70: 93 85 05 02  	addi	a1, a1, 32
ffffffc080202c74: b3 84 c6 00  	add	s1, a3, a2
ffffffc080202c78: e3 9d e5 fb  	bne	a1, t5, 0xffffffc080202c32 <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x236>
ffffffc080202c7c: b5 b7	j	0xffffffc080202be8 <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x1ec>
ffffffc080202c7e: 81 4e	li	t4, 0
ffffffc080202c80: ce 85	mv	a1, s3
ffffffc080202c82: ca 86	mv	a3, s2
ffffffc080202c84: 03 87 05 00  	lb	a4, 0(a1)
ffffffc080202c88: 13 27 07 fc  	slti	a4, a4, -64
ffffffc080202c8c: 13 47 17 00  	xori	a4, a4, 1
ffffffc080202c90: ba 9e	add	t4, t4, a4
ffffffc080202c92: fd 16	addi	a3, a3, -1
ffffffc080202c94: 85 05	addi	a1, a1, 1
ffffffc080202c96: fd f6	bnez	a3, 0xffffffc080202c84 <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x288>
ffffffc080202c98: 63 fb 0e 0b  	bgeu	t4, a6, 0xffffffc080202d4e <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x352>
ffffffc080202c9c: 83 46 85 03  	lbu	a3, 56(a0)
ffffffc080202ca0: 81 45	li	a1, 0
ffffffc080202ca2: 05 46	li	a2, 1
ffffffc080202ca4: b3 0a d8 41  	sub	s5, a6, t4
ffffffc080202ca8: 63 46 d6 00  	blt	a2, a3, 0xffffffc080202cb4 <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x2b8>
ffffffc080202cac: 81 ce	beqz	a3, 0xffffffc080202cc4 <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x2c8>
ffffffc080202cae: d6 85	mv	a1, s5
ffffffc080202cb0: 81 4a	li	s5, 0
ffffffc080202cb2: 09 a8	j	0xffffffc080202cc4 <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x2c8>
ffffffc080202cb4: 09 46	li	a2, 2
ffffffc080202cb6: 63 97 c6 00  	bne	a3, a2, 0xffffffc080202cc4 <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x2c8>
ffffffc080202cba: 93 d5 1a 00  	srli	a1, s5, 1
ffffffc080202cbe: 85 0a	addi	s5, s5, 1
ffffffc080202cc0: 93 da 1a 00  	srli	s5, s5, 1
ffffffc080202cc4: 03 3a 05 02  	ld	s4, 32(a0)
ffffffc080202cc8: 83 3b 85 02  	ld	s7, 40(a0)
ffffffc080202ccc: 03 2b 05 03  	lw	s6, 48(a0)
ffffffc080202cd0: 93 84 15 00  	addi	s1, a1, 1
ffffffc080202cd4: fd 14	addi	s1, s1, -1
ffffffc080202cd6: 89 c8	beqz	s1, 0xffffffc080202ce8 <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x2ec>
ffffffc080202cd8: 03 b6 0b 02  	ld	a2, 32(s7)
ffffffc080202cdc: 52 85	mv	a0, s4
ffffffc080202cde: da 85	mv	a1, s6
ffffffc080202ce0: 02 96	jalr	a2
ffffffc080202ce2: 6d d9	beqz	a0, 0xffffffc080202cd4 <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x2d8>
ffffffc080202ce4: 05 45	li	a0, 1
ffffffc080202ce6: 79 a0	j	0xffffffc080202d74 <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x378>
ffffffc080202ce8: 83 b6 8b 01  	ld	a3, 24(s7)
ffffffc080202cec: 52 85	mv	a0, s4
ffffffc080202cee: ce 85	mv	a1, s3
ffffffc080202cf0: 4a 86	mv	a2, s2
ffffffc080202cf2: 82 96	jalr	a3
ffffffc080202cf4: aa 85	mv	a1, a0
ffffffc080202cf6: 05 45	li	a0, 1
ffffffc080202cf8: b5 ed	bnez	a1, 0xffffffc080202d74 <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x378>
ffffffc080202cfa: 33 09 50 41  	neg	s2, s5
ffffffc080202cfe: fd 59	li	s3, -1
ffffffc080202d00: fd 54	li	s1, -1
ffffffc080202d02: 33 05 99 00  	add	a0, s2, s1
ffffffc080202d06: 63 04 35 07  	beq	a0, s3, 0xffffffc080202d6e <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x372>
ffffffc080202d0a: 03 b6 0b 02  	ld	a2, 32(s7)
ffffffc080202d0e: 52 85	mv	a0, s4
ffffffc080202d10: da 85	mv	a1, s6
ffffffc080202d12: 02 96	jalr	a2
ffffffc080202d14: 85 04	addi	s1, s1, 1
ffffffc080202d16: 75 d5	beqz	a0, 0xffffffc080202d02 <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x306>
ffffffc080202d18: a1 a8	j	0xffffffc080202d70 <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x374>
ffffffc080202d1a: 81 45	li	a1, 0
ffffffc080202d1c: 0e 07	slli	a4, a4, 3
ffffffc080202d1e: 03 36 0f 00  	ld	a2, 0(t5)
ffffffc080202d22: 21 0f	addi	t5, t5, 8
ffffffc080202d24: 93 46 f6 ff  	not	a3, a2
ffffffc080202d28: 9d 82	srli	a3, a3, 7
ffffffc080202d2a: 19 82	srli	a2, a2, 6
ffffffc080202d2c: 55 8e	or	a2, a2, a3
ffffffc080202d2e: 7d 8e	and	a2, a2, a5
ffffffc080202d30: 61 17	addi	a4, a4, -8
ffffffc080202d32: b2 95	add	a1, a1, a2
ffffffc080202d34: 6d f7	bnez	a4, 0xffffffc080202d1e <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x322>
ffffffc080202d36: 33 f6 55 00  	and	a2, a1, t0
ffffffc080202d3a: a1 81	srli	a1, a1, 8
ffffffc080202d3c: b3 f5 55 00  	and	a1, a1, t0
ffffffc080202d40: b2 95	add	a1, a1, a2
ffffffc080202d42: b3 85 15 03  	mul	a1, a1, a7
ffffffc080202d46: c1 91	srli	a1, a1, 48
ffffffc080202d48: ae 9e	add	t4, t4, a1
ffffffc080202d4a: e3 e9 0e f5  	bltu	t4, a6, 0xffffffc080202c9c <core::fmt::Formatter::pad::h46a8f0c9e129fe59+0x2a0>
ffffffc080202d4e: 0c 75	ld	a1, 40(a0)
ffffffc080202d50: 08 71	ld	a0, 32(a0)
ffffffc080202d52: 9c 6d	ld	a5, 24(a1)
ffffffc080202d54: ce 85	mv	a1, s3
ffffffc080202d56: 4a 86	mv	a2, s2
ffffffc080202d58: a6 60	ld	ra, 72(sp)
ffffffc080202d5a: 06 64	ld	s0, 64(sp)
ffffffc080202d5c: e2 74	ld	s1, 56(sp)
ffffffc080202d5e: 42 79	ld	s2, 48(sp)
ffffffc080202d60: a2 79	ld	s3, 40(sp)
ffffffc080202d62: 02 7a	ld	s4, 32(sp)
ffffffc080202d64: e2 6a	ld	s5, 24(sp)
ffffffc080202d66: 42 6b	ld	s6, 16(sp)
ffffffc080202d68: a2 6b	ld	s7, 8(sp)
ffffffc080202d6a: 61 61	addi	sp, sp, 80
ffffffc080202d6c: 82 87	jr	a5
ffffffc080202d6e: d6 84	mv	s1, s5
ffffffc080202d70: 33 b5 54 01  	sltu	a0, s1, s5
ffffffc080202d74: a6 60	ld	ra, 72(sp)
ffffffc080202d76: 06 64	ld	s0, 64(sp)
ffffffc080202d78: e2 74	ld	s1, 56(sp)
ffffffc080202d7a: 42 79	ld	s2, 48(sp)
ffffffc080202d7c: a2 79	ld	s3, 40(sp)
ffffffc080202d7e: 02 7a	ld	s4, 32(sp)
ffffffc080202d80: e2 6a	ld	s5, 24(sp)
ffffffc080202d82: 42 6b	ld	s6, 16(sp)
ffffffc080202d84: a2 6b	ld	s7, 8(sp)
ffffffc080202d86: 61 61	addi	sp, sp, 80
ffffffc080202d88: 82 80	ret

ffffffc080202d8a <_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$::fmt::hb099b866d41d2bc4>:
ffffffc080202d8a: 41 11	addi	sp, sp, -16
ffffffc080202d8c: 06 e4	sd	ra, 8(sp)
ffffffc080202d8e: 22 e0	sd	s0, 0(sp)
ffffffc080202d90: 00 08	addi	s0, sp, 16
ffffffc080202d92: 10 65	ld	a2, 8(a0)
ffffffc080202d94: 08 61	ld	a0, 0(a0)
ffffffc080202d96: 1c 6e	ld	a5, 24(a2)
ffffffc080202d98: a2 60	ld	ra, 8(sp)
ffffffc080202d9a: 02 64	ld	s0, 0(sp)
ffffffc080202d9c: 41 01	addi	sp, sp, 16
ffffffc080202d9e: 82 87	jr	a5

ffffffc080202da0 <core::fmt::Formatter::debug_tuple_field1_finish::h197a70aa0022662f>:
ffffffc080202da0: 71 71	addi	sp, sp, -176
ffffffc080202da2: 06 f5	sd	ra, 168(sp)
ffffffc080202da4: 22 f1	sd	s0, 160(sp)
ffffffc080202da6: 26 ed	sd	s1, 152(sp)
ffffffc080202da8: 4a e9	sd	s2, 144(sp)
ffffffc080202daa: 4e e5	sd	s3, 136(sp)
ffffffc080202dac: 52 e1	sd	s4, 128(sp)
ffffffc080202dae: d6 fc	sd	s5, 120(sp)
ffffffc080202db0: da f8	sd	s6, 112(sp)
ffffffc080202db2: de f4	sd	s7, 104(sp)
ffffffc080202db4: e2 f0	sd	s8, 96(sp)
ffffffc080202db6: 00 19	addi	s0, sp, 176
ffffffc080202db8: aa 8a	mv	s5, a0
ffffffc080202dba: 03 3b 85 02  	ld	s6, 40(a0)
ffffffc080202dbe: 83 3b 05 02  	ld	s7, 32(a0)
ffffffc080202dc2: 83 34 8b 01  	ld	s1, 24(s6)
ffffffc080202dc6: ba 89	mv	s3, a4
ffffffc080202dc8: 36 8a	mv	s4, a3
ffffffc080202dca: 5e 85	mv	a0, s7
ffffffc080202dcc: 82 94	jalr	s1
ffffffc080202dce: 05 49	li	s2, 1
ffffffc080202dd0: 61 e9	bnez	a0, 0xffffffc080202ea0 <.Lpcrel_hi148+0xe>
ffffffc080202dd2: 03 ec 4a 03  	lwu	s8, 52(s5)
ffffffc080202dd6: 13 75 4c 00  	andi	a0, s8, 4
ffffffc080202dda: 19 ed	bnez	a0, 0xffffffc080202df8 <.Lpcrel_hi145>

ffffffc080202ddc <.Lpcrel_hi144>:
ffffffc080202ddc: 17 75 00 00  	auipc	a0, 7
ffffffc080202de0: 93 05 f5 c9  	addi	a1, a0, -865
ffffffc080202de4: 05 46	li	a2, 1
ffffffc080202de6: 05 49	li	s2, 1
ffffffc080202de8: 5e 85	mv	a0, s7
ffffffc080202dea: 82 94	jalr	s1
ffffffc080202dec: 55 e9	bnez	a0, 0xffffffc080202ea0 <.Lpcrel_hi148+0xe>
ffffffc080202dee: 52 85	mv	a0, s4
ffffffc080202df0: d6 85	mv	a1, s5
ffffffc080202df2: 82 99	jalr	s3
ffffffc080202df4: 51 c9	beqz	a0, 0xffffffc080202e88 <.Lpcrel_hi147+0xe>
ffffffc080202df6: 6d a0	j	0xffffffc080202ea0 <.Lpcrel_hi148+0xe>

ffffffc080202df8 <.Lpcrel_hi145>:
ffffffc080202df8: 17 75 00 00  	auipc	a0, 7
ffffffc080202dfc: 93 05 45 c8  	addi	a1, a0, -892
ffffffc080202e00: 09 46	li	a2, 2
ffffffc080202e02: 5e 85	mv	a0, s7
ffffffc080202e04: 82 94	jalr	s1
ffffffc080202e06: 49 ed	bnez	a0, 0xffffffc080202ea0 <.Lpcrel_hi148+0xe>
ffffffc080202e08: 05 49	li	s2, 1
ffffffc080202e0a: a3 07 24 f7  	sb	s2, -145(s0)
ffffffc080202e0e: 23 38 74 f5  	sd	s7, -176(s0)
ffffffc080202e12: 23 3c 64 f5  	sd	s6, -168(s0)
ffffffc080202e16: 13 05 f4 f6  	addi	a0, s0, -145
ffffffc080202e1a: 23 30 a4 f6  	sd	a0, -160(s0)
ffffffc080202e1e: 03 a5 0a 03  	lw	a0, 48(s5)
ffffffc080202e22: 83 c5 8a 03  	lbu	a1, 56(s5)
ffffffc080202e26: 03 b6 0a 00  	ld	a2, 0(s5)
ffffffc080202e2a: 83 b6 8a 00  	ld	a3, 8(s5)
ffffffc080202e2e: 03 b7 0a 01  	ld	a4, 16(s5)
ffffffc080202e32: 83 b7 8a 01  	ld	a5, 24(s5)
ffffffc080202e36: 23 22 84 fb  	sw	s8, -92(s0)
ffffffc080202e3a: 23 20 a4 fa  	sw	a0, -96(s0)
ffffffc080202e3e: 23 04 b4 fa  	sb	a1, -88(s0)
ffffffc080202e42: 23 38 c4 f6  	sd	a2, -144(s0)
ffffffc080202e46: 23 3c d4 f6  	sd	a3, -136(s0)
ffffffc080202e4a: 23 30 e4 f8  	sd	a4, -128(s0)
ffffffc080202e4e: 23 34 f4 f8  	sd	a5, -120(s0)
ffffffc080202e52: 13 05 04 f5  	addi	a0, s0, -176
ffffffc080202e56: 23 38 a4 f8  	sd	a0, -112(s0)

ffffffc080202e5a <.Lpcrel_hi146>:
ffffffc080202e5a: 17 75 00 00  	auipc	a0, 7
ffffffc080202e5e: 13 05 65 a7  	addi	a0, a0, -1418
ffffffc080202e62: 23 3c a4 f8  	sd	a0, -104(s0)
ffffffc080202e66: 93 05 04 f7  	addi	a1, s0, -144
ffffffc080202e6a: 52 85	mv	a0, s4
ffffffc080202e6c: 82 99	jalr	s3
ffffffc080202e6e: 0d e9	bnez	a0, 0xffffffc080202ea0 <.Lpcrel_hi148+0xe>
ffffffc080202e70: 83 35 84 f9  	ld	a1, -104(s0)
ffffffc080202e74: 03 35 04 f9  	ld	a0, -112(s0)
ffffffc080202e78: 94 6d	ld	a3, 24(a1)

ffffffc080202e7a <.Lpcrel_hi147>:
ffffffc080202e7a: 97 75 00 00  	auipc	a1, 7
ffffffc080202e7e: 93 85 c5 bf  	addi	a1, a1, -1028
ffffffc080202e82: 09 46	li	a2, 2
ffffffc080202e84: 82 96	jalr	a3
ffffffc080202e86: 09 ed	bnez	a0, 0xffffffc080202ea0 <.Lpcrel_hi148+0xe>
ffffffc080202e88: 83 b5 8a 02  	ld	a1, 40(s5)
ffffffc080202e8c: 03 b5 0a 02  	ld	a0, 32(s5)
ffffffc080202e90: 94 6d	ld	a3, 24(a1)

ffffffc080202e92 <.Lpcrel_hi148>:
ffffffc080202e92: 97 85 00 00  	auipc	a1, 8
ffffffc080202e96: 93 85 25 c5  	addi	a1, a1, -942
ffffffc080202e9a: 05 46	li	a2, 1
ffffffc080202e9c: 82 96	jalr	a3
ffffffc080202e9e: 2a 89	mv	s2, a0
ffffffc080202ea0: 4a 85	mv	a0, s2
ffffffc080202ea2: aa 70	ld	ra, 168(sp)
ffffffc080202ea4: 0a 74	ld	s0, 160(sp)
ffffffc080202ea6: ea 64	ld	s1, 152(sp)
ffffffc080202ea8: 4a 69	ld	s2, 144(sp)
ffffffc080202eaa: aa 69	ld	s3, 136(sp)
ffffffc080202eac: 0a 6a	ld	s4, 128(sp)
ffffffc080202eae: e6 7a	ld	s5, 120(sp)
ffffffc080202eb0: 46 7b	ld	s6, 112(sp)
ffffffc080202eb2: a6 7b	ld	s7, 104(sp)
ffffffc080202eb4: 06 7c	ld	s8, 96(sp)
ffffffc080202eb6: 4d 61	addi	sp, sp, 176
ffffffc080202eb8: 82 80	ret

ffffffc080202eba <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::h0bd5c2e51154239c>:
ffffffc080202eba: 41 11	addi	sp, sp, -16
ffffffc080202ebc: 06 e4	sd	ra, 8(sp)
ffffffc080202ebe: 22 e0	sd	s0, 0(sp)
ffffffc080202ec0: 00 08	addi	s0, sp, 16
ffffffc080202ec2: 14 61	ld	a3, 0(a0)
ffffffc080202ec4: 10 65	ld	a2, 8(a0)
ffffffc080202ec6: 2e 85	mv	a0, a1
ffffffc080202ec8: b6 85	mv	a1, a3
ffffffc080202eca: a2 60	ld	ra, 8(sp)
ffffffc080202ecc: 02 64	ld	s0, 0(sp)
ffffffc080202ece: 41 01	addi	sp, sp, 16
ffffffc080202ed0: 17 03 00 00  	auipc	t1, 0
ffffffc080202ed4: 67 00 c3 b2  	jr	-1236(t1)
ffffffc080202ed8: 41 11	addi	sp, sp, -16
ffffffc080202eda: 06 e4	sd	ra, 8(sp)
ffffffc080202edc: 22 e0	sd	s0, 0(sp)
ffffffc080202ede: 00 08	addi	s0, sp, 16

ffffffc080202ee0 <.Lpcrel_hi149>:
ffffffc080202ee0: 17 a5 00 00  	auipc	a0, 10
ffffffc080202ee4: 03 35 85 2b  	ld	a0, 696(a0)

ffffffc080202ee8 <.Lpcrel_hi150>:
ffffffc080202ee8: 97 a5 00 00  	auipc	a1, 10
ffffffc080202eec: 83 b5 85 2b  	ld	a1, 696(a1)
ffffffc080202ef0: a2 60	ld	ra, 8(sp)
ffffffc080202ef2: 02 64	ld	s0, 0(sp)
ffffffc080202ef4: 41 01	addi	sp, sp, 16
ffffffc080202ef6: 82 80	ret

ffffffc080202ef8 <core::fmt::num::imp::fmt_u64::h19722bd548dc7491>:
ffffffc080202ef8: 39 71	addi	sp, sp, -64
ffffffc080202efa: 06 fc	sd	ra, 56(sp)
ffffffc080202efc: 22 f8	sd	s0, 48(sp)
ffffffc080202efe: 80 00	addi	s0, sp, 64
ffffffc080202f00: 32 88	mv	a6, a2
ffffffc080202f02: 93 56 45 00  	srli	a3, a0, 4
ffffffc080202f06: 13 0f 70 02  	li	t5, 39
ffffffc080202f0a: 93 07 10 27  	li	a5, 625

ffffffc080202f0e <.Lpcrel_hi151>:
ffffffc080202f0e: 17 77 00 00  	auipc	a4, 7
ffffffc080202f12: 93 0e a7 8f  	addi	t4, a4, -1798
ffffffc080202f16: 63 e3 f6 08  	bltu	a3, a5, 0xffffffc080202f9c <.Lpcrel_hi152+0x7a>
ffffffc080202f1a: 13 0f 70 02  	li	t5, 39
ffffffc080202f1e: 93 07 e4 fe  	addi	a5, s0, -18

ffffffc080202f22 <.Lpcrel_hi152>:
ffffffc080202f22: 97 a6 00 00  	auipc	a3, 10
ffffffc080202f26: 83 b8 66 28  	ld	a7, 646(a3)
ffffffc080202f2a: 89 66	lui	a3, 2
ffffffc080202f2c: 9b 82 06 71  	addiw	t0, a3, 1808
ffffffc080202f30: 85 66	lui	a3, 1
ffffffc080202f32: 9b 83 b6 47  	addiw	t2, a3, 1147
ffffffc080202f36: 13 03 40 06  	li	t1, 100
ffffffc080202f3a: b7 e6 f5 05  	lui	a3, 24414
ffffffc080202f3e: 1b 8e f6 0f  	addiw	t3, a3, 255
ffffffc080202f42: aa 8f	mv	t6, a0
ffffffc080202f44: 33 35 15 03  	mulhu	a0, a0, a7
ffffffc080202f48: 2d 81	srli	a0, a0, 11
ffffffc080202f4a: 33 07 55 02  	mul	a4, a0, t0
ffffffc080202f4e: bb 86 ef 40  	subw	a3, t6, a4
ffffffc080202f52: 13 97 06 03  	slli	a4, a3, 48
ffffffc080202f56: 49 93	srli	a4, a4, 50
ffffffc080202f58: 33 07 77 02  	mul	a4, a4, t2
ffffffc080202f5c: 13 56 17 01  	srli	a2, a4, 17
ffffffc080202f60: 41 83	srli	a4, a4, 16
ffffffc080202f62: 13 77 e7 7f  	andi	a4, a4, 2046
ffffffc080202f66: 33 06 66 02  	mul	a2, a2, t1
ffffffc080202f6a: 91 9e	subw	a3, a3, a2
ffffffc080202f6c: 76 97	add	a4, a4, t4
ffffffc080202f6e: 03 46 17 00  	lbu	a2, 1(a4)
ffffffc080202f72: c6 16	slli	a3, a3, 49
ffffffc080202f74: c1 92	srli	a3, a3, 48
ffffffc080202f76: 03 47 07 00  	lbu	a4, 0(a4)
ffffffc080202f7a: a3 8f c7 fe  	sb	a2, -1(a5)
ffffffc080202f7e: f6 96	add	a3, a3, t4
ffffffc080202f80: 03 c6 16 00  	lbu	a2, 1(a3)
ffffffc080202f84: 83 c6 06 00  	lbu	a3, 0(a3)
ffffffc080202f88: 71 1f	addi	t5, t5, -4
ffffffc080202f8a: 23 8f e7 fe  	sb	a4, -2(a5)
ffffffc080202f8e: a3 80 c7 00  	sb	a2, 1(a5)
ffffffc080202f92: 23 80 d7 00  	sb	a3, 0(a5)
ffffffc080202f96: f1 17	addi	a5, a5, -4
ffffffc080202f98: e3 65 fe fb  	bltu	t3, t6, 0xffffffc080202f42 <.Lpcrel_hi152+0x20>
ffffffc080202f9c: 93 06 30 06  	li	a3, 99
ffffffc080202fa0: 63 f0 a6 04  	bgeu	a3, a0, 0xffffffc080202fe0 <.Lpcrel_hi152+0xbe>
ffffffc080202fa4: 13 16 05 03  	slli	a2, a0, 48
ffffffc080202fa8: 49 92	srli	a2, a2, 50
ffffffc080202faa: 85 66	lui	a3, 1
ffffffc080202fac: 9b 86 b6 47  	addiw	a3, a3, 1147
ffffffc080202fb0: 33 06 d6 02  	mul	a2, a2, a3
ffffffc080202fb4: 45 82	srli	a2, a2, 17
ffffffc080202fb6: 93 06 40 06  	li	a3, 100
ffffffc080202fba: b3 06 d6 02  	mul	a3, a2, a3
ffffffc080202fbe: 15 9d	subw	a0, a0, a3
ffffffc080202fc0: 46 15	slli	a0, a0, 49
ffffffc080202fc2: 41 91	srli	a0, a0, 48
ffffffc080202fc4: 79 1f	addi	t5, t5, -2
ffffffc080202fc6: 76 95	add	a0, a0, t4
ffffffc080202fc8: 83 46 15 00  	lbu	a3, 1(a0)
ffffffc080202fcc: 03 45 05 00  	lbu	a0, 0(a0)
ffffffc080202fd0: 13 07 94 fc  	addi	a4, s0, -55
ffffffc080202fd4: 7a 97	add	a4, a4, t5
ffffffc080202fd6: a3 00 d7 00  	sb	a3, 1(a4)
ffffffc080202fda: 23 00 a7 00  	sb	a0, 0(a4)
ffffffc080202fde: 32 85	mv	a0, a2
ffffffc080202fe0: 29 46	li	a2, 10
ffffffc080202fe2: 63 7c c5 00  	bgeu	a0, a2, 0xffffffc080202ffa <.Lpcrel_hi152+0xd8>
ffffffc080202fe6: 13 06 ff ff  	addi	a2, t5, -1
ffffffc080202fea: 93 06 94 fc  	addi	a3, s0, -55
ffffffc080202fee: b2 96	add	a3, a3, a2
ffffffc080202ff0: 1b 05 05 03  	addiw	a0, a0, 48
ffffffc080202ff4: 23 80 a6 00  	sb	a0, 0(a3)
ffffffc080202ff8: 05 a0	j	0xffffffc080203018 <.Lpcrel_hi152+0xf6>
ffffffc080202ffa: 06 05	slli	a0, a0, 1
ffffffc080202ffc: 13 06 ef ff  	addi	a2, t5, -2
ffffffc080203000: 76 95	add	a0, a0, t4
ffffffc080203002: 83 46 15 00  	lbu	a3, 1(a0)
ffffffc080203006: 03 45 05 00  	lbu	a0, 0(a0)
ffffffc08020300a: 13 07 94 fc  	addi	a4, s0, -55
ffffffc08020300e: 32 97	add	a4, a4, a2
ffffffc080203010: a3 00 d7 00  	sb	a3, 1(a4)
ffffffc080203014: 23 00 a7 00  	sb	a0, 0(a4)
ffffffc080203018: 13 07 94 fc  	addi	a4, s0, -55
ffffffc08020301c: 32 97	add	a4, a4, a2
ffffffc08020301e: 93 07 70 02  	li	a5, 39
ffffffc080203022: 91 8f	sub	a5, a5, a2

ffffffc080203024 <.Lpcrel_hi153>:
ffffffc080203024: 17 85 00 00  	auipc	a0, 8
ffffffc080203028: 13 06 c5 e1  	addi	a2, a0, -484
ffffffc08020302c: 42 85	mv	a0, a6
ffffffc08020302e: 81 46	li	a3, 0
ffffffc080203030: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080203034: e7 80 e0 75  	jalr	1886(ra)
ffffffc080203038: e2 70	ld	ra, 56(sp)
ffffffc08020303a: 42 74	ld	s0, 48(sp)
ffffffc08020303c: 21 61	addi	sp, sp, 64
ffffffc08020303e: 82 80	ret

ffffffc080203040 <core::fmt::num::imp::_$LT$impl$u20$core..fmt..Display$u20$for$u20$i32$GT$::fmt::h357267bc9e09fe66>:
ffffffc080203040: 41 11	addi	sp, sp, -16
ffffffc080203042: 06 e4	sd	ra, 8(sp)
ffffffc080203044: 22 e0	sd	s0, 0(sp)
ffffffc080203046: 00 08	addi	s0, sp, 16
ffffffc080203048: 08 41	lw	a0, 0(a0)
ffffffc08020304a: 2e 86	mv	a2, a1
ffffffc08020304c: 93 25 05 00  	slti	a1, a0, 0
ffffffc080203050: 93 c5 15 00  	xori	a1, a1, 1
ffffffc080203054: 63 5b 05 00  	bgez	a0, 0xffffffc08020306a <core::fmt::num::imp::_$LT$impl$u20$core..fmt..Display$u20$for$u20$i32$GT$::fmt::h357267bc9e09fe66+0x2a>
ffffffc080203058: 33 05 a0 40  	neg	a0, a0
ffffffc08020305c: a2 60	ld	ra, 8(sp)
ffffffc08020305e: 02 64	ld	s0, 0(sp)
ffffffc080203060: 41 01	addi	sp, sp, 16
ffffffc080203062: 17 03 00 00  	auipc	t1, 0
ffffffc080203066: 67 00 63 e9  	jr	-362(t1)
ffffffc08020306a: 02 15	slli	a0, a0, 32
ffffffc08020306c: 01 91	srli	a0, a0, 32
ffffffc08020306e: a2 60	ld	ra, 8(sp)
ffffffc080203070: 02 64	ld	s0, 0(sp)
ffffffc080203072: 41 01	addi	sp, sp, 16
ffffffc080203074: 17 03 00 00  	auipc	t1, 0
ffffffc080203078: 67 00 43 e8  	jr	-380(t1)

ffffffc08020307c <core::fmt::num::imp::_$LT$impl$u20$core..fmt..Display$u20$for$u20$u32$GT$::fmt::h55b879eb278e3c2a>:
ffffffc08020307c: 41 11	addi	sp, sp, -16
ffffffc08020307e: 06 e4	sd	ra, 8(sp)
ffffffc080203080: 22 e0	sd	s0, 0(sp)
ffffffc080203082: 00 08	addi	s0, sp, 16
ffffffc080203084: 03 65 05 00  	lwu	a0, 0(a0)
ffffffc080203088: 2e 86	mv	a2, a1
ffffffc08020308a: 85 45	li	a1, 1
ffffffc08020308c: a2 60	ld	ra, 8(sp)
ffffffc08020308e: 02 64	ld	s0, 0(sp)
ffffffc080203090: 41 01	addi	sp, sp, 16
ffffffc080203092: 17 03 00 00  	auipc	t1, 0
ffffffc080203096: 67 00 63 e6  	jr	-410(t1)

ffffffc08020309a <core::fmt::num::imp::_$LT$impl$u20$core..fmt..Display$u20$for$u20$usize$GT$::fmt::hf1d6c0dd3f91e5ec>:
ffffffc08020309a: 41 11	addi	sp, sp, -16
ffffffc08020309c: 06 e4	sd	ra, 8(sp)
ffffffc08020309e: 22 e0	sd	s0, 0(sp)
ffffffc0802030a0: 00 08	addi	s0, sp, 16
ffffffc0802030a2: 08 61	ld	a0, 0(a0)
ffffffc0802030a4: 2e 86	mv	a2, a1
ffffffc0802030a6: 85 45	li	a1, 1
ffffffc0802030a8: a2 60	ld	ra, 8(sp)
ffffffc0802030aa: 02 64	ld	s0, 0(sp)
ffffffc0802030ac: 41 01	addi	sp, sp, 16
ffffffc0802030ae: 17 03 00 00  	auipc	t1, 0
ffffffc0802030b2: 67 00 a3 e4  	jr	-438(t1)

ffffffc0802030b6 <core::panicking::panic_fmt::h04303b316a1cee6e>:
ffffffc0802030b6: 39 71	addi	sp, sp, -64
ffffffc0802030b8: 06 fc	sd	ra, 56(sp)
ffffffc0802030ba: 22 f8	sd	s0, 48(sp)
ffffffc0802030bc: 80 00	addi	s0, sp, 64

ffffffc0802030be <.Lpcrel_hi154>:
ffffffc0802030be: 17 86 00 00  	auipc	a2, 8
ffffffc0802030c2: 13 06 26 d8  	addi	a2, a2, -638
ffffffc0802030c6: 23 34 c4 fc  	sd	a2, -56(s0)

ffffffc0802030ca <.Lpcrel_hi155>:
ffffffc0802030ca: 17 76 00 00  	auipc	a2, 7
ffffffc0802030ce: 13 06 e6 83  	addi	a2, a2, -1986
ffffffc0802030d2: 23 38 c4 fc  	sd	a2, -48(s0)
ffffffc0802030d6: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc0802030da: 23 30 b4 fe  	sd	a1, -32(s0)
ffffffc0802030de: 05 45	li	a0, 1
ffffffc0802030e0: 23 14 a4 fe  	sh	a0, -24(s0)
ffffffc0802030e4: 13 05 84 fc  	addi	a0, s0, -56
ffffffc0802030e8: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc0802030ec: e7 80 20 2f  	jalr	754(ra)

ffffffc0802030f0 <core::panicking::panic::h4262e840e9d05235>:
ffffffc0802030f0: 5d 71	addi	sp, sp, -80
ffffffc0802030f2: 86 e4	sd	ra, 72(sp)
ffffffc0802030f4: a2 e0	sd	s0, 64(sp)
ffffffc0802030f6: 80 08	addi	s0, sp, 80
ffffffc0802030f8: 23 30 a4 fe  	sd	a0, -32(s0)
ffffffc0802030fc: 23 34 b4 fe  	sd	a1, -24(s0)
ffffffc080203100: 13 05 04 fe  	addi	a0, s0, -32
ffffffc080203104: 23 38 a4 fa  	sd	a0, -80(s0)
ffffffc080203108: 05 45	li	a0, 1
ffffffc08020310a: 23 3c a4 fa  	sd	a0, -72(s0)
ffffffc08020310e: 23 38 04 fc  	sd	zero, -48(s0)

ffffffc080203112 <.Lpcrel_hi156>:
ffffffc080203112: 17 85 00 00  	auipc	a0, 8
ffffffc080203116: 13 05 e5 d2  	addi	a0, a0, -722
ffffffc08020311a: 23 30 a4 fc  	sd	a0, -64(s0)
ffffffc08020311e: 23 34 04 fc  	sd	zero, -56(s0)
ffffffc080203122: 13 05 04 fb  	addi	a0, s0, -80
ffffffc080203126: b2 85	mv	a1, a2
ffffffc080203128: 97 00 00 00  	auipc	ra, 0
ffffffc08020312c: e7 80 e0 f8  	jalr	-114(ra)

ffffffc080203130 <core::panicking::panic_bounds_check::h35f5e7ae35c0834d>:
ffffffc080203130: 59 71	addi	sp, sp, -112
ffffffc080203132: 86 f4	sd	ra, 104(sp)
ffffffc080203134: a2 f0	sd	s0, 96(sp)
ffffffc080203136: 80 18	addi	s0, sp, 112
ffffffc080203138: 23 38 a4 f8  	sd	a0, -112(s0)
ffffffc08020313c: 23 3c b4 f8  	sd	a1, -104(s0)
ffffffc080203140: 13 05 84 f9  	addi	a0, s0, -104
ffffffc080203144: 23 38 a4 fc  	sd	a0, -48(s0)

ffffffc080203148 <.Lpcrel_hi157>:
ffffffc080203148: 17 05 00 00  	auipc	a0, 0
ffffffc08020314c: 13 05 25 f5  	addi	a0, a0, -174
ffffffc080203150: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc080203154: 93 05 04 f9  	addi	a1, s0, -112
ffffffc080203158: 23 30 b4 fe  	sd	a1, -32(s0)
ffffffc08020315c: 23 34 a4 fe  	sd	a0, -24(s0)

ffffffc080203160 <.Lpcrel_hi158>:
ffffffc080203160: 17 65 00 00  	auipc	a0, 6
ffffffc080203164: 13 05 05 7e  	addi	a0, a0, 2016
ffffffc080203168: 23 30 a4 fa  	sd	a0, -96(s0)
ffffffc08020316c: 09 45	li	a0, 2
ffffffc08020316e: 23 34 a4 fa  	sd	a0, -88(s0)
ffffffc080203172: 23 30 04 fc  	sd	zero, -64(s0)
ffffffc080203176: 93 05 04 fd  	addi	a1, s0, -48
ffffffc08020317a: 23 38 b4 fa  	sd	a1, -80(s0)
ffffffc08020317e: 23 3c a4 fa  	sd	a0, -72(s0)
ffffffc080203182: 13 05 04 fa  	addi	a0, s0, -96
ffffffc080203186: b2 85	mv	a1, a2
ffffffc080203188: 97 00 00 00  	auipc	ra, 0
ffffffc08020318c: e7 80 e0 f2  	jalr	-210(ra)

ffffffc080203190 <core::panicking::assert_failed_inner::h9eaf8c6685c98ce8>:
ffffffc080203190: 15 71	addi	sp, sp, -224
ffffffc080203192: 86 ed	sd	ra, 216(sp)
ffffffc080203194: a2 e9	sd	s0, 208(sp)
ffffffc080203196: 80 11	addi	s0, sp, 224
ffffffc080203198: 23 30 a4 f2  	sd	a0, -224(s0)
ffffffc08020319c: 23 34 b4 f2  	sd	a1, -216(s0)
ffffffc0802031a0: 23 38 c4 f2  	sd	a2, -208(s0)
ffffffc0802031a4: 23 3c d4 f2  	sd	a3, -200(s0)

ffffffc0802031a8 <.Lpcrel_hi159>:
ffffffc0802031a8: 17 65 00 00  	auipc	a0, 6
ffffffc0802031ac: 0c 63	ld	a1, 0(a4)
ffffffc0802031ae: 13 05 85 7b  	addi	a0, a0, 1976
ffffffc0802031b2: 23 30 a4 f4  	sd	a0, -192(s0)
ffffffc0802031b6: 09 45	li	a0, 2
ffffffc0802031b8: 23 34 a4 f4  	sd	a0, -184(s0)
ffffffc0802031bc: b9 e1	bnez	a1, 0xffffffc080203202 <.Lpcrel_hi162+0x10>
ffffffc0802031be: 13 05 04 f4  	addi	a0, s0, -192
ffffffc0802031c2: 23 30 a4 f8  	sd	a0, -128(s0)

ffffffc0802031c6 <.Lpcrel_hi160>:
ffffffc0802031c6: 17 05 00 00  	auipc	a0, 0
ffffffc0802031ca: 13 05 45 cf  	addi	a0, a0, -780
ffffffc0802031ce: 23 34 a4 f8  	sd	a0, -120(s0)
ffffffc0802031d2: 13 05 04 f2  	addi	a0, s0, -224
ffffffc0802031d6: 23 38 a4 f8  	sd	a0, -112(s0)

ffffffc0802031da <.Lpcrel_hi161>:
ffffffc0802031da: 17 05 00 00  	auipc	a0, 0
ffffffc0802031de: 13 05 05 bb  	addi	a0, a0, -1104
ffffffc0802031e2: 23 3c a4 f8  	sd	a0, -104(s0)
ffffffc0802031e6: 93 05 04 f3  	addi	a1, s0, -208
ffffffc0802031ea: 23 30 b4 fa  	sd	a1, -96(s0)
ffffffc0802031ee: 23 34 a4 fa  	sd	a0, -88(s0)

ffffffc0802031f2 <.Lpcrel_hi162>:
ffffffc0802031f2: 17 65 00 00  	auipc	a0, 6
ffffffc0802031f6: 13 05 65 7d  	addi	a0, a0, 2006
ffffffc0802031fa: 23 30 a4 fc  	sd	a0, -64(s0)
ffffffc0802031fe: 0d 45	li	a0, 3
ffffffc080203200: b5 a8	j	0xffffffc08020327c <.Lpcrel_hi166+0xe>
ffffffc080203202: 08 77	ld	a0, 40(a4)
ffffffc080203204: 0c 73	ld	a1, 32(a4)
ffffffc080203206: 23 3c a4 f6  	sd	a0, -136(s0)
ffffffc08020320a: 23 38 b4 f6  	sd	a1, -144(s0)
ffffffc08020320e: 08 6f	ld	a0, 24(a4)
ffffffc080203210: 0c 6b	ld	a1, 16(a4)
ffffffc080203212: 10 67	ld	a2, 8(a4)
ffffffc080203214: 14 63	ld	a3, 0(a4)
ffffffc080203216: 23 34 a4 f6  	sd	a0, -152(s0)
ffffffc08020321a: 23 30 b4 f6  	sd	a1, -160(s0)
ffffffc08020321e: 23 3c c4 f4  	sd	a2, -168(s0)
ffffffc080203222: 23 38 d4 f4  	sd	a3, -176(s0)
ffffffc080203226: 13 05 04 f4  	addi	a0, s0, -192
ffffffc08020322a: 23 30 a4 f8  	sd	a0, -128(s0)

ffffffc08020322e <.Lpcrel_hi163>:
ffffffc08020322e: 17 05 00 00  	auipc	a0, 0
ffffffc080203232: 13 05 c5 c8  	addi	a0, a0, -884
ffffffc080203236: 23 34 a4 f8  	sd	a0, -120(s0)
ffffffc08020323a: 13 05 04 f5  	addi	a0, s0, -176
ffffffc08020323e: 23 38 a4 f8  	sd	a0, -112(s0)

ffffffc080203242 <.Lpcrel_hi164>:
ffffffc080203242: 17 f5 ff ff  	auipc	a0, 1048575
ffffffc080203246: 13 05 c5 52  	addi	a0, a0, 1324
ffffffc08020324a: 23 3c a4 f8  	sd	a0, -104(s0)
ffffffc08020324e: 13 05 04 f2  	addi	a0, s0, -224
ffffffc080203252: 23 30 a4 fa  	sd	a0, -96(s0)

ffffffc080203256 <.Lpcrel_hi165>:
ffffffc080203256: 17 05 00 00  	auipc	a0, 0
ffffffc08020325a: 13 05 45 b3  	addi	a0, a0, -1228
ffffffc08020325e: 23 34 a4 fa  	sd	a0, -88(s0)
ffffffc080203262: 93 05 04 f3  	addi	a1, s0, -208
ffffffc080203266: 23 38 b4 fa  	sd	a1, -80(s0)
ffffffc08020326a: 23 3c a4 fa  	sd	a0, -72(s0)

ffffffc08020326e <.Lpcrel_hi166>:
ffffffc08020326e: 17 65 00 00  	auipc	a0, 6
ffffffc080203272: 13 05 a5 79  	addi	a0, a0, 1946
ffffffc080203276: 23 30 a4 fc  	sd	a0, -64(s0)
ffffffc08020327a: 11 45	li	a0, 4
ffffffc08020327c: 23 34 a4 fc  	sd	a0, -56(s0)
ffffffc080203280: 23 30 04 fe  	sd	zero, -32(s0)
ffffffc080203284: 93 05 04 f8  	addi	a1, s0, -128
ffffffc080203288: 23 38 b4 fc  	sd	a1, -48(s0)
ffffffc08020328c: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc080203290: 13 05 04 fc  	addi	a0, s0, -64
ffffffc080203294: be 85	mv	a1, a5
ffffffc080203296: 97 00 00 00  	auipc	ra, 0
ffffffc08020329a: e7 80 00 e2  	jalr	-480(ra)

ffffffc08020329e <core::fmt::builders::DebugStruct::field::he5a3d362635258e2>:
ffffffc08020329e: 71 71	addi	sp, sp, -176
ffffffc0802032a0: 06 f5	sd	ra, 168(sp)
ffffffc0802032a2: 22 f1	sd	s0, 160(sp)
ffffffc0802032a4: 26 ed	sd	s1, 152(sp)
ffffffc0802032a6: 4a e9	sd	s2, 144(sp)
ffffffc0802032a8: 4e e5	sd	s3, 136(sp)
ffffffc0802032aa: 52 e1	sd	s4, 128(sp)
ffffffc0802032ac: d6 fc	sd	s5, 120(sp)
ffffffc0802032ae: da f8	sd	s6, 112(sp)
ffffffc0802032b0: de f4	sd	s7, 104(sp)
ffffffc0802032b2: e2 f0	sd	s8, 96(sp)
ffffffc0802032b4: 00 19	addi	s0, sp, 176
ffffffc0802032b6: aa 84	mv	s1, a0
ffffffc0802032b8: 03 45 85 00  	lbu	a0, 8(a0)
ffffffc0802032bc: 05 4c	li	s8, 1
ffffffc0802032be: 85 4b	li	s7, 1
ffffffc0802032c0: 15 c1	beqz	a0, 0xffffffc0802032e4 <core::fmt::builders::DebugStruct::field::he5a3d362635258e2+0x46>
ffffffc0802032c2: 23 84 74 01  	sb	s7, 8(s1)
ffffffc0802032c6: a3 84 84 01  	sb	s8, 9(s1)
ffffffc0802032ca: 26 85	mv	a0, s1
ffffffc0802032cc: aa 70	ld	ra, 168(sp)
ffffffc0802032ce: 0a 74	ld	s0, 160(sp)
ffffffc0802032d0: ea 64	ld	s1, 152(sp)
ffffffc0802032d2: 4a 69	ld	s2, 144(sp)
ffffffc0802032d4: aa 69	ld	s3, 136(sp)
ffffffc0802032d6: 0a 6a	ld	s4, 128(sp)
ffffffc0802032d8: e6 7a	ld	s5, 120(sp)
ffffffc0802032da: 46 7b	ld	s6, 112(sp)
ffffffc0802032dc: a6 7b	ld	s7, 104(sp)
ffffffc0802032de: 06 7c	ld	s8, 96(sp)
ffffffc0802032e0: 4d 61	addi	sp, sp, 176
ffffffc0802032e2: 82 80	ret
ffffffc0802032e4: 3a 89	mv	s2, a4
ffffffc0802032e6: b6 89	mv	s3, a3
ffffffc0802032e8: b2 8a	mv	s5, a2
ffffffc0802032ea: 2e 8b	mv	s6, a1
ffffffc0802032ec: 03 ba 04 00  	ld	s4, 0(s1)
ffffffc0802032f0: 03 65 4a 03  	lwu	a0, 52(s4)
ffffffc0802032f4: 83 c5 94 00  	lbu	a1, 9(s1)
ffffffc0802032f8: 13 76 45 00  	andi	a2, a0, 4
ffffffc0802032fc: 09 ea	bnez	a2, 0xffffffc08020330e <.Lpcrel_hi168+0xa>
ffffffc0802032fe: 13 b6 15 00  	seqz	a2, a1
ffffffc080203302: e5 c1	beqz	a1, 0xffffffc0802033e2 <.Lpcrel_hi167>

ffffffc080203304 <.Lpcrel_hi168>:
ffffffc080203304: 17 75 00 00  	auipc	a0, 7
ffffffc080203308: 93 05 b5 7d  	addi	a1, a0, 2011
ffffffc08020330c: f9 a8	j	0xffffffc0802033ea <.Lpcrel_hi167+0x8>
ffffffc08020330e: 85 e1	bnez	a1, 0xffffffc08020332e <.Lpcrel_hi170+0x14>
ffffffc080203310: 83 35 8a 02  	ld	a1, 40(s4)
ffffffc080203314: 03 35 0a 02  	ld	a0, 32(s4)
ffffffc080203318: 94 6d	ld	a3, 24(a1)

ffffffc08020331a <.Lpcrel_hi170>:
ffffffc08020331a: 97 65 00 00  	auipc	a1, 6
ffffffc08020331e: 93 85 95 75  	addi	a1, a1, 1881
ffffffc080203322: 0d 46	li	a2, 3
ffffffc080203324: 82 96	jalr	a3
ffffffc080203326: 85 4b	li	s7, 1
ffffffc080203328: 49 fd	bnez	a0, 0xffffffc0802032c2 <core::fmt::builders::DebugStruct::field::he5a3d362635258e2+0x24>
ffffffc08020332a: 03 25 4a 03  	lw	a0, 52(s4)
ffffffc08020332e: 85 4b	li	s7, 1
ffffffc080203330: a3 07 74 f7  	sb	s7, -145(s0)
ffffffc080203334: 83 35 0a 02  	ld	a1, 32(s4)
ffffffc080203338: 03 36 8a 02  	ld	a2, 40(s4)
ffffffc08020333c: 23 38 b4 f4  	sd	a1, -176(s0)
ffffffc080203340: 23 3c c4 f4  	sd	a2, -168(s0)
ffffffc080203344: 93 05 f4 f6  	addi	a1, s0, -145
ffffffc080203348: 23 30 b4 f6  	sd	a1, -160(s0)
ffffffc08020334c: 83 25 0a 03  	lw	a1, 48(s4)
ffffffc080203350: 03 46 8a 03  	lbu	a2, 56(s4)
ffffffc080203354: 83 36 0a 00  	ld	a3, 0(s4)
ffffffc080203358: 03 37 8a 00  	ld	a4, 8(s4)
ffffffc08020335c: 83 37 0a 01  	ld	a5, 16(s4)
ffffffc080203360: 03 38 8a 01  	ld	a6, 24(s4)
ffffffc080203364: 23 22 a4 fa  	sw	a0, -92(s0)
ffffffc080203368: 23 20 b4 fa  	sw	a1, -96(s0)
ffffffc08020336c: 23 04 c4 fa  	sb	a2, -88(s0)
ffffffc080203370: 23 38 d4 f6  	sd	a3, -144(s0)
ffffffc080203374: 23 3c e4 f6  	sd	a4, -136(s0)
ffffffc080203378: 23 30 f4 f8  	sd	a5, -128(s0)
ffffffc08020337c: 23 34 04 f9  	sd	a6, -120(s0)
ffffffc080203380: 13 05 04 f5  	addi	a0, s0, -176
ffffffc080203384: 23 38 a4 f8  	sd	a0, -112(s0)

ffffffc080203388 <.Lpcrel_hi171>:
ffffffc080203388: 17 65 00 00  	auipc	a0, 6
ffffffc08020338c: 13 05 85 54  	addi	a0, a0, 1352
ffffffc080203390: 23 3c a4 f8  	sd	a0, -104(s0)
ffffffc080203394: 13 05 04 f5  	addi	a0, s0, -176
ffffffc080203398: da 85	mv	a1, s6
ffffffc08020339a: 56 86	mv	a2, s5
ffffffc08020339c: 97 00 00 00  	auipc	ra, 0
ffffffc0802033a0: e7 80 a0 11  	jalr	282(ra)
ffffffc0802033a4: 19 fd	bnez	a0, 0xffffffc0802032c2 <core::fmt::builders::DebugStruct::field::he5a3d362635258e2+0x24>

ffffffc0802033a6 <.Lpcrel_hi172>:
ffffffc0802033a6: 17 65 00 00  	auipc	a0, 6
ffffffc0802033aa: 93 05 25 6a  	addi	a1, a0, 1698
ffffffc0802033ae: 13 05 04 f5  	addi	a0, s0, -176
ffffffc0802033b2: 09 46	li	a2, 2
ffffffc0802033b4: 97 00 00 00  	auipc	ra, 0
ffffffc0802033b8: e7 80 20 10  	jalr	258(ra)
ffffffc0802033bc: 19 f1	bnez	a0, 0xffffffc0802032c2 <core::fmt::builders::DebugStruct::field::he5a3d362635258e2+0x24>
ffffffc0802033be: 93 05 04 f7  	addi	a1, s0, -144
ffffffc0802033c2: 4e 85	mv	a0, s3
ffffffc0802033c4: 02 99	jalr	s2
ffffffc0802033c6: e3 1e 05 ee  	bnez	a0, 0xffffffc0802032c2 <core::fmt::builders::DebugStruct::field::he5a3d362635258e2+0x24>
ffffffc0802033ca: 83 35 84 f9  	ld	a1, -104(s0)
ffffffc0802033ce: 03 35 04 f9  	ld	a0, -112(s0)
ffffffc0802033d2: 94 6d	ld	a3, 24(a1)

ffffffc0802033d4 <.Lpcrel_hi173>:
ffffffc0802033d4: 97 65 00 00  	auipc	a1, 6
ffffffc0802033d8: 93 85 25 6a  	addi	a1, a1, 1698
ffffffc0802033dc: 09 46	li	a2, 2
ffffffc0802033de: 82 96	jalr	a3
ffffffc0802033e0: 99 a8	j	0xffffffc080203436 <.Lpcrel_hi169+0x18>

ffffffc0802033e2 <.Lpcrel_hi167>:
ffffffc0802033e2: 17 65 00 00  	auipc	a0, 6
ffffffc0802033e6: 93 05 e5 68  	addi	a1, a0, 1678
ffffffc0802033ea: 83 36 8a 02  	ld	a3, 40(s4)
ffffffc0802033ee: 03 35 0a 02  	ld	a0, 32(s4)
ffffffc0802033f2: 94 6e	ld	a3, 24(a3)
ffffffc0802033f4: 09 06	addi	a2, a2, 2
ffffffc0802033f6: 82 96	jalr	a3
ffffffc0802033f8: 85 4b	li	s7, 1
ffffffc0802033fa: e3 14 05 ec  	bnez	a0, 0xffffffc0802032c2 <core::fmt::builders::DebugStruct::field::he5a3d362635258e2+0x24>
ffffffc0802033fe: 83 35 8a 02  	ld	a1, 40(s4)
ffffffc080203402: 03 35 0a 02  	ld	a0, 32(s4)
ffffffc080203406: 94 6d	ld	a3, 24(a1)
ffffffc080203408: da 85	mv	a1, s6
ffffffc08020340a: 56 86	mv	a2, s5
ffffffc08020340c: 82 96	jalr	a3
ffffffc08020340e: 85 4b	li	s7, 1
ffffffc080203410: e3 19 05 ea  	bnez	a0, 0xffffffc0802032c2 <core::fmt::builders::DebugStruct::field::he5a3d362635258e2+0x24>
ffffffc080203414: 83 35 8a 02  	ld	a1, 40(s4)
ffffffc080203418: 03 35 0a 02  	ld	a0, 32(s4)
ffffffc08020341c: 94 6d	ld	a3, 24(a1)

ffffffc08020341e <.Lpcrel_hi169>:
ffffffc08020341e: 97 65 00 00  	auipc	a1, 6
ffffffc080203422: 93 85 a5 62  	addi	a1, a1, 1578
ffffffc080203426: 09 46	li	a2, 2
ffffffc080203428: 82 96	jalr	a3
ffffffc08020342a: 85 4b	li	s7, 1
ffffffc08020342c: e3 1b 05 e8  	bnez	a0, 0xffffffc0802032c2 <core::fmt::builders::DebugStruct::field::he5a3d362635258e2+0x24>
ffffffc080203430: 4e 85	mv	a0, s3
ffffffc080203432: d2 85	mv	a1, s4
ffffffc080203434: 02 99	jalr	s2
ffffffc080203436: aa 8b	mv	s7, a0
ffffffc080203438: 69 b5	j	0xffffffc0802032c2 <core::fmt::builders::DebugStruct::field::he5a3d362635258e2+0x24>

ffffffc08020343a <core::result::unwrap_failed::h1c0df8a7653e48ac>:
ffffffc08020343a: 19 71	addi	sp, sp, -128
ffffffc08020343c: 86 fc	sd	ra, 120(sp)
ffffffc08020343e: a2 f8	sd	s0, 112(sp)
ffffffc080203440: 00 01	addi	s0, sp, 128

ffffffc080203442 <.Lpcrel_hi174>:
ffffffc080203442: 97 76 00 00  	auipc	a3, 7
ffffffc080203446: 93 86 66 a8  	addi	a3, a3, -1402
ffffffc08020344a: 23 30 d4 f8  	sd	a3, -128(s0)
ffffffc08020344e: 93 06 b0 02  	li	a3, 43
ffffffc080203452: 23 34 d4 f8  	sd	a3, -120(s0)
ffffffc080203456: 23 38 a4 f8  	sd	a0, -112(s0)
ffffffc08020345a: 23 3c b4 f8  	sd	a1, -104(s0)
ffffffc08020345e: 13 05 04 f8  	addi	a0, s0, -128
ffffffc080203462: 23 38 a4 fc  	sd	a0, -48(s0)

ffffffc080203466 <.Lpcrel_hi175>:
ffffffc080203466: 17 05 00 00  	auipc	a0, 0
ffffffc08020346a: 13 05 45 a5  	addi	a0, a0, -1452
ffffffc08020346e: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc080203472: 13 05 04 f9  	addi	a0, s0, -112
ffffffc080203476: 23 30 a4 fe  	sd	a0, -32(s0)

ffffffc08020347a <.Lpcrel_hi176>:
ffffffc08020347a: 17 05 00 00  	auipc	a0, 0
ffffffc08020347e: 13 05 05 91  	addi	a0, a0, -1776
ffffffc080203482: 23 34 a4 fe  	sd	a0, -24(s0)

ffffffc080203486 <.Lpcrel_hi177>:
ffffffc080203486: 17 65 00 00  	auipc	a0, 6
ffffffc08020348a: 13 05 a5 5c  	addi	a0, a0, 1482
ffffffc08020348e: 23 30 a4 fa  	sd	a0, -96(s0)
ffffffc080203492: 09 45	li	a0, 2
ffffffc080203494: 23 34 a4 fa  	sd	a0, -88(s0)
ffffffc080203498: 23 30 04 fc  	sd	zero, -64(s0)
ffffffc08020349c: 93 05 04 fd  	addi	a1, s0, -48
ffffffc0802034a0: 23 38 b4 fa  	sd	a1, -80(s0)
ffffffc0802034a4: 23 3c a4 fa  	sd	a0, -72(s0)
ffffffc0802034a8: 13 05 04 fa  	addi	a0, s0, -96
ffffffc0802034ac: b2 85	mv	a1, a2
ffffffc0802034ae: 97 00 00 00  	auipc	ra, 0
ffffffc0802034b2: e7 80 80 c0  	jalr	-1016(ra)
ffffffc0802034b6: 51 71	addi	sp, sp, -240
ffffffc0802034b8: 86 f5	sd	ra, 232(sp)
ffffffc0802034ba: a2 f1	sd	s0, 224(sp)
ffffffc0802034bc: a6 ed	sd	s1, 216(sp)
ffffffc0802034be: ca e9	sd	s2, 208(sp)
ffffffc0802034c0: ce e5	sd	s3, 200(sp)
ffffffc0802034c2: d2 e1	sd	s4, 192(sp)
ffffffc0802034c4: 56 fd	sd	s5, 184(sp)
ffffffc0802034c6: 5a f9	sd	s6, 176(sp)
ffffffc0802034c8: 5e f5	sd	s7, 168(sp)
ffffffc0802034ca: 62 f1	sd	s8, 160(sp)
ffffffc0802034cc: 66 ed	sd	s9, 152(sp)
ffffffc0802034ce: 6a e9	sd	s10, 144(sp)
ffffffc0802034d0: 6e e5	sd	s11, 136(sp)
ffffffc0802034d2: 80 19	addi	s0, sp, 240
ffffffc0802034d4: 32 8d	mv	s10, a2
ffffffc0802034d6: 81 49	li	s3, 0
ffffffc0802034d8: 01 4b	li	s6, 0
ffffffc0802034da: 81 4c	li	s9, 0
ffffffc0802034dc: 81 4d	li	s11, 0
ffffffc0802034de: 37 06 ff fe  	lui	a2, 1044464
ffffffc0802034e2: 9b 0b f6 ef  	addiw	s7, a2, -257
ffffffc0802034e6: 13 96 0b 02  	slli	a2, s7, 32
ffffffc0802034ea: b2 9b	add	s7, s7, a2
ffffffc0802034ec: 37 16 0a 0a  	lui	a2, 41121
ffffffc0802034f0: 9b 04 a6 a0  	addiw	s1, a2, -1526
ffffffc0802034f4: 13 99 04 02  	slli	s2, s1, 32
ffffffc0802034f8: 26 99	add	s2, s2, s1
ffffffc0802034fa: ae 84	mv	s1, a1
ffffffc0802034fc: 29 4c	li	s8, 10
ffffffc0802034fe: 23 24 84 f9  	sw	s8, -120(s0)
ffffffc080203502: 0c 69	ld	a1, 16(a0)
ffffffc080203504: 23 34 b4 f4  	sd	a1, -184(s0)
ffffffc080203508: 0c 61	ld	a1, 0(a0)
ffffffc08020350a: 23 30 b4 f4  	sd	a1, -192(s0)
ffffffc08020350e: 08 65	ld	a0, 8(a0)
ffffffc080203510: 23 3c a4 f2  	sd	a0, -200(s0)
ffffffc080203514: 03 45 84 f8  	lbu	a0, -120(s0)
ffffffc080203518: 23 3c a4 f0  	sd	a0, -232(s0)
ffffffc08020351c: 13 85 84 00  	addi	a0, s1, 8
ffffffc080203520: 23 30 a4 f2  	sd	a0, -224(s0)

ffffffc080203524 <.Lpcrel_hi178>:
ffffffc080203524: 17 65 00 00  	auipc	a0, 6
ffffffc080203528: 13 05 a5 c0  	addi	a0, a0, -1014
ffffffc08020352c: 23 38 a4 f2  	sd	a0, -208(s0)
ffffffc080203530: 23 34 94 f2  	sd	s1, -216(s0)
ffffffc080203534: 2d a0	j	0xffffffc08020355e <.Lpcrel_hi178+0x3a>
ffffffc080203536: 33 05 b6 00  	add	a0, a2, a1
ffffffc08020353a: 03 45 f5 ff  	lbu	a0, -1(a0)
ffffffc08020353e: 59 15	addi	a0, a0, -10
ffffffc080203540: 13 35 15 00  	seqz	a0, a0
ffffffc080203544: 83 36 84 f4  	ld	a3, -184(s0)
ffffffc080203548: 23 80 a6 00  	sb	a0, 0(a3)
ffffffc08020354c: 03 35 84 f3  	ld	a0, -200(s0)
ffffffc080203550: 14 6d	ld	a3, 24(a0)
ffffffc080203552: 03 35 04 f4  	ld	a0, -192(s0)
ffffffc080203556: 82 96	jalr	a3
ffffffc080203558: d2 89	mv	s3, s4
ffffffc08020355a: 63 1f 05 14  	bnez	a0, 0xffffffc0802036b8 <.Lpcrel_hi179+0xec>
ffffffc08020355e: 13 f5 fd 0f  	andi	a0, s11, 255
ffffffc080203562: 63 19 05 14  	bnez	a0, 0xffffffc0802036b4 <.Lpcrel_hi179+0xe8>
ffffffc080203566: 63 75 9d 01  	bgeu	s10, s9, 0xffffffc080203570 <.Lpcrel_hi178+0x4c>
ffffffc08020356a: e5 a8	j	0xffffffc080203662 <.Lpcrel_hi179+0x96>
ffffffc08020356c: 63 6b 9d 0f  	bltu	s10, s9, 0xffffffc080203662 <.Lpcrel_hi179+0x96>
ffffffc080203570: b3 08 9d 41  	sub	a7, s10, s9
ffffffc080203574: 33 85 94 01  	add	a0, s1, s9
ffffffc080203578: c1 45	li	a1, 16
ffffffc08020357a: 63 ff b8 00  	bgeu	a7, a1, 0xffffffc080203598 <.Lpcrel_hi178+0x74>
ffffffc08020357e: 63 01 9d 0f  	beq	s10, s9, 0xffffffc080203660 <.Lpcrel_hi179+0x94>
ffffffc080203582: 81 46	li	a3, 0
ffffffc080203584: b3 05 d5 00  	add	a1, a0, a3
ffffffc080203588: 83 c5 05 00  	lbu	a1, 0(a1)
ffffffc08020358c: 63 86 85 0b  	beq	a1, s8, 0xffffffc080203638 <.Lpcrel_hi179+0x6c>
ffffffc080203590: 85 06	addi	a3, a3, 1
ffffffc080203592: e3 99 d8 fe  	bne	a7, a3, 0xffffffc080203584 <.Lpcrel_hi178+0x60>
ffffffc080203596: e9 a0	j	0xffffffc080203660 <.Lpcrel_hi179+0x94>
ffffffc080203598: 13 06 75 00  	addi	a2, a0, 7
ffffffc08020359c: 61 9a	andi	a2, a2, -8
ffffffc08020359e: 63 15 a6 04  	bne	a2, a0, 0xffffffc0802035e8 <.Lpcrel_hi179+0x1c>
ffffffc0802035a2: 81 45	li	a1, 0
ffffffc0802035a4: 13 88 08 ff  	addi	a6, a7, -16
ffffffc0802035a8: 03 37 04 f2  	ld	a4, -224(s0)
ffffffc0802035ac: 66 97	add	a4, a4, s9
ffffffc0802035ae: b3 07 b5 00  	add	a5, a0, a1
ffffffc0802035b2: 9c 63	ld	a5, 0(a5)
ffffffc0802035b4: 33 06 b7 00  	add	a2, a4, a1
ffffffc0802035b8: 10 62	ld	a2, 0(a2)
ffffffc0802035ba: b3 c6 27 01  	xor	a3, a5, s2
ffffffc0802035be: de 96	add	a3, a3, s7
ffffffc0802035c0: 93 c7 f7 ff  	not	a5, a5
ffffffc0802035c4: fd 8e	and	a3, a3, a5
ffffffc0802035c6: b3 47 26 01  	xor	a5, a2, s2
ffffffc0802035ca: de 97	add	a5, a5, s7

ffffffc0802035cc <.Lpcrel_hi179>:
ffffffc0802035cc: 97 a4 00 00  	auipc	s1, 10
ffffffc0802035d0: 83 b4 44 be  	ld	s1, -1052(s1)
ffffffc0802035d4: 13 46 f6 ff  	not	a2, a2
ffffffc0802035d8: 7d 8e	and	a2, a2, a5
ffffffc0802035da: 55 8e	or	a2, a2, a3
ffffffc0802035dc: 65 8e	and	a2, a2, s1
ffffffc0802035de: 05 ea	bnez	a2, 0xffffffc08020360e <.Lpcrel_hi179+0x42>
ffffffc0802035e0: c1 05	addi	a1, a1, 16
ffffffc0802035e2: e3 76 b8 fc  	bgeu	a6, a1, 0xffffffc0802035ae <.Lpcrel_hi178+0x8a>
ffffffc0802035e6: 25 a0	j	0xffffffc08020360e <.Lpcrel_hi179+0x42>
ffffffc0802035e8: b3 05 a6 40  	sub	a1, a2, a0
ffffffc0802035ec: 63 e3 15 01  	bltu	a1, a7, 0xffffffc0802035f2 <.Lpcrel_hi179+0x26>
ffffffc0802035f0: c6 85	mv	a1, a7
ffffffc0802035f2: 81 46	li	a3, 0
ffffffc0802035f4: 33 07 d5 00  	add	a4, a0, a3
ffffffc0802035f8: 03 47 07 00  	lbu	a4, 0(a4)
ffffffc0802035fc: 63 0e 87 03  	beq	a4, s8, 0xffffffc080203638 <.Lpcrel_hi179+0x6c>
ffffffc080203600: 85 06	addi	a3, a3, 1
ffffffc080203602: e3 99 d5 fe  	bne	a1, a3, 0xffffffc0802035f4 <.Lpcrel_hi179+0x28>
ffffffc080203606: 13 88 08 ff  	addi	a6, a7, -16
ffffffc08020360a: e3 7f b8 f8  	bgeu	a6, a1, 0xffffffc0802035a8 <.Lpcrel_hi178+0x84>
ffffffc08020360e: 63 8f 15 09  	beq	a1, a7, 0xffffffc0802036ac <.Lpcrel_hi179+0xe0>
ffffffc080203612: 81 46	li	a3, 0
ffffffc080203614: 2e 95	add	a0, a0, a1
ffffffc080203616: 33 06 bd 40  	sub	a2, s10, a1
ffffffc08020361a: 33 06 96 41  	sub	a2, a2, s9
ffffffc08020361e: 83 34 84 f2  	ld	s1, -216(s0)
ffffffc080203622: 33 07 d5 00  	add	a4, a0, a3
ffffffc080203626: 03 47 07 00  	lbu	a4, 0(a4)
ffffffc08020362a: 63 06 87 01  	beq	a4, s8, 0xffffffc080203636 <.Lpcrel_hi179+0x6a>
ffffffc08020362e: 85 06	addi	a3, a3, 1
ffffffc080203630: e3 19 d6 fe  	bne	a2, a3, 0xffffffc080203622 <.Lpcrel_hi179+0x56>
ffffffc080203634: 35 a0	j	0xffffffc080203660 <.Lpcrel_hi179+0x94>
ffffffc080203636: ae 96	add	a3, a3, a1
ffffffc080203638: e6 96	add	a3, a3, s9
ffffffc08020363a: 93 8c 16 00  	addi	s9, a3, 1
ffffffc08020363e: 13 b5 1c 00  	seqz	a0, s9
ffffffc080203642: b3 35 9d 01  	sltu	a1, s10, s9
ffffffc080203646: 4d 8d	or	a0, a0, a1
ffffffc080203648: 15 f1	bnez	a0, 0xffffffc08020356c <.Lpcrel_hi178+0x48>
ffffffc08020364a: a6 96	add	a3, a3, s1
ffffffc08020364c: 03 c5 06 00  	lbu	a0, 0(a3)
ffffffc080203650: 83 35 84 f1  	ld	a1, -232(s0)
ffffffc080203654: e3 1c b5 f0  	bne	a0, a1, 0xffffffc08020356c <.Lpcrel_hi178+0x48>
ffffffc080203658: 81 4d	li	s11, 0
ffffffc08020365a: 66 8a	mv	s4, s9
ffffffc08020365c: e6 8a	mv	s5, s9
ffffffc08020365e: 05 a0	j	0xffffffc08020367e <.Lpcrel_hi179+0xb2>
ffffffc080203660: ea 8c	mv	s9, s10
ffffffc080203662: 13 75 fb 0f  	andi	a0, s6, 255
ffffffc080203666: 33 35 a0 00  	snez	a0, a0
ffffffc08020366a: b3 c5 a9 01  	xor	a1, s3, s10
ffffffc08020366e: 93 b5 15 00  	seqz	a1, a1
ffffffc080203672: 4d 8d	or	a0, a0, a1
ffffffc080203674: 05 4b	li	s6, 1
ffffffc080203676: 4e 8a	mv	s4, s3
ffffffc080203678: 85 4d	li	s11, 1
ffffffc08020367a: ea 8a	mv	s5, s10
ffffffc08020367c: 05 ed	bnez	a0, 0xffffffc0802036b4 <.Lpcrel_hi179+0xe8>
ffffffc08020367e: 03 35 84 f4  	ld	a0, -184(s0)
ffffffc080203682: 03 45 05 00  	lbu	a0, 0(a0)
ffffffc080203686: 19 c9	beqz	a0, 0xffffffc08020369c <.Lpcrel_hi179+0xd0>
ffffffc080203688: 03 35 84 f3  	ld	a0, -200(s0)
ffffffc08020368c: 14 6d	ld	a3, 24(a0)
ffffffc08020368e: 11 46	li	a2, 4
ffffffc080203690: 03 35 04 f4  	ld	a0, -192(s0)
ffffffc080203694: 83 35 04 f3  	ld	a1, -208(s0)
ffffffc080203698: 82 96	jalr	a3
ffffffc08020369a: 19 ed	bnez	a0, 0xffffffc0802036b8 <.Lpcrel_hi179+0xec>
ffffffc08020369c: b3 85 34 01  	add	a1, s1, s3
ffffffc0802036a0: 33 86 3a 41  	sub	a2, s5, s3
ffffffc0802036a4: e3 99 3a e9  	bne	s5, s3, 0xffffffc080203536 <.Lpcrel_hi178+0x12>
ffffffc0802036a8: 01 45	li	a0, 0
ffffffc0802036aa: 69 bd	j	0xffffffc080203544 <.Lpcrel_hi178+0x20>
ffffffc0802036ac: ea 8c	mv	s9, s10
ffffffc0802036ae: 83 34 84 f2  	ld	s1, -216(s0)
ffffffc0802036b2: 45 bf	j	0xffffffc080203662 <.Lpcrel_hi179+0x96>
ffffffc0802036b4: 01 45	li	a0, 0
ffffffc0802036b6: 11 a0	j	0xffffffc0802036ba <.Lpcrel_hi179+0xee>
ffffffc0802036b8: 05 45	li	a0, 1
ffffffc0802036ba: ae 70	ld	ra, 232(sp)
ffffffc0802036bc: 0e 74	ld	s0, 224(sp)
ffffffc0802036be: ee 64	ld	s1, 216(sp)
ffffffc0802036c0: 4e 69	ld	s2, 208(sp)
ffffffc0802036c2: ae 69	ld	s3, 200(sp)
ffffffc0802036c4: 0e 6a	ld	s4, 192(sp)
ffffffc0802036c6: ea 7a	ld	s5, 184(sp)
ffffffc0802036c8: 4a 7b	ld	s6, 176(sp)
ffffffc0802036ca: aa 7b	ld	s7, 168(sp)
ffffffc0802036cc: 0a 7c	ld	s8, 160(sp)
ffffffc0802036ce: ea 6c	ld	s9, 152(sp)
ffffffc0802036d0: 4a 6d	ld	s10, 144(sp)
ffffffc0802036d2: aa 6d	ld	s11, 136(sp)
ffffffc0802036d4: 6d 61	addi	sp, sp, 240
ffffffc0802036d6: 82 80	ret
ffffffc0802036d8: 79 71	addi	sp, sp, -48
ffffffc0802036da: 06 f4	sd	ra, 40(sp)
ffffffc0802036dc: 22 f0	sd	s0, 32(sp)
ffffffc0802036de: 26 ec	sd	s1, 24(sp)
ffffffc0802036e0: 4a e8	sd	s2, 16(sp)
ffffffc0802036e2: 4e e4	sd	s3, 8(sp)
ffffffc0802036e4: 52 e0	sd	s4, 0(sp)
ffffffc0802036e6: 00 18	addi	s0, sp, 48
ffffffc0802036e8: 04 69	ld	s1, 16(a0)
ffffffc0802036ea: 03 c6 04 00  	lbu	a2, 0(s1)
ffffffc0802036ee: 03 39 05 00  	ld	s2, 0(a0)
ffffffc0802036f2: 03 3a 85 00  	ld	s4, 8(a0)
ffffffc0802036f6: ae 89	mv	s3, a1
ffffffc0802036f8: 05 c6	beqz	a2, 0xffffffc080203720 <.Lpcrel_hi180+0x22>
ffffffc0802036fa: 83 36 8a 01  	ld	a3, 24(s4)

ffffffc0802036fe <.Lpcrel_hi180>:
ffffffc0802036fe: 17 65 00 00  	auipc	a0, 6
ffffffc080203702: 93 05 05 a3  	addi	a1, a0, -1488
ffffffc080203706: 11 46	li	a2, 4
ffffffc080203708: 4a 85	mv	a0, s2
ffffffc08020370a: 82 96	jalr	a3
ffffffc08020370c: 11 c9	beqz	a0, 0xffffffc080203720 <.Lpcrel_hi180+0x22>
ffffffc08020370e: 05 45	li	a0, 1
ffffffc080203710: a2 70	ld	ra, 40(sp)
ffffffc080203712: 02 74	ld	s0, 32(sp)
ffffffc080203714: e2 64	ld	s1, 24(sp)
ffffffc080203716: 42 69	ld	s2, 16(sp)
ffffffc080203718: a2 69	ld	s3, 8(sp)
ffffffc08020371a: 02 6a	ld	s4, 0(sp)
ffffffc08020371c: 45 61	addi	sp, sp, 48
ffffffc08020371e: 82 80	ret
ffffffc080203720: 1b 85 09 00  	sext.w	a0, s3
ffffffc080203724: 59 15	addi	a0, a0, -10
ffffffc080203726: 13 35 15 00  	seqz	a0, a0
ffffffc08020372a: 23 80 a4 00  	sb	a0, 0(s1)
ffffffc08020372e: 83 37 0a 02  	ld	a5, 32(s4)
ffffffc080203732: 4a 85	mv	a0, s2
ffffffc080203734: ce 85	mv	a1, s3
ffffffc080203736: a2 70	ld	ra, 40(sp)
ffffffc080203738: 02 74	ld	s0, 32(sp)
ffffffc08020373a: e2 64	ld	s1, 24(sp)
ffffffc08020373c: 42 69	ld	s2, 16(sp)
ffffffc08020373e: a2 69	ld	s3, 8(sp)
ffffffc080203740: 02 6a	ld	s4, 0(sp)
ffffffc080203742: 45 61	addi	sp, sp, 48
ffffffc080203744: 82 87	jr	a5
ffffffc080203746: 41 11	addi	sp, sp, -16
ffffffc080203748: 06 e4	sd	ra, 8(sp)
ffffffc08020374a: 22 e0	sd	s0, 0(sp)
ffffffc08020374c: 00 08	addi	s0, sp, 16

ffffffc08020374e <.Lpcrel_hi181>:
ffffffc08020374e: 17 66 00 00  	auipc	a2, 6
ffffffc080203752: 13 06 26 33  	addi	a2, a2, 818
ffffffc080203756: ae 86	mv	a3, a1
ffffffc080203758: b2 85	mv	a1, a2
ffffffc08020375a: 36 86	mv	a2, a3
ffffffc08020375c: a2 60	ld	ra, 8(sp)
ffffffc08020375e: 02 64	ld	s0, 0(sp)
ffffffc080203760: 41 01	addi	sp, sp, 16
ffffffc080203762: 17 f3 ff ff  	auipc	t1, 1048575
ffffffc080203766: 67 00 e3 e4  	jr	-434(t1)

ffffffc08020376a <_$LT$core..num..nonzero..NonZero$LT$usize$GT$$u20$as$u20$core..fmt..Debug$GT$::fmt::h93b720daf2f82c2d>:
ffffffc08020376a: 75 71	addi	sp, sp, -144
ffffffc08020376c: 06 e5	sd	ra, 136(sp)
ffffffc08020376e: 22 e1	sd	s0, 128(sp)
ffffffc080203770: 00 09	addi	s0, sp, 144
ffffffc080203772: 2e 88	mv	a6, a1
ffffffc080203774: 83 e5 45 03  	lwu	a1, 52(a1)
ffffffc080203778: 08 61	ld	a0, 0(a0)
ffffffc08020377a: 13 f6 05 01  	andi	a2, a1, 16
ffffffc08020377e: 09 ee	bnez	a2, 0xffffffc080203798 <_$LT$core..num..nonzero..NonZero$LT$usize$GT$$u20$as$u20$core..fmt..Debug$GT$::fmt::h93b720daf2f82c2d+0x2e>
ffffffc080203780: 93 f5 05 02  	andi	a1, a1, 32
ffffffc080203784: bd e1	bnez	a1, 0xffffffc0802037ea <.Lpcrel_hi182+0xa>
ffffffc080203786: 85 45	li	a1, 1
ffffffc080203788: 42 86	mv	a2, a6
ffffffc08020378a: aa 60	ld	ra, 136(sp)
ffffffc08020378c: 0a 64	ld	s0, 128(sp)
ffffffc08020378e: 49 61	addi	sp, sp, 144
ffffffc080203790: 17 f3 ff ff  	auipc	t1, 1048575
ffffffc080203794: 67 00 83 76  	jr	1896(t1)
ffffffc080203798: 93 06 10 08  	li	a3, 129
ffffffc08020379c: 93 05 f4 fe  	addi	a1, s0, -17
ffffffc0802037a0: 29 46	li	a2, 10
ffffffc0802037a2: 09 a8	j	0xffffffc0802037b4 <_$LT$core..num..nonzero..NonZero$LT$usize$GT$$u20$as$u20$core..fmt..Debug$GT$::fmt::h93b720daf2f82c2d+0x4a>
ffffffc0802037a4: 11 81	srli	a0, a0, 4
ffffffc0802037a6: be 96	add	a3, a3, a5
ffffffc0802037a8: 23 80 d5 00  	sb	a3, 0(a1)
ffffffc0802037ac: fd 15	addi	a1, a1, -1
ffffffc0802037ae: 93 06 f7 ff  	addi	a3, a4, -1
ffffffc0802037b2: 19 c9	beqz	a0, 0xffffffc0802037c8 <_$LT$core..num..nonzero..NonZero$LT$usize$GT$$u20$as$u20$core..fmt..Debug$GT$::fmt::h93b720daf2f82c2d+0x5e>
ffffffc0802037b4: 36 87	mv	a4, a3
ffffffc0802037b6: 93 76 f5 00  	andi	a3, a0, 15
ffffffc0802037ba: 93 07 00 03  	li	a5, 48
ffffffc0802037be: e3 e3 c6 fe  	bltu	a3, a2, 0xffffffc0802037a4 <_$LT$core..num..nonzero..NonZero$LT$usize$GT$$u20$as$u20$core..fmt..Debug$GT$::fmt::h93b720daf2f82c2d+0x3a>
ffffffc0802037c2: 93 07 70 05  	li	a5, 87
ffffffc0802037c6: f9 bf	j	0xffffffc0802037a4 <_$LT$core..num..nonzero..NonZero$LT$usize$GT$$u20$as$u20$core..fmt..Debug$GT$::fmt::h93b720daf2f82c2d+0x3a>
ffffffc0802037c8: 13 05 e7 ff  	addi	a0, a4, -2
ffffffc0802037cc: 93 05 00 08  	li	a1, 128
ffffffc0802037d0: 63 e0 a5 08  	bltu	a1, a0, 0xffffffc080203850 <.Lpcrel_hi183+0x1e>
ffffffc0802037d4: 93 07 10 08  	li	a5, 129
ffffffc0802037d8: 95 8f	sub	a5, a5, a3
ffffffc0802037da: 13 07 04 f7  	addi	a4, s0, -144
ffffffc0802037de: 2a 97	add	a4, a4, a0

ffffffc0802037e0 <.Lpcrel_hi182>:
ffffffc0802037e0: 17 65 00 00  	auipc	a0, 6
ffffffc0802037e4: 13 06 c5 00  	addi	a2, a0, 12
ffffffc0802037e8: 89 a8	j	0xffffffc08020383a <.Lpcrel_hi183+0x8>
ffffffc0802037ea: 93 06 10 08  	li	a3, 129
ffffffc0802037ee: 93 05 f4 fe  	addi	a1, s0, -17
ffffffc0802037f2: 29 46	li	a2, 10
ffffffc0802037f4: 09 a8	j	0xffffffc080203806 <.Lpcrel_hi182+0x26>
ffffffc0802037f6: 11 81	srli	a0, a0, 4
ffffffc0802037f8: be 96	add	a3, a3, a5
ffffffc0802037fa: 23 80 d5 00  	sb	a3, 0(a1)
ffffffc0802037fe: fd 15	addi	a1, a1, -1
ffffffc080203800: 93 06 f7 ff  	addi	a3, a4, -1
ffffffc080203804: 19 c9	beqz	a0, 0xffffffc08020381a <.Lpcrel_hi182+0x3a>
ffffffc080203806: 36 87	mv	a4, a3
ffffffc080203808: 93 76 f5 00  	andi	a3, a0, 15
ffffffc08020380c: 93 07 00 03  	li	a5, 48
ffffffc080203810: e3 e3 c6 fe  	bltu	a3, a2, 0xffffffc0802037f6 <.Lpcrel_hi182+0x16>
ffffffc080203814: 93 07 70 03  	li	a5, 55
ffffffc080203818: f9 bf	j	0xffffffc0802037f6 <.Lpcrel_hi182+0x16>
ffffffc08020381a: 13 05 e7 ff  	addi	a0, a4, -2
ffffffc08020381e: 93 05 00 08  	li	a1, 128
ffffffc080203822: 63 e7 a5 02  	bltu	a1, a0, 0xffffffc080203850 <.Lpcrel_hi183+0x1e>
ffffffc080203826: 93 07 10 08  	li	a5, 129
ffffffc08020382a: 95 8f	sub	a5, a5, a3
ffffffc08020382c: 13 07 04 f7  	addi	a4, s0, -144
ffffffc080203830: 2a 97	add	a4, a4, a0

ffffffc080203832 <.Lpcrel_hi183>:
ffffffc080203832: 17 65 00 00  	auipc	a0, 6
ffffffc080203836: 13 06 a5 fb  	addi	a2, a0, -70
ffffffc08020383a: 85 45	li	a1, 1
ffffffc08020383c: 89 46	li	a3, 2
ffffffc08020383e: 42 85	mv	a0, a6
ffffffc080203840: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080203844: e7 80 e0 f4  	jalr	-178(ra)
ffffffc080203848: aa 60	ld	ra, 136(sp)
ffffffc08020384a: 0a 64	ld	s0, 128(sp)
ffffffc08020384c: 49 61	addi	sp, sp, 144
ffffffc08020384e: 82 80	ret
ffffffc080203850: 97 00 00 00  	auipc	ra, 0
ffffffc080203854: e7 80 c0 10  	jalr	268(ra)

ffffffc080203858 <core::fmt::num::_$LT$impl$u20$core..fmt..Debug$u20$for$u20$u32$GT$::fmt::h7a32e7e8b386b29c>:
ffffffc080203858: 75 71	addi	sp, sp, -144
ffffffc08020385a: 06 e5	sd	ra, 136(sp)
ffffffc08020385c: 22 e1	sd	s0, 128(sp)
ffffffc08020385e: 00 09	addi	s0, sp, 144
ffffffc080203860: 2e 88	mv	a6, a1
ffffffc080203862: 83 e5 45 03  	lwu	a1, 52(a1)
ffffffc080203866: 13 f6 05 01  	andi	a2, a1, 16
ffffffc08020386a: 19 ee	bnez	a2, 0xffffffc080203888 <core::fmt::num::_$LT$impl$u20$core..fmt..Debug$u20$for$u20$u32$GT$::fmt::h7a32e7e8b386b29c+0x30>
ffffffc08020386c: 93 f5 05 02  	andi	a1, a1, 32
ffffffc080203870: bd e5	bnez	a1, 0xffffffc0802038de <.Lpcrel_hi184+0xa>
ffffffc080203872: 03 65 05 00  	lwu	a0, 0(a0)
ffffffc080203876: 85 45	li	a1, 1
ffffffc080203878: 42 86	mv	a2, a6
ffffffc08020387a: aa 60	ld	ra, 136(sp)
ffffffc08020387c: 0a 64	ld	s0, 128(sp)
ffffffc08020387e: 49 61	addi	sp, sp, 144
ffffffc080203880: 17 f3 ff ff  	auipc	t1, 1048575
ffffffc080203884: 67 00 83 67  	jr	1656(t1)
ffffffc080203888: 08 41	lw	a0, 0(a0)
ffffffc08020388a: 93 06 10 08  	li	a3, 129
ffffffc08020388e: 93 05 f4 fe  	addi	a1, s0, -17
ffffffc080203892: 29 46	li	a2, 10
ffffffc080203894: 11 a8	j	0xffffffc0802038a8 <core::fmt::num::_$LT$impl$u20$core..fmt..Debug$u20$for$u20$u32$GT$::fmt::h7a32e7e8b386b29c+0x50>
ffffffc080203896: 1b 55 45 00  	srliw	a0, a0, 4
ffffffc08020389a: be 96	add	a3, a3, a5
ffffffc08020389c: 23 80 d5 00  	sb	a3, 0(a1)
ffffffc0802038a0: fd 15	addi	a1, a1, -1
ffffffc0802038a2: 93 06 f7 ff  	addi	a3, a4, -1
ffffffc0802038a6: 19 c9	beqz	a0, 0xffffffc0802038bc <core::fmt::num::_$LT$impl$u20$core..fmt..Debug$u20$for$u20$u32$GT$::fmt::h7a32e7e8b386b29c+0x64>
ffffffc0802038a8: 36 87	mv	a4, a3
ffffffc0802038aa: 93 76 f5 00  	andi	a3, a0, 15
ffffffc0802038ae: 93 07 00 03  	li	a5, 48
ffffffc0802038b2: e3 e2 c6 fe  	bltu	a3, a2, 0xffffffc080203896 <core::fmt::num::_$LT$impl$u20$core..fmt..Debug$u20$for$u20$u32$GT$::fmt::h7a32e7e8b386b29c+0x3e>
ffffffc0802038b6: 93 07 70 05  	li	a5, 87
ffffffc0802038ba: f1 bf	j	0xffffffc080203896 <core::fmt::num::_$LT$impl$u20$core..fmt..Debug$u20$for$u20$u32$GT$::fmt::h7a32e7e8b386b29c+0x3e>
ffffffc0802038bc: 13 05 e7 ff  	addi	a0, a4, -2
ffffffc0802038c0: 93 05 00 08  	li	a1, 128
ffffffc0802038c4: 63 e2 a5 08  	bltu	a1, a0, 0xffffffc080203948 <.Lpcrel_hi185+0x1e>
ffffffc0802038c8: 93 07 10 08  	li	a5, 129
ffffffc0802038cc: 95 8f	sub	a5, a5, a3
ffffffc0802038ce: 13 07 04 f7  	addi	a4, s0, -144
ffffffc0802038d2: 2a 97	add	a4, a4, a0

ffffffc0802038d4 <.Lpcrel_hi184>:
ffffffc0802038d4: 17 65 00 00  	auipc	a0, 6
ffffffc0802038d8: 13 06 85 f1  	addi	a2, a0, -232
ffffffc0802038dc: 99 a8	j	0xffffffc080203932 <.Lpcrel_hi185+0x8>
ffffffc0802038de: 08 41	lw	a0, 0(a0)
ffffffc0802038e0: 93 06 10 08  	li	a3, 129
ffffffc0802038e4: 93 05 f4 fe  	addi	a1, s0, -17
ffffffc0802038e8: 29 46	li	a2, 10
ffffffc0802038ea: 11 a8	j	0xffffffc0802038fe <.Lpcrel_hi184+0x2a>
ffffffc0802038ec: 1b 55 45 00  	srliw	a0, a0, 4
ffffffc0802038f0: be 96	add	a3, a3, a5
ffffffc0802038f2: 23 80 d5 00  	sb	a3, 0(a1)
ffffffc0802038f6: fd 15	addi	a1, a1, -1
ffffffc0802038f8: 93 06 f7 ff  	addi	a3, a4, -1
ffffffc0802038fc: 19 c9	beqz	a0, 0xffffffc080203912 <.Lpcrel_hi184+0x3e>
ffffffc0802038fe: 36 87	mv	a4, a3
ffffffc080203900: 93 76 f5 00  	andi	a3, a0, 15
ffffffc080203904: 93 07 00 03  	li	a5, 48
ffffffc080203908: e3 e2 c6 fe  	bltu	a3, a2, 0xffffffc0802038ec <.Lpcrel_hi184+0x18>
ffffffc08020390c: 93 07 70 03  	li	a5, 55
ffffffc080203910: f1 bf	j	0xffffffc0802038ec <.Lpcrel_hi184+0x18>
ffffffc080203912: 13 05 e7 ff  	addi	a0, a4, -2
ffffffc080203916: 93 05 00 08  	li	a1, 128
ffffffc08020391a: 63 e7 a5 02  	bltu	a1, a0, 0xffffffc080203948 <.Lpcrel_hi185+0x1e>
ffffffc08020391e: 93 07 10 08  	li	a5, 129
ffffffc080203922: 95 8f	sub	a5, a5, a3
ffffffc080203924: 13 07 04 f7  	addi	a4, s0, -144
ffffffc080203928: 2a 97	add	a4, a4, a0

ffffffc08020392a <.Lpcrel_hi185>:
ffffffc08020392a: 17 65 00 00  	auipc	a0, 6
ffffffc08020392e: 13 06 25 ec  	addi	a2, a0, -318
ffffffc080203932: 85 45	li	a1, 1
ffffffc080203934: 89 46	li	a3, 2
ffffffc080203936: 42 85	mv	a0, a6
ffffffc080203938: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc08020393c: e7 80 60 e5  	jalr	-426(ra)
ffffffc080203940: aa 60	ld	ra, 136(sp)
ffffffc080203942: 0a 64	ld	s0, 128(sp)
ffffffc080203944: 49 61	addi	sp, sp, 144
ffffffc080203946: 82 80	ret
ffffffc080203948: 97 00 00 00  	auipc	ra, 0
ffffffc08020394c: e7 80 40 01  	jalr	20(ra)

ffffffc080203950 <core::ops::function::FnOnce::call_once::h4b4067d0874ce707>:
ffffffc080203950: 41 11	addi	sp, sp, -16
ffffffc080203952: 06 e4	sd	ra, 8(sp)
ffffffc080203954: 22 e0	sd	s0, 0(sp)
ffffffc080203956: 00 08	addi	s0, sp, 16
ffffffc080203958: 08 61	ld	a0, 0(a0)
ffffffc08020395a: 01 a0	j	0xffffffc08020395a <core::ops::function::FnOnce::call_once::h4b4067d0874ce707+0xa>

ffffffc08020395c <core::slice::index::slice_start_index_len_fail::h00c1a67db2967b81>:
ffffffc08020395c: 59 71	addi	sp, sp, -112
ffffffc08020395e: 86 f4	sd	ra, 104(sp)
ffffffc080203960: a2 f0	sd	s0, 96(sp)
ffffffc080203962: 80 18	addi	s0, sp, 112
ffffffc080203964: 23 38 a4 f8  	sd	a0, -112(s0)
ffffffc080203968: 13 05 00 08  	li	a0, 128
ffffffc08020396c: 23 3c a4 f8  	sd	a0, -104(s0)
ffffffc080203970: 13 05 04 f9  	addi	a0, s0, -112
ffffffc080203974: 23 38 a4 fc  	sd	a0, -48(s0)

ffffffc080203978 <.Lpcrel_hi186>:
ffffffc080203978: 17 f5 ff ff  	auipc	a0, 1048575
ffffffc08020397c: 13 05 25 72  	addi	a0, a0, 1826
ffffffc080203980: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc080203984: 93 05 84 f9  	addi	a1, s0, -104
ffffffc080203988: 23 30 b4 fe  	sd	a1, -32(s0)
ffffffc08020398c: 23 34 a4 fe  	sd	a0, -24(s0)

ffffffc080203990 <.Lpcrel_hi187>:
ffffffc080203990: 17 65 00 00  	auipc	a0, 6
ffffffc080203994: 13 05 05 19  	addi	a0, a0, 400
ffffffc080203998: 23 30 a4 fa  	sd	a0, -96(s0)
ffffffc08020399c: 09 45	li	a0, 2
ffffffc08020399e: 23 34 a4 fa  	sd	a0, -88(s0)
ffffffc0802039a2: 23 30 04 fc  	sd	zero, -64(s0)
ffffffc0802039a6: 93 05 04 fd  	addi	a1, s0, -48
ffffffc0802039aa: 23 38 b4 fa  	sd	a1, -80(s0)
ffffffc0802039ae: 23 3c a4 fa  	sd	a0, -72(s0)

ffffffc0802039b2 <.Lpcrel_hi188>:
ffffffc0802039b2: 17 65 00 00  	auipc	a0, 6
ffffffc0802039b6: 93 05 e5 e3  	addi	a1, a0, -450
ffffffc0802039ba: 13 05 04 fa  	addi	a0, s0, -96
ffffffc0802039be: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc0802039c2: e7 80 80 6f  	jalr	1784(ra)

ffffffc0802039c6 <core::slice::index::slice_end_index_len_fail::h22f115b116541ff4>:
ffffffc0802039c6: 59 71	addi	sp, sp, -112
ffffffc0802039c8: 86 f4	sd	ra, 104(sp)
ffffffc0802039ca: a2 f0	sd	s0, 96(sp)
ffffffc0802039cc: 80 18	addi	s0, sp, 112
ffffffc0802039ce: 23 38 a4 f8  	sd	a0, -112(s0)
ffffffc0802039d2: 23 3c b4 f8  	sd	a1, -104(s0)
ffffffc0802039d6: 13 05 04 f9  	addi	a0, s0, -112
ffffffc0802039da: 23 38 a4 fc  	sd	a0, -48(s0)

ffffffc0802039de <.Lpcrel_hi189>:
ffffffc0802039de: 17 f5 ff ff  	auipc	a0, 1048575
ffffffc0802039e2: 13 05 c5 6b  	addi	a0, a0, 1724
ffffffc0802039e6: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc0802039ea: 93 05 84 f9  	addi	a1, s0, -104
ffffffc0802039ee: 23 30 b4 fe  	sd	a1, -32(s0)
ffffffc0802039f2: 23 34 a4 fe  	sd	a0, -24(s0)

ffffffc0802039f6 <.Lpcrel_hi190>:
ffffffc0802039f6: 17 65 00 00  	auipc	a0, 6
ffffffc0802039fa: 13 05 a5 14  	addi	a0, a0, 330
ffffffc0802039fe: 23 30 a4 fa  	sd	a0, -96(s0)
ffffffc080203a02: 09 45	li	a0, 2
ffffffc080203a04: 23 34 a4 fa  	sd	a0, -88(s0)
ffffffc080203a08: 23 30 04 fc  	sd	zero, -64(s0)
ffffffc080203a0c: 93 05 04 fd  	addi	a1, s0, -48
ffffffc080203a10: 23 38 b4 fa  	sd	a1, -80(s0)
ffffffc080203a14: 23 3c a4 fa  	sd	a0, -72(s0)
ffffffc080203a18: 13 05 04 fa  	addi	a0, s0, -96
ffffffc080203a1c: b2 85	mv	a1, a2
ffffffc080203a1e: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080203a22: e7 80 80 69  	jalr	1688(ra)

ffffffc080203a26 <core::slice::index::slice_index_order_fail::h22dce054f5a2f939>:
ffffffc080203a26: 59 71	addi	sp, sp, -112
ffffffc080203a28: 86 f4	sd	ra, 104(sp)
ffffffc080203a2a: a2 f0	sd	s0, 96(sp)
ffffffc080203a2c: 80 18	addi	s0, sp, 112
ffffffc080203a2e: 23 38 a4 f8  	sd	a0, -112(s0)
ffffffc080203a32: 23 3c b4 f8  	sd	a1, -104(s0)
ffffffc080203a36: 13 05 04 f9  	addi	a0, s0, -112
ffffffc080203a3a: 23 38 a4 fc  	sd	a0, -48(s0)

ffffffc080203a3e <.Lpcrel_hi191>:
ffffffc080203a3e: 17 f5 ff ff  	auipc	a0, 1048575
ffffffc080203a42: 13 05 c5 65  	addi	a0, a0, 1628
ffffffc080203a46: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc080203a4a: 93 05 84 f9  	addi	a1, s0, -104
ffffffc080203a4e: 23 30 b4 fe  	sd	a1, -32(s0)
ffffffc080203a52: 23 34 a4 fe  	sd	a0, -24(s0)

ffffffc080203a56 <.Lpcrel_hi192>:
ffffffc080203a56: 17 65 00 00  	auipc	a0, 6
ffffffc080203a5a: 13 05 25 13  	addi	a0, a0, 306
ffffffc080203a5e: 23 30 a4 fa  	sd	a0, -96(s0)
ffffffc080203a62: 09 45	li	a0, 2
ffffffc080203a64: 23 34 a4 fa  	sd	a0, -88(s0)
ffffffc080203a68: 23 30 04 fc  	sd	zero, -64(s0)
ffffffc080203a6c: 93 05 04 fd  	addi	a1, s0, -48
ffffffc080203a70: 23 38 b4 fa  	sd	a1, -80(s0)
ffffffc080203a74: 23 3c a4 fa  	sd	a0, -72(s0)

ffffffc080203a78 <.Lpcrel_hi193>:
ffffffc080203a78: 17 75 00 00  	auipc	a0, 7
ffffffc080203a7c: 93 05 05 39  	addi	a1, a0, 912
ffffffc080203a80: 13 05 04 fa  	addi	a0, s0, -96
ffffffc080203a84: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080203a88: e7 80 20 63  	jalr	1586(ra)

ffffffc080203a8c <core::option::unwrap_failed::h6a8d2ef34653b627>:
ffffffc080203a8c: 41 11	addi	sp, sp, -16
ffffffc080203a8e: 06 e4	sd	ra, 8(sp)
ffffffc080203a90: 22 e0	sd	s0, 0(sp)
ffffffc080203a92: 00 08	addi	s0, sp, 16
ffffffc080203a94: 2a 86	mv	a2, a0

ffffffc080203a96 <.Lpcrel_hi194>:
ffffffc080203a96: 17 65 00 00  	auipc	a0, 6
ffffffc080203a9a: 13 05 25 11  	addi	a0, a0, 274
ffffffc080203a9e: 93 05 b0 02  	li	a1, 43
ffffffc080203aa2: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080203aa6: e7 80 e0 64  	jalr	1614(ra)

ffffffc080203aaa <core::option::expect_failed::hdb52e72840bfaa89>:
ffffffc080203aaa: 1d 71	addi	sp, sp, -96
ffffffc080203aac: 86 ec	sd	ra, 88(sp)
ffffffc080203aae: a2 e8	sd	s0, 80(sp)
ffffffc080203ab0: 80 10	addi	s0, sp, 96
ffffffc080203ab2: 23 30 a4 fa  	sd	a0, -96(s0)
ffffffc080203ab6: 23 34 b4 fa  	sd	a1, -88(s0)
ffffffc080203aba: 13 05 04 fa  	addi	a0, s0, -96
ffffffc080203abe: 23 30 a4 fe  	sd	a0, -32(s0)

ffffffc080203ac2 <.Lpcrel_hi195>:
ffffffc080203ac2: 17 f5 ff ff  	auipc	a0, 1048575
ffffffc080203ac6: 13 05 85 3f  	addi	a0, a0, 1016
ffffffc080203aca: 23 34 a4 fe  	sd	a0, -24(s0)

ffffffc080203ace <.Lpcrel_hi196>:
ffffffc080203ace: 17 65 00 00  	auipc	a0, 6
ffffffc080203ad2: 13 05 a5 10  	addi	a0, a0, 266
ffffffc080203ad6: 23 38 a4 fa  	sd	a0, -80(s0)
ffffffc080203ada: 05 45	li	a0, 1
ffffffc080203adc: 23 3c a4 fa  	sd	a0, -72(s0)
ffffffc080203ae0: 23 38 04 fc  	sd	zero, -48(s0)
ffffffc080203ae4: 93 05 04 fe  	addi	a1, s0, -32
ffffffc080203ae8: 23 30 b4 fc  	sd	a1, -64(s0)
ffffffc080203aec: 23 34 a4 fc  	sd	a0, -56(s0)
ffffffc080203af0: 13 05 04 fb  	addi	a0, s0, -80
ffffffc080203af4: b2 85	mv	a1, a2
ffffffc080203af6: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080203afa: e7 80 00 5c  	jalr	1472(ra)

ffffffc080203afe <_$LT$kalloc..imp..GlobalHeap$u20$as$u20$core..alloc..global..GlobalAlloc$GT$::alloc::h6cbcbff1a3b32405>:
ffffffc080203afe: 41 11	addi	sp, sp, -16
ffffffc080203b00: 06 e4	sd	ra, 8(sp)
ffffffc080203b02: 22 e0	sd	s0, 0(sp)
ffffffc080203b04: 00 08	addi	s0, sp, 16
ffffffc080203b06: 09 46	li	a2, 2
ffffffc080203b08: 73 30 06 10  	csrc	sstatus, a2
ffffffc080203b0c: 73 26 00 10  	csrr	a2, sstatus
ffffffc080203b10: 09 8a	andi	a2, a2, 2
ffffffc080203b12: 01 c6	beqz	a2, 0xffffffc080203b1a <.Lpcrel_hi197>
ffffffc080203b14: 09 46	li	a2, 2
ffffffc080203b16: 73 20 06 10  	csrs	sstatus, a2

ffffffc080203b1a <.Lpcrel_hi197>:
ffffffc080203b1a: 17 a6 02 02  	auipc	a2, 8234
ffffffc080203b1e: 13 07 66 4e  	addi	a4, a2, 1254
ffffffc080203b22: 93 76 c7 ff  	andi	a3, a4, -4
ffffffc080203b26: 05 46	li	a2, 1
ffffffc080203b28: af a7 c6 44  	amoor.w.aq	a5, a2, (a3)
ffffffc080203b2c: 93 f7 f7 0f  	andi	a5, a5, 255
ffffffc080203b30: 91 cb	beqz	a5, 0xffffffc080203b44 <.Lpcrel_hi197+0x2a>
ffffffc080203b32: 83 07 07 00  	lb	a5, 0(a4)
ffffffc080203b36: ed db	beqz	a5, 0xffffffc080203b28 <.Lpcrel_hi197+0xe>
ffffffc080203b38: 0f 00 00 01  	fence	w, 0
ffffffc080203b3c: 83 07 07 00  	lb	a5, 0(a4)
ffffffc080203b40: e5 ff	bnez	a5, 0xffffffc080203b38 <.Lpcrel_hi197+0x1e>
ffffffc080203b42: dd b7	j	0xffffffc080203b28 <.Lpcrel_hi197+0xe>
ffffffc080203b44: 89 46	li	a3, 2
ffffffc080203b46: 63 fb d5 0c  	bgeu	a1, a3, 0xffffffc080203c1c <.Lpcrel_hi199+0xb2>
ffffffc080203b4a: 63 72 a6 16  	bgeu	a2, a0, 0xffffffc080203cae <.Lpcrel_hi199+0x144>
ffffffc080203b4e: 21 46	li	a2, 8
ffffffc080203b50: 63 63 a6 00  	bltu	a2, a0, 0xffffffc080203b56 <.Lpcrel_hi198>
ffffffc080203b54: 21 45	li	a0, 8

ffffffc080203b56 <.Lpcrel_hi198>:
ffffffc080203b56: 17 96 00 00  	auipc	a2, 9
ffffffc080203b5a: 03 36 26 66  	ld	a2, 1634(a2)
ffffffc080203b5e: b3 06 a0 40  	neg	a3, a0
ffffffc080203b62: e9 8e	and	a3, a3, a0
ffffffc080203b64: 33 86 c6 02  	mul	a2, a3, a2
ffffffc080203b68: 69 92	srli	a2, a2, 58

ffffffc080203b6a <.Lpcrel_hi199>:
ffffffc080203b6a: 97 56 00 00  	auipc	a3, 5
ffffffc080203b6e: 93 86 66 51  	addi	a3, a3, 1302
ffffffc080203b72: 36 96	add	a2, a2, a3
ffffffc080203b74: 83 48 06 00  	lbu	a7, 0(a2)
ffffffc080203b78: 13 06 00 02  	li	a2, 32
ffffffc080203b7c: c6 82	mv	t0, a7
ffffffc080203b7e: 63 64 16 01  	bltu	a2, a7, 0xffffffc080203b86 <.Lpcrel_hi199+0x1c>
ffffffc080203b82: 93 02 00 02  	li	t0, 32
ffffffc080203b86: 13 98 38 00  	slli	a6, a7, 3
ffffffc080203b8a: 3a 98	add	a6, a6, a4
ffffffc080203b8c: 13 06 88 ff  	addi	a2, a6, -8
ffffffc080203b90: c6 87	mv	a5, a7
ffffffc080203b92: 63 8b f2 06  	beq	t0, a5, 0xffffffc080203c08 <.Lpcrel_hi199+0x9e>
ffffffc080203b96: be 86	mv	a3, a5
ffffffc080203b98: 83 3e 06 01  	ld	t4, 16(a2)
ffffffc080203b9c: 85 07	addi	a5, a5, 1
ffffffc080203b9e: 21 06	addi	a2, a2, 8
ffffffc080203ba0: e3 89 0e fe  	beqz	t4, 0xffffffc080203b92 <.Lpcrel_hi199+0x28>
ffffffc080203ba4: 63 fd d8 02  	bgeu	a7, a3, 0xffffffc080203bde <.Lpcrel_hi199+0x74>
ffffffc080203ba8: 03 be 0e 00  	ld	t3, 0(t4)
ffffffc080203bac: 93 82 18 00  	addi	t0, a7, 1
ffffffc080203bb0: 7d 43	li	t1, 31
ffffffc080203bb2: 85 43	li	t2, 1
ffffffc080203bb4: 93 86 e7 ff  	addi	a3, a5, -2
ffffffc080203bb8: 23 34 c6 01  	sd	t3, 8(a2)
ffffffc080203bbc: 63 6e d3 0e  	bltu	t1, a3, 0xffffffc080203cb8 <.Lpcrel_hi203>
ffffffc080203bc0: 03 3f 06 00  	ld	t5, 0(a2)
ffffffc080203bc4: fd 17	addi	a5, a5, -1
ffffffc080203bc6: 33 9e d3 00  	sll	t3, t2, a3
ffffffc080203bca: 76 9e	add	t3, t3, t4
ffffffc080203bcc: 23 30 ee 01  	sd	t5, 0(t3)
ffffffc080203bd0: 23 b0 ce 01  	sd	t3, 0(t4)
ffffffc080203bd4: 23 30 d6 01  	sd	t4, 0(a2)
ffffffc080203bd8: 61 16	addi	a2, a2, -8
ffffffc080203bda: e3 ed f2 fc  	bltu	t0, a5, 0xffffffc080203bb4 <.Lpcrel_hi199+0x4a>
ffffffc080203bde: 7d 46	li	a2, 31
ffffffc080203be0: 63 67 16 0f  	bltu	a2, a7, 0xffffffc080203cce <.Lpcrel_hi200>
ffffffc080203be4: 03 36 88 00  	ld	a2, 8(a6)
ffffffc080203be8: 75 ce	beqz	a2, 0xffffffc080203ce4 <.Lpcrel_hi201>
ffffffc080203bea: 14 62	ld	a3, 0(a2)
ffffffc080203bec: 21 08	addi	a6, a6, 8
ffffffc080203bee: 23 30 d8 00  	sd	a3, 0(a6)
ffffffc080203bf2: 83 36 87 10  	ld	a3, 264(a4)
ffffffc080203bf6: 83 37 07 11  	ld	a5, 272(a4)
ffffffc080203bfa: b6 95	add	a1, a1, a3
ffffffc080203bfc: 23 34 b7 10  	sd	a1, 264(a4)
ffffffc080203c00: 3e 95	add	a0, a0, a5
ffffffc080203c02: 23 38 a7 10  	sd	a0, 272(a4)
ffffffc080203c06: 11 a0	j	0xffffffc080203c0a <.Lpcrel_hi199+0xa0>
ffffffc080203c08: 01 46	li	a2, 0
ffffffc080203c0a: 0f 00 10 03  	fence	rw, w
ffffffc080203c0e: 23 00 07 00  	sb	zero, 0(a4)
ffffffc080203c12: 32 85	mv	a0, a2
ffffffc080203c14: a2 60	ld	ra, 8(sp)
ffffffc080203c16: 02 64	ld	s0, 0(sp)
ffffffc080203c18: 41 01	addi	sp, sp, 16
ffffffc080203c1a: 82 80	ret
ffffffc080203c1c: 13 86 f5 ff  	addi	a2, a1, -1
ffffffc080203c20: 93 56 16 00  	srli	a3, a2, 1
ffffffc080203c24: 55 8e	or	a2, a2, a3
ffffffc080203c26: 93 56 26 00  	srli	a3, a2, 2
ffffffc080203c2a: 55 8e	or	a2, a2, a3
ffffffc080203c2c: 93 56 46 00  	srli	a3, a2, 4
ffffffc080203c30: 55 8e	or	a2, a2, a3
ffffffc080203c32: 93 56 86 00  	srli	a3, a2, 8
ffffffc080203c36: 55 8e	or	a2, a2, a3
ffffffc080203c38: 93 56 06 01  	srli	a3, a2, 16
ffffffc080203c3c: 55 8e	or	a2, a2, a3
ffffffc080203c3e: 93 56 06 02  	srli	a3, a2, 32
ffffffc080203c42: 55 8e	or	a2, a2, a3
ffffffc080203c44: 13 46 f6 ff  	not	a2, a2
ffffffc080203c48: 13 58 16 00  	srli	a6, a2, 1
ffffffc080203c4c: b7 57 55 55  	lui	a5, 349525
ffffffc080203c50: 9b 86 57 55  	addiw	a3, a5, 1365
ffffffc080203c54: 93 97 06 02  	slli	a5, a3, 32
ffffffc080203c58: be 96	add	a3, a3, a5
ffffffc080203c5a: b3 76 d8 00  	and	a3, a6, a3
ffffffc080203c5e: 15 8e	sub	a2, a2, a3
ffffffc080203c60: b7 36 33 33  	lui	a3, 209715
ffffffc080203c64: 9b 86 36 33  	addiw	a3, a3, 819
ffffffc080203c68: 93 97 06 02  	slli	a5, a3, 32
ffffffc080203c6c: be 96	add	a3, a3, a5
ffffffc080203c6e: b3 77 d6 00  	and	a5, a2, a3
ffffffc080203c72: 09 82	srli	a2, a2, 2
ffffffc080203c74: 75 8e	and	a2, a2, a3
ffffffc080203c76: 3e 96	add	a2, a2, a5
ffffffc080203c78: 93 56 46 00  	srli	a3, a2, 4
ffffffc080203c7c: 36 96	add	a2, a2, a3
ffffffc080203c7e: b7 16 0f 0f  	lui	a3, 61681
ffffffc080203c82: 9b 86 f6 f0  	addiw	a3, a3, -241
ffffffc080203c86: 93 97 06 02  	slli	a5, a3, 32
ffffffc080203c8a: be 96	add	a3, a3, a5
ffffffc080203c8c: 75 8e	and	a2, a2, a3
ffffffc080203c8e: b7 06 01 01  	lui	a3, 4112
ffffffc080203c92: 9b 86 16 10  	addiw	a3, a3, 257
ffffffc080203c96: 93 97 06 02  	slli	a5, a3, 32
ffffffc080203c9a: be 96	add	a3, a3, a5
ffffffc080203c9c: 33 06 d6 02  	mul	a2, a2, a3
ffffffc080203ca0: 61 92	srli	a2, a2, 56
ffffffc080203ca2: fd 56	li	a3, -1
ffffffc080203ca4: 33 d6 c6 00  	srl	a2, a3, a2
ffffffc080203ca8: 05 06	addi	a2, a2, 1
ffffffc080203caa: e3 62 a6 ea  	bltu	a2, a0, 0xffffffc080203b4e <.Lpcrel_hi197+0x34>
ffffffc080203cae: 32 85	mv	a0, a2
ffffffc080203cb0: 21 46	li	a2, 8
ffffffc080203cb2: e3 71 a6 ea  	bgeu	a2, a0, 0xffffffc080203b54 <.Lpcrel_hi197+0x3a>
ffffffc080203cb6: 45 b5	j	0xffffffc080203b56 <.Lpcrel_hi198>

ffffffc080203cb8 <.Lpcrel_hi203>:
ffffffc080203cb8: 17 65 00 00  	auipc	a0, 6
ffffffc080203cbc: 13 06 05 03  	addi	a2, a0, 48
ffffffc080203cc0: 7d 55	li	a0, -1
ffffffc080203cc2: 93 05 00 02  	li	a1, 32
ffffffc080203cc6: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080203cca: e7 80 a0 46  	jalr	1130(ra)

ffffffc080203cce <.Lpcrel_hi200>:
ffffffc080203cce: 17 65 00 00  	auipc	a0, 6
ffffffc080203cd2: 13 06 25 fc  	addi	a2, a0, -62
ffffffc080203cd6: 93 05 00 02  	li	a1, 32
ffffffc080203cda: 46 85	mv	a0, a7
ffffffc080203cdc: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080203ce0: e7 80 40 45  	jalr	1108(ra)

ffffffc080203ce4 <.Lpcrel_hi201>:
ffffffc080203ce4: 17 65 00 00  	auipc	a0, 6
ffffffc080203ce8: 13 05 45 fc  	addi	a0, a0, -60

ffffffc080203cec <.Lpcrel_hi202>:
ffffffc080203cec: 97 65 00 00  	auipc	a1, 6
ffffffc080203cf0: 13 86 45 fe  	addi	a2, a1, -28
ffffffc080203cf4: 93 05 80 02  	li	a1, 40
ffffffc080203cf8: 97 00 00 00  	auipc	ra, 0
ffffffc080203cfc: e7 80 20 db  	jalr	-590(ra)

ffffffc080203d00 <_$LT$kalloc..imp..GlobalHeap$u20$as$u20$core..alloc..global..GlobalAlloc$GT$::dealloc::h79a5546054f7722a>:
ffffffc080203d00: 41 11	addi	sp, sp, -16
ffffffc080203d02: 06 e4	sd	ra, 8(sp)
ffffffc080203d04: 22 e0	sd	s0, 0(sp)
ffffffc080203d06: 00 08	addi	s0, sp, 16
ffffffc080203d08: 89 46	li	a3, 2
ffffffc080203d0a: 73 b0 06 10  	csrc	sstatus, a3
ffffffc080203d0e: f3 26 00 10  	csrr	a3, sstatus
ffffffc080203d12: 89 8a	andi	a3, a3, 2
ffffffc080203d14: 81 c6	beqz	a3, 0xffffffc080203d1c <.Lpcrel_hi204>
ffffffc080203d16: 89 46	li	a3, 2
ffffffc080203d18: 73 a0 06 10  	csrs	sstatus, a3

ffffffc080203d1c <.Lpcrel_hi204>:
ffffffc080203d1c: 97 a6 02 02  	auipc	a3, 8234
ffffffc080203d20: 13 87 46 2e  	addi	a4, a3, 740
ffffffc080203d24: 93 77 c7 ff  	andi	a5, a4, -4
ffffffc080203d28: 05 48	li	a6, 1
ffffffc080203d2a: af a6 07 45  	amoor.w.aq	a3, a6, (a5)
ffffffc080203d2e: 93 f6 f6 0f  	andi	a3, a3, 255
ffffffc080203d32: 91 ca	beqz	a3, 0xffffffc080203d46 <.Lpcrel_hi204+0x2a>
ffffffc080203d34: 83 06 07 00  	lb	a3, 0(a4)
ffffffc080203d38: ed da	beqz	a3, 0xffffffc080203d2a <.Lpcrel_hi204+0xe>
ffffffc080203d3a: 0f 00 00 01  	fence	w, 0
ffffffc080203d3e: 83 06 07 00  	lb	a3, 0(a4)
ffffffc080203d42: e5 fe	bnez	a3, 0xffffffc080203d3a <.Lpcrel_hi204+0x1e>
ffffffc080203d44: dd b7	j	0xffffffc080203d2a <.Lpcrel_hi204+0xe>
ffffffc080203d46: 89 46	li	a3, 2
ffffffc080203d48: 63 79 d6 06  	bgeu	a2, a3, 0xffffffc080203dba <.Lpcrel_hi206+0x4e>
ffffffc080203d4c: 63 74 b8 10  	bgeu	a6, a1, 0xffffffc080203e54 <.Lpcrel_hi206+0xe8>
ffffffc080203d50: a1 46	li	a3, 8
ffffffc080203d52: 63 e3 b6 00  	bltu	a3, a1, 0xffffffc080203d58 <.Lpcrel_hi205>
ffffffc080203d56: a1 45	li	a1, 8

ffffffc080203d58 <.Lpcrel_hi205>:
ffffffc080203d58: 97 96 00 00  	auipc	a3, 9
ffffffc080203d5c: 83 b6 86 46  	ld	a3, 1128(a3)
ffffffc080203d60: b3 07 b0 40  	neg	a5, a1
ffffffc080203d64: ed 8f	and	a5, a5, a1
ffffffc080203d66: b3 86 d7 02  	mul	a3, a5, a3
ffffffc080203d6a: e9 92	srli	a3, a3, 58

ffffffc080203d6c <.Lpcrel_hi206>:
ffffffc080203d6c: 97 57 00 00  	auipc	a5, 5
ffffffc080203d70: 93 87 47 35  	addi	a5, a5, 852
ffffffc080203d74: be 96	add	a3, a3, a5
ffffffc080203d76: 83 c7 06 00  	lbu	a5, 0(a3)
ffffffc080203d7a: 7d 48	li	a6, 31
ffffffc080203d7c: 63 6f f8 12  	bltu	a6, a5, 0xffffffc080203eba <.Lpcrel_hi207>
ffffffc080203d80: 93 96 37 00  	slli	a3, a5, 3
ffffffc080203d84: b3 08 d7 00  	add	a7, a4, a3
ffffffc080203d88: 83 b6 88 00  	ld	a3, 8(a7)
ffffffc080203d8c: 14 e1	sd	a3, 0(a0)
ffffffc080203d8e: 23 b4 a8 00  	sd	a0, 8(a7)
ffffffc080203d92: 63 96 07 0d  	bne	a5, a6, 0xffffffc080203e5e <.Lpcrel_hi206+0xf2>
ffffffc080203d96: 03 35 87 10  	ld	a0, 264(a4)
ffffffc080203d9a: 83 36 07 11  	ld	a3, 272(a4)
ffffffc080203d9e: 11 8d	sub	a0, a0, a2
ffffffc080203da0: 23 34 a7 10  	sd	a0, 264(a4)
ffffffc080203da4: 8d 8e	sub	a3, a3, a1
ffffffc080203da6: 23 38 d7 10  	sd	a3, 272(a4)
ffffffc080203daa: 0f 00 10 03  	fence	rw, w
ffffffc080203dae: 23 00 07 00  	sb	zero, 0(a4)
ffffffc080203db2: a2 60	ld	ra, 8(sp)
ffffffc080203db4: 02 64	ld	s0, 0(sp)
ffffffc080203db6: 41 01	addi	sp, sp, 16
ffffffc080203db8: 82 80	ret
ffffffc080203dba: 93 06 f6 ff  	addi	a3, a2, -1
ffffffc080203dbe: 93 d7 16 00  	srli	a5, a3, 1
ffffffc080203dc2: dd 8e	or	a3, a3, a5
ffffffc080203dc4: 93 d7 26 00  	srli	a5, a3, 2
ffffffc080203dc8: dd 8e	or	a3, a3, a5
ffffffc080203dca: 93 d7 46 00  	srli	a5, a3, 4
ffffffc080203dce: dd 8e	or	a3, a3, a5
ffffffc080203dd0: 93 d7 86 00  	srli	a5, a3, 8
ffffffc080203dd4: dd 8e	or	a3, a3, a5
ffffffc080203dd6: 93 d7 06 01  	srli	a5, a3, 16
ffffffc080203dda: dd 8e	or	a3, a3, a5
ffffffc080203ddc: 93 d7 06 02  	srli	a5, a3, 32
ffffffc080203de0: dd 8e	or	a3, a3, a5
ffffffc080203de2: 93 c8 f6 ff  	not	a7, a3
ffffffc080203de6: 13 d8 18 00  	srli	a6, a7, 1
ffffffc080203dea: b7 57 55 55  	lui	a5, 349525
ffffffc080203dee: 9b 86 57 55  	addiw	a3, a5, 1365
ffffffc080203df2: 93 97 06 02  	slli	a5, a3, 32
ffffffc080203df6: be 96	add	a3, a3, a5
ffffffc080203df8: b3 76 d8 00  	and	a3, a6, a3
ffffffc080203dfc: 33 88 d8 40  	sub	a6, a7, a3
ffffffc080203e00: b7 37 33 33  	lui	a5, 209715
ffffffc080203e04: 9b 86 37 33  	addiw	a3, a5, 819
ffffffc080203e08: 93 97 06 02  	slli	a5, a3, 32
ffffffc080203e0c: be 96	add	a3, a3, a5
ffffffc080203e0e: b3 78 d8 00  	and	a7, a6, a3
ffffffc080203e12: 93 57 28 00  	srli	a5, a6, 2
ffffffc080203e16: fd 8e	and	a3, a3, a5
ffffffc080203e18: c6 96	add	a3, a3, a7
ffffffc080203e1a: 93 d7 46 00  	srli	a5, a3, 4
ffffffc080203e1e: 33 88 f6 00  	add	a6, a3, a5
ffffffc080203e22: b7 17 0f 0f  	lui	a5, 61681
ffffffc080203e26: 9b 86 f7 f0  	addiw	a3, a5, -241
ffffffc080203e2a: 93 97 06 02  	slli	a5, a3, 32
ffffffc080203e2e: be 96	add	a3, a3, a5
ffffffc080203e30: 33 78 d8 00  	and	a6, a6, a3
ffffffc080203e34: b7 07 01 01  	lui	a5, 4112
ffffffc080203e38: 9b 86 17 10  	addiw	a3, a5, 257
ffffffc080203e3c: 93 97 06 02  	slli	a5, a3, 32
ffffffc080203e40: be 96	add	a3, a3, a5
ffffffc080203e42: b3 06 d8 02  	mul	a3, a6, a3
ffffffc080203e46: e1 92	srli	a3, a3, 56
ffffffc080203e48: fd 57	li	a5, -1
ffffffc080203e4a: 33 d8 d7 00  	srl	a6, a5, a3
ffffffc080203e4e: 05 08	addi	a6, a6, 1
ffffffc080203e50: e3 60 b8 f0  	bltu	a6, a1, 0xffffffc080203d50 <.Lpcrel_hi204+0x34>
ffffffc080203e54: c2 85	mv	a1, a6
ffffffc080203e56: a1 46	li	a3, 8
ffffffc080203e58: e3 ff 06 ef  	bgeu	a3, a6, 0xffffffc080203d56 <.Lpcrel_hi204+0x3a>
ffffffc080203e5c: f5 bd	j	0xffffffc080203d58 <.Lpcrel_hi205>
ffffffc080203e5e: 85 48	li	a7, 1
ffffffc080203e60: 79 48	li	a6, 30
ffffffc080203e62: 3e 83	mv	t1, a5
ffffffc080203e64: b3 92 f8 00  	sll	t0, a7, a5
ffffffc080203e68: 93 96 37 00  	slli	a3, a5, 3
ffffffc080203e6c: ba 96	add	a3, a3, a4
ffffffc080203e6e: 93 83 86 00  	addi	t2, a3, 8
ffffffc080203e72: 33 ce a2 00  	xor	t3, t0, a0
ffffffc080203e76: aa 86	mv	a3, a0
ffffffc080203e78: 9e 87	mv	a5, t2
ffffffc080203e7a: 91 de	beqz	a3, 0xffffffc080203d96 <.Lpcrel_hi206+0x2a>
ffffffc080203e7c: be 8e	mv	t4, a5
ffffffc080203e7e: b6 87	mv	a5, a3
ffffffc080203e80: 94 62	ld	a3, 0(a3)
ffffffc080203e82: e3 1c fe fe  	bne	t3, a5, 0xffffffc080203e7a <.Lpcrel_hi206+0x10e>
ffffffc080203e86: 23 b0 de 00  	sd	a3, 0(t4)
ffffffc080203e8a: 83 b6 03 00  	ld	a3, 0(t2)
ffffffc080203e8e: 81 c6	beqz	a3, 0xffffffc080203e96 <.Lpcrel_hi206+0x12a>
ffffffc080203e90: 94 62	ld	a3, 0(a3)
ffffffc080203e92: 23 b0 d3 00  	sd	a3, 0(t2)
ffffffc080203e96: 93 07 13 00  	addi	a5, t1, 1
ffffffc080203e9a: 93 96 37 00  	slli	a3, a5, 3
ffffffc080203e9e: 33 0e d7 00  	add	t3, a4, a3
ffffffc080203ea2: 83 33 8e 00  	ld	t2, 8(t3)
ffffffc080203ea6: 93 c6 f2 ff  	not	a3, t0
ffffffc080203eaa: 75 8d	and	a0, a0, a3
ffffffc080203eac: 23 30 75 00  	sd	t2, 0(a0)
ffffffc080203eb0: 23 34 ae 00  	sd	a0, 8(t3)
ffffffc080203eb4: e3 17 03 fb  	bne	t1, a6, 0xffffffc080203e62 <.Lpcrel_hi206+0xf6>
ffffffc080203eb8: f9 bd	j	0xffffffc080203d96 <.Lpcrel_hi206+0x2a>

ffffffc080203eba <.Lpcrel_hi207>:
ffffffc080203eba: 17 65 00 00  	auipc	a0, 6
ffffffc080203ebe: 13 06 65 e4  	addi	a2, a0, -442
ffffffc080203ec2: 93 05 00 02  	li	a1, 32
ffffffc080203ec6: 3e 85	mv	a0, a5
ffffffc080203ec8: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080203ecc: e7 80 80 26  	jalr	616(ra)

ffffffc080203ed0 <core::panicking::assert_failed::hddb0a0c39eb4c37d>:
ffffffc080203ed0: 01 11	addi	sp, sp, -32
ffffffc080203ed2: 06 ec	sd	ra, 24(sp)
ffffffc080203ed4: 22 e8	sd	s0, 16(sp)
ffffffc080203ed6: 00 10	addi	s0, sp, 32
ffffffc080203ed8: 32 87	mv	a4, a2
ffffffc080203eda: 23 30 a4 fe  	sd	a0, -32(s0)
ffffffc080203ede: 23 34 b4 fe  	sd	a1, -24(s0)

ffffffc080203ee2 <.Lpcrel_hi208>:
ffffffc080203ee2: 17 65 00 00  	auipc	a0, 6
ffffffc080203ee6: 93 05 65 e3  	addi	a1, a0, -458

ffffffc080203eea <.Lpcrel_hi209>:
ffffffc080203eea: 17 65 00 00  	auipc	a0, 6
ffffffc080203eee: 93 07 e5 f7  	addi	a5, a0, -130
ffffffc080203ef2: 13 05 04 fe  	addi	a0, s0, -32
ffffffc080203ef6: 13 06 84 fe  	addi	a2, s0, -24
ffffffc080203efa: ae 86	mv	a3, a1
ffffffc080203efc: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080203f00: e7 80 40 29  	jalr	660(ra)
ffffffc080203f04: 75 71	addi	sp, sp, -144
ffffffc080203f06: 06 e5	sd	ra, 136(sp)
ffffffc080203f08: 22 e1	sd	s0, 128(sp)
ffffffc080203f0a: 00 09	addi	s0, sp, 144
ffffffc080203f0c: 2e 88	mv	a6, a1
ffffffc080203f0e: 83 e5 45 03  	lwu	a1, 52(a1)
ffffffc080203f12: 08 61	ld	a0, 0(a0)
ffffffc080203f14: 13 f6 05 01  	andi	a2, a1, 16
ffffffc080203f18: 11 ee	bnez	a2, 0xffffffc080203f34 <.Lpcrel_hi209+0x4a>
ffffffc080203f1a: 93 f5 05 02  	andi	a1, a1, 32
ffffffc080203f1e: ad e5	bnez	a1, 0xffffffc080203f88 <.Lpcrel_hi210+0xa>
ffffffc080203f20: 08 61	ld	a0, 0(a0)
ffffffc080203f22: 85 45	li	a1, 1
ffffffc080203f24: 42 86	mv	a2, a6
ffffffc080203f26: aa 60	ld	ra, 136(sp)
ffffffc080203f28: 0a 64	ld	s0, 128(sp)
ffffffc080203f2a: 49 61	addi	sp, sp, 144
ffffffc080203f2c: 17 f3 ff ff  	auipc	t1, 1048575
ffffffc080203f30: 67 00 c3 fc  	jr	-52(t1)
ffffffc080203f34: 08 61	ld	a0, 0(a0)
ffffffc080203f36: 93 06 10 08  	li	a3, 129
ffffffc080203f3a: 93 05 f4 fe  	addi	a1, s0, -17
ffffffc080203f3e: 29 46	li	a2, 10
ffffffc080203f40: 09 a8	j	0xffffffc080203f52 <.Lpcrel_hi209+0x68>
ffffffc080203f42: 11 81	srli	a0, a0, 4
ffffffc080203f44: be 96	add	a3, a3, a5
ffffffc080203f46: 23 80 d5 00  	sb	a3, 0(a1)
ffffffc080203f4a: fd 15	addi	a1, a1, -1
ffffffc080203f4c: 93 06 f7 ff  	addi	a3, a4, -1
ffffffc080203f50: 19 c9	beqz	a0, 0xffffffc080203f66 <.Lpcrel_hi209+0x7c>
ffffffc080203f52: 36 87	mv	a4, a3
ffffffc080203f54: 93 76 f5 00  	andi	a3, a0, 15
ffffffc080203f58: 93 07 00 03  	li	a5, 48
ffffffc080203f5c: e3 e3 c6 fe  	bltu	a3, a2, 0xffffffc080203f42 <.Lpcrel_hi209+0x58>
ffffffc080203f60: 93 07 70 05  	li	a5, 87
ffffffc080203f64: f9 bf	j	0xffffffc080203f42 <.Lpcrel_hi209+0x58>
ffffffc080203f66: 13 05 e7 ff  	addi	a0, a4, -2
ffffffc080203f6a: 93 05 00 08  	li	a1, 128
ffffffc080203f6e: 63 e1 a5 08  	bltu	a1, a0, 0xffffffc080203ff0 <.Lpcrel_hi211+0x1e>
ffffffc080203f72: 93 07 10 08  	li	a5, 129
ffffffc080203f76: 95 8f	sub	a5, a5, a3
ffffffc080203f78: 13 07 04 f7  	addi	a4, s0, -144
ffffffc080203f7c: 2a 97	add	a4, a4, a0

ffffffc080203f7e <.Lpcrel_hi210>:
ffffffc080203f7e: 17 65 00 00  	auipc	a0, 6
ffffffc080203f82: 13 06 e5 86  	addi	a2, a0, -1938
ffffffc080203f86: 91 a8	j	0xffffffc080203fda <.Lpcrel_hi211+0x8>
ffffffc080203f88: 08 61	ld	a0, 0(a0)
ffffffc080203f8a: 93 06 10 08  	li	a3, 129
ffffffc080203f8e: 93 05 f4 fe  	addi	a1, s0, -17
ffffffc080203f92: 29 46	li	a2, 10
ffffffc080203f94: 09 a8	j	0xffffffc080203fa6 <.Lpcrel_hi210+0x28>
ffffffc080203f96: 11 81	srli	a0, a0, 4
ffffffc080203f98: be 96	add	a3, a3, a5
ffffffc080203f9a: 23 80 d5 00  	sb	a3, 0(a1)
ffffffc080203f9e: fd 15	addi	a1, a1, -1
ffffffc080203fa0: 93 06 f7 ff  	addi	a3, a4, -1
ffffffc080203fa4: 19 c9	beqz	a0, 0xffffffc080203fba <.Lpcrel_hi210+0x3c>
ffffffc080203fa6: 36 87	mv	a4, a3
ffffffc080203fa8: 93 76 f5 00  	andi	a3, a0, 15
ffffffc080203fac: 93 07 00 03  	li	a5, 48
ffffffc080203fb0: e3 e3 c6 fe  	bltu	a3, a2, 0xffffffc080203f96 <.Lpcrel_hi210+0x18>
ffffffc080203fb4: 93 07 70 03  	li	a5, 55
ffffffc080203fb8: f9 bf	j	0xffffffc080203f96 <.Lpcrel_hi210+0x18>
ffffffc080203fba: 13 05 e7 ff  	addi	a0, a4, -2
ffffffc080203fbe: 93 05 00 08  	li	a1, 128
ffffffc080203fc2: 63 e7 a5 02  	bltu	a1, a0, 0xffffffc080203ff0 <.Lpcrel_hi211+0x1e>
ffffffc080203fc6: 93 07 10 08  	li	a5, 129
ffffffc080203fca: 95 8f	sub	a5, a5, a3
ffffffc080203fcc: 13 07 04 f7  	addi	a4, s0, -144
ffffffc080203fd0: 2a 97	add	a4, a4, a0

ffffffc080203fd2 <.Lpcrel_hi211>:
ffffffc080203fd2: 17 65 00 00  	auipc	a0, 6
ffffffc080203fd6: 13 06 a5 81  	addi	a2, a0, -2022
ffffffc080203fda: 85 45	li	a1, 1
ffffffc080203fdc: 89 46	li	a3, 2
ffffffc080203fde: 42 85	mv	a0, a6
ffffffc080203fe0: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc080203fe4: e7 80 e0 7a  	jalr	1966(ra)
ffffffc080203fe8: aa 60	ld	ra, 136(sp)
ffffffc080203fea: 0a 64	ld	s0, 128(sp)
ffffffc080203fec: 49 61	addi	sp, sp, 144
ffffffc080203fee: 82 80	ret
ffffffc080203ff0: 97 00 00 00  	auipc	ra, 0
ffffffc080203ff4: e7 80 c0 96  	jalr	-1684(ra)
ffffffc080203ff8: 59 c6	beqz	a2, 0xffffffc080204086 <.Lpcrel_hi211+0xb4>
ffffffc080203ffa: 41 11	addi	sp, sp, -16
ffffffc080203ffc: 06 e4	sd	ra, 8(sp)
ffffffc080203ffe: 22 e0	sd	s0, 0(sp)
ffffffc080204000: 00 08	addi	s0, sp, 16
ffffffc080204002: ae 86	mv	a3, a1
ffffffc080204004: 33 87 c5 00  	add	a4, a1, a2
ffffffc080204008: 13 03 f0 0d  	li	t1, 223
ffffffc08020400c: 13 08 00 0f  	li	a6, 240
ffffffc080204010: b7 02 11 00  	lui	t0, 272
ffffffc080204014: 85 48	li	a7, 1
ffffffc080204016: 01 a8	j	0xffffffc080204026 <.Lpcrel_hi211+0x54>
ffffffc080204018: 85 06	addi	a3, a3, 1
ffffffc08020401a: 81 45	li	a1, 0
ffffffc08020401c: 01 46	li	a2, 0
ffffffc08020401e: 73 00 00 00  	ecall
ffffffc080204022: 63 8f e6 04  	beq	a3, a4, 0xffffffc080204080 <.Lpcrel_hi211+0xae>
ffffffc080204026: 83 85 06 00  	lb	a1, 0(a3)
ffffffc08020402a: 13 f5 f5 0f  	andi	a0, a1, 255
ffffffc08020402e: e3 d5 05 fe  	bgez	a1, 0xffffffc080204018 <.Lpcrel_hi211+0x46>
ffffffc080204032: 03 c6 16 00  	lbu	a2, 1(a3)
ffffffc080204036: 93 75 f5 01  	andi	a1, a0, 31
ffffffc08020403a: 13 76 f6 03  	andi	a2, a2, 63
ffffffc08020403e: 63 77 a3 02  	bgeu	t1, a0, 0xffffffc08020406c <.Lpcrel_hi211+0x9a>
ffffffc080204042: 83 c7 26 00  	lbu	a5, 2(a3)
ffffffc080204046: 1a 06	slli	a2, a2, 6
ffffffc080204048: 93 f7 f7 03  	andi	a5, a5, 63
ffffffc08020404c: 5d 8e	or	a2, a2, a5
ffffffc08020404e: 63 64 05 03  	bltu	a0, a6, 0xffffffc080204076 <.Lpcrel_hi211+0xa4>
ffffffc080204052: 03 c5 36 00  	lbu	a0, 3(a3)
ffffffc080204056: f6 15	slli	a1, a1, 61
ffffffc080204058: ad 91	srli	a1, a1, 43
ffffffc08020405a: 1a 06	slli	a2, a2, 6
ffffffc08020405c: 13 75 f5 03  	andi	a0, a0, 63
ffffffc080204060: 51 8d	or	a0, a0, a2
ffffffc080204062: 4d 8d	or	a0, a0, a1
ffffffc080204064: 63 0e 55 00  	beq	a0, t0, 0xffffffc080204080 <.Lpcrel_hi211+0xae>
ffffffc080204068: 91 06	addi	a3, a3, 4
ffffffc08020406a: 45 bf	j	0xffffffc08020401a <.Lpcrel_hi211+0x48>
ffffffc08020406c: 89 06	addi	a3, a3, 2
ffffffc08020406e: 13 95 65 00  	slli	a0, a1, 6
ffffffc080204072: 51 8d	or	a0, a0, a2
ffffffc080204074: 5d b7	j	0xffffffc08020401a <.Lpcrel_hi211+0x48>
ffffffc080204076: 8d 06	addi	a3, a3, 3
ffffffc080204078: 13 95 c5 00  	slli	a0, a1, 12
ffffffc08020407c: 51 8d	or	a0, a0, a2
ffffffc08020407e: 71 bf	j	0xffffffc08020401a <.Lpcrel_hi211+0x48>
ffffffc080204080: a2 60	ld	ra, 8(sp)
ffffffc080204082: 02 64	ld	s0, 0(sp)
ffffffc080204084: 41 01	addi	sp, sp, 16
ffffffc080204086: 01 45	li	a0, 0
ffffffc080204088: 82 80	ret

ffffffc08020408a <klog::console::print::hb76c31781e24084f>:
ffffffc08020408a: 01 11	addi	sp, sp, -32
ffffffc08020408c: 06 ec	sd	ra, 24(sp)
ffffffc08020408e: 22 e8	sd	s0, 16(sp)
ffffffc080204090: 00 10	addi	s0, sp, 32
ffffffc080204092: 2a 86	mv	a2, a0

ffffffc080204094 <.Lpcrel_hi212>:
ffffffc080204094: 17 65 00 00  	auipc	a0, 6
ffffffc080204098: 93 05 45 e0  	addi	a1, a0, -508
ffffffc08020409c: 13 05 f4 fe  	addi	a0, s0, -17
ffffffc0802040a0: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc0802040a4: e7 80 00 51  	jalr	1296(ra)
ffffffc0802040a8: 09 e5	bnez	a0, 0xffffffc0802040b2 <.Lpcrel_hi213>
ffffffc0802040aa: e2 60	ld	ra, 24(sp)
ffffffc0802040ac: 42 64	ld	s0, 16(sp)
ffffffc0802040ae: 05 61	addi	sp, sp, 32
ffffffc0802040b0: 82 80	ret

ffffffc0802040b2 <.Lpcrel_hi213>:
ffffffc0802040b2: 17 65 00 00  	auipc	a0, 6
ffffffc0802040b6: 93 05 65 e4  	addi	a1, a0, -442

ffffffc0802040ba <.Lpcrel_hi214>:
ffffffc0802040ba: 17 65 00 00  	auipc	a0, 6
ffffffc0802040be: 13 06 e5 e5  	addi	a2, a0, -418
ffffffc0802040c2: 13 05 f4 fe  	addi	a0, s0, -17
ffffffc0802040c6: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc0802040ca: e7 80 40 37  	jalr	884(ra)
ffffffc0802040ce: 41 11	addi	sp, sp, -16
ffffffc0802040d0: 06 e4	sd	ra, 8(sp)
ffffffc0802040d2: 22 e0	sd	s0, 0(sp)
ffffffc0802040d4: 00 08	addi	s0, sp, 16
ffffffc0802040d6: 90 75	ld	a2, 40(a1)
ffffffc0802040d8: 88 71	ld	a0, 32(a1)
ffffffc0802040da: 1c 6e	ld	a5, 24(a2)

ffffffc0802040dc <.Lpcrel_hi215>:
ffffffc0802040dc: 97 65 00 00  	auipc	a1, 6
ffffffc0802040e0: 93 85 65 da  	addi	a1, a1, -602
ffffffc0802040e4: 15 46	li	a2, 5
ffffffc0802040e6: a2 60	ld	ra, 8(sp)
ffffffc0802040e8: 02 64	ld	s0, 0(sp)
ffffffc0802040ea: 41 01	addi	sp, sp, 16
ffffffc0802040ec: 82 87	jr	a5
ffffffc0802040ee: 01 11	addi	sp, sp, -32
ffffffc0802040f0: 06 ec	sd	ra, 24(sp)
ffffffc0802040f2: 22 e8	sd	s0, 16(sp)
ffffffc0802040f4: 00 10	addi	s0, sp, 32
ffffffc0802040f6: 1b 85 05 00  	sext.w	a0, a1
ffffffc0802040fa: 13 06 00 08  	li	a2, 128
ffffffc0802040fe: 23 26 04 fe  	sw	zero, -20(s0)
ffffffc080204102: 63 76 c5 00  	bgeu	a0, a2, 0xffffffc08020410e <.Lpcrel_hi215+0x32>
ffffffc080204106: 23 06 b4 fe  	sb	a1, -20(s0)
ffffffc08020410a: 05 47	li	a4, 1
ffffffc08020410c: 71 a0	j	0xffffffc080204198 <.Lpcrel_hi215+0xbc>
ffffffc08020410e: 1b d5 b5 00  	srliw	a0, a1, 11
ffffffc080204112: 19 ed	bnez	a0, 0xffffffc080204130 <.Lpcrel_hi215+0x54>
ffffffc080204114: 13 d5 65 00  	srli	a0, a1, 6
ffffffc080204118: 13 65 05 0c  	ori	a0, a0, 192
ffffffc08020411c: 23 06 a4 fe  	sb	a0, -20(s0)
ffffffc080204120: 13 f5 f5 03  	andi	a0, a1, 63
ffffffc080204124: 13 05 05 08  	addi	a0, a0, 128
ffffffc080204128: a3 06 a4 fe  	sb	a0, -19(s0)
ffffffc08020412c: 09 47	li	a4, 2
ffffffc08020412e: ad a0	j	0xffffffc080204198 <.Lpcrel_hi215+0xbc>
ffffffc080204130: 1b d5 05 01  	srliw	a0, a1, 16
ffffffc080204134: 15 e5	bnez	a0, 0xffffffc080204160 <.Lpcrel_hi215+0x84>
ffffffc080204136: 13 d5 c5 00  	srli	a0, a1, 12
ffffffc08020413a: 13 65 05 0e  	ori	a0, a0, 224
ffffffc08020413e: 23 06 a4 fe  	sb	a0, -20(s0)
ffffffc080204142: 13 95 45 03  	slli	a0, a1, 52
ffffffc080204146: 69 91	srli	a0, a0, 58
ffffffc080204148: 13 05 05 08  	addi	a0, a0, 128
ffffffc08020414c: a3 06 a4 fe  	sb	a0, -19(s0)
ffffffc080204150: 13 f5 f5 03  	andi	a0, a1, 63
ffffffc080204154: 13 05 05 08  	addi	a0, a0, 128
ffffffc080204158: 23 07 a4 fe  	sb	a0, -18(s0)
ffffffc08020415c: 0d 47	li	a4, 3
ffffffc08020415e: 2d a8	j	0xffffffc080204198 <.Lpcrel_hi215+0xbc>
ffffffc080204160: 13 95 b5 02  	slli	a0, a1, 43
ffffffc080204164: 75 91	srli	a0, a0, 61
ffffffc080204166: 13 05 05 0f  	addi	a0, a0, 240
ffffffc08020416a: 23 06 a4 fe  	sb	a0, -20(s0)
ffffffc08020416e: 13 95 e5 02  	slli	a0, a1, 46
ffffffc080204172: 69 91	srli	a0, a0, 58
ffffffc080204174: 13 05 05 08  	addi	a0, a0, 128
ffffffc080204178: a3 06 a4 fe  	sb	a0, -19(s0)
ffffffc08020417c: 13 95 45 03  	slli	a0, a1, 52
ffffffc080204180: 69 91	srli	a0, a0, 58
ffffffc080204182: 13 05 05 08  	addi	a0, a0, 128
ffffffc080204186: 23 07 a4 fe  	sb	a0, -18(s0)
ffffffc08020418a: 13 f5 f5 03  	andi	a0, a1, 63
ffffffc08020418e: 13 05 05 08  	addi	a0, a0, 128
ffffffc080204192: a3 07 a4 fe  	sb	a0, -17(s0)
ffffffc080204196: 11 47	li	a4, 4
ffffffc080204198: 93 06 c4 fe  	addi	a3, s0, -20
ffffffc08020419c: 36 97	add	a4, a4, a3
ffffffc08020419e: 13 03 f0 0d  	li	t1, 223
ffffffc0802041a2: 13 08 00 0f  	li	a6, 240
ffffffc0802041a6: b7 02 11 00  	lui	t0, 272
ffffffc0802041aa: 85 48	li	a7, 1
ffffffc0802041ac: 01 a8	j	0xffffffc0802041bc <.Lpcrel_hi215+0xe0>
ffffffc0802041ae: 85 06	addi	a3, a3, 1
ffffffc0802041b0: 81 45	li	a1, 0
ffffffc0802041b2: 01 46	li	a2, 0
ffffffc0802041b4: 73 00 00 00  	ecall
ffffffc0802041b8: 63 8f e6 04  	beq	a3, a4, 0xffffffc080204216 <.Lpcrel_hi215+0x13a>
ffffffc0802041bc: 83 85 06 00  	lb	a1, 0(a3)
ffffffc0802041c0: 13 f5 f5 0f  	andi	a0, a1, 255
ffffffc0802041c4: e3 d5 05 fe  	bgez	a1, 0xffffffc0802041ae <.Lpcrel_hi215+0xd2>
ffffffc0802041c8: 03 c6 16 00  	lbu	a2, 1(a3)
ffffffc0802041cc: 93 75 f5 01  	andi	a1, a0, 31
ffffffc0802041d0: 13 76 f6 03  	andi	a2, a2, 63
ffffffc0802041d4: 63 77 a3 02  	bgeu	t1, a0, 0xffffffc080204202 <.Lpcrel_hi215+0x126>
ffffffc0802041d8: 83 c7 26 00  	lbu	a5, 2(a3)
ffffffc0802041dc: 1a 06	slli	a2, a2, 6
ffffffc0802041de: 93 f7 f7 03  	andi	a5, a5, 63
ffffffc0802041e2: 5d 8e	or	a2, a2, a5
ffffffc0802041e4: 63 64 05 03  	bltu	a0, a6, 0xffffffc08020420c <.Lpcrel_hi215+0x130>
ffffffc0802041e8: 03 c5 36 00  	lbu	a0, 3(a3)
ffffffc0802041ec: f6 15	slli	a1, a1, 61
ffffffc0802041ee: ad 91	srli	a1, a1, 43
ffffffc0802041f0: 1a 06	slli	a2, a2, 6
ffffffc0802041f2: 13 75 f5 03  	andi	a0, a0, 63
ffffffc0802041f6: 51 8d	or	a0, a0, a2
ffffffc0802041f8: 4d 8d	or	a0, a0, a1
ffffffc0802041fa: 63 0e 55 00  	beq	a0, t0, 0xffffffc080204216 <.Lpcrel_hi215+0x13a>
ffffffc0802041fe: 91 06	addi	a3, a3, 4
ffffffc080204200: 45 bf	j	0xffffffc0802041b0 <.Lpcrel_hi215+0xd4>
ffffffc080204202: 89 06	addi	a3, a3, 2
ffffffc080204204: 13 95 65 00  	slli	a0, a1, 6
ffffffc080204208: 51 8d	or	a0, a0, a2
ffffffc08020420a: 5d b7	j	0xffffffc0802041b0 <.Lpcrel_hi215+0xd4>
ffffffc08020420c: 8d 06	addi	a3, a3, 3
ffffffc08020420e: 13 95 c5 00  	slli	a0, a1, 12
ffffffc080204212: 51 8d	or	a0, a0, a2
ffffffc080204214: 71 bf	j	0xffffffc0802041b0 <.Lpcrel_hi215+0xd4>
ffffffc080204216: 01 45	li	a0, 0
ffffffc080204218: e2 60	ld	ra, 24(sp)
ffffffc08020421a: 42 64	ld	s0, 16(sp)
ffffffc08020421c: 05 61	addi	sp, sp, 32
ffffffc08020421e: 82 80	ret
ffffffc080204220: 41 11	addi	sp, sp, -16
ffffffc080204222: 06 e4	sd	ra, 8(sp)
ffffffc080204224: 22 e0	sd	s0, 0(sp)
ffffffc080204226: 00 08	addi	s0, sp, 16

ffffffc080204228 <.Lpcrel_hi216>:
ffffffc080204228: 17 66 00 00  	auipc	a2, 6
ffffffc08020422c: 13 06 06 c7  	addi	a2, a2, -912
ffffffc080204230: ae 86	mv	a3, a1
ffffffc080204232: b2 85	mv	a1, a2
ffffffc080204234: 36 86	mv	a2, a3
ffffffc080204236: a2 60	ld	ra, 8(sp)
ffffffc080204238: 02 64	ld	s0, 0(sp)
ffffffc08020423a: 41 01	addi	sp, sp, 16
ffffffc08020423c: 17 e3 ff ff  	auipc	t1, 1048574
ffffffc080204240: 67 00 43 37  	jr	884(t1)
ffffffc080204244: 05 71	addi	sp, sp, -480
ffffffc080204246: 86 ef	sd	ra, 472(sp)
ffffffc080204248: a2 eb	sd	s0, 464(sp)
ffffffc08020424a: 80 13	addi	s0, sp, 480
ffffffc08020424c: 88 79	ld	a0, 48(a1)
ffffffc08020424e: 11 46	li	a2, 4
ffffffc080204250: 63 61 a6 18  	bltu	a2, a0, 0xffffffc0802043d2 <.Lpcrel_hi225+0x1a>
ffffffc080204254: 09 46	li	a2, 2
ffffffc080204256: 63 47 a6 00  	blt	a2, a0, 0xffffffc080204264 <.Lpcrel_hi216+0x3c>
ffffffc08020425a: 05 46	li	a2, 1
ffffffc08020425c: 63 1a c5 00  	bne	a0, a2, 0xffffffc080204270 <.Lpcrel_hi216+0x48>
ffffffc080204260: 7d 46	li	a2, 31
ffffffc080204262: 21 a8	j	0xffffffc08020427a <.Lpcrel_hi216+0x52>
ffffffc080204264: 0d 46	li	a2, 3
ffffffc080204266: 63 18 c5 00  	bne	a0, a2, 0xffffffc080204276 <.Lpcrel_hi216+0x4e>
ffffffc08020426a: 13 06 20 02  	li	a2, 34
ffffffc08020426e: 31 a0	j	0xffffffc08020427a <.Lpcrel_hi216+0x52>
ffffffc080204270: 13 06 d0 05  	li	a2, 93
ffffffc080204274: 19 a0	j	0xffffffc08020427a <.Lpcrel_hi216+0x52>
ffffffc080204276: 13 06 00 02  	li	a2, 32
ffffffc08020427a: 23 22 c4 e2  	sw	a2, -476(s0)
ffffffc08020427e: 94 6d	ld	a3, 24(a1)
ffffffc080204280: 90 71	ld	a2, 32(a1)
ffffffc080204282: f9 16	addi	a3, a3, -2
ffffffc080204284: 93 b6 16 00  	seqz	a3, a3
ffffffc080204288: 13 37 16 00  	seqz	a4, a2
ffffffc08020428c: d9 8e	or	a3, a3, a4
ffffffc08020428e: 23 34 a4 ea  	sd	a0, -344(s0)
ffffffc080204292: 63 94 06 14  	bnez	a3, 0xffffffc0802043da <.Lpcrel_hi217>
ffffffc080204296: 88 75	ld	a0, 40(a1)
ffffffc080204298: b4 45	lw	a3, 72(a1)
ffffffc08020429a: 23 38 c4 ea  	sd	a2, -336(s0)
ffffffc08020429e: 23 3c a4 ea  	sd	a0, -328(s0)
ffffffc0802042a2: 63 84 06 14  	beqz	a3, 0xffffffc0802043ea <.Lpcrel_hi218>
ffffffc0802042a6: e8 45	lw	a0, 76(a1)
ffffffc0802042a8: 23 22 a4 ec  	sw	a0, -316(s0)
ffffffc0802042ac: 13 85 05 05  	addi	a0, a1, 80
ffffffc0802042b0: 23 34 a4 ec  	sd	a0, -312(s0)
ffffffc0802042b4: 13 05 44 e2  	addi	a0, s0, -476
ffffffc0802042b8: 23 3c a4 e4  	sd	a0, -424(s0)

ffffffc0802042bc <.Lpcrel_hi219>:
ffffffc0802042bc: 17 f5 ff ff  	auipc	a0, 1048575
ffffffc0802042c0: 13 05 45 d8  	addi	a0, a0, -636
ffffffc0802042c4: 23 30 a4 e6  	sd	a0, -416(s0)
ffffffc0802042c8: 13 05 84 ea  	addi	a0, s0, -344
ffffffc0802042cc: 23 34 a4 e6  	sd	a0, -408(s0)

ffffffc0802042d0 <.Lpcrel_hi220>:
ffffffc0802042d0: 17 45 00 00  	auipc	a0, 4
ffffffc0802042d4: 13 05 a5 fb  	addi	a0, a0, -70
ffffffc0802042d8: 23 38 a4 e6  	sd	a0, -400(s0)
ffffffc0802042dc: 13 05 04 eb  	addi	a0, s0, -336
ffffffc0802042e0: 23 3c a4 e6  	sd	a0, -392(s0)

ffffffc0802042e4 <.Lpcrel_hi221>:
ffffffc0802042e4: 17 f5 ff ff  	auipc	a0, 1048575
ffffffc0802042e8: 13 05 65 bd  	addi	a0, a0, -1066
ffffffc0802042ec: 23 30 a4 e8  	sd	a0, -384(s0)
ffffffc0802042f0: 13 05 44 ec  	addi	a0, s0, -316
ffffffc0802042f4: 23 34 a4 e8  	sd	a0, -376(s0)

ffffffc0802042f8 <.Lpcrel_hi222>:
ffffffc0802042f8: 17 f5 ff ff  	auipc	a0, 1048575
ffffffc0802042fc: 13 05 45 d8  	addi	a0, a0, -636
ffffffc080204300: 23 38 a4 e8  	sd	a0, -368(s0)
ffffffc080204304: 13 05 84 ec  	addi	a0, s0, -312
ffffffc080204308: 23 3c a4 e8  	sd	a0, -360(s0)

ffffffc08020430c <.Lpcrel_hi223>:
ffffffc08020430c: 17 05 00 00  	auipc	a0, 0
ffffffc080204310: 13 05 a5 10  	addi	a0, a0, 266
ffffffc080204314: 23 30 a4 ea  	sd	a0, -352(s0)
ffffffc080204318: 09 45	li	a0, 2
ffffffc08020431a: 23 38 a4 ec  	sd	a0, -304(s0)
ffffffc08020431e: 23 30 a4 ee  	sd	a0, -288(s0)
ffffffc080204322: 23 38 04 ee  	sd	zero, -272(s0)
ffffffc080204326: 93 05 00 02  	li	a1, 32
ffffffc08020432a: 23 3c b4 ee  	sd	a1, -264(s0)
ffffffc08020432e: 0d 46	li	a2, 3
ffffffc080204330: 23 00 c4 f0  	sb	a2, -256(s0)
ffffffc080204334: 23 34 a4 f0  	sd	a0, -248(s0)
ffffffc080204338: 23 3c 04 f0  	sd	zero, -232(s0)
ffffffc08020433c: 95 46	li	a3, 5
ffffffc08020433e: 23 30 d4 f2  	sd	a3, -224(s0)
ffffffc080204342: 05 47	li	a4, 1
ffffffc080204344: 23 34 e4 f2  	sd	a4, -216(s0)
ffffffc080204348: 23 38 b4 f2  	sd	a1, -208(s0)
ffffffc08020434c: 23 0c e4 f2  	sb	a4, -200(s0)
ffffffc080204350: 23 30 a4 f4  	sd	a0, -192(s0)
ffffffc080204354: 23 38 a4 f4  	sd	a0, -176(s0)
ffffffc080204358: 23 30 a4 f6  	sd	a0, -160(s0)
ffffffc08020435c: 23 34 b4 f6  	sd	a1, -152(s0)
ffffffc080204360: 23 08 c4 f6  	sb	a2, -144(s0)
ffffffc080204364: 23 3c a4 f6  	sd	a0, -136(s0)
ffffffc080204368: 23 34 a4 f8  	sd	a0, -120(s0)
ffffffc08020436c: 23 3c c4 f8  	sd	a2, -104(s0)
ffffffc080204370: 23 30 b4 fa  	sd	a1, -96(s0)
ffffffc080204374: 23 04 c4 fa  	sb	a2, -88(s0)
ffffffc080204378: 23 38 a4 fa  	sd	a0, -80(s0)
ffffffc08020437c: 23 30 a4 fc  	sd	a0, -64(s0)
ffffffc080204380: 11 45	li	a0, 4
ffffffc080204382: 23 38 a4 fc  	sd	a0, -48(s0)
ffffffc080204386: 23 3c b4 fc  	sd	a1, -40(s0)
ffffffc08020438a: 23 00 c4 fe  	sb	a2, -32(s0)

ffffffc08020438e <.Lpcrel_hi224>:
ffffffc08020438e: 17 65 00 00  	auipc	a0, 6
ffffffc080204392: 13 05 25 bb  	addi	a0, a0, -1102
ffffffc080204396: 23 34 a4 e2  	sd	a0, -472(s0)
ffffffc08020439a: 19 45	li	a0, 6
ffffffc08020439c: 23 38 a4 e2  	sd	a0, -464(s0)
ffffffc0802043a0: 13 05 04 ed  	addi	a0, s0, -304
ffffffc0802043a4: 23 34 a4 e4  	sd	a0, -440(s0)
ffffffc0802043a8: 23 38 d4 e4  	sd	a3, -432(s0)
ffffffc0802043ac: 13 05 84 e5  	addi	a0, s0, -424
ffffffc0802043b0: 23 3c a4 e2  	sd	a0, -456(s0)
ffffffc0802043b4: 23 30 d4 e4  	sd	a3, -448(s0)

ffffffc0802043b8 <.Lpcrel_hi225>:
ffffffc0802043b8: 17 65 00 00  	auipc	a0, 6
ffffffc0802043bc: 93 05 05 ae  	addi	a1, a0, -1312
ffffffc0802043c0: 13 05 f4 fe  	addi	a0, s0, -17
ffffffc0802043c4: 13 06 84 e2  	addi	a2, s0, -472
ffffffc0802043c8: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc0802043cc: e7 80 80 1e  	jalr	488(ra)
ffffffc0802043d0: 0d e5	bnez	a0, 0xffffffc0802043fa <.Lpcrel_hi226>
ffffffc0802043d2: fe 60	ld	ra, 472(sp)
ffffffc0802043d4: 5e 64	ld	s0, 464(sp)
ffffffc0802043d6: 3d 61	addi	sp, sp, 480
ffffffc0802043d8: 82 80	ret

ffffffc0802043da <.Lpcrel_hi217>:
ffffffc0802043da: 17 65 00 00  	auipc	a0, 6
ffffffc0802043de: 13 05 65 bc  	addi	a0, a0, -1082
ffffffc0802043e2: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc0802043e6: e7 80 a0 6a  	jalr	1706(ra)

ffffffc0802043ea <.Lpcrel_hi218>:
ffffffc0802043ea: 17 65 00 00  	auipc	a0, 6
ffffffc0802043ee: 13 05 e5 bc  	addi	a0, a0, -1074
ffffffc0802043f2: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc0802043f6: e7 80 a0 69  	jalr	1690(ra)

ffffffc0802043fa <.Lpcrel_hi226>:
ffffffc0802043fa: 17 65 00 00  	auipc	a0, 6
ffffffc0802043fe: 93 05 e5 af  	addi	a1, a0, -1282

ffffffc080204402 <.Lpcrel_hi227>:
ffffffc080204402: 17 65 00 00  	auipc	a0, 6
ffffffc080204406: 13 06 65 b1  	addi	a2, a0, -1258
ffffffc08020440a: 13 05 f4 fe  	addi	a0, s0, -17
ffffffc08020440e: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080204412: e7 80 c0 02  	jalr	44(ra)

ffffffc080204416 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::h10c54aa712691cbd>:
ffffffc080204416: 41 11	addi	sp, sp, -16
ffffffc080204418: 06 e4	sd	ra, 8(sp)
ffffffc08020441a: 22 e0	sd	s0, 0(sp)
ffffffc08020441c: 00 08	addi	s0, sp, 16
ffffffc08020441e: 10 61	ld	a2, 0(a0)
ffffffc080204420: 88 71	ld	a0, 32(a1)
ffffffc080204422: 8c 75	ld	a1, 40(a1)
ffffffc080204424: a2 60	ld	ra, 8(sp)
ffffffc080204426: 02 64	ld	s0, 0(sp)
ffffffc080204428: 41 01	addi	sp, sp, 16
ffffffc08020442a: 17 e3 ff ff  	auipc	t1, 1048574
ffffffc08020442e: 67 00 63 18  	jr	390(t1)
ffffffc080204432: 5d 71	addi	sp, sp, -80
ffffffc080204434: 86 e4	sd	ra, 72(sp)
ffffffc080204436: a2 e0	sd	s0, 64(sp)
ffffffc080204438: 80 08	addi	s0, sp, 80

ffffffc08020443a <.Lpcrel_hi228>:
ffffffc08020443a: 17 65 00 00  	auipc	a0, 6
ffffffc08020443e: 13 05 e5 bd  	addi	a0, a0, -1058
ffffffc080204442: 23 3c a4 fa  	sd	a0, -72(s0)
ffffffc080204446: 05 45	li	a0, 1
ffffffc080204448: 23 30 a4 fc  	sd	a0, -64(s0)
ffffffc08020444c: 23 3c 04 fc  	sd	zero, -40(s0)
ffffffc080204450: 13 05 84 fe  	addi	a0, s0, -24
ffffffc080204454: 23 34 a4 fc  	sd	a0, -56(s0)
ffffffc080204458: 23 38 04 fc  	sd	zero, -48(s0)

ffffffc08020445c <.Lpcrel_hi229>:
ffffffc08020445c: 17 65 00 00  	auipc	a0, 6
ffffffc080204460: 93 05 c5 bc  	addi	a1, a0, -1076
ffffffc080204464: 13 05 84 fb  	addi	a0, s0, -72
ffffffc080204468: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc08020446c: e7 80 e0 c4  	jalr	-946(ra)
ffffffc080204470: 01 11	addi	sp, sp, -32
ffffffc080204472: 06 ec	sd	ra, 24(sp)
ffffffc080204474: 22 e8	sd	s0, 16(sp)
ffffffc080204476: 00 10	addi	s0, sp, 32
ffffffc080204478: ae 87	mv	a5, a1
ffffffc08020447a: 23 34 a4 fe  	sd	a0, -24(s0)

ffffffc08020447e <.Lpcrel_hi230>:
ffffffc08020447e: 17 65 00 00  	auipc	a0, 6
ffffffc080204482: 93 05 95 a0  	addi	a1, a0, -1527

ffffffc080204486 <.Lpcrel_hi231>:
ffffffc080204486: 17 05 00 00  	auipc	a0, 0
ffffffc08020448a: 13 07 05 02  	addi	a4, a0, 32
ffffffc08020448e: 39 46	li	a2, 14
ffffffc080204490: 93 06 84 fe  	addi	a3, s0, -24
ffffffc080204494: 3e 85	mv	a0, a5
ffffffc080204496: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc08020449a: e7 80 a0 90  	jalr	-1782(ra)
ffffffc08020449e: e2 60	ld	ra, 24(sp)
ffffffc0802044a0: 42 64	ld	s0, 16(sp)
ffffffc0802044a2: 05 61	addi	sp, sp, 32
ffffffc0802044a4: 82 80	ret

ffffffc0802044a6 <_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$::fmt::hb037e31b65fe171a>:
ffffffc0802044a6: 41 11	addi	sp, sp, -16
ffffffc0802044a8: 06 e4	sd	ra, 8(sp)
ffffffc0802044aa: 22 e0	sd	s0, 0(sp)
ffffffc0802044ac: 00 08	addi	s0, sp, 16

ffffffc0802044ae <.Lpcrel_hi232>:
ffffffc0802044ae: 17 65 00 00  	auipc	a0, 6
ffffffc0802044b2: 93 06 25 9d  	addi	a3, a0, -1582
ffffffc0802044b6: 09 46	li	a2, 2
ffffffc0802044b8: 2e 85	mv	a0, a1
ffffffc0802044ba: b6 85	mv	a1, a3
ffffffc0802044bc: a2 60	ld	ra, 8(sp)
ffffffc0802044be: 02 64	ld	s0, 0(sp)
ffffffc0802044c0: 41 01	addi	sp, sp, 16
ffffffc0802044c2: 17 e3 ff ff  	auipc	t1, 1048574
ffffffc0802044c6: 67 00 a3 53  	jr	1338(t1)
ffffffc0802044ca: 41 11	addi	sp, sp, -16
ffffffc0802044cc: 06 e4	sd	ra, 8(sp)
ffffffc0802044ce: 22 e0	sd	s0, 0(sp)
ffffffc0802044d0: 00 08	addi	s0, sp, 16
ffffffc0802044d2: 88 61	ld	a0, 0(a1)
ffffffc0802044d4: 13 35 55 00  	sltiu	a0, a0, 5
ffffffc0802044d8: a2 60	ld	ra, 8(sp)
ffffffc0802044da: 02 64	ld	s0, 0(sp)
ffffffc0802044dc: 41 01	addi	sp, sp, 16
ffffffc0802044de: 82 80	ret

ffffffc0802044e0 <klog::sbi::shutdown::h30a7f13c836bf486>:
ffffffc0802044e0: 5d 71	addi	sp, sp, -80
ffffffc0802044e2: 86 e4	sd	ra, 72(sp)
ffffffc0802044e4: a2 e0	sd	s0, 64(sp)
ffffffc0802044e6: 80 08	addi	s0, sp, 80
ffffffc0802044e8: a1 48	li	a7, 8
ffffffc0802044ea: 01 45	li	a0, 0
ffffffc0802044ec: 81 45	li	a1, 0
ffffffc0802044ee: 01 46	li	a2, 0
ffffffc0802044f0: 73 00 00 00  	ecall

ffffffc0802044f4 <.Lpcrel_hi233>:
ffffffc0802044f4: 17 65 00 00  	auipc	a0, 6
ffffffc0802044f8: 13 05 c5 bf  	addi	a0, a0, -1028
ffffffc0802044fc: 23 3c a4 fa  	sd	a0, -72(s0)
ffffffc080204500: 05 45	li	a0, 1
ffffffc080204502: 23 30 a4 fc  	sd	a0, -64(s0)
ffffffc080204506: 23 3c 04 fc  	sd	zero, -40(s0)
ffffffc08020450a: 13 05 84 fe  	addi	a0, s0, -24
ffffffc08020450e: 23 34 a4 fc  	sd	a0, -56(s0)
ffffffc080204512: 23 38 04 fc  	sd	zero, -48(s0)

ffffffc080204516 <.Lpcrel_hi234>:
ffffffc080204516: 17 65 00 00  	auipc	a0, 6
ffffffc08020451a: 93 05 a5 c0  	addi	a1, a0, -1014
ffffffc08020451e: 13 05 84 fb  	addi	a0, s0, -72
ffffffc080204522: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080204526: e7 80 40 b9  	jalr	-1132(ra)

ffffffc08020452a <alloc::collections::btree::remove::_$LT$impl$u20$alloc..collections..btree..node..Handle$LT$alloc..collections..btree..node..NodeRef$LT$alloc..collections..btree..node..marker..Mut$C$K$C$V$C$alloc..collections..btree..node..marker..Leaf$GT$$C$alloc..collections..btree..node..marker..KV$GT$$GT$::remove_leaf_kv::h68fd15c233af9a63>:
ffffffc08020452a: 31 71	addi	sp, sp, -192
ffffffc08020452c: 06 fd	sd	ra, 184(sp)
ffffffc08020452e: 22 f9	sd	s0, 176(sp)
ffffffc080204530: 26 f5	sd	s1, 168(sp)
ffffffc080204532: 4a f1	sd	s2, 160(sp)
ffffffc080204534: 4e ed	sd	s3, 152(sp)
ffffffc080204536: 52 e9	sd	s4, 144(sp)
ffffffc080204538: 56 e5	sd	s5, 136(sp)
ffffffc08020453a: 5a e1	sd	s6, 128(sp)
ffffffc08020453c: de fc	sd	s7, 120(sp)
ffffffc08020453e: e2 f8	sd	s8, 112(sp)
ffffffc080204540: e6 f4	sd	s9, 104(sp)
ffffffc080204542: ea f0	sd	s10, 96(sp)
ffffffc080204544: ee ec	sd	s11, 88(sp)
ffffffc080204546: 80 01	addi	s0, sp, 192
ffffffc080204548: ae 8a	mv	s5, a1
ffffffc08020454a: 03 bc 05 00  	ld	s8, 0(a1)
ffffffc08020454e: 03 ba 05 01  	ld	s4, 16(a1)
ffffffc080204552: 32 89	mv	s2, a2
ffffffc080204554: aa 89	mv	s3, a0
ffffffc080204556: 03 5d 2c 06  	lhu	s10, 98(s8)
ffffffc08020455a: 93 05 8c 00  	addi	a1, s8, 8
ffffffc08020455e: 13 15 3a 00  	slli	a0, s4, 3
ffffffc080204562: 2e 95	add	a0, a0, a1
ffffffc080204564: 03 3b 05 00  	ld	s6, 0(a0)
ffffffc080204568: 93 0c 1a 00  	addi	s9, s4, 1
ffffffc08020456c: 13 96 3c 00  	slli	a2, s9, 3
ffffffc080204570: b2 95	add	a1, a1, a2
ffffffc080204572: 93 44 fa ff  	not	s1, s4
ffffffc080204576: ea 94	add	s1, s1, s10
ffffffc080204578: 13 96 34 00  	slli	a2, s1, 3
ffffffc08020457c: 97 40 00 00  	auipc	ra, 4
ffffffc080204580: e7 80 60 fe  	jalr	-26(ra)
ffffffc080204584: 93 05 4c 06  	addi	a1, s8, 100
ffffffc080204588: 33 85 45 01  	add	a0, a1, s4
ffffffc08020458c: 83 4b 05 00  	lbu	s7, 0(a0)
ffffffc080204590: e6 95	add	a1, a1, s9
ffffffc080204592: 26 86	mv	a2, s1
ffffffc080204594: 97 40 00 00  	auipc	ra, 4
ffffffc080204598: e7 80 e0 fc  	jalr	-50(ra)
ffffffc08020459c: 7d 1d	addi	s10, s10, -1
ffffffc08020459e: 13 16 0d 03  	slli	a2, s10, 48
ffffffc0802045a2: 23 11 ac 07  	sh	s10, 98(s8)
ffffffc0802045a6: 83 ba 8a 00  	ld	s5, 8(s5)
ffffffc0802045aa: 41 92	srli	a2, a2, 48
ffffffc0802045ac: 15 45	li	a0, 5
ffffffc0802045ae: 63 7e a6 1e  	bgeu	a2, a0, 0xffffffc0802047aa <alloc::collections::btree::remove::_$LT$impl$u20$alloc..collections..btree..node..Handle$LT$alloc..collections..btree..node..NodeRef$LT$alloc..collections..btree..node..marker..Mut$C$K$C$V$C$alloc..collections..btree..node..marker..Leaf$GT$$C$alloc..collections..btree..node..marker..KV$GT$$GT$::remove_leaf_kv::h68fd15c233af9a63+0x280>
ffffffc0802045b2: 03 35 0c 00  	ld	a0, 0(s8)
ffffffc0802045b6: 65 cd	beqz	a0, 0xffffffc0802046ae <alloc::collections::btree::remove::_$LT$impl$u20$alloc..collections..btree..node..Handle$LT$alloc..collections..btree..node..NodeRef$LT$alloc..collections..btree..node..marker..Mut$C$K$C$V$C$alloc..collections..btree..node..marker..Leaf$GT$$C$alloc..collections..btree..node..marker..KV$GT$$GT$::remove_leaf_kv::h68fd15c233af9a63+0x184>
ffffffc0802045b8: 83 56 0c 06  	lhu	a3, 96(s8)
ffffffc0802045bc: 93 85 1a 00  	addi	a1, s5, 1
ffffffc0802045c0: a9 c2	beqz	a3, 0xffffffc080204602 <alloc::collections::btree::remove::_$LT$impl$u20$alloc..collections..btree..node..Handle$LT$alloc..collections..btree..node..NodeRef$LT$alloc..collections..btree..node..marker..Mut$C$K$C$V$C$alloc..collections..btree..node..marker..Leaf$GT$$C$alloc..collections..btree..node..marker..KV$GT$$GT$::remove_leaf_kv::h68fd15c233af9a63+0xd8>
ffffffc0802045c2: fd 16	addi	a3, a3, -1
ffffffc0802045c4: 13 97 36 00  	slli	a4, a3, 3
ffffffc0802045c8: 2a 97	add	a4, a4, a0
ffffffc0802045ca: 38 7b	ld	a4, 112(a4)
ffffffc0802045cc: 83 57 27 06  	lhu	a5, 98(a4)
ffffffc0802045d0: 3e 96	add	a2, a2, a5
ffffffc0802045d2: 05 06	addi	a2, a2, 1
ffffffc0802045d4: b1 47	li	a5, 12
ffffffc0802045d6: 63 7b f6 06  	bgeu	a2, a5, 0xffffffc08020464c <alloc::collections::btree::remove::_$LT$impl$u20$alloc..collections..btree..node..Handle$LT$alloc..collections..btree..node..NodeRef$LT$alloc..collections..btree..node..marker..Mut$C$K$C$V$C$alloc..collections..btree..node..marker..Leaf$GT$$C$alloc..collections..btree..node..marker..KV$GT$$GT$::remove_leaf_kv::h68fd15c233af9a63+0x122>
ffffffc0802045da: 23 3c a4 f4  	sd	a0, -168(s0)
ffffffc0802045de: 23 30 b4 f6  	sd	a1, -160(s0)
ffffffc0802045e2: 23 34 d4 f6  	sd	a3, -152(s0)
ffffffc0802045e6: 23 38 e4 f6  	sd	a4, -144(s0)
ffffffc0802045ea: 23 3c 54 f7  	sd	s5, -136(s0)
ffffffc0802045ee: 23 30 84 f9  	sd	s8, -128(s0)
ffffffc0802045f2: 23 34 54 f9  	sd	s5, -120(s0)
ffffffc0802045f6: 13 05 04 f4  	addi	a0, s0, -192
ffffffc0802045fa: 93 05 84 f5  	addi	a1, s0, -168
ffffffc0802045fe: 05 46	li	a2, 1
ffffffc080204600: 81 a0	j	0xffffffc080204640 <alloc::collections::btree::remove::_$LT$impl$u20$alloc..collections..btree..node..Handle$LT$alloc..collections..btree..node..NodeRef$LT$alloc..collections..btree..node..marker..Mut$C$K$C$V$C$alloc..collections..btree..node..marker..Leaf$GT$$C$alloc..collections..btree..node..marker..KV$GT$$GT$::remove_leaf_kv::h68fd15c233af9a63+0x116>
ffffffc080204602: 83 56 25 06  	lhu	a3, 98(a0)
ffffffc080204606: 63 86 06 20  	beqz	a3, 0xffffffc080204812 <.Lpcrel_hi235>
ffffffc08020460a: 34 7d	ld	a3, 120(a0)
ffffffc08020460c: 03 d7 26 06  	lhu	a4, 98(a3)
ffffffc080204610: 3a 96	add	a2, a2, a4
ffffffc080204612: 05 06	addi	a2, a2, 1
ffffffc080204614: 31 47	li	a4, 12
ffffffc080204616: 63 77 e6 06  	bgeu	a2, a4, 0xffffffc080204684 <alloc::collections::btree::remove::_$LT$impl$u20$alloc..collections..btree..node..Handle$LT$alloc..collections..btree..node..NodeRef$LT$alloc..collections..btree..node..marker..Mut$C$K$C$V$C$alloc..collections..btree..node..marker..Leaf$GT$$C$alloc..collections..btree..node..marker..KV$GT$$GT$::remove_leaf_kv::h68fd15c233af9a63+0x15a>
ffffffc08020461a: 23 3c a4 f4  	sd	a0, -168(s0)
ffffffc08020461e: 23 30 b4 f6  	sd	a1, -160(s0)
ffffffc080204622: 23 34 04 f6  	sd	zero, -152(s0)
ffffffc080204626: 23 38 84 f7  	sd	s8, -144(s0)
ffffffc08020462a: 23 3c 54 f7  	sd	s5, -136(s0)
ffffffc08020462e: 23 30 d4 f8  	sd	a3, -128(s0)
ffffffc080204632: 23 34 54 f9  	sd	s5, -120(s0)
ffffffc080204636: 13 05 04 f4  	addi	a0, s0, -192
ffffffc08020463a: 93 05 84 f5  	addi	a1, s0, -168
ffffffc08020463e: 01 46	li	a2, 0
ffffffc080204640: d2 86	mv	a3, s4
ffffffc080204642: 97 00 00 00  	auipc	ra, 0
ffffffc080204646: e7 80 a0 3e  	jalr	1002(ra)
ffffffc08020464a: 85 a8	j	0xffffffc0802046ba <alloc::collections::btree::remove::_$LT$impl$u20$alloc..collections..btree..node..Handle$LT$alloc..collections..btree..node..NodeRef$LT$alloc..collections..btree..node..marker..Mut$C$K$C$V$C$alloc..collections..btree..node..marker..Leaf$GT$$C$alloc..collections..btree..node..marker..KV$GT$$GT$::remove_leaf_kv::h68fd15c233af9a63+0x190>
ffffffc08020464c: 23 3c a4 f4  	sd	a0, -168(s0)
ffffffc080204650: 23 30 b4 f6  	sd	a1, -160(s0)
ffffffc080204654: 23 34 d4 f6  	sd	a3, -152(s0)
ffffffc080204658: 23 38 e4 f6  	sd	a4, -144(s0)
ffffffc08020465c: 23 3c 54 f7  	sd	s5, -136(s0)
ffffffc080204660: 23 30 84 f9  	sd	s8, -128(s0)
ffffffc080204664: 23 34 54 f9  	sd	s5, -120(s0)
ffffffc080204668: 13 05 84 f5  	addi	a0, s0, -168
ffffffc08020466c: 85 45	li	a1, 1
ffffffc08020466e: 97 00 00 00  	auipc	ra, 0
ffffffc080204672: e7 80 a0 1d  	jalr	474(ra)
ffffffc080204676: 23 30 84 f5  	sd	s8, -192(s0)
ffffffc08020467a: 23 34 54 f5  	sd	s5, -184(s0)
ffffffc08020467e: 23 38 94 f5  	sd	s9, -176(s0)
ffffffc080204682: 25 a8	j	0xffffffc0802046ba <alloc::collections::btree::remove::_$LT$impl$u20$alloc..collections..btree..node..Handle$LT$alloc..collections..btree..node..NodeRef$LT$alloc..collections..btree..node..marker..Mut$C$K$C$V$C$alloc..collections..btree..node..marker..Leaf$GT$$C$alloc..collections..btree..node..marker..KV$GT$$GT$::remove_leaf_kv::h68fd15c233af9a63+0x190>
ffffffc080204684: 23 3c a4 f4  	sd	a0, -168(s0)
ffffffc080204688: 23 30 b4 f6  	sd	a1, -160(s0)
ffffffc08020468c: 23 34 04 f6  	sd	zero, -152(s0)
ffffffc080204690: 23 38 84 f7  	sd	s8, -144(s0)
ffffffc080204694: 23 3c 54 f7  	sd	s5, -136(s0)
ffffffc080204698: 23 30 d4 f8  	sd	a3, -128(s0)
ffffffc08020469c: 23 34 54 f9  	sd	s5, -120(s0)
ffffffc0802046a0: 13 05 84 f5  	addi	a0, s0, -168
ffffffc0802046a4: 85 45	li	a1, 1
ffffffc0802046a6: 97 00 00 00  	auipc	ra, 0
ffffffc0802046aa: e7 80 80 6f  	jalr	1784(ra)
ffffffc0802046ae: 23 30 84 f5  	sd	s8, -192(s0)
ffffffc0802046b2: 23 34 54 f5  	sd	s5, -184(s0)
ffffffc0802046b6: 23 38 44 f5  	sd	s4, -176(s0)
ffffffc0802046ba: 03 3c 04 f4  	ld	s8, -192(s0)
ffffffc0802046be: 83 3a 84 f4  	ld	s5, -184(s0)
ffffffc0802046c2: 03 35 0c 00  	ld	a0, 0(s8)
ffffffc0802046c6: 03 3a 04 f5  	ld	s4, -176(s0)
ffffffc0802046ca: 65 c1	beqz	a0, 0xffffffc0802047aa <alloc::collections::btree::remove::_$LT$impl$u20$alloc..collections..btree..node..Handle$LT$alloc..collections..btree..node..NodeRef$LT$alloc..collections..btree..node..marker..Mut$C$K$C$V$C$alloc..collections..btree..node..marker..Leaf$GT$$C$alloc..collections..btree..node..marker..KV$GT$$GT$::remove_leaf_kv::h68fd15c233af9a63+0x280>
ffffffc0802046cc: 93 84 1a 00  	addi	s1, s5, 1
ffffffc0802046d0: 91 4c	li	s9, 4
ffffffc0802046d2: 31 4d	li	s10, 12
ffffffc0802046d4: 95 4d	li	s11, 5
ffffffc0802046d6: 21 a8	j	0xffffffc0802046ee <alloc::collections::btree::remove::_$LT$impl$u20$alloc..collections..btree..node..Handle$LT$alloc..collections..btree..node..NodeRef$LT$alloc..collections..btree..node..marker..Mut$C$K$C$V$C$alloc..collections..btree..node..marker..Leaf$GT$$C$alloc..collections..btree..node..marker..KV$GT$$GT$::remove_leaf_kv::h68fd15c233af9a63+0x1c4>
ffffffc0802046d8: b3 85 bd 40  	sub	a1, s11, a1
ffffffc0802046dc: 13 05 84 f5  	addi	a0, s0, -168
ffffffc0802046e0: 97 00 00 00  	auipc	ra, 0
ffffffc0802046e4: e7 80 80 16  	jalr	360(ra)
ffffffc0802046e8: 01 45	li	a0, 0
ffffffc0802046ea: 63 00 00 0c  	beqz	zero, 0xffffffc0802047aa <alloc::collections::btree::remove::_$LT$impl$u20$alloc..collections..btree..node..Handle$LT$alloc..collections..btree..node..NodeRef$LT$alloc..collections..btree..node..marker..Mut$C$K$C$V$C$alloc..collections..btree..node..marker..Leaf$GT$$C$alloc..collections..btree..node..marker..KV$GT$$GT$::remove_leaf_kv::h68fd15c233af9a63+0x280>
ffffffc0802046ee: 83 55 25 06  	lhu	a1, 98(a0)
ffffffc0802046f2: 63 ec bc 0a  	bltu	s9, a1, 0xffffffc0802047aa <alloc::collections::btree::remove::_$LT$impl$u20$alloc..collections..btree..node..Handle$LT$alloc..collections..btree..node..NodeRef$LT$alloc..collections..btree..node..marker..Mut$C$K$C$V$C$alloc..collections..btree..node..marker..Leaf$GT$$C$alloc..collections..btree..node..marker..KV$GT$$GT$::remove_leaf_kv::h68fd15c233af9a63+0x280>
ffffffc0802046f6: 10 61	ld	a2, 0(a0)
ffffffc0802046f8: 4d c6	beqz	a2, 0xffffffc0802047a2 <alloc::collections::btree::remove::_$LT$impl$u20$alloc..collections..btree..node..Handle$LT$alloc..collections..btree..node..NodeRef$LT$alloc..collections..btree..node..marker..Mut$C$K$C$V$C$alloc..collections..btree..node..marker..Leaf$GT$$C$alloc..collections..btree..node..marker..KV$GT$$GT$::remove_leaf_kv::h68fd15c233af9a63+0x278>
ffffffc0802046fa: 03 57 05 06  	lhu	a4, 96(a0)
ffffffc0802046fe: 93 86 14 00  	addi	a3, s1, 1
ffffffc080204702: 39 c3	beqz	a4, 0xffffffc080204748 <alloc::collections::btree::remove::_$LT$impl$u20$alloc..collections..btree..node..Handle$LT$alloc..collections..btree..node..NodeRef$LT$alloc..collections..btree..node..marker..Mut$C$K$C$V$C$alloc..collections..btree..node..marker..Leaf$GT$$C$alloc..collections..btree..node..marker..KV$GT$$GT$::remove_leaf_kv::h68fd15c233af9a63+0x21e>
ffffffc080204704: 7d 17	addi	a4, a4, -1
ffffffc080204706: 93 17 37 00  	slli	a5, a4, 3
ffffffc08020470a: b2 97	add	a5, a5, a2
ffffffc08020470c: bc 7b	ld	a5, 112(a5)
ffffffc08020470e: 23 3c c4 f4  	sd	a2, -168(s0)
ffffffc080204712: 23 30 d4 f6  	sd	a3, -160(s0)
ffffffc080204716: 23 34 e4 f6  	sd	a4, -152(s0)
ffffffc08020471a: 23 38 f4 f6  	sd	a5, -144(s0)
ffffffc08020471e: 23 3c 94 f6  	sd	s1, -136(s0)
ffffffc080204722: 23 30 a4 f8  	sd	a0, -128(s0)
ffffffc080204726: 23 34 94 f8  	sd	s1, -120(s0)
ffffffc08020472a: 03 d5 27 06  	lhu	a0, 98(a5)
ffffffc08020472e: 2e 95	add	a0, a0, a1
ffffffc080204730: 05 05	addi	a0, a0, 1
ffffffc080204732: e3 73 a5 fb  	bgeu	a0, s10, 0xffffffc0802046d8 <alloc::collections::btree::remove::_$LT$impl$u20$alloc..collections..btree..node..Handle$LT$alloc..collections..btree..node..NodeRef$LT$alloc..collections..btree..node..marker..Mut$C$K$C$V$C$alloc..collections..btree..node..marker..Leaf$GT$$C$alloc..collections..btree..node..marker..KV$GT$$GT$::remove_leaf_kv::h68fd15c233af9a63+0x1ae>
ffffffc080204736: 13 05 84 f5  	addi	a0, s0, -168
ffffffc08020473a: 97 10 00 00  	auipc	ra, 1
ffffffc08020473e: e7 80 80 86  	jalr	-1944(ra)
ffffffc080204742: ae 84	mv	s1, a1
ffffffc080204744: 4d f5	bnez	a0, 0xffffffc0802046ee <alloc::collections::btree::remove::_$LT$impl$u20$alloc..collections..btree..node..Handle$LT$alloc..collections..btree..node..NodeRef$LT$alloc..collections..btree..node..marker..Mut$C$K$C$V$C$alloc..collections..btree..node..marker..Leaf$GT$$C$alloc..collections..btree..node..marker..KV$GT$$GT$::remove_leaf_kv::h68fd15c233af9a63+0x1c4>
ffffffc080204746: 95 a0	j	0xffffffc0802047aa <alloc::collections::btree::remove::_$LT$impl$u20$alloc..collections..btree..node..Handle$LT$alloc..collections..btree..node..NodeRef$LT$alloc..collections..btree..node..marker..Mut$C$K$C$V$C$alloc..collections..btree..node..marker..Leaf$GT$$C$alloc..collections..btree..node..marker..KV$GT$$GT$::remove_leaf_kv::h68fd15c233af9a63+0x280>
ffffffc080204748: 03 57 26 06  	lhu	a4, 98(a2)
ffffffc08020474c: 41 cb	beqz	a4, 0xffffffc0802047dc <.Lpcrel_hi237>
ffffffc08020474e: 38 7e	ld	a4, 120(a2)
ffffffc080204750: 23 3c c4 f4  	sd	a2, -168(s0)
ffffffc080204754: 23 30 d4 f6  	sd	a3, -160(s0)
ffffffc080204758: 23 34 04 f6  	sd	zero, -152(s0)
ffffffc08020475c: 23 38 a4 f6  	sd	a0, -144(s0)
ffffffc080204760: 23 3c 94 f6  	sd	s1, -136(s0)
ffffffc080204764: 23 30 e4 f8  	sd	a4, -128(s0)
ffffffc080204768: 23 34 94 f8  	sd	s1, -120(s0)
ffffffc08020476c: 03 55 27 06  	lhu	a0, 98(a4)
ffffffc080204770: 2e 95	add	a0, a0, a1
ffffffc080204772: 05 05	addi	a0, a0, 1
ffffffc080204774: 63 7b a5 01  	bgeu	a0, s10, 0xffffffc08020478a <alloc::collections::btree::remove::_$LT$impl$u20$alloc..collections..btree..node..Handle$LT$alloc..collections..btree..node..NodeRef$LT$alloc..collections..btree..node..marker..Mut$C$K$C$V$C$alloc..collections..btree..node..marker..Leaf$GT$$C$alloc..collections..btree..node..marker..KV$GT$$GT$::remove_leaf_kv::h68fd15c233af9a63+0x260>
ffffffc080204778: 13 05 84 f5  	addi	a0, s0, -168
ffffffc08020477c: 97 10 00 00  	auipc	ra, 1
ffffffc080204780: e7 80 60 82  	jalr	-2010(ra)
ffffffc080204784: ae 84	mv	s1, a1
ffffffc080204786: 25 f5	bnez	a0, 0xffffffc0802046ee <alloc::collections::btree::remove::_$LT$impl$u20$alloc..collections..btree..node..Handle$LT$alloc..collections..btree..node..NodeRef$LT$alloc..collections..btree..node..marker..Mut$C$K$C$V$C$alloc..collections..btree..node..marker..Leaf$GT$$C$alloc..collections..btree..node..marker..KV$GT$$GT$::remove_leaf_kv::h68fd15c233af9a63+0x1c4>
ffffffc080204788: 0d a0	j	0xffffffc0802047aa <alloc::collections::btree::remove::_$LT$impl$u20$alloc..collections..btree..node..Handle$LT$alloc..collections..btree..node..NodeRef$LT$alloc..collections..btree..node..marker..Mut$C$K$C$V$C$alloc..collections..btree..node..marker..Leaf$GT$$C$alloc..collections..btree..node..marker..KV$GT$$GT$::remove_leaf_kv::h68fd15c233af9a63+0x280>
ffffffc08020478a: b3 85 bd 40  	sub	a1, s11, a1
ffffffc08020478e: 13 05 84 f5  	addi	a0, s0, -168
ffffffc080204792: 97 00 00 00  	auipc	ra, 0
ffffffc080204796: e7 80 c0 60  	jalr	1548(ra)
ffffffc08020479a: 01 45	li	a0, 0
ffffffc08020479c: e3 19 00 f4  	bnez	zero, 0xffffffc0802046ee <alloc::collections::btree::remove::_$LT$impl$u20$alloc..collections..btree..node..Handle$LT$alloc..collections..btree..node..NodeRef$LT$alloc..collections..btree..node..marker..Mut$C$K$C$V$C$alloc..collections..btree..node..marker..Leaf$GT$$C$alloc..collections..btree..node..marker..KV$GT$$GT$::remove_leaf_kv::h68fd15c233af9a63+0x1c4>
ffffffc0802047a0: 29 a0	j	0xffffffc0802047aa <alloc::collections::btree::remove::_$LT$impl$u20$alloc..collections..btree..node..Handle$LT$alloc..collections..btree..node..NodeRef$LT$alloc..collections..btree..node..marker..Mut$C$K$C$V$C$alloc..collections..btree..node..marker..Leaf$GT$$C$alloc..collections..btree..node..marker..KV$GT$$GT$::remove_leaf_kv::h68fd15c233af9a63+0x280>
ffffffc0802047a2: 81 e5	bnez	a1, 0xffffffc0802047aa <alloc::collections::btree::remove::_$LT$impl$u20$alloc..collections..btree..node..Handle$LT$alloc..collections..btree..node..NodeRef$LT$alloc..collections..btree..node..marker..Mut$C$K$C$V$C$alloc..collections..btree..node..marker..Leaf$GT$$C$alloc..collections..btree..node..marker..KV$GT$$GT$::remove_leaf_kv::h68fd15c233af9a63+0x280>
ffffffc0802047a4: 05 45	li	a0, 1
ffffffc0802047a6: 23 00 a9 00  	sb	a0, 0(s2)
ffffffc0802047aa: 23 b0 69 01  	sd	s6, 0(s3)
ffffffc0802047ae: 23 84 79 01  	sb	s7, 8(s3)
ffffffc0802047b2: 23 b8 89 01  	sd	s8, 16(s3)
ffffffc0802047b6: 23 bc 59 01  	sd	s5, 24(s3)
ffffffc0802047ba: 23 b0 49 03  	sd	s4, 32(s3)
ffffffc0802047be: ea 70	ld	ra, 184(sp)
ffffffc0802047c0: 4a 74	ld	s0, 176(sp)
ffffffc0802047c2: aa 74	ld	s1, 168(sp)
ffffffc0802047c4: 0a 79	ld	s2, 160(sp)
ffffffc0802047c6: ea 69	ld	s3, 152(sp)
ffffffc0802047c8: 4a 6a	ld	s4, 144(sp)
ffffffc0802047ca: aa 6a	ld	s5, 136(sp)
ffffffc0802047cc: 0a 6b	ld	s6, 128(sp)
ffffffc0802047ce: e6 7b	ld	s7, 120(sp)
ffffffc0802047d0: 46 7c	ld	s8, 112(sp)
ffffffc0802047d2: a6 7c	ld	s9, 104(sp)
ffffffc0802047d4: 06 7d	ld	s10, 96(sp)
ffffffc0802047d6: e6 6d	ld	s11, 88(sp)
ffffffc0802047d8: 29 61	addi	sp, sp, 192
ffffffc0802047da: 82 80	ret

ffffffc0802047dc <.Lpcrel_hi237>:
ffffffc0802047dc: 17 65 00 00  	auipc	a0, 6
ffffffc0802047e0: 13 05 45 aa  	addi	a0, a0, -1372
ffffffc0802047e4: 23 3c a4 f4  	sd	a0, -168(s0)
ffffffc0802047e8: 05 45	li	a0, 1
ffffffc0802047ea: 23 30 a4 f6  	sd	a0, -160(s0)
ffffffc0802047ee: 23 3c 04 f6  	sd	zero, -136(s0)
ffffffc0802047f2: 13 05 04 f9  	addi	a0, s0, -112
ffffffc0802047f6: 23 34 a4 f6  	sd	a0, -152(s0)
ffffffc0802047fa: 23 38 04 f6  	sd	zero, -144(s0)

ffffffc0802047fe <.Lpcrel_hi238>:
ffffffc0802047fe: 17 65 00 00  	auipc	a0, 6
ffffffc080204802: 93 05 25 a9  	addi	a1, a0, -1390
ffffffc080204806: 13 05 84 f5  	addi	a0, s0, -168
ffffffc08020480a: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc08020480e: e7 80 c0 8a  	jalr	-1876(ra)

ffffffc080204812 <.Lpcrel_hi235>:
ffffffc080204812: 17 65 00 00  	auipc	a0, 6
ffffffc080204816: 13 05 e5 a6  	addi	a0, a0, -1426
ffffffc08020481a: 23 3c a4 f4  	sd	a0, -168(s0)
ffffffc08020481e: 05 45	li	a0, 1
ffffffc080204820: 23 30 a4 f6  	sd	a0, -160(s0)
ffffffc080204824: 23 3c 04 f6  	sd	zero, -136(s0)
ffffffc080204828: 13 05 04 f9  	addi	a0, s0, -112
ffffffc08020482c: 23 34 a4 f6  	sd	a0, -152(s0)
ffffffc080204830: 23 38 04 f6  	sd	zero, -144(s0)

ffffffc080204834 <.Lpcrel_hi236>:
ffffffc080204834: 17 65 00 00  	auipc	a0, 6
ffffffc080204838: 93 05 c5 a5  	addi	a1, a0, -1444
ffffffc08020483c: 13 05 84 f5  	addi	a0, s0, -168
ffffffc080204840: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080204844: e7 80 60 87  	jalr	-1930(ra)

ffffffc080204848 <alloc::collections::btree::node::BalancingContext$LT$K$C$V$GT$::bulk_steal_left::hbb709e11a3ed00c2>:
ffffffc080204848: 75 71	addi	sp, sp, -144
ffffffc08020484a: 06 e5	sd	ra, 136(sp)
ffffffc08020484c: 22 e1	sd	s0, 128(sp)
ffffffc08020484e: a6 fc	sd	s1, 120(sp)
ffffffc080204850: ca f8	sd	s2, 112(sp)
ffffffc080204852: ce f4	sd	s3, 104(sp)
ffffffc080204854: d2 f0	sd	s4, 96(sp)
ffffffc080204856: d6 ec	sd	s5, 88(sp)
ffffffc080204858: da e8	sd	s6, 80(sp)
ffffffc08020485a: de e4	sd	s7, 72(sp)
ffffffc08020485c: e2 e0	sd	s8, 64(sp)
ffffffc08020485e: 66 fc	sd	s9, 56(sp)
ffffffc080204860: 6a f8	sd	s10, 48(sp)
ffffffc080204862: 6e f4	sd	s11, 40(sp)
ffffffc080204864: 00 09	addi	s0, sp, 144
ffffffc080204866: 2a 8b	mv	s6, a0
ffffffc080204868: 03 3c 85 02  	ld	s8, 40(a0)
ffffffc08020486c: 83 5b 2c 06  	lhu	s7, 98(s8)
ffffffc080204870: ae 84	mv	s1, a1
ffffffc080204872: de 95	add	a1, a1, s7
ffffffc080204874: 31 45	li	a0, 12
ffffffc080204876: 63 f3 a5 14  	bgeu	a1, a0, 0xffffffc0802049bc <.Lpcrel_hi239>
ffffffc08020487a: 03 39 8b 01  	ld	s2, 24(s6)
ffffffc08020487e: 83 59 29 06  	lhu	s3, 98(s2)
ffffffc080204882: 63 eb 99 14  	bltu	s3, s1, 0xffffffc0802049d8 <.Lpcrel_hi241>
ffffffc080204886: b3 8d 99 40  	sub	s11, s3, s1
ffffffc08020488a: 23 11 b9 07  	sh	s11, 98(s2)
ffffffc08020488e: 23 38 b4 f8  	sd	a1, -112(s0)
ffffffc080204892: 23 11 bc 06  	sh	a1, 98(s8)
ffffffc080204896: 13 0a 8c 00  	addi	s4, s8, 8
ffffffc08020489a: 13 95 34 00  	slli	a0, s1, 3
ffffffc08020489e: 23 34 a4 f8  	sd	a0, -120(s0)
ffffffc0802048a2: 52 95	add	a0, a0, s4
ffffffc0802048a4: 13 96 3b 00  	slli	a2, s7, 3
ffffffc0802048a8: d2 85	mv	a1, s4
ffffffc0802048aa: 23 30 c4 f8  	sd	a2, -128(s0)
ffffffc0802048ae: 97 40 00 00  	auipc	ra, 4
ffffffc0802048b2: e7 80 40 cb  	jalr	-844(ra)
ffffffc0802048b6: 93 0a 4c 06  	addi	s5, s8, 100
ffffffc0802048ba: 33 85 9a 00  	add	a0, s5, s1
ffffffc0802048be: d6 85	mv	a1, s5
ffffffc0802048c0: 5e 86	mv	a2, s7
ffffffc0802048c2: 97 40 00 00  	auipc	ra, 4
ffffffc0802048c6: e7 80 00 ca  	jalr	-864(ra)
ffffffc0802048ca: 93 8c 1d 00  	addi	s9, s11, 1
ffffffc0802048ce: b3 8b 99 41  	sub	s7, s3, s9
ffffffc0802048d2: fd 14	addi	s1, s1, -1
ffffffc0802048d4: 63 90 9b 12  	bne	s7, s1, 0xffffffc0802049f4 <.Lpcrel_hi243>
ffffffc0802048d8: 13 0d 89 00  	addi	s10, s2, 8
ffffffc0802048dc: 93 95 3c 00  	slli	a1, s9, 3
ffffffc0802048e0: 23 3c b4 f6  	sd	a1, -136(s0)
ffffffc0802048e4: ea 95	add	a1, a1, s10
ffffffc0802048e6: 93 94 3b 00  	slli	s1, s7, 3
ffffffc0802048ea: 52 85	mv	a0, s4
ffffffc0802048ec: 26 86	mv	a2, s1
ffffffc0802048ee: 97 40 00 00  	auipc	ra, 4
ffffffc0802048f2: e7 80 80 ac  	jalr	-1336(ra)
ffffffc0802048f6: 93 09 49 06  	addi	s3, s2, 100
ffffffc0802048fa: b3 85 99 01  	add	a1, s3, s9
ffffffc0802048fe: 56 85	mv	a0, s5
ffffffc080204900: 5e 86	mv	a2, s7
ffffffc080204902: 97 40 00 00  	auipc	ra, 4
ffffffc080204906: e7 80 40 ab  	jalr	-1356(ra)
ffffffc08020490a: 13 95 3d 00  	slli	a0, s11, 3
ffffffc08020490e: 6a 95	add	a0, a0, s10
ffffffc080204910: 08 61	ld	a0, 0(a0)
ffffffc080204912: 83 35 0b 01  	ld	a1, 16(s6)
ffffffc080204916: 03 36 0b 00  	ld	a2, 0(s6)
ffffffc08020491a: ee 99	add	s3, s3, s11
ffffffc08020491c: 83 c6 09 00  	lbu	a3, 0(s3)
ffffffc080204920: 13 97 35 00  	slli	a4, a1, 3
ffffffc080204924: 32 97	add	a4, a4, a2
ffffffc080204926: b2 95	add	a1, a1, a2
ffffffc080204928: 10 67	ld	a2, 8(a4)
ffffffc08020492a: 08 e7	sd	a0, 8(a4)
ffffffc08020492c: 03 c5 45 06  	lbu	a0, 100(a1)
ffffffc080204930: 23 82 d5 06  	sb	a3, 100(a1)
ffffffc080204934: d2 94	add	s1, s1, s4
ffffffc080204936: 90 e0	sd	a2, 0(s1)
ffffffc080204938: de 9a	add	s5, s5, s7
ffffffc08020493a: 23 80 aa 00  	sb	a0, 0(s5)
ffffffc08020493e: 83 35 0b 02  	ld	a1, 32(s6)
ffffffc080204942: 03 35 0b 03  	ld	a0, 48(s6)
ffffffc080204946: b9 c9	beqz	a1, 0xffffffc08020499c <alloc::collections::btree::node::BalancingContext$LT$K$C$V$GT$::bulk_steal_left::hbb709e11a3ed00c2+0x154>
ffffffc080204948: 61 c5	beqz	a0, 0xffffffc080204a10 <.Lpcrel_hi245>
ffffffc08020494a: 93 04 0c 07  	addi	s1, s8, 112
ffffffc08020494e: 83 39 84 f8  	ld	s3, -120(s0)
ffffffc080204952: 33 85 34 01  	add	a0, s1, s3
ffffffc080204956: 03 36 04 f8  	ld	a2, -128(s0)
ffffffc08020495a: 21 06	addi	a2, a2, 8
ffffffc08020495c: a6 85	mv	a1, s1
ffffffc08020495e: 97 40 00 00  	auipc	ra, 4
ffffffc080204962: e7 80 40 c0  	jalr	-1020(ra)
ffffffc080204966: 03 35 84 f7  	ld	a0, -136(s0)
ffffffc08020496a: 2a 99	add	s2, s2, a0
ffffffc08020496c: 93 05 09 07  	addi	a1, s2, 112
ffffffc080204970: 26 85	mv	a0, s1
ffffffc080204972: 4e 86	mv	a2, s3
ffffffc080204974: 97 40 00 00  	auipc	ra, 4
ffffffc080204978: e7 80 20 a4  	jalr	-1470(ra)
ffffffc08020497c: 81 45	li	a1, 0
ffffffc08020497e: 03 35 04 f9  	ld	a0, -112(s0)
ffffffc080204982: 05 05	addi	a0, a0, 1
ffffffc080204984: 90 60	ld	a2, 0(s1)
ffffffc080204986: 93 86 15 00  	addi	a3, a1, 1
ffffffc08020498a: 23 30 86 01  	sd	s8, 0(a2)
ffffffc08020498e: 23 10 b6 06  	sh	a1, 96(a2)
ffffffc080204992: a1 04	addi	s1, s1, 8
ffffffc080204994: b6 85	mv	a1, a3
ffffffc080204996: e3 17 d5 fe  	bne	a0, a3, 0xffffffc080204984 <alloc::collections::btree::node::BalancingContext$LT$K$C$V$GT$::bulk_steal_left::hbb709e11a3ed00c2+0x13c>
ffffffc08020499a: 11 a0	j	0xffffffc08020499e <alloc::collections::btree::node::BalancingContext$LT$K$C$V$GT$::bulk_steal_left::hbb709e11a3ed00c2+0x156>
ffffffc08020499c: 35 e9	bnez	a0, 0xffffffc080204a10 <.Lpcrel_hi245>
ffffffc08020499e: aa 60	ld	ra, 136(sp)
ffffffc0802049a0: 0a 64	ld	s0, 128(sp)
ffffffc0802049a2: e6 74	ld	s1, 120(sp)
ffffffc0802049a4: 46 79	ld	s2, 112(sp)
ffffffc0802049a6: a6 79	ld	s3, 104(sp)
ffffffc0802049a8: 06 7a	ld	s4, 96(sp)
ffffffc0802049aa: e6 6a	ld	s5, 88(sp)
ffffffc0802049ac: 46 6b	ld	s6, 80(sp)
ffffffc0802049ae: a6 6b	ld	s7, 72(sp)
ffffffc0802049b0: 06 6c	ld	s8, 64(sp)
ffffffc0802049b2: e2 7c	ld	s9, 56(sp)
ffffffc0802049b4: 42 7d	ld	s10, 48(sp)
ffffffc0802049b6: a2 7d	ld	s11, 40(sp)
ffffffc0802049b8: 49 61	addi	sp, sp, 144
ffffffc0802049ba: 82 80	ret

ffffffc0802049bc <.Lpcrel_hi239>:
ffffffc0802049bc: 17 65 00 00  	auipc	a0, 6
ffffffc0802049c0: 13 05 c5 99  	addi	a0, a0, -1636

ffffffc0802049c4 <.Lpcrel_hi240>:
ffffffc0802049c4: 97 65 00 00  	auipc	a1, 6
ffffffc0802049c8: 13 86 c5 9c  	addi	a2, a1, -1588
ffffffc0802049cc: 93 05 30 03  	li	a1, 51
ffffffc0802049d0: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc0802049d4: e7 80 00 72  	jalr	1824(ra)

ffffffc0802049d8 <.Lpcrel_hi241>:
ffffffc0802049d8: 17 65 00 00  	auipc	a0, 6
ffffffc0802049dc: 13 05 05 9d  	addi	a0, a0, -1584

ffffffc0802049e0 <.Lpcrel_hi242>:
ffffffc0802049e0: 97 65 00 00  	auipc	a1, 6
ffffffc0802049e4: 13 86 05 9f  	addi	a2, a1, -1552
ffffffc0802049e8: 93 05 70 02  	li	a1, 39
ffffffc0802049ec: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc0802049f0: e7 80 40 70  	jalr	1796(ra)

ffffffc0802049f4 <.Lpcrel_hi243>:
ffffffc0802049f4: 17 65 00 00  	auipc	a0, 6
ffffffc0802049f8: 13 05 45 8f  	addi	a0, a0, -1804

ffffffc0802049fc <.Lpcrel_hi244>:
ffffffc0802049fc: 97 65 00 00  	auipc	a1, 6
ffffffc080204a00: 13 86 45 91  	addi	a2, a1, -1772
ffffffc080204a04: 93 05 80 02  	li	a1, 40
ffffffc080204a08: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc080204a0c: e7 80 80 6e  	jalr	1768(ra)

ffffffc080204a10 <.Lpcrel_hi245>:
ffffffc080204a10: 17 65 00 00  	auipc	a0, 6
ffffffc080204a14: 13 05 05 2e  	addi	a0, a0, 736

ffffffc080204a18 <.Lpcrel_hi246>:
ffffffc080204a18: 97 65 00 00  	auipc	a1, 6
ffffffc080204a1c: 13 86 05 9d  	addi	a2, a1, -1584
ffffffc080204a20: 93 05 80 02  	li	a1, 40
ffffffc080204a24: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc080204a28: e7 80 c0 6c  	jalr	1740(ra)

ffffffc080204a2c <alloc::collections::btree::node::BalancingContext$LT$K$C$V$GT$::merge_tracking_child_edge::h473373b8a204b4bf>:
ffffffc080204a2c: 31 71	addi	sp, sp, -192
ffffffc080204a2e: 06 fd	sd	ra, 184(sp)
ffffffc080204a30: 22 f9	sd	s0, 176(sp)
ffffffc080204a32: 26 f5	sd	s1, 168(sp)
ffffffc080204a34: 4a f1	sd	s2, 160(sp)
ffffffc080204a36: 4e ed	sd	s3, 152(sp)
ffffffc080204a38: 52 e9	sd	s4, 144(sp)
ffffffc080204a3a: 56 e5	sd	s5, 136(sp)
ffffffc080204a3c: 5a e1	sd	s6, 128(sp)
ffffffc080204a3e: de fc	sd	s7, 120(sp)
ffffffc080204a40: e2 f8	sd	s8, 112(sp)
ffffffc080204a42: e6 f4	sd	s9, 104(sp)
ffffffc080204a44: ea f0	sd	s10, 96(sp)
ffffffc080204a46: ee ec	sd	s11, 88(sp)
ffffffc080204a48: 80 01	addi	s0, sp, 192
ffffffc080204a4a: 03 bd 85 01  	ld	s10, 24(a1)
ffffffc080204a4e: 83 59 2d 06  	lhu	s3, 98(s10)
ffffffc080204a52: 4e 87	mv	a4, s3
ffffffc080204a54: 01 c6	beqz	a2, 0xffffffc080204a5c <alloc::collections::btree::node::BalancingContext$LT$K$C$V$GT$::merge_tracking_child_edge::h473373b8a204b4bf+0x30>
ffffffc080204a56: 98 75	ld	a4, 40(a1)
ffffffc080204a58: 03 57 27 06  	lhu	a4, 98(a4)
ffffffc080204a5c: 63 65 d7 30  	bltu	a4, a3, 0xffffffc080204d66 <.Lpcrel_hi247>
ffffffc080204a60: 23 30 c4 f8  	sd	a2, -128(s0)
ffffffc080204a64: 23 34 d4 f8  	sd	a3, -120(s0)
ffffffc080204a68: 23 38 a4 f8  	sd	a0, -112(s0)
ffffffc080204a6c: 83 bd 85 02  	ld	s11, 40(a1)
ffffffc080204a70: 03 da 2d 06  	lhu	s4, 98(s11)
ffffffc080204a74: 13 89 19 00  	addi	s2, s3, 1
ffffffc080204a78: 33 05 49 01  	add	a0, s2, s4
ffffffc080204a7c: 31 46	li	a2, 12
ffffffc080204a7e: 63 72 c5 30  	bgeu	a0, a2, 0xffffffc080204d82 <.Lpcrel_hi249>
ffffffc080204a82: 84 61	ld	s1, 0(a1)
ffffffc080204a84: 90 65	ld	a2, 8(a1)
ffffffc080204a86: 23 38 c4 f6  	sd	a2, -144(s0)
ffffffc080204a8a: 90 71	ld	a2, 32(a1)
ffffffc080204a8c: 23 3c c4 f6  	sd	a2, -136(s0)
ffffffc080204a90: 83 ba 05 01  	ld	s5, 16(a1)
ffffffc080204a94: 03 dc 24 06  	lhu	s8, 98(s1)
ffffffc080204a98: 23 11 ad 06  	sh	a0, 98(s10)
ffffffc080204a9c: 93 85 84 00  	addi	a1, s1, 8
ffffffc080204aa0: 13 95 3a 00  	slli	a0, s5, 3
ffffffc080204aa4: 23 3c a4 f4  	sd	a0, -168(s0)
ffffffc080204aa8: 2e 95	add	a0, a0, a1
ffffffc080204aaa: 03 3b 05 00  	ld	s6, 0(a0)
ffffffc080204aae: 93 8c 1a 00  	addi	s9, s5, 1
ffffffc080204ab2: 13 96 3c 00  	slli	a2, s9, 3
ffffffc080204ab6: 23 34 c4 f6  	sd	a2, -152(s0)
ffffffc080204aba: b2 95	add	a1, a1, a2
ffffffc080204abc: 93 cb fa ff  	not	s7, s5
ffffffc080204ac0: e2 9b	add	s7, s7, s8
ffffffc080204ac2: 13 96 3b 00  	slli	a2, s7, 3
ffffffc080204ac6: 23 30 c4 f6  	sd	a2, -160(s0)
ffffffc080204aca: 97 40 00 00  	auipc	ra, 4
ffffffc080204ace: e7 80 80 a9  	jalr	-1384(ra)
ffffffc080204ad2: 13 05 8d 00  	addi	a0, s10, 8
ffffffc080204ad6: 93 95 39 00  	slli	a1, s3, 3
ffffffc080204ada: 23 38 b4 f4  	sd	a1, -176(s0)
ffffffc080204ade: aa 95	add	a1, a1, a0
ffffffc080204ae0: 23 b0 65 01  	sd	s6, 0(a1)
ffffffc080204ae4: 93 85 8d 00  	addi	a1, s11, 8
ffffffc080204ae8: 13 16 39 00  	slli	a2, s2, 3
ffffffc080204aec: 23 34 c4 f4  	sd	a2, -184(s0)
ffffffc080204af0: 32 95	add	a0, a0, a2
ffffffc080204af2: 13 1b 3a 00  	slli	s6, s4, 3
ffffffc080204af6: 5a 86	mv	a2, s6
ffffffc080204af8: 97 40 00 00  	auipc	ra, 4
ffffffc080204afc: e7 80 e0 8b  	jalr	-1858(ra)
ffffffc080204b00: 93 85 44 06  	addi	a1, s1, 100
ffffffc080204b04: 33 85 55 01  	add	a0, a1, s5
ffffffc080204b08: 83 4a 05 00  	lbu	s5, 0(a0)
ffffffc080204b0c: e6 95	add	a1, a1, s9
ffffffc080204b0e: 5e 86	mv	a2, s7
ffffffc080204b10: 97 40 00 00  	auipc	ra, 4
ffffffc080204b14: e7 80 20 a5  	jalr	-1454(ra)
ffffffc080204b18: 13 05 4d 06  	addi	a0, s10, 100
ffffffc080204b1c: aa 99	add	s3, s3, a0
ffffffc080204b1e: 23 80 59 01  	sb	s5, 0(s3)
ffffffc080204b22: 83 39 84 f5  	ld	s3, -168(s0)
ffffffc080204b26: 93 85 4d 06  	addi	a1, s11, 100
ffffffc080204b2a: 4a 95	add	a0, a0, s2
ffffffc080204b2c: 52 86	mv	a2, s4
ffffffc080204b2e: 97 40 00 00  	auipc	ra, 4
ffffffc080204b32: e7 80 80 88  	jalr	-1912(ra)
ffffffc080204b36: 93 85 04 07  	addi	a1, s1, 112
ffffffc080204b3a: 03 35 84 f6  	ld	a0, -152(s0)
ffffffc080204b3e: 2e 95	add	a0, a0, a1
ffffffc080204b40: ce 95	add	a1, a1, s3
ffffffc080204b42: c1 05	addi	a1, a1, 16
ffffffc080204b44: 03 36 04 f6  	ld	a2, -160(s0)
ffffffc080204b48: 97 40 00 00  	auipc	ra, 4
ffffffc080204b4c: e7 80 a0 a1  	jalr	-1510(ra)
ffffffc080204b50: 63 f0 8c 03  	bgeu	s9, s8, 0xffffffc080204b70 <alloc::collections::btree::node::BalancingContext$LT$K$C$V$GT$::merge_tracking_child_edge::h473373b8a204b4bf+0x144>
ffffffc080204b54: 33 85 99 00  	add	a0, s3, s1
ffffffc080204b58: 13 05 85 07  	addi	a0, a0, 120
ffffffc080204b5c: 0c 61	ld	a1, 0(a0)
ffffffc080204b5e: 13 86 1c 00  	addi	a2, s9, 1
ffffffc080204b62: 84 e1	sd	s1, 0(a1)
ffffffc080204b64: 23 90 95 07  	sh	s9, 96(a1)
ffffffc080204b68: 21 05	addi	a0, a0, 8
ffffffc080204b6a: b2 8c	mv	s9, a2
ffffffc080204b6c: e3 18 cc fe  	bne	s8, a2, 0xffffffc080204b5c <alloc::collections::btree::node::BalancingContext$LT$K$C$V$GT$::merge_tracking_child_edge::h473373b8a204b4bf+0x130>
ffffffc080204b70: 03 95 24 06  	lh	a0, 98(s1)
ffffffc080204b74: 7d 35	addiw	a0, a0, -1
ffffffc080204b76: 23 91 a4 06  	sh	a0, 98(s1)
ffffffc080204b7a: 05 45	li	a0, 1

ffffffc080204b7c <.Lpcrel_hi251>:
ffffffc080204b7c: 97 95 02 02  	auipc	a1, 8233
ffffffc080204b80: 93 84 45 48  	addi	s1, a1, 1156
ffffffc080204b84: 83 35 04 f7  	ld	a1, -144(s0)
ffffffc080204b88: 63 7c b5 06  	bgeu	a0, a1, 0xffffffc080204c00 <.Lpcrel_hi251+0x84>
ffffffc080204b8c: 03 35 84 f4  	ld	a0, -184(s0)
ffffffc080204b90: 6a 95	add	a0, a0, s10
ffffffc080204b92: 13 05 05 07  	addi	a0, a0, 112
ffffffc080204b96: 93 85 0d 07  	addi	a1, s11, 112
ffffffc080204b9a: 13 06 8b 00  	addi	a2, s6, 8
ffffffc080204b9e: 97 40 00 00  	auipc	ra, 4
ffffffc080204ba2: e7 80 80 81  	jalr	-2024(ra)
ffffffc080204ba6: 03 35 04 f5  	ld	a0, -176(s0)
ffffffc080204baa: 6a 95	add	a0, a0, s10
ffffffc080204bac: 13 05 85 07  	addi	a0, a0, 120
ffffffc080204bb0: 13 0b 1a 00  	addi	s6, s4, 1
ffffffc080204bb4: ca 85	mv	a1, s2
ffffffc080204bb6: 10 61	ld	a2, 0(a0)
ffffffc080204bb8: 23 10 b6 06  	sh	a1, 96(a2)
ffffffc080204bbc: 85 05	addi	a1, a1, 1
ffffffc080204bbe: 23 30 a6 01  	sd	s10, 0(a2)
ffffffc080204bc2: 7d 1b	addi	s6, s6, -1
ffffffc080204bc4: 21 05	addi	a0, a0, 8
ffffffc080204bc6: e3 18 0b fe  	bnez	s6, 0xffffffc080204bb6 <.Lpcrel_hi251+0x3a>
ffffffc080204bca: 09 45	li	a0, 2
ffffffc080204bcc: 73 30 05 10  	csrc	sstatus, a0
ffffffc080204bd0: 73 25 00 10  	csrr	a0, sstatus
ffffffc080204bd4: 09 89	andi	a0, a0, 2
ffffffc080204bd6: 01 c5	beqz	a0, 0xffffffc080204bde <.Lpcrel_hi251+0x62>
ffffffc080204bd8: 09 45	li	a0, 2
ffffffc080204bda: 73 20 05 10  	csrs	sstatus, a0
ffffffc080204bde: 13 f5 c4 ff  	andi	a0, s1, -4
ffffffc080204be2: 85 43	li	t2, 1
ffffffc080204be4: af 25 75 44  	amoor.w.aq	a1, t2, (a0)
ffffffc080204be8: 93 f5 f5 0f  	andi	a1, a1, 255
ffffffc080204bec: a9 c5	beqz	a1, 0xffffffc080204c36 <.Lpcrel_hi251+0xba>
ffffffc080204bee: 83 85 04 00  	lb	a1, 0(s1)
ffffffc080204bf2: ed d9	beqz	a1, 0xffffffc080204be4 <.Lpcrel_hi251+0x68>
ffffffc080204bf4: 0f 00 00 01  	fence	w, 0
ffffffc080204bf8: 83 85 04 00  	lb	a1, 0(s1)
ffffffc080204bfc: e5 fd	bnez	a1, 0xffffffc080204bf4 <.Lpcrel_hi251+0x78>
ffffffc080204bfe: dd b7	j	0xffffffc080204be4 <.Lpcrel_hi251+0x68>
ffffffc080204c00: 09 45	li	a0, 2
ffffffc080204c02: 73 30 05 10  	csrc	sstatus, a0
ffffffc080204c06: 73 25 00 10  	csrr	a0, sstatus
ffffffc080204c0a: 09 89	andi	a0, a0, 2
ffffffc080204c0c: 01 c5	beqz	a0, 0xffffffc080204c14 <.Lpcrel_hi251+0x98>
ffffffc080204c0e: 09 45	li	a0, 2
ffffffc080204c10: 73 20 05 10  	csrs	sstatus, a0
ffffffc080204c14: 13 f5 c4 ff  	andi	a0, s1, -4
ffffffc080204c18: 85 43	li	t2, 1
ffffffc080204c1a: af 25 75 44  	amoor.w.aq	a1, t2, (a0)
ffffffc080204c1e: 93 f5 f5 0f  	andi	a1, a1, 255
ffffffc080204c22: bd cd	beqz	a1, 0xffffffc080204ca0 <.Lpcrel_hi251+0x124>
ffffffc080204c24: 83 85 04 00  	lb	a1, 0(s1)
ffffffc080204c28: ed d9	beqz	a1, 0xffffffc080204c1a <.Lpcrel_hi251+0x9e>
ffffffc080204c2a: 0f 00 00 01  	fence	w, 0
ffffffc080204c2e: 83 85 04 00  	lb	a1, 0(s1)
ffffffc080204c32: e5 fd	bnez	a1, 0xffffffc080204c2a <.Lpcrel_hi251+0xae>
ffffffc080204c34: dd b7	j	0xffffffc080204c1a <.Lpcrel_hi251+0x9e>
ffffffc080204c36: a8 64	ld	a0, 72(s1)
ffffffc080204c38: 23 b0 ad 00  	sd	a0, 0(s11)
ffffffc080204c3c: 23 b4 b4 05  	sd	s11, 72(s1)
ffffffc080204c40: a1 46	li	a3, 8
ffffffc080204c42: 79 48	li	a6, 30
ffffffc080204c44: 93 05 00 f3  	li	a1, -208
ffffffc080204c48: b6 82	mv	t0, a3
ffffffc080204c4a: b3 98 d3 00  	sll	a7, t2, a3
ffffffc080204c4e: 13 95 36 00  	slli	a0, a3, 3
ffffffc080204c52: 26 95	add	a0, a0, s1
ffffffc080204c54: 13 03 85 00  	addi	t1, a0, 8
ffffffc080204c58: b3 c7 b8 01  	xor	a5, a7, s11
ffffffc080204c5c: 6e 86	mv	a2, s11
ffffffc080204c5e: 1a 87	mv	a4, t1
ffffffc080204c60: 13 05 00 f0  	li	a0, -256
ffffffc080204c64: 55 c2	beqz	a2, 0xffffffc080204d08 <.Lpcrel_hi251+0x18c>
ffffffc080204c66: ba 86	mv	a3, a4
ffffffc080204c68: 32 87	mv	a4, a2
ffffffc080204c6a: 10 62	ld	a2, 0(a2)
ffffffc080204c6c: e3 9a e7 fe  	bne	a5, a4, 0xffffffc080204c60 <.Lpcrel_hi251+0xe4>
ffffffc080204c70: 90 e2	sd	a2, 0(a3)
ffffffc080204c72: 03 36 03 00  	ld	a2, 0(t1)
ffffffc080204c76: 01 c6	beqz	a2, 0xffffffc080204c7e <.Lpcrel_hi251+0x102>
ffffffc080204c78: 10 62	ld	a2, 0(a2)
ffffffc080204c7a: 23 30 c3 00  	sd	a2, 0(t1)
ffffffc080204c7e: 93 86 12 00  	addi	a3, t0, 1
ffffffc080204c82: 13 96 36 00  	slli	a2, a3, 3
ffffffc080204c86: 26 96	add	a2, a2, s1
ffffffc080204c88: 18 66	ld	a4, 8(a2)
ffffffc080204c8a: 93 c7 f8 ff  	not	a5, a7
ffffffc080204c8e: b3 fd fd 00  	and	s11, s11, a5
ffffffc080204c92: 23 b0 ed 00  	sd	a4, 0(s11)
ffffffc080204c96: 23 34 b6 01  	sd	s11, 8(a2)
ffffffc080204c9a: e3 97 02 fb  	bne	t0, a6, 0xffffffc080204c48 <.Lpcrel_hi251+0xcc>
ffffffc080204c9e: ad a0	j	0xffffffc080204d08 <.Lpcrel_hi251+0x18c>
ffffffc080204ca0: a8 60	ld	a0, 64(s1)
ffffffc080204ca2: 23 b0 ad 00  	sd	a0, 0(s11)
ffffffc080204ca6: 23 b0 b4 05  	sd	s11, 64(s1)
ffffffc080204caa: 9d 46	li	a3, 7
ffffffc080204cac: 79 48	li	a6, 30
ffffffc080204cae: 93 05 00 f9  	li	a1, -112
ffffffc080204cb2: b6 82	mv	t0, a3
ffffffc080204cb4: b3 98 d3 00  	sll	a7, t2, a3
ffffffc080204cb8: 13 95 36 00  	slli	a0, a3, 3
ffffffc080204cbc: 26 95	add	a0, a0, s1
ffffffc080204cbe: 13 03 85 00  	addi	t1, a0, 8
ffffffc080204cc2: b3 c7 b8 01  	xor	a5, a7, s11
ffffffc080204cc6: 6e 86	mv	a2, s11
ffffffc080204cc8: 1a 87	mv	a4, t1
ffffffc080204cca: 13 05 00 f8  	li	a0, -128
ffffffc080204cce: 0d ce	beqz	a2, 0xffffffc080204d08 <.Lpcrel_hi251+0x18c>
ffffffc080204cd0: ba 86	mv	a3, a4
ffffffc080204cd2: 32 87	mv	a4, a2
ffffffc080204cd4: 10 62	ld	a2, 0(a2)
ffffffc080204cd6: e3 9a e7 fe  	bne	a5, a4, 0xffffffc080204cca <.Lpcrel_hi251+0x14e>
ffffffc080204cda: 90 e2	sd	a2, 0(a3)
ffffffc080204cdc: 03 36 03 00  	ld	a2, 0(t1)
ffffffc080204ce0: 01 c6	beqz	a2, 0xffffffc080204ce8 <.Lpcrel_hi251+0x16c>
ffffffc080204ce2: 10 62	ld	a2, 0(a2)
ffffffc080204ce4: 23 30 c3 00  	sd	a2, 0(t1)
ffffffc080204ce8: 93 86 12 00  	addi	a3, t0, 1
ffffffc080204cec: 13 96 36 00  	slli	a2, a3, 3
ffffffc080204cf0: 26 96	add	a2, a2, s1
ffffffc080204cf2: 18 66	ld	a4, 8(a2)
ffffffc080204cf4: 93 c7 f8 ff  	not	a5, a7
ffffffc080204cf8: b3 fd fd 00  	and	s11, s11, a5
ffffffc080204cfc: 23 b0 ed 00  	sd	a4, 0(s11)
ffffffc080204d00: 23 34 b6 01  	sd	s11, 8(a2)
ffffffc080204d04: e3 97 02 fb  	bne	t0, a6, 0xffffffc080204cb2 <.Lpcrel_hi251+0x136>
ffffffc080204d08: 03 b6 84 10  	ld	a2, 264(s1)
ffffffc080204d0c: 83 b6 04 11  	ld	a3, 272(s1)
ffffffc080204d10: b2 95	add	a1, a1, a2
ffffffc080204d12: 03 36 04 f8  	ld	a2, -128(s0)
ffffffc080204d16: 13 36 16 00  	seqz	a2, a2
ffffffc080204d1a: 23 b4 b4 10  	sd	a1, 264(s1)
ffffffc080204d1e: 36 95	add	a0, a0, a3
ffffffc080204d20: 23 b8 a4 10  	sd	a0, 272(s1)
ffffffc080204d24: 0f 00 10 03  	fence	rw, w
ffffffc080204d28: 23 80 04 00  	sb	zero, 0(s1)
ffffffc080204d2c: 7d 16	addi	a2, a2, -1
ffffffc080204d2e: 33 75 26 01  	and	a0, a2, s2
ffffffc080204d32: 83 35 84 f8  	ld	a1, -120(s0)
ffffffc080204d36: 2e 95	add	a0, a0, a1
ffffffc080204d38: 83 35 04 f9  	ld	a1, -112(s0)
ffffffc080204d3c: 23 b0 a5 01  	sd	s10, 0(a1)
ffffffc080204d40: 03 36 84 f7  	ld	a2, -136(s0)
ffffffc080204d44: 90 e5	sd	a2, 8(a1)
ffffffc080204d46: 88 e9	sd	a0, 16(a1)
ffffffc080204d48: ea 70	ld	ra, 184(sp)
ffffffc080204d4a: 4a 74	ld	s0, 176(sp)
ffffffc080204d4c: aa 74	ld	s1, 168(sp)
ffffffc080204d4e: 0a 79	ld	s2, 160(sp)
ffffffc080204d50: ea 69	ld	s3, 152(sp)
ffffffc080204d52: 4a 6a	ld	s4, 144(sp)
ffffffc080204d54: aa 6a	ld	s5, 136(sp)
ffffffc080204d56: 0a 6b	ld	s6, 128(sp)
ffffffc080204d58: e6 7b	ld	s7, 120(sp)
ffffffc080204d5a: 46 7c	ld	s8, 112(sp)
ffffffc080204d5c: a6 7c	ld	s9, 104(sp)
ffffffc080204d5e: 06 7d	ld	s10, 96(sp)
ffffffc080204d60: e6 6d	ld	s11, 88(sp)
ffffffc080204d62: 29 61	addi	sp, sp, 192
ffffffc080204d64: 82 80	ret

ffffffc080204d66 <.Lpcrel_hi247>:
ffffffc080204d66: 17 55 00 00  	auipc	a0, 5
ffffffc080204d6a: 13 05 25 74  	addi	a0, a0, 1858

ffffffc080204d6e <.Lpcrel_hi248>:
ffffffc080204d6e: 97 55 00 00  	auipc	a1, 5
ffffffc080204d72: 13 86 a5 7c  	addi	a2, a1, 1994
ffffffc080204d76: 93 05 e0 08  	li	a1, 142
ffffffc080204d7a: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc080204d7e: e7 80 60 37  	jalr	886(ra)

ffffffc080204d82 <.Lpcrel_hi249>:
ffffffc080204d82: 17 55 00 00  	auipc	a0, 5
ffffffc080204d86: 13 05 e5 7c  	addi	a0, a0, 1998

ffffffc080204d8a <.Lpcrel_hi250>:
ffffffc080204d8a: 97 55 00 00  	auipc	a1, 5
ffffffc080204d8e: 13 86 65 7f  	addi	a2, a1, 2038
ffffffc080204d92: 93 05 a0 02  	li	a1, 42
ffffffc080204d96: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc080204d9a: e7 80 a0 35  	jalr	858(ra)

ffffffc080204d9e <alloc::collections::btree::node::BalancingContext$LT$K$C$V$GT$::bulk_steal_right::h5fb9d1f626352e7d>:
ffffffc080204d9e: 59 71	addi	sp, sp, -112
ffffffc080204da0: 86 f4	sd	ra, 104(sp)
ffffffc080204da2: a2 f0	sd	s0, 96(sp)
ffffffc080204da4: a6 ec	sd	s1, 88(sp)
ffffffc080204da6: ca e8	sd	s2, 80(sp)
ffffffc080204da8: ce e4	sd	s3, 72(sp)
ffffffc080204daa: d2 e0	sd	s4, 64(sp)
ffffffc080204dac: 56 fc	sd	s5, 56(sp)
ffffffc080204dae: 5a f8	sd	s6, 48(sp)
ffffffc080204db0: 5e f4	sd	s7, 40(sp)
ffffffc080204db2: 62 f0	sd	s8, 32(sp)
ffffffc080204db4: 66 ec	sd	s9, 24(sp)
ffffffc080204db6: 6a e8	sd	s10, 16(sp)
ffffffc080204db8: 6e e4	sd	s11, 8(sp)
ffffffc080204dba: 80 18	addi	s0, sp, 112
ffffffc080204dbc: aa 89	mv	s3, a0
ffffffc080204dbe: 03 3d 85 01  	ld	s10, 24(a0)
ffffffc080204dc2: 83 5d 2d 06  	lhu	s11, 98(s10)
ffffffc080204dc6: 2e 8a	mv	s4, a1
ffffffc080204dc8: 33 85 bd 00  	add	a0, s11, a1
ffffffc080204dcc: b1 45	li	a1, 12
ffffffc080204dce: 63 72 b5 16  	bgeu	a0, a1, 0xffffffc080204f32 <.Lpcrel_hi252>
ffffffc080204dd2: 83 bc 89 02  	ld	s9, 40(s3)
ffffffc080204dd6: 83 d5 2c 06  	lhu	a1, 98(s9)
ffffffc080204dda: 63 ea 45 17  	bltu	a1, s4, 0xffffffc080204f4e <.Lpcrel_hi254>
ffffffc080204dde: 33 8c 45 41  	sub	s8, a1, s4
ffffffc080204de2: 23 11 ad 06  	sh	a0, 98(s10)
ffffffc080204de6: 23 91 8c 07  	sh	s8, 98(s9)
ffffffc080204dea: 93 04 fa ff  	addi	s1, s4, -1
ffffffc080204dee: 13 8b 8c 00  	addi	s6, s9, 8
ffffffc080204df2: 13 96 34 00  	slli	a2, s1, 3
ffffffc080204df6: b3 05 cb 00  	add	a1, s6, a2
ffffffc080204dfa: 03 b8 05 00  	ld	a6, 0(a1)
ffffffc080204dfe: 93 8a 4c 06  	addi	s5, s9, 100
ffffffc080204e02: 83 b5 09 01  	ld	a1, 16(s3)
ffffffc080204e06: 03 b7 09 00  	ld	a4, 0(s3)
ffffffc080204e0a: b3 87 9a 00  	add	a5, s5, s1
ffffffc080204e0e: 83 c7 07 00  	lbu	a5, 0(a5)
ffffffc080204e12: 93 96 35 00  	slli	a3, a1, 3
ffffffc080204e16: ba 96	add	a3, a3, a4
ffffffc080204e18: ba 95	add	a1, a1, a4
ffffffc080204e1a: 98 66	ld	a4, 8(a3)
ffffffc080204e1c: 23 b4 06 01  	sd	a6, 8(a3)
ffffffc080204e20: 83 c6 45 06  	lbu	a3, 100(a1)
ffffffc080204e24: 23 82 f5 06  	sb	a5, 100(a1)
ffffffc080204e28: 93 05 8d 00  	addi	a1, s10, 8
ffffffc080204e2c: 93 97 3d 00  	slli	a5, s11, 3
ffffffc080204e30: 23 38 f4 f8  	sd	a5, -112(s0)
ffffffc080204e34: ae 97	add	a5, a5, a1
ffffffc080204e36: 98 e3	sd	a4, 0(a5)
ffffffc080204e38: 93 0b 4d 06  	addi	s7, s10, 100
ffffffc080204e3c: 33 87 bb 01  	add	a4, s7, s11
ffffffc080204e40: 85 0d	addi	s11, s11, 1
ffffffc080204e42: 33 05 b5 41  	sub	a0, a0, s11
ffffffc080204e46: 23 00 d7 00  	sb	a3, 0(a4)
ffffffc080204e4a: 63 90 a4 12  	bne	s1, a0, 0xffffffc080204f6a <.Lpcrel_hi256>
ffffffc080204e4e: 13 99 3d 00  	slli	s2, s11, 3
ffffffc080204e52: 33 85 25 01  	add	a0, a1, s2
ffffffc080204e56: da 85	mv	a1, s6
ffffffc080204e58: 97 30 00 00  	auipc	ra, 3
ffffffc080204e5c: e7 80 e0 55  	jalr	1374(ra)
ffffffc080204e60: 33 85 bb 01  	add	a0, s7, s11
ffffffc080204e64: d6 85	mv	a1, s5
ffffffc080204e66: 26 86	mv	a2, s1
ffffffc080204e68: 97 30 00 00  	auipc	ra, 3
ffffffc080204e6c: e7 80 e0 54  	jalr	1358(ra)
ffffffc080204e70: 93 1b 3a 00  	slli	s7, s4, 3
ffffffc080204e74: b3 05 7b 01  	add	a1, s6, s7
ffffffc080204e78: 13 16 3c 00  	slli	a2, s8, 3
ffffffc080204e7c: 5a 85	mv	a0, s6
ffffffc080204e7e: 32 8b	mv	s6, a2
ffffffc080204e80: 97 30 00 00  	auipc	ra, 3
ffffffc080204e84: e7 80 20 6e  	jalr	1762(ra)
ffffffc080204e88: b3 85 4a 01  	add	a1, s5, s4
ffffffc080204e8c: 56 85	mv	a0, s5
ffffffc080204e8e: 62 86	mv	a2, s8
ffffffc080204e90: 97 30 00 00  	auipc	ra, 3
ffffffc080204e94: e7 80 20 6d  	jalr	1746(ra)
ffffffc080204e98: 83 b5 09 02  	ld	a1, 32(s3)
ffffffc080204e9c: 03 b5 09 03  	ld	a0, 48(s3)
ffffffc080204ea0: ad c9	beqz	a1, 0xffffffc080204f12 <alloc::collections::btree::node::BalancingContext$LT$K$C$V$GT$::bulk_steal_right::h5fb9d1f626352e7d+0x174>
ffffffc080204ea2: 75 c1	beqz	a0, 0xffffffc080204f86 <.Lpcrel_hi258>
ffffffc080204ea4: 93 84 0c 07  	addi	s1, s9, 112
ffffffc080204ea8: 6a 99	add	s2, s2, s10
ffffffc080204eaa: 13 05 09 07  	addi	a0, s2, 112
ffffffc080204eae: a6 85	mv	a1, s1
ffffffc080204eb0: 5e 86	mv	a2, s7
ffffffc080204eb2: 97 30 00 00  	auipc	ra, 3
ffffffc080204eb6: e7 80 40 50  	jalr	1284(ra)
ffffffc080204eba: b3 85 74 01  	add	a1, s1, s7
ffffffc080204ebe: 13 06 8b 00  	addi	a2, s6, 8
ffffffc080204ec2: 26 85	mv	a0, s1
ffffffc080204ec4: 97 30 00 00  	auipc	ra, 3
ffffffc080204ec8: e7 80 e0 69  	jalr	1694(ra)
ffffffc080204ecc: 63 01 0a 02  	beqz	s4, 0xffffffc080204eee <alloc::collections::btree::node::BalancingContext$LT$K$C$V$GT$::bulk_steal_right::h5fb9d1f626352e7d+0x150>
ffffffc080204ed0: 03 35 04 f9  	ld	a0, -112(s0)
ffffffc080204ed4: 6a 95	add	a0, a0, s10
ffffffc080204ed6: 13 05 85 07  	addi	a0, a0, 120
ffffffc080204eda: 0c 61	ld	a1, 0(a0)
ffffffc080204edc: 23 90 b5 07  	sh	s11, 96(a1)
ffffffc080204ee0: 85 0d	addi	s11, s11, 1
ffffffc080204ee2: 23 b0 a5 01  	sd	s10, 0(a1)
ffffffc080204ee6: 7d 1a	addi	s4, s4, -1
ffffffc080204ee8: 21 05	addi	a0, a0, 8
ffffffc080204eea: e3 18 0a fe  	bnez	s4, 0xffffffc080204eda <alloc::collections::btree::node::BalancingContext$LT$K$C$V$GT$::bulk_steal_right::h5fb9d1f626352e7d+0x13c>
ffffffc080204eee: 7d 55	li	a0, -1
ffffffc080204ef0: 63 02 ac 02  	beq	s8, a0, 0xffffffc080204f14 <alloc::collections::btree::node::BalancingContext$LT$K$C$V$GT$::bulk_steal_right::h5fb9d1f626352e7d+0x176>
ffffffc080204ef4: 81 45	li	a1, 0
ffffffc080204ef6: 13 05 1c 00  	addi	a0, s8, 1
ffffffc080204efa: 90 60	ld	a2, 0(s1)
ffffffc080204efc: 93 86 15 00  	addi	a3, a1, 1
ffffffc080204f00: 23 30 96 01  	sd	s9, 0(a2)
ffffffc080204f04: 23 10 b6 06  	sh	a1, 96(a2)
ffffffc080204f08: a1 04	addi	s1, s1, 8
ffffffc080204f0a: b6 85	mv	a1, a3
ffffffc080204f0c: e3 17 d5 fe  	bne	a0, a3, 0xffffffc080204efa <alloc::collections::btree::node::BalancingContext$LT$K$C$V$GT$::bulk_steal_right::h5fb9d1f626352e7d+0x15c>
ffffffc080204f10: 11 a0	j	0xffffffc080204f14 <alloc::collections::btree::node::BalancingContext$LT$K$C$V$GT$::bulk_steal_right::h5fb9d1f626352e7d+0x176>
ffffffc080204f12: 35 e9	bnez	a0, 0xffffffc080204f86 <.Lpcrel_hi258>
ffffffc080204f14: a6 70	ld	ra, 104(sp)
ffffffc080204f16: 06 74	ld	s0, 96(sp)
ffffffc080204f18: e6 64	ld	s1, 88(sp)
ffffffc080204f1a: 46 69	ld	s2, 80(sp)
ffffffc080204f1c: a6 69	ld	s3, 72(sp)
ffffffc080204f1e: 06 6a	ld	s4, 64(sp)
ffffffc080204f20: e2 7a	ld	s5, 56(sp)
ffffffc080204f22: 42 7b	ld	s6, 48(sp)
ffffffc080204f24: a2 7b	ld	s7, 40(sp)
ffffffc080204f26: 02 7c	ld	s8, 32(sp)
ffffffc080204f28: e2 6c	ld	s9, 24(sp)
ffffffc080204f2a: 42 6d	ld	s10, 16(sp)
ffffffc080204f2c: a2 6d	ld	s11, 8(sp)
ffffffc080204f2e: 65 61	addi	sp, sp, 112
ffffffc080204f30: 82 80	ret

ffffffc080204f32 <.Lpcrel_hi252>:
ffffffc080204f32: 17 55 00 00  	auipc	a0, 5
ffffffc080204f36: 13 05 e5 4c  	addi	a0, a0, 1230

ffffffc080204f3a <.Lpcrel_hi253>:
ffffffc080204f3a: 97 55 00 00  	auipc	a1, 5
ffffffc080204f3e: 13 86 e5 4f  	addi	a2, a1, 1278
ffffffc080204f42: 93 05 20 03  	li	a1, 50
ffffffc080204f46: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc080204f4a: e7 80 a0 1a  	jalr	426(ra)

ffffffc080204f4e <.Lpcrel_hi254>:
ffffffc080204f4e: 17 55 00 00  	auipc	a0, 5
ffffffc080204f52: 13 05 25 50  	addi	a0, a0, 1282

ffffffc080204f56 <.Lpcrel_hi255>:
ffffffc080204f56: 97 55 00 00  	auipc	a1, 5
ffffffc080204f5a: 13 86 25 52  	addi	a2, a1, 1314
ffffffc080204f5e: 93 05 80 02  	li	a1, 40
ffffffc080204f62: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc080204f66: e7 80 e0 18  	jalr	398(ra)

ffffffc080204f6a <.Lpcrel_hi256>:
ffffffc080204f6a: 17 55 00 00  	auipc	a0, 5
ffffffc080204f6e: 13 05 e5 37  	addi	a0, a0, 894

ffffffc080204f72 <.Lpcrel_hi257>:
ffffffc080204f72: 97 55 00 00  	auipc	a1, 5
ffffffc080204f76: 13 86 e5 39  	addi	a2, a1, 926
ffffffc080204f7a: 93 05 80 02  	li	a1, 40
ffffffc080204f7e: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc080204f82: e7 80 20 17  	jalr	370(ra)

ffffffc080204f86 <.Lpcrel_hi258>:
ffffffc080204f86: 17 65 00 00  	auipc	a0, 6
ffffffc080204f8a: 13 05 a5 d6  	addi	a0, a0, -662

ffffffc080204f8e <.Lpcrel_hi259>:
ffffffc080204f8e: 97 55 00 00  	auipc	a1, 5
ffffffc080204f92: 13 86 25 50  	addi	a2, a1, 1282
ffffffc080204f96: 93 05 80 02  	li	a1, 40
ffffffc080204f9a: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc080204f9e: e7 80 60 15  	jalr	342(ra)

ffffffc080204fa2 <alloc::collections::btree::node::BalancingContext$LT$K$C$V$GT$::do_merge::h1f08c0d03173a1c9>:
ffffffc080204fa2: 35 71	addi	sp, sp, -160
ffffffc080204fa4: 06 ed	sd	ra, 152(sp)
ffffffc080204fa6: 22 e9	sd	s0, 144(sp)
ffffffc080204fa8: 26 e5	sd	s1, 136(sp)
ffffffc080204faa: 4a e1	sd	s2, 128(sp)
ffffffc080204fac: ce fc	sd	s3, 120(sp)
ffffffc080204fae: d2 f8	sd	s4, 112(sp)
ffffffc080204fb0: d6 f4	sd	s5, 104(sp)
ffffffc080204fb2: da f0	sd	s6, 96(sp)
ffffffc080204fb4: de ec	sd	s7, 88(sp)
ffffffc080204fb6: e2 e8	sd	s8, 80(sp)
ffffffc080204fb8: e6 e4	sd	s9, 72(sp)
ffffffc080204fba: ea e0	sd	s10, 64(sp)
ffffffc080204fbc: 6e fc	sd	s11, 56(sp)
ffffffc080204fbe: 00 11	addi	s0, sp, 160
ffffffc080204fc0: 83 3c 85 01  	ld	s9, 24(a0)
ffffffc080204fc4: 83 3b 85 02  	ld	s7, 40(a0)
ffffffc080204fc8: 83 dd 2c 06  	lhu	s11, 98(s9)
ffffffc080204fcc: 03 db 2b 06  	lhu	s6, 98(s7)
ffffffc080204fd0: 13 8d 1d 00  	addi	s10, s11, 1
ffffffc080204fd4: b3 05 6d 01  	add	a1, s10, s6
ffffffc080204fd8: 31 46	li	a2, 12
ffffffc080204fda: 63 f4 c5 2c  	bgeu	a1, a2, 0xffffffc0802052a2 <.Lpcrel_hi260>
ffffffc080204fde: 03 3c 05 00  	ld	s8, 0(a0)
ffffffc080204fe2: 10 65	ld	a2, 8(a0)
ffffffc080204fe4: 23 38 c4 f8  	sd	a2, -112(s0)
ffffffc080204fe8: 03 3a 05 01  	ld	s4, 16(a0)
ffffffc080204fec: 83 54 2c 06  	lhu	s1, 98(s8)
ffffffc080204ff0: 23 91 bc 06  	sh	a1, 98(s9)
ffffffc080204ff4: 93 05 8c 00  	addi	a1, s8, 8
ffffffc080204ff8: 93 19 3a 00  	slli	s3, s4, 3
ffffffc080204ffc: 33 85 35 01  	add	a0, a1, s3
ffffffc080205000: 10 61	ld	a2, 0(a0)
ffffffc080205002: 23 3c c4 f6  	sd	a2, -136(s0)
ffffffc080205006: 13 09 1a 00  	addi	s2, s4, 1
ffffffc08020500a: 13 16 39 00  	slli	a2, s2, 3
ffffffc08020500e: 23 34 c4 f8  	sd	a2, -120(s0)
ffffffc080205012: b2 95	add	a1, a1, a2
ffffffc080205014: 93 4a fa ff  	not	s5, s4
ffffffc080205018: a6 9a	add	s5, s5, s1
ffffffc08020501a: 13 96 3a 00  	slli	a2, s5, 3
ffffffc08020501e: 23 30 c4 f8  	sd	a2, -128(s0)
ffffffc080205022: 97 30 00 00  	auipc	ra, 3
ffffffc080205026: e7 80 00 54  	jalr	1344(ra)
ffffffc08020502a: 13 85 8c 00  	addi	a0, s9, 8
ffffffc08020502e: 93 95 3d 00  	slli	a1, s11, 3
ffffffc080205032: 23 38 b4 f6  	sd	a1, -144(s0)
ffffffc080205036: aa 95	add	a1, a1, a0
ffffffc080205038: 03 36 84 f7  	ld	a2, -136(s0)
ffffffc08020503c: 90 e1	sd	a2, 0(a1)
ffffffc08020503e: 93 85 8b 00  	addi	a1, s7, 8
ffffffc080205042: 13 16 3d 00  	slli	a2, s10, 3
ffffffc080205046: 23 34 c4 f6  	sd	a2, -152(s0)
ffffffc08020504a: 32 95	add	a0, a0, a2
ffffffc08020504c: 13 16 3b 00  	slli	a2, s6, 3
ffffffc080205050: 23 3c c4 f6  	sd	a2, -136(s0)
ffffffc080205054: 97 30 00 00  	auipc	ra, 3
ffffffc080205058: e7 80 20 36  	jalr	866(ra)
ffffffc08020505c: 93 05 4c 06  	addi	a1, s8, 100
ffffffc080205060: 33 85 45 01  	add	a0, a1, s4
ffffffc080205064: 4e 8a	mv	s4, s3
ffffffc080205066: 83 49 05 00  	lbu	s3, 0(a0)
ffffffc08020506a: ca 95	add	a1, a1, s2
ffffffc08020506c: 56 86	mv	a2, s5
ffffffc08020506e: 97 30 00 00  	auipc	ra, 3
ffffffc080205072: e7 80 40 4f  	jalr	1268(ra)
ffffffc080205076: 13 85 4c 06  	addi	a0, s9, 100
ffffffc08020507a: aa 9d	add	s11, s11, a0
ffffffc08020507c: 23 80 3d 01  	sb	s3, 0(s11)
ffffffc080205080: 93 85 4b 06  	addi	a1, s7, 100
ffffffc080205084: 6a 95	add	a0, a0, s10
ffffffc080205086: 5a 86	mv	a2, s6
ffffffc080205088: 97 30 00 00  	auipc	ra, 3
ffffffc08020508c: e7 80 e0 32  	jalr	814(ra)
ffffffc080205090: 93 05 0c 07  	addi	a1, s8, 112
ffffffc080205094: 03 35 84 f8  	ld	a0, -120(s0)
ffffffc080205098: 2e 95	add	a0, a0, a1
ffffffc08020509a: d2 95	add	a1, a1, s4
ffffffc08020509c: c1 05	addi	a1, a1, 16
ffffffc08020509e: 03 36 04 f8  	ld	a2, -128(s0)
ffffffc0802050a2: 97 30 00 00  	auipc	ra, 3
ffffffc0802050a6: e7 80 00 4c  	jalr	1216(ra)
ffffffc0802050aa: 63 71 99 02  	bgeu	s2, s1, 0xffffffc0802050cc <alloc::collections::btree::node::BalancingContext$LT$K$C$V$GT$::do_merge::h1f08c0d03173a1c9+0x12a>
ffffffc0802050ae: 33 05 8a 01  	add	a0, s4, s8
ffffffc0802050b2: 13 05 85 07  	addi	a0, a0, 120
ffffffc0802050b6: 0c 61	ld	a1, 0(a0)
ffffffc0802050b8: 13 06 19 00  	addi	a2, s2, 1
ffffffc0802050bc: 23 b0 85 01  	sd	s8, 0(a1)
ffffffc0802050c0: 23 90 25 07  	sh	s2, 96(a1)
ffffffc0802050c4: 21 05	addi	a0, a0, 8
ffffffc0802050c6: 32 89	mv	s2, a2
ffffffc0802050c8: e3 97 c4 fe  	bne	s1, a2, 0xffffffc0802050b6 <alloc::collections::btree::node::BalancingContext$LT$K$C$V$GT$::do_merge::h1f08c0d03173a1c9+0x114>
ffffffc0802050cc: 03 15 2c 06  	lh	a0, 98(s8)
ffffffc0802050d0: 7d 35	addiw	a0, a0, -1
ffffffc0802050d2: 23 11 ac 06  	sh	a0, 98(s8)
ffffffc0802050d6: 05 45	li	a0, 1

ffffffc0802050d8 <.Lpcrel_hi262>:
ffffffc0802050d8: 97 95 02 02  	auipc	a1, 8233
ffffffc0802050dc: 93 84 85 f2  	addi	s1, a1, -216
ffffffc0802050e0: 03 39 04 f9  	ld	s2, -112(s0)
ffffffc0802050e4: 63 7c 25 07  	bgeu	a0, s2, 0xffffffc08020515c <.Lpcrel_hi262+0x84>
ffffffc0802050e8: 03 35 84 f6  	ld	a0, -152(s0)
ffffffc0802050ec: 66 95	add	a0, a0, s9
ffffffc0802050ee: 13 05 05 07  	addi	a0, a0, 112
ffffffc0802050f2: 93 85 0b 07  	addi	a1, s7, 112
ffffffc0802050f6: 03 36 84 f7  	ld	a2, -136(s0)
ffffffc0802050fa: 21 06	addi	a2, a2, 8
ffffffc0802050fc: 97 30 00 00  	auipc	ra, 3
ffffffc080205100: e7 80 a0 2b  	jalr	698(ra)
ffffffc080205104: 03 35 04 f7  	ld	a0, -144(s0)
ffffffc080205108: 66 95	add	a0, a0, s9
ffffffc08020510a: 13 05 85 07  	addi	a0, a0, 120
ffffffc08020510e: 93 09 1b 00  	addi	s3, s6, 1
ffffffc080205112: 0c 61	ld	a1, 0(a0)
ffffffc080205114: 23 90 a5 07  	sh	s10, 96(a1)
ffffffc080205118: 05 0d	addi	s10, s10, 1
ffffffc08020511a: 23 b0 95 01  	sd	s9, 0(a1)
ffffffc08020511e: fd 19	addi	s3, s3, -1
ffffffc080205120: 21 05	addi	a0, a0, 8
ffffffc080205122: e3 98 09 fe  	bnez	s3, 0xffffffc080205112 <.Lpcrel_hi262+0x3a>
ffffffc080205126: 09 45	li	a0, 2
ffffffc080205128: 73 30 05 10  	csrc	sstatus, a0
ffffffc08020512c: 73 25 00 10  	csrr	a0, sstatus
ffffffc080205130: 09 89	andi	a0, a0, 2
ffffffc080205132: 01 c5	beqz	a0, 0xffffffc08020513a <.Lpcrel_hi262+0x62>
ffffffc080205134: 09 45	li	a0, 2
ffffffc080205136: 73 20 05 10  	csrs	sstatus, a0
ffffffc08020513a: 13 f5 c4 ff  	andi	a0, s1, -4
ffffffc08020513e: 85 43	li	t2, 1
ffffffc080205140: af 25 75 44  	amoor.w.aq	a1, t2, (a0)
ffffffc080205144: 93 f5 f5 0f  	andi	a1, a1, 255
ffffffc080205148: a9 c5	beqz	a1, 0xffffffc080205192 <.Lpcrel_hi262+0xba>
ffffffc08020514a: 83 85 04 00  	lb	a1, 0(s1)
ffffffc08020514e: ed d9	beqz	a1, 0xffffffc080205140 <.Lpcrel_hi262+0x68>
ffffffc080205150: 0f 00 00 01  	fence	w, 0
ffffffc080205154: 83 85 04 00  	lb	a1, 0(s1)
ffffffc080205158: e5 fd	bnez	a1, 0xffffffc080205150 <.Lpcrel_hi262+0x78>
ffffffc08020515a: dd b7	j	0xffffffc080205140 <.Lpcrel_hi262+0x68>
ffffffc08020515c: 09 45	li	a0, 2
ffffffc08020515e: 73 30 05 10  	csrc	sstatus, a0
ffffffc080205162: 73 25 00 10  	csrr	a0, sstatus
ffffffc080205166: 09 89	andi	a0, a0, 2
ffffffc080205168: 01 c5	beqz	a0, 0xffffffc080205170 <.Lpcrel_hi262+0x98>
ffffffc08020516a: 09 45	li	a0, 2
ffffffc08020516c: 73 20 05 10  	csrs	sstatus, a0
ffffffc080205170: 13 f5 c4 ff  	andi	a0, s1, -4
ffffffc080205174: 85 43	li	t2, 1
ffffffc080205176: af 25 75 44  	amoor.w.aq	a1, t2, (a0)
ffffffc08020517a: 93 f5 f5 0f  	andi	a1, a1, 255
ffffffc08020517e: bd cd	beqz	a1, 0xffffffc0802051fc <.Lpcrel_hi262+0x124>
ffffffc080205180: 83 85 04 00  	lb	a1, 0(s1)
ffffffc080205184: ed d9	beqz	a1, 0xffffffc080205176 <.Lpcrel_hi262+0x9e>
ffffffc080205186: 0f 00 00 01  	fence	w, 0
ffffffc08020518a: 83 85 04 00  	lb	a1, 0(s1)
ffffffc08020518e: e5 fd	bnez	a1, 0xffffffc080205186 <.Lpcrel_hi262+0xae>
ffffffc080205190: dd b7	j	0xffffffc080205176 <.Lpcrel_hi262+0x9e>
ffffffc080205192: a8 64	ld	a0, 72(s1)
ffffffc080205194: 23 b0 ab 00  	sd	a0, 0(s7)
ffffffc080205198: 23 b4 74 05  	sd	s7, 72(s1)
ffffffc08020519c: a1 46	li	a3, 8
ffffffc08020519e: 79 48	li	a6, 30
ffffffc0802051a0: 93 05 00 f3  	li	a1, -208
ffffffc0802051a4: b6 82	mv	t0, a3
ffffffc0802051a6: b3 98 d3 00  	sll	a7, t2, a3
ffffffc0802051aa: 13 95 36 00  	slli	a0, a3, 3
ffffffc0802051ae: 26 95	add	a0, a0, s1
ffffffc0802051b0: 13 03 85 00  	addi	t1, a0, 8
ffffffc0802051b4: b3 c7 78 01  	xor	a5, a7, s7
ffffffc0802051b8: 5e 86	mv	a2, s7
ffffffc0802051ba: 1a 87	mv	a4, t1
ffffffc0802051bc: 13 05 00 f0  	li	a0, -256
ffffffc0802051c0: 55 c2	beqz	a2, 0xffffffc080205264 <.Lpcrel_hi262+0x18c>
ffffffc0802051c2: ba 86	mv	a3, a4
ffffffc0802051c4: 32 87	mv	a4, a2
ffffffc0802051c6: 10 62	ld	a2, 0(a2)
ffffffc0802051c8: e3 9a e7 fe  	bne	a5, a4, 0xffffffc0802051bc <.Lpcrel_hi262+0xe4>
ffffffc0802051cc: 90 e2	sd	a2, 0(a3)
ffffffc0802051ce: 03 36 03 00  	ld	a2, 0(t1)
ffffffc0802051d2: 01 c6	beqz	a2, 0xffffffc0802051da <.Lpcrel_hi262+0x102>
ffffffc0802051d4: 10 62	ld	a2, 0(a2)
ffffffc0802051d6: 23 30 c3 00  	sd	a2, 0(t1)
ffffffc0802051da: 93 86 12 00  	addi	a3, t0, 1
ffffffc0802051de: 13 96 36 00  	slli	a2, a3, 3
ffffffc0802051e2: 26 96	add	a2, a2, s1
ffffffc0802051e4: 18 66	ld	a4, 8(a2)
ffffffc0802051e6: 93 c7 f8 ff  	not	a5, a7
ffffffc0802051ea: b3 fb fb 00  	and	s7, s7, a5
ffffffc0802051ee: 23 b0 eb 00  	sd	a4, 0(s7)
ffffffc0802051f2: 23 34 76 01  	sd	s7, 8(a2)
ffffffc0802051f6: e3 97 02 fb  	bne	t0, a6, 0xffffffc0802051a4 <.Lpcrel_hi262+0xcc>
ffffffc0802051fa: ad a0	j	0xffffffc080205264 <.Lpcrel_hi262+0x18c>
ffffffc0802051fc: a8 60	ld	a0, 64(s1)
ffffffc0802051fe: 23 b0 ab 00  	sd	a0, 0(s7)
ffffffc080205202: 23 b0 74 05  	sd	s7, 64(s1)
ffffffc080205206: 9d 46	li	a3, 7
ffffffc080205208: 79 48	li	a6, 30
ffffffc08020520a: 93 05 00 f9  	li	a1, -112
ffffffc08020520e: b6 82	mv	t0, a3
ffffffc080205210: b3 98 d3 00  	sll	a7, t2, a3
ffffffc080205214: 13 95 36 00  	slli	a0, a3, 3
ffffffc080205218: 26 95	add	a0, a0, s1
ffffffc08020521a: 13 03 85 00  	addi	t1, a0, 8
ffffffc08020521e: b3 c7 78 01  	xor	a5, a7, s7
ffffffc080205222: 5e 86	mv	a2, s7
ffffffc080205224: 1a 87	mv	a4, t1
ffffffc080205226: 13 05 00 f8  	li	a0, -128
ffffffc08020522a: 0d ce	beqz	a2, 0xffffffc080205264 <.Lpcrel_hi262+0x18c>
ffffffc08020522c: ba 86	mv	a3, a4
ffffffc08020522e: 32 87	mv	a4, a2
ffffffc080205230: 10 62	ld	a2, 0(a2)
ffffffc080205232: e3 9a e7 fe  	bne	a5, a4, 0xffffffc080205226 <.Lpcrel_hi262+0x14e>
ffffffc080205236: 90 e2	sd	a2, 0(a3)
ffffffc080205238: 03 36 03 00  	ld	a2, 0(t1)
ffffffc08020523c: 01 c6	beqz	a2, 0xffffffc080205244 <.Lpcrel_hi262+0x16c>
ffffffc08020523e: 10 62	ld	a2, 0(a2)
ffffffc080205240: 23 30 c3 00  	sd	a2, 0(t1)
ffffffc080205244: 93 86 12 00  	addi	a3, t0, 1
ffffffc080205248: 13 96 36 00  	slli	a2, a3, 3
ffffffc08020524c: 26 96	add	a2, a2, s1
ffffffc08020524e: 18 66	ld	a4, 8(a2)
ffffffc080205250: 93 c7 f8 ff  	not	a5, a7
ffffffc080205254: b3 fb fb 00  	and	s7, s7, a5
ffffffc080205258: 23 b0 eb 00  	sd	a4, 0(s7)
ffffffc08020525c: 23 34 76 01  	sd	s7, 8(a2)
ffffffc080205260: e3 97 02 fb  	bne	t0, a6, 0xffffffc08020520e <.Lpcrel_hi262+0x136>
ffffffc080205264: 03 b6 84 10  	ld	a2, 264(s1)
ffffffc080205268: 83 b6 04 11  	ld	a3, 272(s1)
ffffffc08020526c: b2 95	add	a1, a1, a2
ffffffc08020526e: 23 b4 b4 10  	sd	a1, 264(s1)
ffffffc080205272: 36 95	add	a0, a0, a3
ffffffc080205274: 23 b8 a4 10  	sd	a0, 272(s1)
ffffffc080205278: 0f 00 10 03  	fence	rw, w
ffffffc08020527c: 23 80 04 00  	sb	zero, 0(s1)
ffffffc080205280: 62 85	mv	a0, s8
ffffffc080205282: ca 85	mv	a1, s2
ffffffc080205284: ea 60	ld	ra, 152(sp)
ffffffc080205286: 4a 64	ld	s0, 144(sp)
ffffffc080205288: aa 64	ld	s1, 136(sp)
ffffffc08020528a: 0a 69	ld	s2, 128(sp)
ffffffc08020528c: e6 79	ld	s3, 120(sp)
ffffffc08020528e: 46 7a	ld	s4, 112(sp)
ffffffc080205290: a6 7a	ld	s5, 104(sp)
ffffffc080205292: 06 7b	ld	s6, 96(sp)
ffffffc080205294: e6 6b	ld	s7, 88(sp)
ffffffc080205296: 46 6c	ld	s8, 80(sp)
ffffffc080205298: a6 6c	ld	s9, 72(sp)
ffffffc08020529a: 06 6d	ld	s10, 64(sp)
ffffffc08020529c: e2 7d	ld	s11, 56(sp)
ffffffc08020529e: 0d 61	addi	sp, sp, 160
ffffffc0802052a0: 82 80	ret

ffffffc0802052a2 <.Lpcrel_hi260>:
ffffffc0802052a2: 17 55 00 00  	auipc	a0, 5
ffffffc0802052a6: 13 05 e5 2a  	addi	a0, a0, 686

ffffffc0802052aa <.Lpcrel_hi261>:
ffffffc0802052aa: 97 55 00 00  	auipc	a1, 5
ffffffc0802052ae: 13 86 65 2d  	addi	a2, a1, 726
ffffffc0802052b2: 93 05 a0 02  	li	a1, 42
ffffffc0802052b6: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc0802052ba: e7 80 a0 e3  	jalr	-454(ra)

ffffffc0802052be <kmem::memory_set::MemorySet::insert::h68f9acfceaceeeed>:
ffffffc0802052be: 15 71	addi	sp, sp, -224
ffffffc0802052c0: 86 ed	sd	ra, 216(sp)
ffffffc0802052c2: a2 e9	sd	s0, 208(sp)
ffffffc0802052c4: a6 e5	sd	s1, 200(sp)
ffffffc0802052c6: ca e1	sd	s2, 192(sp)
ffffffc0802052c8: 4e fd	sd	s3, 184(sp)
ffffffc0802052ca: 52 f9	sd	s4, 176(sp)
ffffffc0802052cc: 56 f5	sd	s5, 168(sp)
ffffffc0802052ce: 5a f1	sd	s6, 160(sp)
ffffffc0802052d0: 5e ed	sd	s7, 152(sp)
ffffffc0802052d2: 62 e9	sd	s8, 144(sp)
ffffffc0802052d4: 66 e5	sd	s9, 136(sp)
ffffffc0802052d6: 6a e1	sd	s10, 128(sp)
ffffffc0802052d8: ee fc	sd	s11, 120(sp)
ffffffc0802052da: 80 11	addi	s0, sp, 224
ffffffc0802052dc: 2e 8a	mv	s4, a1
ffffffc0802052de: 23 30 a4 f2  	sd	a0, -224(s0)
ffffffc0802052e2: 83 3a 85 0a  	ld	s5, 168(a0)
ffffffc0802052e6: 03 c5 35 04  	lbu	a0, 67(a1)
ffffffc0802052ea: 85 4b	li	s7, 1
ffffffc0802052ec: 23 38 54 f3  	sd	s5, -208(s0)
ffffffc0802052f0: c1 0a	addi	s5, s5, 16
ffffffc0802052f2: 23 34 c4 f2  	sd	a2, -216(s0)
ffffffc0802052f6: 63 0b 75 07  	beq	a0, s7, 0xffffffc08020536c <kmem::memory_set::MemorySet::insert::h68f9acfceaceeeed+0xae>
ffffffc0802052fa: 89 45	li	a1, 2
ffffffc0802052fc: 63 14 b5 50  	bne	a0, a1, 0xffffffc080205804 <.Lpcrel_hi263>
ffffffc080205300: 03 15 0a 04  	lh	a0, 64(s4)
ffffffc080205304: 83 34 0a 00  	ld	s1, 0(s4)
ffffffc080205308: 03 39 8a 00  	ld	s2, 8(s4)
ffffffc08020530c: 93 15 05 03  	slli	a1, a0, 48
ffffffc080205310: c1 91	srli	a1, a1, 48
ffffffc080205312: 13 06 f0 1f  	li	a2, 511
ffffffc080205316: 63 63 b6 16  	bltu	a2, a1, 0xffffffc08020547c <.Lpcrel_hi265+0x104>
ffffffc08020531a: 13 65 15 00  	ori	a0, a0, 1
ffffffc08020531e: 42 15	slli	a0, a0, 48
ffffffc080205320: 93 59 05 03  	srli	s3, a0, 48
ffffffc080205324: 13 9b a4 00  	slli	s6, s1, 10
ffffffc080205328: 37 05 00 fc  	lui	a0, 1032192
ffffffc08020532c: 05 25	addiw	a0, a0, 1
ffffffc08020532e: 12 15	slli	a0, a0, 36
ffffffc080205330: 2a 9b	add	s6, s6, a0
ffffffc080205332: 63 07 99 14  	beq	s2, s1, 0xffffffc080205480 <.Lpcrel_hi265+0x108>
ffffffc080205336: 23 30 94 f8  	sd	s1, -128(s0)
ffffffc08020533a: 56 85	mv	a0, s5
ffffffc08020533c: a6 85	mv	a1, s1
ffffffc08020533e: 97 10 00 00  	auipc	ra, 1
ffffffc080205342: e7 80 e0 b6  	jalr	-1170(ra)
ffffffc080205346: 63 07 05 40  	beqz	a0, 0xffffffc080205754 <.Lpcrel_hi277>
ffffffc08020534a: 0c 61	ld	a1, 0(a0)
ffffffc08020534c: 13 f6 05 20  	andi	a2, a1, 512
ffffffc080205350: 63 1a 06 40  	bnez	a2, 0xffffffc080205764 <.Lpcrel_hi278>
ffffffc080205354: 85 89	andi	a1, a1, 1
ffffffc080205356: 63 9f 05 40  	bnez	a1, 0xffffffc080205774 <.Lpcrel_hi278+0x10>
ffffffc08020535a: b3 65 3b 01  	or	a1, s6, s3
ffffffc08020535e: 0c e1	sd	a1, 0(a0)
ffffffc080205360: 13 0b 0b 40  	addi	s6, s6, 1024
ffffffc080205364: 85 04	addi	s1, s1, 1
ffffffc080205366: e3 18 99 fc  	bne	s2, s1, 0xffffffc080205336 <kmem::memory_set::MemorySet::insert::h68f9acfceaceeeed+0x78>
ffffffc08020536a: 19 aa	j	0xffffffc080205480 <.Lpcrel_hi265+0x108>
ffffffc08020536c: 83 34 0a 00  	ld	s1, 0(s4)
ffffffc080205370: 03 3c 8a 00  	ld	s8, 8(s4)
ffffffc080205374: 13 0b 8a 02  	addi	s6, s4, 40

ffffffc080205378 <.Lpcrel_hi265>:
ffffffc080205378: 17 9d 02 02  	auipc	s10, 8233
ffffffc08020537c: 33 09 70 41  	neg	s2, s7
ffffffc080205380: 93 09 f0 0f  	li	s3, 255
ffffffc080205384: 63 8e 84 0f  	beq	s1, s8, 0xffffffc080205480 <.Lpcrel_hi265+0x108>
ffffffc080205388: 13 05 84 f3  	addi	a0, s0, -200
ffffffc08020538c: 97 10 00 00  	auipc	ra, 1
ffffffc080205390: e7 80 60 97  	jalr	-1674(ra)
ffffffc080205394: 03 35 84 f3  	ld	a0, -200(s0)
ffffffc080205398: 63 0c 05 2e  	beqz	a0, 0xffffffc080205690 <.Lpcrel_hi266>
ffffffc08020539c: 03 35 0b 00  	ld	a0, 0(s6)
ffffffc0802053a0: 83 3c 04 f4  	ld	s9, -192(s0)
ffffffc0802053a4: 21 c9	beqz	a0, 0xffffffc0802053f4 <.Lpcrel_hi265+0x7c>
ffffffc0802053a6: 03 38 0a 03  	ld	a6, 48(s4)
ffffffc0802053aa: 83 58 a5 0b  	lhu	a7, 186(a0)
ffffffc0802053ae: 93 07 85 00  	addi	a5, a0, 8
ffffffc0802053b2: 13 97 38 00  	slli	a4, a7, 3
ffffffc0802053b6: 7d 56	li	a2, -1
ffffffc0802053b8: 15 c7	beqz	a4, 0xffffffc0802053e4 <.Lpcrel_hi265+0x6c>
ffffffc0802053ba: 8c 63	ld	a1, 0(a5)
ffffffc0802053bc: a1 07	addi	a5, a5, 8
ffffffc0802053be: b3 b6 b4 00  	sltu	a3, s1, a1
ffffffc0802053c2: a5 8d	xor	a1, a1, s1
ffffffc0802053c4: b3 35 b0 00  	snez	a1, a1
ffffffc0802053c8: b3 06 d0 40  	neg	a3, a3
ffffffc0802053cc: d5 8d	or	a1, a1, a3
ffffffc0802053ce: 05 06	addi	a2, a2, 1
ffffffc0802053d0: 61 17	addi	a4, a4, -8
ffffffc0802053d2: e3 83 75 ff  	beq	a1, s7, 0xffffffc0802053b8 <.Lpcrel_hi265+0x40>
ffffffc0802053d6: 93 f5 f5 0f  	andi	a1, a1, 255
ffffffc0802053da: 63 9e 35 27  	bne	a1, s3, 0xffffffc080205656 <.Lpcrel_hi268>
ffffffc0802053de: 63 16 08 00  	bnez	a6, 0xffffffc0802053ea <.Lpcrel_hi265+0x72>
ffffffc0802053e2: 09 a8	j	0xffffffc0802053f4 <.Lpcrel_hi265+0x7c>
ffffffc0802053e4: 46 86	mv	a2, a7
ffffffc0802053e6: 63 07 08 00  	beqz	a6, 0xffffffc0802053f4 <.Lpcrel_hi265+0x7c>
ffffffc0802053ea: 0e 06	slli	a2, a2, 3
ffffffc0802053ec: 32 95	add	a0, a0, a2
ffffffc0802053ee: 68 61	ld	a0, 192(a0)
ffffffc0802053f0: 7d 18	addi	a6, a6, -1
ffffffc0802053f2: 65 bf	j	0xffffffc0802053aa <.Lpcrel_hi265+0x32>
ffffffc0802053f4: 03 45 8d db  	lbu	a0, -584(s10)
ffffffc0802053f8: 21 45	li	a0, 8
ffffffc0802053fa: e1 45	li	a1, 24
ffffffc0802053fc: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc080205400: e7 80 20 70  	jalr	1794(ra)
ffffffc080205404: 63 03 05 2a  	beqz	a0, 0xffffffc0802056aa <.Lpcrel_hi267+0x12>
ffffffc080205408: 2a 86	mv	a2, a0
ffffffc08020540a: 23 30 75 01  	sd	s7, 0(a0)
ffffffc08020540e: 23 34 75 01  	sd	s7, 8(a0)
ffffffc080205412: 23 38 95 01  	sd	s9, 16(a0)
ffffffc080205416: 5a 85	mv	a0, s6
ffffffc080205418: a6 85	mv	a1, s1
ffffffc08020541a: 97 20 00 00  	auipc	ra, 2
ffffffc08020541e: e7 80 20 86  	jalr	-1950(ra)
ffffffc080205422: 19 c9	beqz	a0, 0xffffffc080205438 <.Lpcrel_hi265+0xc0>
ffffffc080205424: af 35 25 03  	amoadd.d.rl	a1, s2, (a0)
ffffffc080205428: 63 98 75 01  	bne	a1, s7, 0xffffffc080205438 <.Lpcrel_hi265+0xc0>
ffffffc08020542c: 0f 00 30 02  	fence	r, rw
ffffffc080205430: 97 10 00 00  	auipc	ra, 1
ffffffc080205434: e7 80 e0 f5  	jalr	-162(ra)
ffffffc080205438: 83 5d 0a 04  	lhu	s11, 64(s4)
ffffffc08020543c: 13 05 00 20  	li	a0, 512
ffffffc080205440: 63 fb ad 26  	bgeu	s11, a0, 0xffffffc0802056b6 <.Lpcrel_hi271>
ffffffc080205444: 23 30 94 f8  	sd	s1, -128(s0)
ffffffc080205448: 56 85	mv	a0, s5
ffffffc08020544a: a6 85	mv	a1, s1
ffffffc08020544c: 97 10 00 00  	auipc	ra, 1
ffffffc080205450: e7 80 00 a6  	jalr	-1440(ra)
ffffffc080205454: 63 09 05 26  	beqz	a0, 0xffffffc0802056c6 <.Lpcrel_hi272>
ffffffc080205458: 0c 61	ld	a1, 0(a0)
ffffffc08020545a: 13 f6 05 20  	andi	a2, a1, 512
ffffffc08020545e: 63 1c 06 26  	bnez	a2, 0xffffffc0802056d6 <.Lpcrel_hi273>
ffffffc080205462: 85 89	andi	a1, a1, 1
ffffffc080205464: 63 91 05 28  	bnez	a1, 0xffffffc0802056e6 <.Lpcrel_hi273+0x10>
ffffffc080205468: 85 04	addi	s1, s1, 1
ffffffc08020546a: aa 0c	slli	s9, s9, 10
ffffffc08020546c: b3 e5 9d 01  	or	a1, s11, s9
ffffffc080205470: 93 e5 15 00  	ori	a1, a1, 1
ffffffc080205474: 0c e1	sd	a1, 0(a0)
ffffffc080205476: e3 99 84 f1  	bne	s1, s8, 0xffffffc080205388 <.Lpcrel_hi265+0x10>
ffffffc08020547a: 19 a0	j	0xffffffc080205480 <.Lpcrel_hi265+0x108>
ffffffc08020547c: 63 92 24 3b  	bne	s1, s2, 0xffffffc080205820 <.Lpcrel_hi282>
ffffffc080205480: 83 36 84 f2  	ld	a3, -216(s0)
ffffffc080205484: 88 62	ld	a0, 0(a3)
ffffffc080205486: 63 0e 05 14  	beqz	a0, 0xffffffc0802055e2 <.Lpcrel_hi265+0x26a>
ffffffc08020548a: 03 45 3a 04  	lbu	a0, 67(s4)
ffffffc08020548e: 85 45	li	a1, 1
ffffffc080205490: 63 18 b5 32  	bne	a0, a1, 0xffffffc0802057c0 <.Lpcrel_hi281+0x14>
ffffffc080205494: 83 35 0a 01  	ld	a1, 16(s4)
ffffffc080205498: 63 8e 05 32  	beqz	a1, 0xffffffc0802057d4 <.Lpcrel_hi283>
ffffffc08020549c: 03 35 8a 01  	ld	a0, 24(s4)
ffffffc0802054a0: 10 69	ld	a2, 16(a0)
ffffffc0802054a2: 83 bb 86 00  	ld	s7, 8(a3)
ffffffc0802054a6: 84 6a	ld	s1, 16(a3)
ffffffc0802054a8: 03 bb 86 01  	ld	s6, 24(a3)
ffffffc0802054ac: 7d 16	addi	a2, a2, -1
ffffffc0802054ae: 41 9a	andi	a2, a2, -16
ffffffc0802054b0: b2 95	add	a1, a1, a2
ffffffc0802054b2: 05 69	lui	s2, 1
ffffffc0802054b4: 93 89 05 01  	addi	s3, a1, 16
ffffffc0802054b8: a6 86	mv	a3, s1
ffffffc0802054ba: 63 e3 24 01  	bltu	s1, s2, 0xffffffc0802054c0 <.Lpcrel_hi265+0x148>
ffffffc0802054be: 85 66	lui	a3, 1
ffffffc0802054c0: 03 3c 0a 00  	ld	s8, 0(s4)
ffffffc0802054c4: 03 3d 05 04  	ld	s10, 64(a0)
ffffffc0802054c8: 13 05 84 f3  	addi	a0, s0, -200
ffffffc0802054cc: ce 85	mv	a1, s3
ffffffc0802054ce: 5e 86	mv	a2, s7
ffffffc0802054d0: 02 9d	jalr	s10
ffffffc0802054d2: 83 35 84 f4  	ld	a1, -184(s0)
ffffffc0802054d6: 33 05 69 41  	sub	a0, s2, s6
ffffffc0802054da: a6 8d	mv	s11, s1
ffffffc0802054dc: 63 e3 a4 00  	bltu	s1, a0, 0xffffffc0802054e2 <.Lpcrel_hi265+0x16a>
ffffffc0802054e0: aa 8d	mv	s11, a0
ffffffc0802054e2: 63 e8 b5 25  	bltu	a1, s11, 0xffffffc080205732 <.Lpcrel_hi284>
ffffffc0802054e6: 83 3a 04 f4  	ld	s5, -192(s0)
ffffffc0802054ea: 03 35 04 f3  	ld	a0, -208(s0)
ffffffc0802054ee: 0c 75	ld	a1, 40(a0)
ffffffc0802054f0: 13 05 84 f8  	addi	a0, s0, -120
ffffffc0802054f4: 62 86	mv	a2, s8
ffffffc0802054f6: 97 10 00 00  	auipc	ra, 1
ffffffc0802054fa: e7 80 80 b2  	jalr	-1240(ra)
ffffffc0802054fe: 03 35 84 f8  	ld	a0, -120(s0)
ffffffc080205502: 63 01 05 24  	beqz	a0, 0xffffffc080205744 <.Lpcrel_hi285>
ffffffc080205506: b3 86 6d 01  	add	a3, s11, s6
ffffffc08020550a: 63 ed b6 2d  	bltu	a3, s11, 0xffffffc0802057e4 <.Lpcrel_hi283+0x10>
ffffffc08020550e: 05 65	lui	a0, 1
ffffffc080205510: 63 60 d5 2e  	bltu	a0, a3, 0xffffffc0802057f0 <.Lpcrel_hi286>
ffffffc080205514: 7d 59	li	s2, -1
ffffffc080205516: 03 35 04 f9  	ld	a0, -112(s0)
ffffffc08020551a: 1a 19	slli	s2, s2, 38
ffffffc08020551c: b7 05 f0 ff  	lui	a1, 1048320
ffffffc080205520: 93 dc 85 00  	srli	s9, a1, 8
ffffffc080205524: 0a 05	slli	a0, a0, 2
ffffffc080205526: 33 75 95 01  	and	a0, a0, s9
ffffffc08020552a: b3 05 69 01  	add	a1, s2, s6
ffffffc08020552e: 2e 95	add	a0, a0, a1
ffffffc080205530: d6 85	mv	a1, s5
ffffffc080205532: 6e 86	mv	a2, s11
ffffffc080205534: 97 30 00 00  	auipc	ra, 3
ffffffc080205538: e7 80 20 e8  	jalr	-382(ra)
ffffffc08020553c: b3 84 b4 41  	sub	s1, s1, s11
ffffffc080205540: c1 c8	beqz	s1, 0xffffffc0802055d0 <.Lpcrel_hi265+0x258>
ffffffc080205542: 03 36 84 f3  	ld	a2, -200(s0)
ffffffc080205546: 19 c6	beqz	a2, 0xffffffc080205554 <.Lpcrel_hi265+0x1dc>
ffffffc080205548: 85 45	li	a1, 1
ffffffc08020554a: 56 85	mv	a0, s5
ffffffc08020554c: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc080205550: e7 80 40 7b  	jalr	1972(ra)
ffffffc080205554: 05 0c	addi	s8, s8, 1
ffffffc080205556: 33 8b 6b 41  	sub	s6, s7, s6
ffffffc08020555a: 85 6b	lui	s7, 1
ffffffc08020555c: 11 a0	j	0xffffffc080205560 <.Lpcrel_hi265+0x1e8>
ffffffc08020555e: 05 0c	addi	s8, s8, 1
ffffffc080205560: 5e 9b	add	s6, s6, s7
ffffffc080205562: a6 8d	mv	s11, s1
ffffffc080205564: 63 e3 74 01  	bltu	s1, s7, 0xffffffc08020556a <.Lpcrel_hi265+0x1f2>
ffffffc080205568: 85 6d	lui	s11, 1
ffffffc08020556a: 13 05 84 f3  	addi	a0, s0, -200
ffffffc08020556e: ce 85	mv	a1, s3
ffffffc080205570: 5a 86	mv	a2, s6
ffffffc080205572: ee 86	mv	a3, s11
ffffffc080205574: 02 9d	jalr	s10
ffffffc080205576: 83 35 84 f4  	ld	a1, -184(s0)
ffffffc08020557a: 63 ec b5 1b  	bltu	a1, s11, 0xffffffc080205732 <.Lpcrel_hi284>
ffffffc08020557e: 83 3a 04 f4  	ld	s5, -192(s0)
ffffffc080205582: 03 35 04 f3  	ld	a0, -208(s0)
ffffffc080205586: 0c 75	ld	a1, 40(a0)
ffffffc080205588: 13 05 84 f8  	addi	a0, s0, -120
ffffffc08020558c: 62 86	mv	a2, s8
ffffffc08020558e: 97 10 00 00  	auipc	ra, 1
ffffffc080205592: e7 80 00 a9  	jalr	-1392(ra)
ffffffc080205596: 03 35 84 f8  	ld	a0, -120(s0)
ffffffc08020559a: 63 05 05 1a  	beqz	a0, 0xffffffc080205744 <.Lpcrel_hi285>
ffffffc08020559e: 03 35 04 f9  	ld	a0, -112(s0)
ffffffc0802055a2: 0a 05	slli	a0, a0, 2
ffffffc0802055a4: 33 75 95 01  	and	a0, a0, s9
ffffffc0802055a8: 4a 95	add	a0, a0, s2
ffffffc0802055aa: d6 85	mv	a1, s5
ffffffc0802055ac: 6e 86	mv	a2, s11
ffffffc0802055ae: 97 30 00 00  	auipc	ra, 3
ffffffc0802055b2: e7 80 80 e0  	jalr	-504(ra)
ffffffc0802055b6: b3 84 b4 41  	sub	s1, s1, s11
ffffffc0802055ba: 99 c8	beqz	s1, 0xffffffc0802055d0 <.Lpcrel_hi265+0x258>
ffffffc0802055bc: 03 36 84 f3  	ld	a2, -200(s0)
ffffffc0802055c0: 59 de	beqz	a2, 0xffffffc08020555e <.Lpcrel_hi265+0x1e6>
ffffffc0802055c2: 85 45	li	a1, 1
ffffffc0802055c4: 56 85	mv	a0, s5
ffffffc0802055c6: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc0802055ca: e7 80 a0 73  	jalr	1850(ra)
ffffffc0802055ce: 41 bf	j	0xffffffc08020555e <.Lpcrel_hi265+0x1e6>
ffffffc0802055d0: 03 36 84 f3  	ld	a2, -200(s0)
ffffffc0802055d4: 19 c6	beqz	a2, 0xffffffc0802055e2 <.Lpcrel_hi265+0x26a>
ffffffc0802055d6: 85 45	li	a1, 1
ffffffc0802055d8: 56 85	mv	a0, s5
ffffffc0802055da: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc0802055de: e7 80 60 72  	jalr	1830(ra)
ffffffc0802055e2: 13 05 84 f3  	addi	a0, s0, -200
ffffffc0802055e6: 13 06 80 04  	li	a2, 72
ffffffc0802055ea: 13 09 80 04  	li	s2, 72
ffffffc0802055ee: d2 85	mv	a1, s4
ffffffc0802055f0: 97 30 00 00  	auipc	ra, 3
ffffffc0802055f4: e7 80 60 dc  	jalr	-570(ra)
ffffffc0802055f8: 83 39 04 f2  	ld	s3, -224(s0)
ffffffc0802055fc: 83 b4 09 01  	ld	s1, 16(s3)
ffffffc080205600: 03 b5 09 00  	ld	a0, 0(s3)
ffffffc080205604: 63 9a a4 00  	bne	s1, a0, 0xffffffc080205618 <.Lpcrel_hi265+0x2a0>
ffffffc080205608: 4e 85	mv	a0, s3
ffffffc08020560a: a6 85	mv	a1, s1
ffffffc08020560c: 97 10 00 00  	auipc	ra, 1
ffffffc080205610: e7 80 20 ca  	jalr	-862(ra)
ffffffc080205614: 83 b4 09 01  	ld	s1, 16(s3)
ffffffc080205618: 03 b5 89 00  	ld	a0, 8(s3)
ffffffc08020561c: b3 85 24 03  	mul	a1, s1, s2
ffffffc080205620: 2e 95	add	a0, a0, a1
ffffffc080205622: 93 05 84 f3  	addi	a1, s0, -200
ffffffc080205626: 13 06 80 04  	li	a2, 72
ffffffc08020562a: 97 30 00 00  	auipc	ra, 3
ffffffc08020562e: e7 80 c0 d8  	jalr	-628(ra)
ffffffc080205632: 85 04	addi	s1, s1, 1
ffffffc080205634: 23 b8 99 00  	sd	s1, 16(s3)
ffffffc080205638: ee 60	ld	ra, 216(sp)
ffffffc08020563a: 4e 64	ld	s0, 208(sp)
ffffffc08020563c: ae 64	ld	s1, 200(sp)
ffffffc08020563e: 0e 69	ld	s2, 192(sp)
ffffffc080205640: ea 79	ld	s3, 184(sp)
ffffffc080205642: 4a 7a	ld	s4, 176(sp)
ffffffc080205644: aa 7a	ld	s5, 168(sp)
ffffffc080205646: 0a 7b	ld	s6, 160(sp)
ffffffc080205648: ea 6b	ld	s7, 152(sp)
ffffffc08020564a: 4a 6c	ld	s8, 144(sp)
ffffffc08020564c: aa 6c	ld	s9, 136(sp)
ffffffc08020564e: 0a 6d	ld	s10, 128(sp)
ffffffc080205650: e6 7d	ld	s11, 120(sp)
ffffffc080205652: 2d 61	addi	sp, sp, 224
ffffffc080205654: 82 80	ret

ffffffc080205656 <.Lpcrel_hi268>:
ffffffc080205656: 17 55 00 00  	auipc	a0, 5
ffffffc08020565a: 13 05 25 71  	addi	a0, a0, 1810
ffffffc08020565e: 23 3c a4 f2  	sd	a0, -200(s0)
ffffffc080205662: 05 45	li	a0, 1
ffffffc080205664: 23 30 a4 f4  	sd	a0, -192(s0)
ffffffc080205668: 23 3c 04 f4  	sd	zero, -168(s0)

ffffffc08020566c <.Lpcrel_hi269>:
ffffffc08020566c: 17 55 00 00  	auipc	a0, 5
ffffffc080205670: 13 05 45 7d  	addi	a0, a0, 2004
ffffffc080205674: 23 34 a4 f4  	sd	a0, -184(s0)
ffffffc080205678: 23 38 04 f4  	sd	zero, -176(s0)

ffffffc08020567c <.Lpcrel_hi270>:
ffffffc08020567c: 17 55 00 00  	auipc	a0, 5
ffffffc080205680: 93 05 c5 6f  	addi	a1, a0, 1788
ffffffc080205684: 13 05 84 f3  	addi	a0, s0, -200
ffffffc080205688: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc08020568c: e7 80 e0 a2  	jalr	-1490(ra)

ffffffc080205690 <.Lpcrel_hi266>:
ffffffc080205690: 17 55 00 00  	auipc	a0, 5
ffffffc080205694: 13 05 05 6a  	addi	a0, a0, 1696

ffffffc080205698 <.Lpcrel_hi267>:
ffffffc080205698: 97 55 00 00  	auipc	a1, 5
ffffffc08020569c: 13 86 85 6a  	addi	a2, a1, 1704
ffffffc0802056a0: b5 45	li	a1, 13
ffffffc0802056a2: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc0802056a6: e7 80 80 40  	jalr	1032(ra)
ffffffc0802056aa: 21 45	li	a0, 8
ffffffc0802056ac: e1 45	li	a1, 24
ffffffc0802056ae: 97 d0 ff ff  	auipc	ra, 1048573
ffffffc0802056b2: e7 80 00 e3  	jalr	-464(ra)

ffffffc0802056b6 <.Lpcrel_hi271>:
ffffffc0802056b6: 17 55 00 00  	auipc	a0, 5
ffffffc0802056ba: 13 05 a5 6d  	addi	a0, a0, 1754
ffffffc0802056be: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc0802056c2: e7 80 e0 3c  	jalr	974(ra)

ffffffc0802056c6 <.Lpcrel_hi272>:
ffffffc0802056c6: 17 55 00 00  	auipc	a0, 5
ffffffc0802056ca: 13 05 25 0c  	addi	a0, a0, 194
ffffffc0802056ce: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc0802056d2: e7 80 e0 3b  	jalr	958(ra)

ffffffc0802056d6 <.Lpcrel_hi273>:
ffffffc0802056d6: 17 55 00 00  	auipc	a0, 5
ffffffc0802056da: 13 05 25 12  	addi	a0, a0, 290
ffffffc0802056de: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc0802056e2: e7 80 e0 3a  	jalr	942(ra)
ffffffc0802056e6: 13 05 04 f8  	addi	a0, s0, -128
ffffffc0802056ea: 23 34 a4 f8  	sd	a0, -120(s0)

ffffffc0802056ee <.Lpcrel_hi274>:
ffffffc0802056ee: 17 15 00 00  	auipc	a0, 1
ffffffc0802056f2: 13 05 a5 8f  	addi	a0, a0, -1798
ffffffc0802056f6: 23 38 a4 f8  	sd	a0, -112(s0)

ffffffc0802056fa <.Lpcrel_hi275>:
ffffffc0802056fa: 17 55 00 00  	auipc	a0, 5
ffffffc0802056fe: 13 05 65 0c  	addi	a0, a0, 198
ffffffc080205702: 23 3c a4 f2  	sd	a0, -200(s0)
ffffffc080205706: 09 45	li	a0, 2
ffffffc080205708: 23 30 a4 f4  	sd	a0, -192(s0)
ffffffc08020570c: 23 3c 04 f4  	sd	zero, -168(s0)
ffffffc080205710: 13 05 84 f8  	addi	a0, s0, -120
ffffffc080205714: 23 34 a4 f4  	sd	a0, -184(s0)
ffffffc080205718: 05 45	li	a0, 1
ffffffc08020571a: 23 38 a4 f4  	sd	a0, -176(s0)

ffffffc08020571e <.Lpcrel_hi276>:
ffffffc08020571e: 17 55 00 00  	auipc	a0, 5
ffffffc080205722: 93 05 25 0c  	addi	a1, a0, 194
ffffffc080205726: 13 05 84 f3  	addi	a0, s0, -200
ffffffc08020572a: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc08020572e: e7 80 c0 98  	jalr	-1652(ra)

ffffffc080205732 <.Lpcrel_hi284>:
ffffffc080205732: 17 55 00 00  	auipc	a0, 5
ffffffc080205736: 13 06 65 6a  	addi	a2, a0, 1702
ffffffc08020573a: 6e 85	mv	a0, s11
ffffffc08020573c: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc080205740: e7 80 a0 28  	jalr	650(ra)

ffffffc080205744 <.Lpcrel_hi285>:
ffffffc080205744: 17 55 00 00  	auipc	a0, 5
ffffffc080205748: 13 05 c5 6a  	addi	a0, a0, 1708
ffffffc08020574c: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc080205750: e7 80 00 34  	jalr	832(ra)

ffffffc080205754 <.Lpcrel_hi277>:
ffffffc080205754: 17 55 00 00  	auipc	a0, 5
ffffffc080205758: 13 05 45 03  	addi	a0, a0, 52
ffffffc08020575c: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc080205760: e7 80 00 33  	jalr	816(ra)

ffffffc080205764 <.Lpcrel_hi278>:
ffffffc080205764: 17 55 00 00  	auipc	a0, 5
ffffffc080205768: 13 05 45 09  	addi	a0, a0, 148
ffffffc08020576c: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc080205770: e7 80 00 32  	jalr	800(ra)
ffffffc080205774: 13 05 04 f8  	addi	a0, s0, -128
ffffffc080205778: 23 34 a4 f8  	sd	a0, -120(s0)

ffffffc08020577c <.Lpcrel_hi279>:
ffffffc08020577c: 17 15 00 00  	auipc	a0, 1
ffffffc080205780: 13 05 c5 86  	addi	a0, a0, -1940
ffffffc080205784: 23 38 a4 f8  	sd	a0, -112(s0)

ffffffc080205788 <.Lpcrel_hi280>:
ffffffc080205788: 17 55 00 00  	auipc	a0, 5
ffffffc08020578c: 13 05 85 03  	addi	a0, a0, 56
ffffffc080205790: 23 3c a4 f2  	sd	a0, -200(s0)
ffffffc080205794: 09 45	li	a0, 2
ffffffc080205796: 23 30 a4 f4  	sd	a0, -192(s0)
ffffffc08020579a: 23 3c 04 f4  	sd	zero, -168(s0)
ffffffc08020579e: 13 05 84 f8  	addi	a0, s0, -120
ffffffc0802057a2: 23 34 a4 f4  	sd	a0, -184(s0)
ffffffc0802057a6: 05 45	li	a0, 1
ffffffc0802057a8: 23 38 a4 f4  	sd	a0, -176(s0)

ffffffc0802057ac <.Lpcrel_hi281>:
ffffffc0802057ac: 17 55 00 00  	auipc	a0, 5
ffffffc0802057b0: 93 05 45 03  	addi	a1, a0, 52
ffffffc0802057b4: 13 05 84 f3  	addi	a0, s0, -200
ffffffc0802057b8: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc0802057bc: e7 80 e0 8f  	jalr	-1794(ra)
ffffffc0802057c0: 23 3c 04 f2  	sd	zero, -200(s0)
ffffffc0802057c4: 13 05 3a 04  	addi	a0, s4, 67
ffffffc0802057c8: 93 05 84 f3  	addi	a1, s0, -200
ffffffc0802057cc: 97 10 00 00  	auipc	ra, 1
ffffffc0802057d0: e7 80 80 cb  	jalr	-840(ra)

ffffffc0802057d4 <.Lpcrel_hi283>:
ffffffc0802057d4: 17 55 00 00  	auipc	a0, 5
ffffffc0802057d8: 13 05 c5 5e  	addi	a0, a0, 1516
ffffffc0802057dc: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc0802057e0: e7 80 00 2b  	jalr	688(ra)
ffffffc0802057e4: 5a 85	mv	a0, s6
ffffffc0802057e6: b6 85	mv	a1, a3
ffffffc0802057e8: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc0802057ec: e7 80 e0 23  	jalr	574(ra)

ffffffc0802057f0 <.Lpcrel_hi286>:
ffffffc0802057f0: 17 55 00 00  	auipc	a0, 5
ffffffc0802057f4: 13 06 85 61  	addi	a2, a0, 1560
ffffffc0802057f8: 85 65	lui	a1, 1
ffffffc0802057fa: 36 85	mv	a0, a3
ffffffc0802057fc: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc080205800: e7 80 a0 1c  	jalr	458(ra)

ffffffc080205804 <.Lpcrel_hi263>:
ffffffc080205804: 17 55 00 00  	auipc	a0, 5
ffffffc080205808: 13 05 c5 4e  	addi	a0, a0, 1260

ffffffc08020580c <.Lpcrel_hi264>:
ffffffc08020580c: 97 55 00 00  	auipc	a1, 5
ffffffc080205810: 13 86 c5 50  	addi	a2, a1, 1292
ffffffc080205814: 93 05 80 02  	li	a1, 40
ffffffc080205818: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc08020581c: e7 80 80 8d  	jalr	-1832(ra)

ffffffc080205820 <.Lpcrel_hi282>:
ffffffc080205820: 17 55 00 00  	auipc	a0, 5
ffffffc080205824: 13 05 85 58  	addi	a0, a0, 1416
ffffffc080205828: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc08020582c: e7 80 40 26  	jalr	612(ra)

ffffffc080205830 <_$LT$kmem..frame_allocator..FrameTracker$u20$as$u20$core..ops..drop..Drop$GT$::drop::h4976a7ad18fb4526>:
ffffffc080205830: 35 71	addi	sp, sp, -160
ffffffc080205832: 06 ed	sd	ra, 152(sp)
ffffffc080205834: 22 e9	sd	s0, 144(sp)
ffffffc080205836: 26 e5	sd	s1, 136(sp)
ffffffc080205838: 4a e1	sd	s2, 128(sp)
ffffffc08020583a: 00 11	addi	s0, sp, 160
ffffffc08020583c: 89 45	li	a1, 2
ffffffc08020583e: 73 b0 05 10  	csrc	sstatus, a1
ffffffc080205842: f3 25 00 10  	csrr	a1, sstatus
ffffffc080205846: 89 89	andi	a1, a1, 2
ffffffc080205848: 81 c5	beqz	a1, 0xffffffc080205850 <.Lpcrel_hi324>
ffffffc08020584a: 89 45	li	a1, 2
ffffffc08020584c: 73 a0 05 10  	csrs	sstatus, a1

ffffffc080205850 <.Lpcrel_hi324>:
ffffffc080205850: 97 75 00 00  	auipc	a1, 7
ffffffc080205854: 93 84 05 7c  	addi	s1, a1, 1984
ffffffc080205858: 93 f5 c4 ff  	andi	a1, s1, -4
ffffffc08020585c: 05 46	li	a2, 1
ffffffc08020585e: af a6 c5 44  	amoor.w.aq	a3, a2, (a1)
ffffffc080205862: 93 f6 f6 0f  	andi	a3, a3, 255
ffffffc080205866: 81 e6	bnez	a3, 0xffffffc08020586e <.Lpcrel_hi324+0x1e>
ffffffc080205868: 39 a0	j	0xffffffc080205876 <.Lpcrel_hi324+0x26>
ffffffc08020586a: 0f 00 00 01  	fence	w, 0
ffffffc08020586e: 83 86 04 00  	lb	a3, 0(s1)
ffffffc080205872: e5 fe	bnez	a3, 0xffffffc08020586a <.Lpcrel_hi324+0x1a>
ffffffc080205874: ed b7	j	0xffffffc08020585e <.Lpcrel_hi324+0xe>
ffffffc080205876: 03 b3 84 03  	ld	t1, 56(s1)
ffffffc08020587a: 23 30 a4 f6  	sd	a0, -160(s0)
ffffffc08020587e: 63 02 03 36  	beqz	t1, 0xffffffc080205be2 <.Lpcrel_hi338+0x48>
ffffffc080205882: 83 b8 04 04  	ld	a7, 64(s1)
ffffffc080205886: 85 4e	li	t4, 1
ffffffc080205888: 13 08 f0 0f  	li	a6, 255
ffffffc08020588c: c6 82	mv	t0, a7
ffffffc08020588e: 1a 8e	mv	t3, t1
ffffffc080205890: 83 53 2e 06  	lhu	t2, 98(t3)
ffffffc080205894: 93 05 8e 00  	addi	a1, t3, 8
ffffffc080205898: 93 97 33 00  	slli	a5, t2, 3
ffffffc08020589c: 7d 56	li	a2, -1
ffffffc08020589e: 85 c7	beqz	a5, 0xffffffc0802058c6 <.Lpcrel_hi324+0x76>
ffffffc0802058a0: 98 61	ld	a4, 0(a1)
ffffffc0802058a2: a1 05	addi	a1, a1, 8
ffffffc0802058a4: b3 36 e5 00  	sltu	a3, a0, a4
ffffffc0802058a8: 29 8f	xor	a4, a4, a0
ffffffc0802058aa: 33 37 e0 00  	snez	a4, a4
ffffffc0802058ae: b3 06 d0 40  	neg	a3, a3
ffffffc0802058b2: 55 8f	or	a4, a4, a3
ffffffc0802058b4: 05 06	addi	a2, a2, 1
ffffffc0802058b6: e1 17	addi	a5, a5, -8
ffffffc0802058b8: e3 03 d7 ff  	beq	a4, t4, 0xffffffc08020589e <.Lpcrel_hi324+0x4e>
ffffffc0802058bc: 93 75 f7 0f  	andi	a1, a4, 255
ffffffc0802058c0: 63 9c 05 01  	bne	a1, a6, 0xffffffc0802058d8 <.Lpcrel_hi324+0x88>
ffffffc0802058c4: 11 a0	j	0xffffffc0802058c8 <.Lpcrel_hi324+0x78>
ffffffc0802058c6: 1e 86	mv	a2, t2
ffffffc0802058c8: 63 8d 02 30  	beqz	t0, 0xffffffc080205be2 <.Lpcrel_hi338+0x48>
ffffffc0802058cc: 0e 06	slli	a2, a2, 3
ffffffc0802058ce: 72 96	add	a2, a2, t3
ffffffc0802058d0: 03 3e 06 07  	ld	t3, 112(a2)
ffffffc0802058d4: fd 12	addi	t0, t0, -1
ffffffc0802058d6: 6d bf	j	0xffffffc080205890 <.Lpcrel_hi324+0x40>
ffffffc0802058d8: 85 42	li	t0, 1
ffffffc0802058da: 03 58 23 06  	lhu	a6, 98(t1)
ffffffc0802058de: 93 07 83 00  	addi	a5, t1, 8
ffffffc0802058e2: 13 17 38 00  	slli	a4, a6, 3
ffffffc0802058e6: fd 55	li	a1, -1
ffffffc0802058e8: 1d c3	beqz	a4, 0xffffffc08020590e <.Lpcrel_hi324+0xbe>
ffffffc0802058ea: 90 63	ld	a2, 0(a5)
ffffffc0802058ec: a1 07	addi	a5, a5, 8
ffffffc0802058ee: b3 36 c5 00  	sltu	a3, a0, a2
ffffffc0802058f2: 29 8e	xor	a2, a2, a0
ffffffc0802058f4: 33 36 c0 00  	snez	a2, a2
ffffffc0802058f8: b3 06 d0 40  	neg	a3, a3
ffffffc0802058fc: 55 8e	or	a2, a2, a3
ffffffc0802058fe: 85 05	addi	a1, a1, 1
ffffffc080205900: 61 17	addi	a4, a4, -8
ffffffc080205902: e3 03 56 fe  	beq	a2, t0, 0xffffffc0802058e8 <.Lpcrel_hi324+0x98>
ffffffc080205906: 13 76 f6 0f  	andi	a2, a2, 255
ffffffc08020590a: 19 ca	beqz	a2, 0xffffffc080205920 <.Lpcrel_hi324+0xd0>
ffffffc08020590c: 11 a0	j	0xffffffc080205910 <.Lpcrel_hi324+0xc0>
ffffffc08020590e: c2 85	mv	a1, a6
ffffffc080205910: 63 82 08 34  	beqz	a7, 0xffffffc080205c54 <.Lpcrel_hi328>
ffffffc080205914: 8e 05	slli	a1, a1, 3
ffffffc080205916: 9a 95	add	a1, a1, t1
ffffffc080205918: 03 b3 05 07  	ld	t1, 112(a1)
ffffffc08020591c: fd 18	addi	a7, a7, -1
ffffffc08020591e: 75 bf	j	0xffffffc0802058da <.Lpcrel_hi324+0x8a>
ffffffc080205920: 9a 95	add	a1, a1, t1
ffffffc080205922: 03 c5 45 06  	lbu	a0, 100(a1)
ffffffc080205926: 63 0f 05 32  	beqz	a0, 0xffffffc080205c64 <.Lpcrel_hi328+0x10>
ffffffc08020592a: 93 85 45 06  	addi	a1, a1, 100
ffffffc08020592e: 7d 35	addiw	a0, a0, -1
ffffffc080205930: 13 76 f5 0f  	andi	a2, a0, 255
ffffffc080205934: 23 80 a5 00  	sb	a0, 0(a1)
ffffffc080205938: 63 1b 06 28  	bnez	a2, 0xffffffc080205bce <.Lpcrel_hi338+0x34>
ffffffc08020593c: 83 b2 84 03  	ld	t0, 56(s1)
ffffffc080205940: 03 39 04 f6  	ld	s2, -160(s0)
ffffffc080205944: 63 8e 02 1c  	beqz	t0, 0xffffffc080205b20 <.Lpcrel_hi335+0xaa>
ffffffc080205948: 03 b8 04 04  	ld	a6, 64(s1)
ffffffc08020594c: 05 46	li	a2, 1
ffffffc08020594e: 83 d8 22 06  	lhu	a7, 98(t0)
ffffffc080205952: 13 85 82 00  	addi	a0, t0, 8
ffffffc080205956: 93 97 38 00  	slli	a5, a7, 3
ffffffc08020595a: fd 56	li	a3, -1
ffffffc08020595c: 85 c7	beqz	a5, 0xffffffc080205984 <.Lpcrel_hi324+0x134>
ffffffc08020595e: 18 61	ld	a4, 0(a0)
ffffffc080205960: 21 05	addi	a0, a0, 8
ffffffc080205962: b3 35 e9 00  	sltu	a1, s2, a4
ffffffc080205966: 33 47 27 01  	xor	a4, a4, s2
ffffffc08020596a: 33 37 e0 00  	snez	a4, a4
ffffffc08020596e: b3 05 b0 40  	neg	a1, a1
ffffffc080205972: 4d 8f	or	a4, a4, a1
ffffffc080205974: 85 06	addi	a3, a3, 1
ffffffc080205976: e1 17	addi	a5, a5, -8
ffffffc080205978: e3 02 c7 fe  	beq	a4, a2, 0xffffffc08020595c <.Lpcrel_hi324+0x10c>
ffffffc08020597c: 13 75 f7 0f  	andi	a0, a4, 255
ffffffc080205980: 19 c9	beqz	a0, 0xffffffc080205996 <.Lpcrel_hi324+0x146>
ffffffc080205982: 11 a0	j	0xffffffc080205986 <.Lpcrel_hi324+0x136>
ffffffc080205984: c6 86	mv	a3, a7
ffffffc080205986: 63 0d 08 18  	beqz	a6, 0xffffffc080205b20 <.Lpcrel_hi335+0xaa>
ffffffc08020598a: 8e 06	slli	a3, a3, 3
ffffffc08020598c: 96 96	add	a3, a3, t0
ffffffc08020598e: 83 b2 06 07  	ld	t0, 112(a3)
ffffffc080205992: 7d 18	addi	a6, a6, -1
ffffffc080205994: 6d bf	j	0xffffffc08020594e <.Lpcrel_hi324+0xfe>
ffffffc080205996: 23 0c 04 f8  	sb	zero, -104(s0)
ffffffc08020599a: 63 00 08 08  	beqz	a6, 0xffffffc080205a1a <.Lpcrel_hi324+0x1ca>
ffffffc08020599e: 8e 06	slli	a3, a3, 3
ffffffc0802059a0: 96 96	add	a3, a3, t0
ffffffc0802059a2: a8 7a	ld	a0, 112(a3)
ffffffc0802059a4: 93 05 f8 ff  	addi	a1, a6, -1
ffffffc0802059a8: 81 c9	beqz	a1, 0xffffffc0802059b8 <.Lpcrel_hi324+0x168>
ffffffc0802059aa: 03 56 25 06  	lhu	a2, 98(a0)
ffffffc0802059ae: 0e 06	slli	a2, a2, 3
ffffffc0802059b0: 32 95	add	a0, a0, a2
ffffffc0802059b2: 28 79	ld	a0, 112(a0)
ffffffc0802059b4: fd 15	addi	a1, a1, -1
ffffffc0802059b6: f5 f9	bnez	a1, 0xffffffc0802059aa <.Lpcrel_hi324+0x15a>
ffffffc0802059b8: 83 55 25 06  	lhu	a1, 98(a0)
ffffffc0802059bc: fd 15	addi	a1, a1, -1
ffffffc0802059be: 23 34 a4 f6  	sd	a0, -152(s0)
ffffffc0802059c2: 23 38 04 f6  	sd	zero, -144(s0)
ffffffc0802059c6: 23 3c b4 f6  	sd	a1, -136(s0)
ffffffc0802059ca: 13 05 84 fa  	addi	a0, s0, -88
ffffffc0802059ce: 93 05 84 f6  	addi	a1, s0, -152
ffffffc0802059d2: 13 06 84 f9  	addi	a2, s0, -104
ffffffc0802059d6: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc0802059da: e7 80 40 b5  	jalr	-1196(ra)
ffffffc0802059de: 83 36 84 fb  	ld	a3, -72(s0)
ffffffc0802059e2: 03 35 84 fa  	ld	a0, -88(s0)
ffffffc0802059e6: 03 36 84 fc  	ld	a2, -56(s0)
ffffffc0802059ea: 03 d7 26 06  	lhu	a4, 98(a3)
ffffffc0802059ee: 83 45 04 fb  	lbu	a1, -80(s0)
ffffffc0802059f2: 63 74 e6 00  	bgeu	a2, a4, 0xffffffc0802059fa <.Lpcrel_hi324+0x1aa>
ffffffc0802059f6: 36 87	mv	a4, a3
ffffffc0802059f8: 09 a8	j	0xffffffc080205a0a <.Lpcrel_hi324+0x1ba>
ffffffc0802059fa: 98 62	ld	a4, 0(a3)
ffffffc0802059fc: 03 d6 06 06  	lhu	a2, 96(a3)
ffffffc080205a00: 83 57 27 06  	lhu	a5, 98(a4)
ffffffc080205a04: ba 86	mv	a3, a4
ffffffc080205a06: e3 7a f6 fe  	bgeu	a2, a5, 0xffffffc0802059fa <.Lpcrel_hi324+0x1aa>
ffffffc080205a0a: 93 16 36 00  	slli	a3, a2, 3
ffffffc080205a0e: ba 96	add	a3, a3, a4
ffffffc080205a10: 3a 96	add	a2, a2, a4
ffffffc080205a12: 88 e6	sd	a0, 8(a3)
ffffffc080205a14: 23 02 b6 06  	sb	a1, 100(a2)
ffffffc080205a18: 0d a0	j	0xffffffc080205a3a <.Lpcrel_hi324+0x1ea>
ffffffc080205a1a: 23 34 54 f6  	sd	t0, -152(s0)
ffffffc080205a1e: 23 38 04 f6  	sd	zero, -144(s0)
ffffffc080205a22: 23 3c d4 f6  	sd	a3, -136(s0)
ffffffc080205a26: 13 05 84 fa  	addi	a0, s0, -88
ffffffc080205a2a: 93 05 84 f6  	addi	a1, s0, -152
ffffffc080205a2e: 13 06 84 f9  	addi	a2, s0, -104
ffffffc080205a32: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080205a36: e7 80 80 af  	jalr	-1288(ra)
ffffffc080205a3a: a8 64	ld	a0, 72(s1)
ffffffc080205a3c: 83 45 84 f9  	lbu	a1, -104(s0)
ffffffc080205a40: 7d 15	addi	a0, a0, -1
ffffffc080205a42: a8 e4	sd	a0, 72(s1)
ffffffc080205a44: e1 cd	beqz	a1, 0xffffffc080205b1c <.Lpcrel_hi335+0xa6>
ffffffc080205a46: 83 b3 84 03  	ld	t2, 56(s1)
ffffffc080205a4a: 63 86 03 28  	beqz	t2, 0xffffffc080205cd6 <.Lpcrel_hi332>
ffffffc080205a4e: a8 60	ld	a0, 64(s1)
ffffffc080205a50: 63 0b 05 28  	beqz	a0, 0xffffffc080205ce6 <.Lpcrel_hi333>
ffffffc080205a54: 83 b5 03 07  	ld	a1, 112(t2)
ffffffc080205a58: 8c fc	sd	a1, 56(s1)
ffffffc080205a5a: 7d 15	addi	a0, a0, -1
ffffffc080205a5c: a8 e0	sd	a0, 64(s1)
ffffffc080205a5e: 23 b0 05 00  	sd	zero, 0(a1)
ffffffc080205a62: 09 45	li	a0, 2
ffffffc080205a64: 73 30 05 10  	csrc	sstatus, a0
ffffffc080205a68: 73 25 00 10  	csrr	a0, sstatus
ffffffc080205a6c: 09 89	andi	a0, a0, 2
ffffffc080205a6e: 01 c5	beqz	a0, 0xffffffc080205a76 <.Lpcrel_hi335>
ffffffc080205a70: 09 45	li	a0, 2
ffffffc080205a72: 73 20 05 10  	csrs	sstatus, a0

ffffffc080205a76 <.Lpcrel_hi335>:
ffffffc080205a76: 17 85 02 02  	auipc	a0, 8232
ffffffc080205a7a: 93 05 a5 58  	addi	a1, a0, 1418
ffffffc080205a7e: 93 f6 c5 ff  	andi	a3, a1, -4
ffffffc080205a82: 05 43	li	t1, 1
ffffffc080205a84: 2f a5 66 44  	amoor.w.aq	a0, t1, (a3)
ffffffc080205a88: 13 75 f5 0f  	andi	a0, a0, 255
ffffffc080205a8c: 11 c9	beqz	a0, 0xffffffc080205aa0 <.Lpcrel_hi335+0x2a>
ffffffc080205a8e: 03 85 05 00  	lb	a0, 0(a1)
ffffffc080205a92: 6d d9	beqz	a0, 0xffffffc080205a84 <.Lpcrel_hi335+0xe>
ffffffc080205a94: 0f 00 00 01  	fence	w, 0
ffffffc080205a98: 03 85 05 00  	lb	a0, 0(a1)
ffffffc080205a9c: 65 fd	bnez	a0, 0xffffffc080205a94 <.Lpcrel_hi335+0x1e>
ffffffc080205a9e: dd b7	j	0xffffffc080205a84 <.Lpcrel_hi335+0xe>
ffffffc080205aa0: a8 65	ld	a0, 72(a1)
ffffffc080205aa2: 23 b0 a3 00  	sd	a0, 0(t2)
ffffffc080205aa6: 23 b4 75 04  	sd	t2, 72(a1)
ffffffc080205aaa: a1 46	li	a3, 8
ffffffc080205aac: 79 48	li	a6, 30
ffffffc080205aae: b6 82	mv	t0, a3
ffffffc080205ab0: b3 18 d3 00  	sll	a7, t1, a3
ffffffc080205ab4: 13 95 36 00  	slli	a0, a3, 3
ffffffc080205ab8: 2e 95	add	a0, a0, a1
ffffffc080205aba: 93 06 85 00  	addi	a3, a0, 8
ffffffc080205abe: 33 c5 78 00  	xor	a0, a7, t2
ffffffc080205ac2: 1e 86	mv	a2, t2
ffffffc080205ac4: b6 87	mv	a5, a3
ffffffc080205ac6: 1d ca	beqz	a2, 0xffffffc080205afc <.Lpcrel_hi335+0x86>
ffffffc080205ac8: 3e 87	mv	a4, a5
ffffffc080205aca: b2 87	mv	a5, a2
ffffffc080205acc: 10 62	ld	a2, 0(a2)
ffffffc080205ace: e3 1c f5 fe  	bne	a0, a5, 0xffffffc080205ac6 <.Lpcrel_hi335+0x50>
ffffffc080205ad2: 10 e3	sd	a2, 0(a4)
ffffffc080205ad4: 88 62	ld	a0, 0(a3)
ffffffc080205ad6: 19 c1	beqz	a0, 0xffffffc080205adc <.Lpcrel_hi335+0x66>
ffffffc080205ad8: 08 61	ld	a0, 0(a0)
ffffffc080205ada: 88 e2	sd	a0, 0(a3)
ffffffc080205adc: 93 86 12 00  	addi	a3, t0, 1
ffffffc080205ae0: 13 95 36 00  	slli	a0, a3, 3
ffffffc080205ae4: 2e 95	add	a0, a0, a1
ffffffc080205ae6: 10 65	ld	a2, 8(a0)
ffffffc080205ae8: 13 c7 f8 ff  	not	a4, a7
ffffffc080205aec: b3 f3 e3 00  	and	t2, t2, a4
ffffffc080205af0: 23 b0 c3 00  	sd	a2, 0(t2)
ffffffc080205af4: 23 34 75 00  	sd	t2, 8(a0)
ffffffc080205af8: e3 9b 02 fb  	bne	t0, a6, 0xffffffc080205aae <.Lpcrel_hi335+0x38>
ffffffc080205afc: 03 b5 85 10  	ld	a0, 264(a1)
ffffffc080205b00: 03 b6 05 11  	ld	a2, 272(a1)
ffffffc080205b04: 13 05 05 f3  	addi	a0, a0, -208
ffffffc080205b08: 23 b4 a5 10  	sd	a0, 264(a1)
ffffffc080205b0c: 13 05 06 f0  	addi	a0, a2, -256
ffffffc080205b10: 23 b8 a5 10  	sd	a0, 272(a1)
ffffffc080205b14: 0f 00 10 03  	fence	rw, w
ffffffc080205b18: 23 80 05 00  	sb	zero, 0(a1)
ffffffc080205b1c: 03 39 04 f6  	ld	s2, -160(s0)
ffffffc080205b20: 88 78	ld	a0, 48(s1)
ffffffc080205b22: 63 7d a9 00  	bgeu	s2, a0, 0xffffffc080205b3c <.Lpcrel_hi335+0xc6>
ffffffc080205b26: 8c 68	ld	a1, 16(s1)
ffffffc080205b28: 88 6c	ld	a0, 24(s1)
ffffffc080205b2a: 13 16 35 00  	slli	a2, a0, 3
ffffffc080205b2e: ae 86	mv	a3, a1
ffffffc080205b30: 3d ce	beqz	a2, 0xffffffc080205bae <.Lpcrel_hi338+0x14>
ffffffc080205b32: 98 62	ld	a4, 0(a3)
ffffffc080205b34: a1 06	addi	a3, a3, 8
ffffffc080205b36: 61 16	addi	a2, a2, -8
ffffffc080205b38: e3 1c e9 fe  	bne	s2, a4, 0xffffffc080205b30 <.Lpcrel_hi335+0xba>
ffffffc080205b3c: 13 05 04 f6  	addi	a0, s0, -160
ffffffc080205b40: 23 3c a4 f8  	sd	a0, -104(s0)

ffffffc080205b44 <.Lpcrel_hi336>:
ffffffc080205b44: 17 d5 ff ff  	auipc	a0, 1048573
ffffffc080205b48: 13 05 25 9f  	addi	a0, a0, -1550
ffffffc080205b4c: 23 30 a4 fa  	sd	a0, -96(s0)
ffffffc080205b50: 09 45	li	a0, 2
ffffffc080205b52: 23 34 a4 fa  	sd	a0, -88(s0)
ffffffc080205b56: 23 3c a4 fa  	sd	a0, -72(s0)
ffffffc080205b5a: 23 34 04 fc  	sd	zero, -56(s0)
ffffffc080205b5e: 85 45	li	a1, 1
ffffffc080205b60: 13 96 25 02  	slli	a2, a1, 34
ffffffc080205b64: 13 06 06 02  	addi	a2, a2, 32
ffffffc080205b68: 23 38 c4 fc  	sd	a2, -48(s0)
ffffffc080205b6c: 0d 46	li	a2, 3
ffffffc080205b6e: 23 0c c4 fc  	sb	a2, -40(s0)

ffffffc080205b72 <.Lpcrel_hi337>:
ffffffc080205b72: 17 56 00 00  	auipc	a2, 5
ffffffc080205b76: 13 06 66 af  	addi	a2, a2, -1290
ffffffc080205b7a: 23 34 c4 f6  	sd	a2, -152(s0)
ffffffc080205b7e: 23 38 a4 f6  	sd	a0, -144(s0)
ffffffc080205b82: 13 05 84 fa  	addi	a0, s0, -88
ffffffc080205b86: 23 34 a4 f8  	sd	a0, -120(s0)
ffffffc080205b8a: 23 38 b4 f8  	sd	a1, -112(s0)
ffffffc080205b8e: 13 05 84 f9  	addi	a0, s0, -104
ffffffc080205b92: 23 3c a4 f6  	sd	a0, -136(s0)
ffffffc080205b96: 23 30 b4 f8  	sd	a1, -128(s0)

ffffffc080205b9a <.Lpcrel_hi338>:
ffffffc080205b9a: 17 55 00 00  	auipc	a0, 5
ffffffc080205b9e: 93 05 e5 ae  	addi	a1, a0, -1298
ffffffc080205ba2: 13 05 84 f6  	addi	a0, s0, -152
ffffffc080205ba6: 97 d0 ff ff  	auipc	ra, 1048573
ffffffc080205baa: e7 80 00 51  	jalr	1296(ra)
ffffffc080205bae: 90 64	ld	a2, 8(s1)
ffffffc080205bb0: 63 18 c5 00  	bne	a0, a2, 0xffffffc080205bc0 <.Lpcrel_hi338+0x26>
ffffffc080205bb4: 97 00 00 00  	auipc	ra, 0
ffffffc080205bb8: e7 80 e0 4f  	jalr	1278(ra)
ffffffc080205bbc: 88 6c	ld	a0, 24(s1)
ffffffc080205bbe: 8c 68	ld	a1, 16(s1)
ffffffc080205bc0: 0e 05	slli	a0, a0, 3
ffffffc080205bc2: 2e 95	add	a0, a0, a1
ffffffc080205bc4: 23 30 25 01  	sd	s2, 0(a0)
ffffffc080205bc8: 88 6c	ld	a0, 24(s1)
ffffffc080205bca: 05 05	addi	a0, a0, 1
ffffffc080205bcc: 88 ec	sd	a0, 24(s1)
ffffffc080205bce: 0f 00 10 03  	fence	rw, w
ffffffc080205bd2: 23 80 04 00  	sb	zero, 0(s1)
ffffffc080205bd6: ea 60	ld	ra, 152(sp)
ffffffc080205bd8: 4a 64	ld	s0, 144(sp)
ffffffc080205bda: aa 64	ld	s1, 136(sp)
ffffffc080205bdc: 0a 69	ld	s2, 128(sp)
ffffffc080205bde: 0d 61	addi	sp, sp, 160
ffffffc080205be0: 82 80	ret
ffffffc080205be2: 13 05 04 f6  	addi	a0, s0, -160
ffffffc080205be6: 23 3c a4 f8  	sd	a0, -104(s0)

ffffffc080205bea <.Lpcrel_hi325>:
ffffffc080205bea: 17 d5 ff ff  	auipc	a0, 1048573
ffffffc080205bee: 13 05 c5 94  	addi	a0, a0, -1716
ffffffc080205bf2: 23 30 a4 fa  	sd	a0, -96(s0)
ffffffc080205bf6: 09 45	li	a0, 2
ffffffc080205bf8: 23 34 a4 fa  	sd	a0, -88(s0)
ffffffc080205bfc: 23 3c a4 fa  	sd	a0, -72(s0)
ffffffc080205c00: 23 34 04 fc  	sd	zero, -56(s0)
ffffffc080205c04: 85 45	li	a1, 1
ffffffc080205c06: 13 96 25 02  	slli	a2, a1, 34
ffffffc080205c0a: 13 06 06 02  	addi	a2, a2, 32
ffffffc080205c0e: 23 38 c4 fc  	sd	a2, -48(s0)
ffffffc080205c12: 0d 46	li	a2, 3
ffffffc080205c14: 23 0c c4 fc  	sb	a2, -40(s0)

ffffffc080205c18 <.Lpcrel_hi326>:
ffffffc080205c18: 17 56 00 00  	auipc	a2, 5
ffffffc080205c1c: 13 06 06 a0  	addi	a2, a2, -1536
ffffffc080205c20: 23 34 c4 f6  	sd	a2, -152(s0)
ffffffc080205c24: 23 38 a4 f6  	sd	a0, -144(s0)
ffffffc080205c28: 13 05 84 fa  	addi	a0, s0, -88
ffffffc080205c2c: 23 34 a4 f8  	sd	a0, -120(s0)
ffffffc080205c30: 23 38 b4 f8  	sd	a1, -112(s0)
ffffffc080205c34: 13 05 84 f9  	addi	a0, s0, -104
ffffffc080205c38: 23 3c a4 f6  	sd	a0, -136(s0)
ffffffc080205c3c: 23 30 b4 f8  	sd	a1, -128(s0)

ffffffc080205c40 <.Lpcrel_hi327>:
ffffffc080205c40: 17 55 00 00  	auipc	a0, 5
ffffffc080205c44: 93 05 05 a6  	addi	a1, a0, -1440
ffffffc080205c48: 13 05 84 f6  	addi	a0, s0, -152
ffffffc080205c4c: 97 d0 ff ff  	auipc	ra, 1048573
ffffffc080205c50: e7 80 a0 46  	jalr	1130(ra)

ffffffc080205c54 <.Lpcrel_hi328>:
ffffffc080205c54: 17 55 00 00  	auipc	a0, 5
ffffffc080205c58: 13 05 c5 96  	addi	a0, a0, -1684
ffffffc080205c5c: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc080205c60: e7 80 00 e3  	jalr	-464(ra)
ffffffc080205c64: 13 05 04 f6  	addi	a0, s0, -160
ffffffc080205c68: 23 3c a4 f8  	sd	a0, -104(s0)

ffffffc080205c6c <.Lpcrel_hi329>:
ffffffc080205c6c: 17 d5 ff ff  	auipc	a0, 1048573
ffffffc080205c70: 13 05 a5 8c  	addi	a0, a0, -1846
ffffffc080205c74: 23 30 a4 fa  	sd	a0, -96(s0)
ffffffc080205c78: 09 45	li	a0, 2
ffffffc080205c7a: 23 34 a4 fa  	sd	a0, -88(s0)
ffffffc080205c7e: 23 3c a4 fa  	sd	a0, -72(s0)
ffffffc080205c82: 23 34 04 fc  	sd	zero, -56(s0)
ffffffc080205c86: 85 45	li	a1, 1
ffffffc080205c88: 13 96 25 02  	slli	a2, a1, 34
ffffffc080205c8c: 13 06 06 02  	addi	a2, a2, 32
ffffffc080205c90: 23 38 c4 fc  	sd	a2, -48(s0)
ffffffc080205c94: 0d 46	li	a2, 3
ffffffc080205c96: 23 0c c4 fc  	sb	a2, -40(s0)

ffffffc080205c9a <.Lpcrel_hi330>:
ffffffc080205c9a: 17 56 00 00  	auipc	a2, 5
ffffffc080205c9e: 13 06 e6 97  	addi	a2, a2, -1666
ffffffc080205ca2: 23 34 c4 f6  	sd	a2, -152(s0)
ffffffc080205ca6: 23 38 a4 f6  	sd	a0, -144(s0)
ffffffc080205caa: 13 05 84 fa  	addi	a0, s0, -88
ffffffc080205cae: 23 34 a4 f8  	sd	a0, -120(s0)
ffffffc080205cb2: 23 38 b4 f8  	sd	a1, -112(s0)
ffffffc080205cb6: 13 05 84 f9  	addi	a0, s0, -104
ffffffc080205cba: 23 3c a4 f6  	sd	a0, -136(s0)
ffffffc080205cbe: 23 30 b4 f8  	sd	a1, -128(s0)

ffffffc080205cc2 <.Lpcrel_hi331>:
ffffffc080205cc2: 17 55 00 00  	auipc	a0, 5
ffffffc080205cc6: 93 05 65 97  	addi	a1, a0, -1674
ffffffc080205cca: 13 05 84 f6  	addi	a0, s0, -152
ffffffc080205cce: 97 d0 ff ff  	auipc	ra, 1048573
ffffffc080205cd2: e7 80 80 3e  	jalr	1000(ra)

ffffffc080205cd6 <.Lpcrel_hi332>:
ffffffc080205cd6: 17 55 00 00  	auipc	a0, 5
ffffffc080205cda: 13 05 25 cb  	addi	a0, a0, -846
ffffffc080205cde: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc080205ce2: e7 80 e0 da  	jalr	-594(ra)

ffffffc080205ce6 <.Lpcrel_hi333>:
ffffffc080205ce6: 17 45 00 00  	auipc	a0, 4
ffffffc080205cea: 13 05 25 5c  	addi	a0, a0, 1474

ffffffc080205cee <.Lpcrel_hi334>:
ffffffc080205cee: 97 45 00 00  	auipc	a1, 4
ffffffc080205cf2: 13 86 25 5e  	addi	a2, a1, 1506
ffffffc080205cf6: 93 05 10 02  	li	a1, 33
ffffffc080205cfa: 97 d0 ff ff  	auipc	ra, 1048573
ffffffc080205cfe: e7 80 60 3f  	jalr	1014(ra)

ffffffc080205d02 <kmem::frame_allocator::alloc_frame::h436e3b876745409e>:
ffffffc080205d02: 79 71	addi	sp, sp, -48
ffffffc080205d04: 06 f4	sd	ra, 40(sp)
ffffffc080205d06: 22 f0	sd	s0, 32(sp)
ffffffc080205d08: 26 ec	sd	s1, 24(sp)
ffffffc080205d0a: 4a e8	sd	s2, 16(sp)
ffffffc080205d0c: 4e e4	sd	s3, 8(sp)
ffffffc080205d0e: 52 e0	sd	s4, 0(sp)
ffffffc080205d10: 00 18	addi	s0, sp, 48
ffffffc080205d12: 89 45	li	a1, 2
ffffffc080205d14: 73 b0 05 10  	csrc	sstatus, a1
ffffffc080205d18: f3 25 00 10  	csrr	a1, sstatus
ffffffc080205d1c: 89 89	andi	a1, a1, 2
ffffffc080205d1e: 2a 89	mv	s2, a0
ffffffc080205d20: 81 c5	beqz	a1, 0xffffffc080205d28 <.Lpcrel_hi339>
ffffffc080205d22: 09 45	li	a0, 2
ffffffc080205d24: 73 20 05 10  	csrs	sstatus, a0

ffffffc080205d28 <.Lpcrel_hi339>:
ffffffc080205d28: 17 75 00 00  	auipc	a0, 7
ffffffc080205d2c: 93 04 85 2e  	addi	s1, a0, 744
ffffffc080205d30: 13 fa c4 ff  	andi	s4, s1, -4
ffffffc080205d34: 05 45	li	a0, 1
ffffffc080205d36: af 25 aa 44  	amoor.w.aq	a1, a0, (s4)
ffffffc080205d3a: 93 f5 f5 0f  	andi	a1, a1, 255
ffffffc080205d3e: 81 e5	bnez	a1, 0xffffffc080205d46 <.Lpcrel_hi339+0x1e>
ffffffc080205d40: 39 a0	j	0xffffffc080205d4e <.Lpcrel_hi339+0x26>
ffffffc080205d42: 0f 00 00 01  	fence	w, 0
ffffffc080205d46: 83 85 04 00  	lb	a1, 0(s1)
ffffffc080205d4a: e5 fd	bnez	a1, 0xffffffc080205d42 <.Lpcrel_hi339+0x1a>
ffffffc080205d4c: ed b7	j	0xffffffc080205d36 <.Lpcrel_hi339+0xe>
ffffffc080205d4e: 88 6c	ld	a0, 24(s1)
ffffffc080205d50: 6d cd	beqz	a0, 0xffffffc080205e4a <.Lpcrel_hi339+0x122>
ffffffc080205d52: 8c 68	ld	a1, 16(s1)
ffffffc080205d54: 7d 15	addi	a0, a0, -1
ffffffc080205d56: 88 ec	sd	a0, 24(s1)
ffffffc080205d58: 0e 05	slli	a0, a0, 3
ffffffc080205d5a: 2e 95	add	a0, a0, a1
ffffffc080205d5c: 83 39 05 00  	ld	s3, 0(a0)
ffffffc080205d60: 4e 85	mv	a0, s3
ffffffc080205d62: 97 10 00 00  	auipc	ra, 1
ffffffc080205d66: e7 80 e0 85  	jalr	-1954(ra)
ffffffc080205d6a: 13 d5 c9 42  	srai	a0, s3, 44
ffffffc080205d6e: 05 05	addi	a0, a0, 1
ffffffc080205d70: 89 45	li	a1, 2
ffffffc080205d72: 63 77 b5 10  	bgeu	a0, a1, 0xffffffc080205e80 <.Lpcrel_hi340>
ffffffc080205d76: 0f 00 10 03  	fence	rw, w
ffffffc080205d7a: 23 80 04 00  	sb	zero, 0(s1)
ffffffc080205d7e: 13 95 c9 00  	slli	a0, s3, 12
ffffffc080205d82: fd 55	li	a1, -1
ffffffc080205d84: 9a 15	slli	a1, a1, 38
ffffffc080205d86: 2e 95	add	a0, a0, a1
ffffffc080205d88: 05 66	lui	a2, 1
ffffffc080205d8a: 81 45	li	a1, 0
ffffffc080205d8c: 97 30 00 00  	auipc	ra, 3
ffffffc080205d90: e7 80 00 86  	jalr	-1952(ra)
ffffffc080205d94: 09 45	li	a0, 2
ffffffc080205d96: 73 30 05 10  	csrc	sstatus, a0
ffffffc080205d9a: 73 25 00 10  	csrr	a0, sstatus
ffffffc080205d9e: 09 89	andi	a0, a0, 2
ffffffc080205da0: 01 c5	beqz	a0, 0xffffffc080205da8 <.Lpcrel_hi339+0x80>
ffffffc080205da2: 09 45	li	a0, 2
ffffffc080205da4: 73 20 05 10  	csrs	sstatus, a0
ffffffc080205da8: 05 45	li	a0, 1
ffffffc080205daa: af 25 aa 44  	amoor.w.aq	a1, a0, (s4)
ffffffc080205dae: 93 f5 f5 0f  	andi	a1, a1, 255
ffffffc080205db2: 91 c9	beqz	a1, 0xffffffc080205dc6 <.Lpcrel_hi339+0x9e>
ffffffc080205db4: 83 85 04 00  	lb	a1, 0(s1)
ffffffc080205db8: ed d9	beqz	a1, 0xffffffc080205daa <.Lpcrel_hi339+0x82>
ffffffc080205dba: 0f 00 00 01  	fence	w, 0
ffffffc080205dbe: 83 85 04 00  	lb	a1, 0(s1)
ffffffc080205dc2: e5 fd	bnez	a1, 0xffffffc080205dba <.Lpcrel_hi339+0x92>
ffffffc080205dc4: dd b7	j	0xffffffc080205daa <.Lpcrel_hi339+0x82>
ffffffc080205dc6: 83 b2 84 03  	ld	t0, 56(s1)
ffffffc080205dca: 63 89 02 0c  	beqz	t0, 0xffffffc080205e9c <.Lpcrel_hi342>
ffffffc080205dce: 03 b8 04 04  	ld	a6, 64(s1)
ffffffc080205dd2: 05 46	li	a2, 1
ffffffc080205dd4: 83 d8 22 06  	lhu	a7, 98(t0)
ffffffc080205dd8: 13 85 82 00  	addi	a0, t0, 8
ffffffc080205ddc: 93 97 38 00  	slli	a5, a7, 3
ffffffc080205de0: fd 56	li	a3, -1
ffffffc080205de2: 85 c7	beqz	a5, 0xffffffc080205e0a <.Lpcrel_hi339+0xe2>
ffffffc080205de4: 18 61	ld	a4, 0(a0)
ffffffc080205de6: 21 05	addi	a0, a0, 8
ffffffc080205de8: b3 b5 e9 00  	sltu	a1, s3, a4
ffffffc080205dec: 33 47 37 01  	xor	a4, a4, s3
ffffffc080205df0: 33 37 e0 00  	snez	a4, a4
ffffffc080205df4: b3 05 b0 40  	neg	a1, a1
ffffffc080205df8: 4d 8f	or	a4, a4, a1
ffffffc080205dfa: 85 06	addi	a3, a3, 1
ffffffc080205dfc: e1 17	addi	a5, a5, -8
ffffffc080205dfe: e3 02 c7 fe  	beq	a4, a2, 0xffffffc080205de2 <.Lpcrel_hi339+0xba>
ffffffc080205e02: 13 75 f7 0f  	andi	a0, a4, 255
ffffffc080205e06: 19 c9	beqz	a0, 0xffffffc080205e1c <.Lpcrel_hi339+0xf4>
ffffffc080205e08: 11 a0	j	0xffffffc080205e0c <.Lpcrel_hi339+0xe4>
ffffffc080205e0a: c6 86	mv	a3, a7
ffffffc080205e0c: 63 08 08 08  	beqz	a6, 0xffffffc080205e9c <.Lpcrel_hi342>
ffffffc080205e10: 8e 06	slli	a3, a3, 3
ffffffc080205e12: 96 96	add	a3, a3, t0
ffffffc080205e14: 83 b2 06 07  	ld	t0, 112(a3)
ffffffc080205e18: 7d 18	addi	a6, a6, -1
ffffffc080205e1a: 6d bf	j	0xffffffc080205dd4 <.Lpcrel_hi339+0xac>
ffffffc080205e1c: 96 96	add	a3, a3, t0
ffffffc080205e1e: 03 c5 46 06  	lbu	a0, 100(a3)
ffffffc080205e22: 05 25	addiw	a0, a0, 1
ffffffc080205e24: 23 82 a6 06  	sb	a0, 100(a3)
ffffffc080205e28: 0f 00 10 03  	fence	rw, w
ffffffc080205e2c: 23 80 04 00  	sb	zero, 0(s1)
ffffffc080205e30: 23 34 39 01  	sd	s3, 8(s2)
ffffffc080205e34: 05 45	li	a0, 1
ffffffc080205e36: 23 30 a9 00  	sd	a0, 0(s2)
ffffffc080205e3a: a2 70	ld	ra, 40(sp)
ffffffc080205e3c: 02 74	ld	s0, 32(sp)
ffffffc080205e3e: e2 64	ld	s1, 24(sp)
ffffffc080205e40: 42 69	ld	s2, 16(sp)
ffffffc080205e42: a2 69	ld	s3, 8(sp)
ffffffc080205e44: 02 6a	ld	s4, 0(sp)
ffffffc080205e46: 45 61	addi	sp, sp, 48
ffffffc080205e48: 82 80	ret
ffffffc080205e4a: 88 78	ld	a0, 48(s1)
ffffffc080205e4c: 8c 74	ld	a1, 40(s1)
ffffffc080205e4e: 63 19 b5 00  	bne	a0, a1, 0xffffffc080205e60 <.Lpcrel_hi339+0x138>
ffffffc080205e52: 23 30 09 00  	sd	zero, 0(s2)
ffffffc080205e56: 0f 00 10 03  	fence	rw, w
ffffffc080205e5a: 23 80 04 00  	sb	zero, 0(s1)
ffffffc080205e5e: f1 bf	j	0xffffffc080205e3a <.Lpcrel_hi339+0x112>
ffffffc080205e60: 93 05 15 00  	addi	a1, a0, 1
ffffffc080205e64: 8c f8	sd	a1, 48(s1)
ffffffc080205e66: 97 00 00 00  	auipc	ra, 0
ffffffc080205e6a: e7 80 a0 75  	jalr	1882(ra)
ffffffc080205e6e: 83 b9 04 03  	ld	s3, 48(s1)
ffffffc080205e72: fd 19	addi	s3, s3, -1
ffffffc080205e74: 13 d5 c9 42  	srai	a0, s3, 44
ffffffc080205e78: 05 05	addi	a0, a0, 1
ffffffc080205e7a: 89 45	li	a1, 2
ffffffc080205e7c: e3 6d b5 ee  	bltu	a0, a1, 0xffffffc080205d76 <.Lpcrel_hi339+0x4e>

ffffffc080205e80 <.Lpcrel_hi340>:
ffffffc080205e80: 17 55 00 00  	auipc	a0, 5
ffffffc080205e84: 13 05 35 9f  	addi	a0, a0, -1549

ffffffc080205e88 <.Lpcrel_hi341>:
ffffffc080205e88: 97 55 00 00  	auipc	a1, 5
ffffffc080205e8c: 13 86 85 a1  	addi	a2, a1, -1512
ffffffc080205e90: 93 05 70 02  	li	a1, 39
ffffffc080205e94: 97 d0 ff ff  	auipc	ra, 1048573
ffffffc080205e98: e7 80 c0 25  	jalr	604(ra)

ffffffc080205e9c <.Lpcrel_hi342>:
ffffffc080205e9c: 17 55 00 00  	auipc	a0, 5
ffffffc080205ea0: 13 05 c5 81  	addi	a0, a0, -2020
ffffffc080205ea4: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc080205ea8: e7 80 80 be  	jalr	-1048(ra)

ffffffc080205eac <kmem::page_table::PageTable::find_pte_create::h20a6f73c38c9e01f>:
ffffffc080205eac: 5d 71	addi	sp, sp, -80
ffffffc080205eae: 86 e4	sd	ra, 72(sp)
ffffffc080205eb0: a2 e0	sd	s0, 64(sp)
ffffffc080205eb2: 26 fc	sd	s1, 56(sp)
ffffffc080205eb4: 4a f8	sd	s2, 48(sp)
ffffffc080205eb6: 4e f4	sd	s3, 40(sp)
ffffffc080205eb8: 52 f0	sd	s4, 32(sp)
ffffffc080205eba: 56 ec	sd	s5, 24(sp)
ffffffc080205ebc: 5a e8	sd	s6, 16(sp)
ffffffc080205ebe: 80 08	addi	s0, sp, 80
ffffffc080205ec0: aa 84	mv	s1, a0
ffffffc080205ec2: 08 6d	ld	a0, 24(a0)
ffffffc080205ec4: 2e 89	mv	s2, a1
ffffffc080205ec6: fd 59	li	s3, -1
ffffffc080205ec8: 9a 19	slli	s3, s3, 38
ffffffc080205eca: 32 05	slli	a0, a0, 12
ffffffc080205ecc: bd 81	srli	a1, a1, 15
ffffffc080205ece: 05 66	lui	a2, 1
ffffffc080205ed0: 61 36	addiw	a2, a2, -8
ffffffc080205ed2: f1 8d	and	a1, a1, a2
ffffffc080205ed4: 4d 8d	or	a0, a0, a1
ffffffc080205ed6: 33 0a 35 01  	add	s4, a0, s3
ffffffc080205eda: 03 35 0a 00  	ld	a0, 0(s4)
ffffffc080205ede: 93 75 05 20  	andi	a1, a0, 512
ffffffc080205ee2: fd e1	bnez	a1, 0xffffffc080205fc8 <.Lpcrel_hi343>
ffffffc080205ee4: 93 75 15 00  	andi	a1, a0, 1
ffffffc080205ee8: a9 e5	bnez	a1, 0xffffffc080205f32 <kmem::page_table::PageTable::find_pte_create::h20a6f73c38c9e01f+0x86>
ffffffc080205eea: 13 05 04 fb  	addi	a0, s0, -80
ffffffc080205eee: 97 00 00 00  	auipc	ra, 0
ffffffc080205ef2: e7 80 40 e1  	jalr	-492(ra)
ffffffc080205ef6: 03 35 04 fb  	ld	a0, -80(s0)
ffffffc080205efa: 79 cd	beqz	a0, 0xffffffc080205fd8 <.Lpcrel_hi344>
ffffffc080205efc: 83 3a 84 fb  	ld	s5, -72(s0)
ffffffc080205f00: 13 95 aa 00  	slli	a0, s5, 10
ffffffc080205f04: 05 05	addi	a0, a0, 1
ffffffc080205f06: 23 30 aa 00  	sd	a0, 0(s4)
ffffffc080205f0a: 8c 68	ld	a1, 16(s1)
ffffffc080205f0c: 88 60	ld	a0, 0(s1)
ffffffc080205f0e: 63 98 a5 00  	bne	a1, a0, 0xffffffc080205f1e <kmem::page_table::PageTable::find_pte_create::h20a6f73c38c9e01f+0x72>
ffffffc080205f12: 26 85	mv	a0, s1
ffffffc080205f14: 97 00 00 00  	auipc	ra, 0
ffffffc080205f18: e7 80 c0 2f  	jalr	764(ra)
ffffffc080205f1c: 8c 68	ld	a1, 16(s1)
ffffffc080205f1e: 88 64	ld	a0, 8(s1)
ffffffc080205f20: 13 96 35 00  	slli	a2, a1, 3
ffffffc080205f24: 32 95	add	a0, a0, a2
ffffffc080205f26: 23 30 55 01  	sd	s5, 0(a0)
ffffffc080205f2a: 85 05	addi	a1, a1, 1
ffffffc080205f2c: 8c e8	sd	a1, 16(s1)
ffffffc080205f2e: 03 35 0a 00  	ld	a0, 0(s4)
ffffffc080205f32: 93 15 e9 02  	slli	a1, s2, 46
ffffffc080205f36: dd 91	srli	a1, a1, 55
ffffffc080205f38: 37 06 f0 ff  	lui	a2, 1048320
ffffffc080205f3c: 13 5a 86 00  	srli	s4, a2, 8
ffffffc080205f40: 0a 05	slli	a0, a0, 2
ffffffc080205f42: b3 7a 45 01  	and	s5, a0, s4
ffffffc080205f46: 8e 05	slli	a1, a1, 3
ffffffc080205f48: ce 95	add	a1, a1, s3
ffffffc080205f4a: ae 9a	add	s5, s5, a1
ffffffc080205f4c: 03 b5 0a 00  	ld	a0, 0(s5)
ffffffc080205f50: 93 75 05 20  	andi	a1, a0, 512
ffffffc080205f54: b5 e9	bnez	a1, 0xffffffc080205fc8 <.Lpcrel_hi343>
ffffffc080205f56: 93 75 15 00  	andi	a1, a0, 1
ffffffc080205f5a: a9 e5	bnez	a1, 0xffffffc080205fa4 <kmem::page_table::PageTable::find_pte_create::h20a6f73c38c9e01f+0xf8>
ffffffc080205f5c: 13 05 04 fb  	addi	a0, s0, -80
ffffffc080205f60: 97 00 00 00  	auipc	ra, 0
ffffffc080205f64: e7 80 20 da  	jalr	-606(ra)
ffffffc080205f68: 03 35 04 fb  	ld	a0, -80(s0)
ffffffc080205f6c: 35 c5	beqz	a0, 0xffffffc080205fd8 <.Lpcrel_hi344>
ffffffc080205f6e: 03 3b 84 fb  	ld	s6, -72(s0)
ffffffc080205f72: 13 15 ab 00  	slli	a0, s6, 10
ffffffc080205f76: 05 05	addi	a0, a0, 1
ffffffc080205f78: 23 b0 aa 00  	sd	a0, 0(s5)
ffffffc080205f7c: 8c 68	ld	a1, 16(s1)
ffffffc080205f7e: 88 60	ld	a0, 0(s1)
ffffffc080205f80: 63 98 a5 00  	bne	a1, a0, 0xffffffc080205f90 <kmem::page_table::PageTable::find_pte_create::h20a6f73c38c9e01f+0xe4>
ffffffc080205f84: 26 85	mv	a0, s1
ffffffc080205f86: 97 00 00 00  	auipc	ra, 0
ffffffc080205f8a: e7 80 a0 28  	jalr	650(ra)
ffffffc080205f8e: 8c 68	ld	a1, 16(s1)
ffffffc080205f90: 88 64	ld	a0, 8(s1)
ffffffc080205f92: 13 96 35 00  	slli	a2, a1, 3
ffffffc080205f96: 32 95	add	a0, a0, a2
ffffffc080205f98: 23 30 65 01  	sd	s6, 0(a0)
ffffffc080205f9c: 85 05	addi	a1, a1, 1
ffffffc080205f9e: 8c e8	sd	a1, 16(s1)
ffffffc080205fa0: 03 b5 0a 00  	ld	a0, 0(s5)
ffffffc080205fa4: 93 75 f9 1f  	andi	a1, s2, 511
ffffffc080205fa8: 0a 05	slli	a0, a0, 2
ffffffc080205faa: 33 75 45 01  	and	a0, a0, s4
ffffffc080205fae: 8e 05	slli	a1, a1, 3
ffffffc080205fb0: ce 95	add	a1, a1, s3
ffffffc080205fb2: 2e 95	add	a0, a0, a1
ffffffc080205fb4: a6 60	ld	ra, 72(sp)
ffffffc080205fb6: 06 64	ld	s0, 64(sp)
ffffffc080205fb8: e2 74	ld	s1, 56(sp)
ffffffc080205fba: 42 79	ld	s2, 48(sp)
ffffffc080205fbc: a2 79	ld	s3, 40(sp)
ffffffc080205fbe: 02 7a	ld	s4, 32(sp)
ffffffc080205fc0: e2 6a	ld	s5, 24(sp)
ffffffc080205fc2: 42 6b	ld	s6, 16(sp)
ffffffc080205fc4: 61 61	addi	sp, sp, 80
ffffffc080205fc6: 82 80	ret

ffffffc080205fc8 <.Lpcrel_hi343>:
ffffffc080205fc8: 17 55 00 00  	auipc	a0, 5
ffffffc080205fcc: 13 05 05 83  	addi	a0, a0, -2000
ffffffc080205fd0: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc080205fd4: e7 80 c0 ab  	jalr	-1348(ra)

ffffffc080205fd8 <.Lpcrel_hi344>:
ffffffc080205fd8: 17 45 00 00  	auipc	a0, 4
ffffffc080205fdc: 13 05 85 79  	addi	a0, a0, 1944
ffffffc080205fe0: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc080205fe4: e7 80 c0 aa  	jalr	-1364(ra)

ffffffc080205fe8 <_$LT$kmem..address..VirtPageNum$u20$as$u20$core..fmt..Debug$GT$::fmt::h6378f1a82f70061e>:
ffffffc080205fe8: 01 11	addi	sp, sp, -32
ffffffc080205fea: 06 ec	sd	ra, 24(sp)
ffffffc080205fec: 22 e8	sd	s0, 16(sp)
ffffffc080205fee: 00 10	addi	s0, sp, 32
ffffffc080205ff0: ae 87	mv	a5, a1
ffffffc080205ff2: 23 34 a4 fe  	sd	a0, -24(s0)

ffffffc080205ff6 <.Lpcrel_hi345>:
ffffffc080205ff6: 17 55 00 00  	auipc	a0, 5
ffffffc080205ffa: 93 05 25 87  	addi	a1, a0, -1934

ffffffc080205ffe <.Lpcrel_hi346>:
ffffffc080205ffe: 17 e5 ff ff  	auipc	a0, 1048574
ffffffc080206002: 13 07 65 f0  	addi	a4, a0, -250
ffffffc080206006: 2d 46	li	a2, 11
ffffffc080206008: 93 06 84 fe  	addi	a3, s0, -24
ffffffc08020600c: 3e 85	mv	a0, a5
ffffffc08020600e: 97 d0 ff ff  	auipc	ra, 1048573
ffffffc080206012: e7 80 20 d9  	jalr	-622(ra)
ffffffc080206016: e2 60	ld	ra, 24(sp)
ffffffc080206018: 42 64	ld	s0, 16(sp)
ffffffc08020601a: 05 61	addi	sp, sp, 32
ffffffc08020601c: 82 80	ret

ffffffc08020601e <kmem::page_table::PageTable::translate::h0628578aaacc4e40>:
ffffffc08020601e: fd 56	li	a3, -1
ffffffc080206020: 9a 16	slli	a3, a3, 38
ffffffc080206022: b2 05	slli	a1, a1, 12
ffffffc080206024: 13 57 f6 00  	srli	a4, a2, 15
ffffffc080206028: 85 67	lui	a5, 1
ffffffc08020602a: e1 37	addiw	a5, a5, -8
ffffffc08020602c: 7d 8f	and	a4, a4, a5
ffffffc08020602e: d9 8d	or	a1, a1, a4
ffffffc080206030: b6 95	add	a1, a1, a3
ffffffc080206032: 98 61	ld	a4, 0(a1)
ffffffc080206034: 93 75 07 20  	andi	a1, a4, 512
ffffffc080206038: ad e1	bnez	a1, 0xffffffc08020609a <kmem::page_table::PageTable::translate::h0628578aaacc4e40+0x7c>
ffffffc08020603a: 93 75 17 00  	andi	a1, a4, 1
ffffffc08020603e: 99 e1	bnez	a1, 0xffffffc080206044 <kmem::page_table::PageTable::translate::h0628578aaacc4e40+0x26>
ffffffc080206040: 0c e1	sd	a1, 0(a0)
ffffffc080206042: 82 80	ret
ffffffc080206044: 93 15 e6 02  	slli	a1, a2, 46
ffffffc080206048: 93 d7 75 03  	srli	a5, a1, 55
ffffffc08020604c: b7 05 f0 ff  	lui	a1, 1048320
ffffffc080206050: a1 81	srli	a1, a1, 8
ffffffc080206052: 0a 07	slli	a4, a4, 2
ffffffc080206054: 6d 8f	and	a4, a4, a1
ffffffc080206056: 8e 07	slli	a5, a5, 3
ffffffc080206058: b6 97	add	a5, a5, a3
ffffffc08020605a: 3e 97	add	a4, a4, a5
ffffffc08020605c: 18 63	ld	a4, 0(a4)
ffffffc08020605e: 93 77 07 20  	andi	a5, a4, 512
ffffffc080206062: 85 ef	bnez	a5, 0xffffffc08020609a <kmem::page_table::PageTable::translate::h0628578aaacc4e40+0x7c>
ffffffc080206064: 93 77 17 00  	andi	a5, a4, 1
ffffffc080206068: 81 e7	bnez	a5, 0xffffffc080206070 <kmem::page_table::PageTable::translate::h0628578aaacc4e40+0x52>
ffffffc08020606a: 23 30 05 00  	sd	zero, 0(a0)
ffffffc08020606e: 82 80	ret
ffffffc080206070: 13 76 f6 1f  	andi	a2, a2, 511
ffffffc080206074: 0a 07	slli	a4, a4, 2
ffffffc080206076: f9 8d	and	a1, a1, a4
ffffffc080206078: 0e 06	slli	a2, a2, 3
ffffffc08020607a: 36 96	add	a2, a2, a3
ffffffc08020607c: b2 95	add	a1, a1, a2
ffffffc08020607e: 8c 61	ld	a1, 0(a1)
ffffffc080206080: 13 f6 05 20  	andi	a2, a1, 512
ffffffc080206084: 19 ea	bnez	a2, 0xffffffc08020609a <kmem::page_table::PageTable::translate::h0628578aaacc4e40+0x7c>
ffffffc080206086: 13 f6 15 00  	andi	a2, a1, 1
ffffffc08020608a: 01 e6	bnez	a2, 0xffffffc080206092 <kmem::page_table::PageTable::translate::h0628578aaacc4e40+0x74>
ffffffc08020608c: 23 30 05 00  	sd	zero, 0(a0)
ffffffc080206090: 82 80	ret
ffffffc080206092: 0c e5	sd	a1, 8(a0)
ffffffc080206094: 85 45	li	a1, 1
ffffffc080206096: 0c e1	sd	a1, 0(a0)
ffffffc080206098: 82 80	ret
ffffffc08020609a: 41 11	addi	sp, sp, -16
ffffffc08020609c: 06 e4	sd	ra, 8(sp)
ffffffc08020609e: 22 e0	sd	s0, 0(sp)
ffffffc0802060a0: 00 08	addi	s0, sp, 16

ffffffc0802060a2 <.Lpcrel_hi347>:
ffffffc0802060a2: 17 45 00 00  	auipc	a0, 4
ffffffc0802060a6: 13 05 65 75  	addi	a0, a0, 1878
ffffffc0802060aa: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc0802060ae: e7 80 20 9e  	jalr	-1566(ra)

ffffffc0802060b2 <alloc::raw_vec::RawVec$LT$T$C$A$GT$::reserve_for_push::h3a283ac90aeee631>:
ffffffc0802060b2: 5d 71	addi	sp, sp, -80
ffffffc0802060b4: 86 e4	sd	ra, 72(sp)
ffffffc0802060b6: a2 e0	sd	s0, 64(sp)
ffffffc0802060b8: 26 fc	sd	s1, 56(sp)
ffffffc0802060ba: 4a f8	sd	s2, 48(sp)
ffffffc0802060bc: 80 08	addi	s0, sp, 80
ffffffc0802060be: 93 05 15 00  	addi	a1, a0, 1
ffffffc0802060c2: a5 c9	beqz	a1, 0xffffffc080206132 <.Lpcrel_hi348+0x6e>

ffffffc0802060c4 <.Lpcrel_hi348>:
ffffffc0802060c4: 17 75 00 00  	auipc	a0, 7
ffffffc0802060c8: 13 09 c5 f4  	addi	s2, a0, -180
ffffffc0802060cc: 03 35 89 00  	ld	a0, 8(s2)
ffffffc0802060d0: 93 14 15 00  	slli	s1, a0, 1
ffffffc0802060d4: 63 e3 95 00  	bltu	a1, s1, 0xffffffc0802060da <.Lpcrel_hi348+0x16>
ffffffc0802060d8: ae 84	mv	s1, a1
ffffffc0802060da: 91 45	li	a1, 4
ffffffc0802060dc: 63 e3 95 00  	bltu	a1, s1, 0xffffffc0802060e2 <.Lpcrel_hi348+0x1e>
ffffffc0802060e0: 91 44	li	s1, 4
ffffffc0802060e2: 93 d5 c4 03  	srli	a1, s1, 60
ffffffc0802060e6: 93 b5 15 00  	seqz	a1, a1
ffffffc0802060ea: 13 96 34 00  	slli	a2, s1, 3
ffffffc0802060ee: 8e 05	slli	a1, a1, 3
ffffffc0802060f0: 01 cd	beqz	a0, 0xffffffc080206108 <.Lpcrel_hi348+0x44>
ffffffc0802060f2: 83 36 09 01  	ld	a3, 16(s2)
ffffffc0802060f6: 0e 05	slli	a0, a0, 3
ffffffc0802060f8: 23 34 d4 fc  	sd	a3, -56(s0)
ffffffc0802060fc: a1 46	li	a3, 8
ffffffc0802060fe: 23 38 d4 fc  	sd	a3, -48(s0)
ffffffc080206102: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc080206106: 19 a0	j	0xffffffc08020610c <.Lpcrel_hi348+0x48>
ffffffc080206108: 23 38 04 fc  	sd	zero, -48(s0)
ffffffc08020610c: 13 05 04 fb  	addi	a0, s0, -80
ffffffc080206110: 93 06 84 fc  	addi	a3, s0, -56
ffffffc080206114: 97 00 00 00  	auipc	ra, 0
ffffffc080206118: e7 80 60 04  	jalr	70(ra)
ffffffc08020611c: 83 35 04 fb  	ld	a1, -80(s0)
ffffffc080206120: 03 35 84 fb  	ld	a0, -72(s0)
ffffffc080206124: 99 c9	beqz	a1, 0xffffffc08020613a <.Lpcrel_hi348+0x76>
ffffffc080206126: fd 55	li	a1, -1
ffffffc080206128: fe 15	slli	a1, a1, 63
ffffffc08020612a: 85 05	addi	a1, a1, 1
ffffffc08020612c: 63 0b b5 00  	beq	a0, a1, 0xffffffc080206142 <.Lpcrel_hi348+0x7e>
ffffffc080206130: 19 ed	bnez	a0, 0xffffffc08020614e <.Lpcrel_hi348+0x8a>
ffffffc080206132: 97 c0 ff ff  	auipc	ra, 1048572
ffffffc080206136: e7 80 20 3c  	jalr	962(ra)
ffffffc08020613a: 23 38 a9 00  	sd	a0, 16(s2)
ffffffc08020613e: 23 34 99 00  	sd	s1, 8(s2)
ffffffc080206142: a6 60	ld	ra, 72(sp)
ffffffc080206144: 06 64	ld	s0, 64(sp)
ffffffc080206146: e2 74	ld	s1, 56(sp)
ffffffc080206148: 42 79	ld	s2, 48(sp)
ffffffc08020614a: 61 61	addi	sp, sp, 80
ffffffc08020614c: 82 80	ret
ffffffc08020614e: 83 35 04 fc  	ld	a1, -64(s0)
ffffffc080206152: 97 c0 ff ff  	auipc	ra, 1048572
ffffffc080206156: e7 80 c0 38  	jalr	908(ra)

ffffffc08020615a <alloc::raw_vec::finish_grow::h2dfb9d65301250bd>:
ffffffc08020615a: 39 71	addi	sp, sp, -64
ffffffc08020615c: 06 fc	sd	ra, 56(sp)
ffffffc08020615e: 22 f8	sd	s0, 48(sp)
ffffffc080206160: 26 f4	sd	s1, 40(sp)
ffffffc080206162: 4a f0	sd	s2, 32(sp)
ffffffc080206164: 4e ec	sd	s3, 24(sp)
ffffffc080206166: 52 e8	sd	s4, 16(sp)
ffffffc080206168: 56 e4	sd	s5, 8(sp)
ffffffc08020616a: 5a e0	sd	s6, 0(sp)
ffffffc08020616c: 80 00	addi	s0, sp, 64
ffffffc08020616e: 32 89	mv	s2, a2
ffffffc080206170: aa 84	mv	s1, a0
ffffffc080206172: a1 c1	beqz	a1, 0xffffffc0802061b2 <alloc::raw_vec::finish_grow::h2dfb9d65301250bd+0x58>
ffffffc080206174: ae 89	mv	s3, a1
ffffffc080206176: 88 66	ld	a0, 8(a3)
ffffffc080206178: 21 c1	beqz	a0, 0xffffffc0802061b8 <alloc::raw_vec::finish_grow::h2dfb9d65301250bd+0x5e>
ffffffc08020617a: 83 ba 06 01  	ld	s5, 16(a3)
ffffffc08020617e: 63 84 0a 04  	beqz	s5, 0xffffffc0802061c6 <.Lpcrel_hi350+0xa>
ffffffc080206182: 03 bb 06 00  	ld	s6, 0(a3)
ffffffc080206186: 4e 85	mv	a0, s3
ffffffc080206188: ca 85	mv	a1, s2
ffffffc08020618a: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc08020618e: e7 80 40 97  	jalr	-1676(ra)
ffffffc080206192: 39 cd	beqz	a0, 0xffffffc0802061f0 <.Lpcrel_hi349+0x26>
ffffffc080206194: 2a 8a	mv	s4, a0
ffffffc080206196: da 85	mv	a1, s6
ffffffc080206198: 56 86	mv	a2, s5
ffffffc08020619a: 97 20 00 00  	auipc	ra, 2
ffffffc08020619e: e7 80 c0 21  	jalr	540(ra)
ffffffc0802061a2: 5a 85	mv	a0, s6
ffffffc0802061a4: ce 85	mv	a1, s3
ffffffc0802061a6: 56 86	mv	a2, s5
ffffffc0802061a8: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc0802061ac: e7 80 80 b5  	jalr	-1192(ra)
ffffffc0802061b0: 0d a8	j	0xffffffc0802061e2 <.Lpcrel_hi349+0x18>
ffffffc0802061b2: 23 b4 04 00  	sd	zero, 8(s1)
ffffffc0802061b6: 3d a8	j	0xffffffc0802061f4 <.Lpcrel_hi349+0x2a>
ffffffc0802061b8: 63 09 09 02  	beqz	s2, 0xffffffc0802061ea <.Lpcrel_hi349+0x20>

ffffffc0802061bc <.Lpcrel_hi350>:
ffffffc0802061bc: 17 85 02 02  	auipc	a0, 8232
ffffffc0802061c0: 03 45 45 f7  	lbu	a0, -140(a0)
ffffffc0802061c4: 39 a0	j	0xffffffc0802061d2 <.Lpcrel_hi349+0x8>
ffffffc0802061c6: 63 02 09 02  	beqz	s2, 0xffffffc0802061ea <.Lpcrel_hi349+0x20>

ffffffc0802061ca <.Lpcrel_hi349>:
ffffffc0802061ca: 17 85 02 02  	auipc	a0, 8232
ffffffc0802061ce: 03 45 65 f6  	lbu	a0, -154(a0)
ffffffc0802061d2: 4e 85	mv	a0, s3
ffffffc0802061d4: ca 85	mv	a1, s2
ffffffc0802061d6: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc0802061da: e7 80 80 92  	jalr	-1752(ra)
ffffffc0802061de: 2a 8a	mv	s4, a0
ffffffc0802061e0: 01 c9	beqz	a0, 0xffffffc0802061f0 <.Lpcrel_hi349+0x26>
ffffffc0802061e2: 01 45	li	a0, 0
ffffffc0802061e4: 23 b4 44 01  	sd	s4, 8(s1)
ffffffc0802061e8: 39 a0	j	0xffffffc0802061f6 <.Lpcrel_hi349+0x2c>
ffffffc0802061ea: 4e 8a	mv	s4, s3
ffffffc0802061ec: e3 9b 09 fe  	bnez	s3, 0xffffffc0802061e2 <.Lpcrel_hi349+0x18>
ffffffc0802061f0: 23 b4 34 01  	sd	s3, 8(s1)
ffffffc0802061f4: 05 45	li	a0, 1
ffffffc0802061f6: 23 b8 24 01  	sd	s2, 16(s1)
ffffffc0802061fa: 88 e0	sd	a0, 0(s1)
ffffffc0802061fc: e2 70	ld	ra, 56(sp)
ffffffc0802061fe: 42 74	ld	s0, 48(sp)
ffffffc080206200: a2 74	ld	s1, 40(sp)
ffffffc080206202: 02 79	ld	s2, 32(sp)
ffffffc080206204: e2 69	ld	s3, 24(sp)
ffffffc080206206: 42 6a	ld	s4, 16(sp)
ffffffc080206208: a2 6a	ld	s5, 8(sp)
ffffffc08020620a: 02 6b	ld	s6, 0(sp)
ffffffc08020620c: 21 61	addi	sp, sp, 64
ffffffc08020620e: 82 80	ret

ffffffc080206210 <alloc::raw_vec::RawVec$LT$T$C$A$GT$::reserve_for_push::h71074040e99bba97>:
ffffffc080206210: 5d 71	addi	sp, sp, -80
ffffffc080206212: 86 e4	sd	ra, 72(sp)
ffffffc080206214: a2 e0	sd	s0, 64(sp)
ffffffc080206216: 26 fc	sd	s1, 56(sp)
ffffffc080206218: 4a f8	sd	s2, 48(sp)
ffffffc08020621a: 80 08	addi	s0, sp, 80
ffffffc08020621c: 85 05	addi	a1, a1, 1
ffffffc08020621e: a5 c5	beqz	a1, 0xffffffc080206286 <alloc::raw_vec::RawVec$LT$T$C$A$GT$::reserve_for_push::h71074040e99bba97+0x76>
ffffffc080206220: 2a 89	mv	s2, a0
ffffffc080206222: 08 61	ld	a0, 0(a0)
ffffffc080206224: 93 14 15 00  	slli	s1, a0, 1
ffffffc080206228: 63 e3 95 00  	bltu	a1, s1, 0xffffffc08020622e <alloc::raw_vec::RawVec$LT$T$C$A$GT$::reserve_for_push::h71074040e99bba97+0x1e>
ffffffc08020622c: ae 84	mv	s1, a1
ffffffc08020622e: 91 45	li	a1, 4
ffffffc080206230: 63 e3 95 00  	bltu	a1, s1, 0xffffffc080206236 <alloc::raw_vec::RawVec$LT$T$C$A$GT$::reserve_for_push::h71074040e99bba97+0x26>
ffffffc080206234: 91 44	li	s1, 4
ffffffc080206236: 93 d5 c4 03  	srli	a1, s1, 60
ffffffc08020623a: 93 b5 15 00  	seqz	a1, a1
ffffffc08020623e: 13 96 34 00  	slli	a2, s1, 3
ffffffc080206242: 8e 05	slli	a1, a1, 3
ffffffc080206244: 01 cd	beqz	a0, 0xffffffc08020625c <alloc::raw_vec::RawVec$LT$T$C$A$GT$::reserve_for_push::h71074040e99bba97+0x4c>
ffffffc080206246: 83 36 89 00  	ld	a3, 8(s2)
ffffffc08020624a: 0e 05	slli	a0, a0, 3
ffffffc08020624c: 23 34 d4 fc  	sd	a3, -56(s0)
ffffffc080206250: a1 46	li	a3, 8
ffffffc080206252: 23 38 d4 fc  	sd	a3, -48(s0)
ffffffc080206256: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc08020625a: 19 a0	j	0xffffffc080206260 <alloc::raw_vec::RawVec$LT$T$C$A$GT$::reserve_for_push::h71074040e99bba97+0x50>
ffffffc08020625c: 23 38 04 fc  	sd	zero, -48(s0)
ffffffc080206260: 13 05 04 fb  	addi	a0, s0, -80
ffffffc080206264: 93 06 84 fc  	addi	a3, s0, -56
ffffffc080206268: 97 00 00 00  	auipc	ra, 0
ffffffc08020626c: e7 80 20 ef  	jalr	-270(ra)
ffffffc080206270: 83 35 04 fb  	ld	a1, -80(s0)
ffffffc080206274: 03 35 84 fb  	ld	a0, -72(s0)
ffffffc080206278: 99 c9	beqz	a1, 0xffffffc08020628e <alloc::raw_vec::RawVec$LT$T$C$A$GT$::reserve_for_push::h71074040e99bba97+0x7e>
ffffffc08020627a: fd 55	li	a1, -1
ffffffc08020627c: fe 15	slli	a1, a1, 63
ffffffc08020627e: 85 05	addi	a1, a1, 1
ffffffc080206280: 63 0b b5 00  	beq	a0, a1, 0xffffffc080206296 <alloc::raw_vec::RawVec$LT$T$C$A$GT$::reserve_for_push::h71074040e99bba97+0x86>
ffffffc080206284: 19 ed	bnez	a0, 0xffffffc0802062a2 <alloc::raw_vec::RawVec$LT$T$C$A$GT$::reserve_for_push::h71074040e99bba97+0x92>
ffffffc080206286: 97 c0 ff ff  	auipc	ra, 1048572
ffffffc08020628a: e7 80 e0 26  	jalr	622(ra)
ffffffc08020628e: 23 34 a9 00  	sd	a0, 8(s2)
ffffffc080206292: 23 30 99 00  	sd	s1, 0(s2)
ffffffc080206296: a6 60	ld	ra, 72(sp)
ffffffc080206298: 06 64	ld	s0, 64(sp)
ffffffc08020629a: e2 74	ld	s1, 56(sp)
ffffffc08020629c: 42 79	ld	s2, 48(sp)
ffffffc08020629e: 61 61	addi	sp, sp, 80
ffffffc0802062a0: 82 80	ret
ffffffc0802062a2: 83 35 04 fc  	ld	a1, -64(s0)
ffffffc0802062a6: 97 c0 ff ff  	auipc	ra, 1048572
ffffffc0802062aa: e7 80 80 23  	jalr	568(ra)

ffffffc0802062ae <alloc::raw_vec::RawVec$LT$T$C$A$GT$::reserve_for_push::hb1357cae4d5418d8>:
ffffffc0802062ae: 5d 71	addi	sp, sp, -80
ffffffc0802062b0: 86 e4	sd	ra, 72(sp)
ffffffc0802062b2: a2 e0	sd	s0, 64(sp)
ffffffc0802062b4: 26 fc	sd	s1, 56(sp)
ffffffc0802062b6: 4a f8	sd	s2, 48(sp)
ffffffc0802062b8: 80 08	addi	s0, sp, 80
ffffffc0802062ba: 85 05	addi	a1, a1, 1
ffffffc0802062bc: ad c9	beqz	a1, 0xffffffc08020632e <.Lpcrel_hi351+0x5a>
ffffffc0802062be: 2a 89	mv	s2, a0
ffffffc0802062c0: 08 61	ld	a0, 0(a0)
ffffffc0802062c2: 93 14 15 00  	slli	s1, a0, 1
ffffffc0802062c6: 63 e3 95 00  	bltu	a1, s1, 0xffffffc0802062cc <alloc::raw_vec::RawVec$LT$T$C$A$GT$::reserve_for_push::hb1357cae4d5418d8+0x1e>
ffffffc0802062ca: ae 84	mv	s1, a1
ffffffc0802062cc: 91 45	li	a1, 4
ffffffc0802062ce: 63 e3 95 00  	bltu	a1, s1, 0xffffffc0802062d4 <.Lpcrel_hi351>
ffffffc0802062d2: 91 44	li	s1, 4

ffffffc0802062d4 <.Lpcrel_hi351>:
ffffffc0802062d4: 97 75 00 00  	auipc	a1, 7
ffffffc0802062d8: 83 b5 45 ef  	ld	a1, -268(a1)
ffffffc0802062dc: b3 b5 b4 00  	sltu	a1, s1, a1
ffffffc0802062e0: 93 06 80 04  	li	a3, 72
ffffffc0802062e4: 33 86 d4 02  	mul	a2, s1, a3
ffffffc0802062e8: 8e 05	slli	a1, a1, 3
ffffffc0802062ea: 09 cd	beqz	a0, 0xffffffc080206304 <.Lpcrel_hi351+0x30>
ffffffc0802062ec: 03 37 89 00  	ld	a4, 8(s2)
ffffffc0802062f0: 33 05 d5 02  	mul	a0, a0, a3
ffffffc0802062f4: 23 34 e4 fc  	sd	a4, -56(s0)
ffffffc0802062f8: a1 46	li	a3, 8
ffffffc0802062fa: 23 38 d4 fc  	sd	a3, -48(s0)
ffffffc0802062fe: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc080206302: 19 a0	j	0xffffffc080206308 <.Lpcrel_hi351+0x34>
ffffffc080206304: 23 38 04 fc  	sd	zero, -48(s0)
ffffffc080206308: 13 05 04 fb  	addi	a0, s0, -80
ffffffc08020630c: 93 06 84 fc  	addi	a3, s0, -56
ffffffc080206310: 97 00 00 00  	auipc	ra, 0
ffffffc080206314: e7 80 a0 e4  	jalr	-438(ra)
ffffffc080206318: 83 35 04 fb  	ld	a1, -80(s0)
ffffffc08020631c: 03 35 84 fb  	ld	a0, -72(s0)
ffffffc080206320: 99 c9	beqz	a1, 0xffffffc080206336 <.Lpcrel_hi351+0x62>
ffffffc080206322: fd 55	li	a1, -1
ffffffc080206324: fe 15	slli	a1, a1, 63
ffffffc080206326: 85 05	addi	a1, a1, 1
ffffffc080206328: 63 0b b5 00  	beq	a0, a1, 0xffffffc08020633e <.Lpcrel_hi351+0x6a>
ffffffc08020632c: 19 ed	bnez	a0, 0xffffffc08020634a <.Lpcrel_hi351+0x76>
ffffffc08020632e: 97 c0 ff ff  	auipc	ra, 1048572
ffffffc080206332: e7 80 60 1c  	jalr	454(ra)
ffffffc080206336: 23 34 a9 00  	sd	a0, 8(s2)
ffffffc08020633a: 23 30 99 00  	sd	s1, 0(s2)
ffffffc08020633e: a6 60	ld	ra, 72(sp)
ffffffc080206340: 06 64	ld	s0, 64(sp)
ffffffc080206342: e2 74	ld	s1, 56(sp)
ffffffc080206344: 42 79	ld	s2, 48(sp)
ffffffc080206346: 61 61	addi	sp, sp, 80
ffffffc080206348: 82 80	ret
ffffffc08020634a: 83 35 04 fc  	ld	a1, -64(s0)
ffffffc08020634e: 97 c0 ff ff  	auipc	ra, 1048572
ffffffc080206352: e7 80 00 19  	jalr	400(ra)
ffffffc080206356: 41 11	addi	sp, sp, -16
ffffffc080206358: 06 e4	sd	ra, 8(sp)
ffffffc08020635a: 22 e0	sd	s0, 0(sp)
ffffffc08020635c: 00 08	addi	s0, sp, 16
ffffffc08020635e: 08 61	ld	a0, 0(a0)
ffffffc080206360: 03 45 05 00  	lbu	a0, 0(a0)
ffffffc080206364: 0e 05	slli	a0, a0, 3

ffffffc080206366 <.Lpcrel_hi352>:
ffffffc080206366: 17 56 00 00  	auipc	a2, 5
ffffffc08020636a: 13 06 26 b8  	addi	a2, a2, -1150
ffffffc08020636e: 2a 96	add	a2, a2, a0

ffffffc080206370 <.Lpcrel_hi353>:
ffffffc080206370: 97 56 00 00  	auipc	a3, 5
ffffffc080206374: 93 86 06 b9  	addi	a3, a3, -1136
ffffffc080206378: 36 95	add	a0, a0, a3
ffffffc08020637a: 98 75	ld	a4, 40(a1)
ffffffc08020637c: 10 62	ld	a2, 0(a2)
ffffffc08020637e: 14 61	ld	a3, 0(a0)
ffffffc080206380: 88 71	ld	a0, 32(a1)
ffffffc080206382: 1c 6f	ld	a5, 24(a4)
ffffffc080206384: b6 85	mv	a1, a3
ffffffc080206386: a2 60	ld	ra, 8(sp)
ffffffc080206388: 02 64	ld	s0, 0(sp)
ffffffc08020638a: 41 01	addi	sp, sp, 16
ffffffc08020638c: 82 87	jr	a5

ffffffc08020638e <alloc::sync::Arc$LT$T$C$A$GT$::drop_slow::h6e20b026b2b92d0f>:
ffffffc08020638e: 01 11	addi	sp, sp, -32
ffffffc080206390: 06 ec	sd	ra, 24(sp)
ffffffc080206392: 22 e8	sd	s0, 16(sp)
ffffffc080206394: 26 e4	sd	s1, 8(sp)
ffffffc080206396: 4a e0	sd	s2, 0(sp)
ffffffc080206398: 00 10	addi	s0, sp, 32
ffffffc08020639a: 2a 89	mv	s2, a0
ffffffc08020639c: 08 69	ld	a0, 16(a0)
ffffffc08020639e: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc0802063a2: e7 80 20 49  	jalr	1170(ra)
ffffffc0802063a6: 7d 55	li	a0, -1
ffffffc0802063a8: 63 08 a9 0c  	beq	s2, a0, 0xffffffc080206478 <.Lpcrel_hi354+0xa2>
ffffffc0802063ac: 13 05 89 00  	addi	a0, s2, 8
ffffffc0802063b0: 85 45	li	a1, 1
ffffffc0802063b2: 33 06 b0 40  	neg	a2, a1
ffffffc0802063b6: 2f 35 c5 02  	amoadd.d.rl	a0, a2, (a0)
ffffffc0802063ba: 63 1f b5 0a  	bne	a0, a1, 0xffffffc080206478 <.Lpcrel_hi354+0xa2>
ffffffc0802063be: 0f 00 30 02  	fence	r, rw
ffffffc0802063c2: 09 45	li	a0, 2
ffffffc0802063c4: 73 30 05 10  	csrc	sstatus, a0
ffffffc0802063c8: 73 25 00 10  	csrr	a0, sstatus
ffffffc0802063cc: 09 89	andi	a0, a0, 2
ffffffc0802063ce: 01 c5	beqz	a0, 0xffffffc0802063d6 <.Lpcrel_hi354>
ffffffc0802063d0: 09 45	li	a0, 2
ffffffc0802063d2: 73 20 05 10  	csrs	sstatus, a0

ffffffc0802063d6 <.Lpcrel_hi354>:
ffffffc0802063d6: 17 85 02 02  	auipc	a0, 8232
ffffffc0802063da: 13 05 a5 c2  	addi	a0, a0, -982
ffffffc0802063de: 13 76 c5 ff  	andi	a2, a0, -4
ffffffc0802063e2: 85 45	li	a1, 1
ffffffc0802063e4: af 26 b6 44  	amoor.w.aq	a3, a1, (a2)
ffffffc0802063e8: 93 f6 f6 0f  	andi	a3, a3, 255
ffffffc0802063ec: 91 ca	beqz	a3, 0xffffffc080206400 <.Lpcrel_hi354+0x2a>
ffffffc0802063ee: 83 06 05 00  	lb	a3, 0(a0)
ffffffc0802063f2: ed da	beqz	a3, 0xffffffc0802063e4 <.Lpcrel_hi354+0xe>
ffffffc0802063f4: 0f 00 00 01  	fence	w, 0
ffffffc0802063f8: 83 06 05 00  	lb	a3, 0(a0)
ffffffc0802063fc: e5 fe	bnez	a3, 0xffffffc0802063f4 <.Lpcrel_hi354+0x1e>
ffffffc0802063fe: dd b7	j	0xffffffc0802063e4 <.Lpcrel_hi354+0xe>
ffffffc080206400: 10 79	ld	a2, 48(a0)
ffffffc080206402: 23 30 c9 00  	sd	a2, 0(s2)
ffffffc080206406: 23 38 25 03  	sd	s2, 48(a0)
ffffffc08020640a: 95 47	li	a5, 5
ffffffc08020640c: 79 48	li	a6, 30
ffffffc08020640e: be 82	mv	t0, a5
ffffffc080206410: b3 98 f5 00  	sll	a7, a1, a5
ffffffc080206414: 13 96 37 00  	slli	a2, a5, 3
ffffffc080206418: 2a 96	add	a2, a2, a0
ffffffc08020641a: 93 07 86 00  	addi	a5, a2, 8
ffffffc08020641e: 33 c7 28 01  	xor	a4, a7, s2
ffffffc080206422: ca 86	mv	a3, s2
ffffffc080206424: be 84	mv	s1, a5
ffffffc080206426: 9d ca	beqz	a3, 0xffffffc08020645c <.Lpcrel_hi354+0x86>
ffffffc080206428: 26 86	mv	a2, s1
ffffffc08020642a: b6 84	mv	s1, a3
ffffffc08020642c: 94 62	ld	a3, 0(a3)
ffffffc08020642e: e3 1c 97 fe  	bne	a4, s1, 0xffffffc080206426 <.Lpcrel_hi354+0x50>
ffffffc080206432: 14 e2	sd	a3, 0(a2)
ffffffc080206434: 90 63	ld	a2, 0(a5)
ffffffc080206436: 19 c2	beqz	a2, 0xffffffc08020643c <.Lpcrel_hi354+0x66>
ffffffc080206438: 10 62	ld	a2, 0(a2)
ffffffc08020643a: 90 e3	sd	a2, 0(a5)
ffffffc08020643c: 93 87 12 00  	addi	a5, t0, 1
ffffffc080206440: 13 96 37 00  	slli	a2, a5, 3
ffffffc080206444: 2a 96	add	a2, a2, a0
ffffffc080206446: 14 66	ld	a3, 8(a2)
ffffffc080206448: 13 c7 f8 ff  	not	a4, a7
ffffffc08020644c: 33 79 e9 00  	and	s2, s2, a4
ffffffc080206450: 23 30 d9 00  	sd	a3, 0(s2)
ffffffc080206454: 23 34 26 01  	sd	s2, 8(a2)
ffffffc080206458: e3 9b 02 fb  	bne	t0, a6, 0xffffffc08020640e <.Lpcrel_hi354+0x38>
ffffffc08020645c: 83 35 85 10  	ld	a1, 264(a0)
ffffffc080206460: 03 36 05 11  	ld	a2, 272(a0)
ffffffc080206464: a1 15	addi	a1, a1, -24
ffffffc080206466: 23 34 b5 10  	sd	a1, 264(a0)
ffffffc08020646a: 01 16	addi	a2, a2, -32
ffffffc08020646c: 23 38 c5 10  	sd	a2, 272(a0)
ffffffc080206470: 0f 00 10 03  	fence	rw, w
ffffffc080206474: 23 00 05 00  	sb	zero, 0(a0)
ffffffc080206478: e2 60	ld	ra, 24(sp)
ffffffc08020647a: 42 64	ld	s0, 16(sp)
ffffffc08020647c: a2 64	ld	s1, 8(sp)
ffffffc08020647e: 02 69	ld	s2, 0(sp)
ffffffc080206480: 05 61	addi	sp, sp, 32
ffffffc080206482: 82 80	ret

ffffffc080206484 <core::panicking::assert_failed::ha9e7bc744adddc3b>:
ffffffc080206484: 01 11	addi	sp, sp, -32
ffffffc080206486: 06 ec	sd	ra, 24(sp)
ffffffc080206488: 22 e8	sd	s0, 16(sp)
ffffffc08020648a: 00 10	addi	s0, sp, 32
ffffffc08020648c: 2e 87	mv	a4, a1
ffffffc08020648e: 23 30 a4 fe  	sd	a0, -32(s0)

ffffffc080206492 <.Lpcrel_hi357>:
ffffffc080206492: 17 55 00 00  	auipc	a0, 5
ffffffc080206496: 13 05 e5 98  	addi	a0, a0, -1650
ffffffc08020649a: 23 34 a4 fe  	sd	a0, -24(s0)

ffffffc08020649e <.Lpcrel_hi358>:
ffffffc08020649e: 17 45 00 00  	auipc	a0, 4
ffffffc0802064a2: 93 05 25 43  	addi	a1, a0, 1074

ffffffc0802064a6 <.Lpcrel_hi359>:
ffffffc0802064a6: 17 55 00 00  	auipc	a0, 5
ffffffc0802064aa: 93 07 25 98  	addi	a5, a0, -1662
ffffffc0802064ae: 13 05 04 fe  	addi	a0, s0, -32
ffffffc0802064b2: 13 06 84 fe  	addi	a2, s0, -24
ffffffc0802064b6: ae 86	mv	a3, a1
ffffffc0802064b8: 97 d0 ff ff  	auipc	ra, 1048573
ffffffc0802064bc: e7 80 80 cd  	jalr	-808(ra)

ffffffc0802064c0 <spin::once::Once$LT$T$C$R$GT$::try_call_once_slow::h5bff3c34ef55ebea>:
ffffffc0802064c0: 69 71	addi	sp, sp, -304
ffffffc0802064c2: 06 f6	sd	ra, 296(sp)
ffffffc0802064c4: 22 f2	sd	s0, 288(sp)
ffffffc0802064c6: 26 ee	sd	s1, 280(sp)
ffffffc0802064c8: 00 1a	addi	s0, sp, 304

ffffffc0802064ca <.Lpcrel_hi360>:
ffffffc0802064ca: 97 75 00 00  	auipc	a1, 7
ffffffc0802064ce: 93 84 65 b9  	addi	s1, a1, -1130
ffffffc0802064d2: 93 85 84 11  	addi	a1, s1, 280
ffffffc0802064d6: f1 99	andi	a1, a1, -4
ffffffc0802064d8: 13 06 f0 0f  	li	a2, 255
ffffffc0802064dc: 85 46	li	a3, 1
ffffffc0802064de: 2f a7 05 14  	lr.w.aq	a4, (a1)
ffffffc0802064e2: b3 77 c7 00  	and	a5, a4, a2
ffffffc0802064e6: 81 eb	bnez	a5, 0xffffffc0802064f6 <.Lpcrel_hi360+0x2c>
ffffffc0802064e8: b3 47 d7 00  	xor	a5, a4, a3
ffffffc0802064ec: f1 8f	and	a5, a5, a2
ffffffc0802064ee: b9 8f	xor	a5, a5, a4
ffffffc0802064f0: af a7 f5 18  	sc.w	a5, a5, (a1)
ffffffc0802064f4: ed f7	bnez	a5, 0xffffffc0802064de <.Lpcrel_hi360+0x14>
ffffffc0802064f6: 93 77 f7 0f  	andi	a5, a4, 255
ffffffc0802064fa: a9 cb	beqz	a5, 0xffffffc08020654c <.Lpcrel_hi364+0x14>
ffffffc0802064fc: 13 77 f7 0f  	andi	a4, a4, 255
ffffffc080206500: e3 5f e0 fc  	blez	a4, 0xffffffc0802064de <.Lpcrel_hi360+0x14>
ffffffc080206504: 63 10 d7 08  	bne	a4, a3, 0xffffffc080206584 <.Lpcrel_hi364+0x4c>
ffffffc080206508: 03 87 84 11  	lb	a4, 280(s1)
ffffffc08020650c: 0f 00 30 02  	fence	r, rw
ffffffc080206510: 63 1a d7 00  	bne	a4, a3, 0xffffffc080206524 <.Lpcrel_hi360+0x5a>
ffffffc080206514: 0f 00 00 01  	fence	w, 0
ffffffc080206518: 03 87 84 11  	lb	a4, 280(s1)
ffffffc08020651c: 0f 00 30 02  	fence	r, rw
ffffffc080206520: e3 0a d7 fe  	beq	a4, a3, 0xffffffc080206514 <.Lpcrel_hi360+0x4a>
ffffffc080206524: 13 77 f7 0f  	andi	a4, a4, 255
ffffffc080206528: 5d db	beqz	a4, 0xffffffc0802064de <.Lpcrel_hi360+0x14>
ffffffc08020652a: 09 45	li	a0, 2
ffffffc08020652c: 63 07 a7 04  	beq	a4, a0, 0xffffffc08020657a <.Lpcrel_hi364+0x42>

ffffffc080206530 <.Lpcrel_hi363>:
ffffffc080206530: 17 45 00 00  	auipc	a0, 4
ffffffc080206534: 13 05 05 56  	addi	a0, a0, 1376

ffffffc080206538 <.Lpcrel_hi364>:
ffffffc080206538: 97 45 00 00  	auipc	a1, 4
ffffffc08020653c: 13 86 05 58  	addi	a2, a1, 1408
ffffffc080206540: 93 05 60 02  	li	a1, 38
ffffffc080206544: 97 d0 ff ff  	auipc	ra, 1048573
ffffffc080206548: e7 80 c0 ba  	jalr	-1108(ra)
ffffffc08020654c: 08 61	ld	a0, 0(a0)
ffffffc08020654e: 83 35 05 12  	ld	a1, 288(a0)
ffffffc080206552: 23 30 05 12  	sd	zero, 288(a0)
ffffffc080206556: b9 c5	beqz	a1, 0xffffffc0802065a4 <.Lpcrel_hi361>
ffffffc080206558: 13 05 04 ed  	addi	a0, s0, -304
ffffffc08020655c: 82 95	jalr	a1
ffffffc08020655e: 93 05 04 ed  	addi	a1, s0, -304
ffffffc080206562: 13 06 80 11  	li	a2, 280
ffffffc080206566: 26 85	mv	a0, s1
ffffffc080206568: 97 20 00 00  	auipc	ra, 2
ffffffc08020656c: e7 80 e0 e4  	jalr	-434(ra)
ffffffc080206570: 0f 00 10 03  	fence	rw, w
ffffffc080206574: 09 45	li	a0, 2
ffffffc080206576: 23 8c a4 10  	sb	a0, 280(s1)
ffffffc08020657a: b2 70	ld	ra, 296(sp)
ffffffc08020657c: 12 74	ld	s0, 288(sp)
ffffffc08020657e: f2 64	ld	s1, 280(sp)
ffffffc080206580: 55 61	addi	sp, sp, 304
ffffffc080206582: 82 80	ret
ffffffc080206584: 09 45	li	a0, 2
ffffffc080206586: e3 0a a7 fe  	beq	a4, a0, 0xffffffc08020657a <.Lpcrel_hi364+0x42>

ffffffc08020658a <.Lpcrel_hi365>:
ffffffc08020658a: 17 45 00 00  	auipc	a0, 4
ffffffc08020658e: 13 05 e5 49  	addi	a0, a0, 1182

ffffffc080206592 <.Lpcrel_hi366>:
ffffffc080206592: 97 45 00 00  	auipc	a1, 4
ffffffc080206596: 13 86 65 4e  	addi	a2, a1, 1254
ffffffc08020659a: b5 45	li	a1, 13
ffffffc08020659c: 97 d0 ff ff  	auipc	ra, 1048573
ffffffc0802065a0: e7 80 40 b5  	jalr	-1196(ra)

ffffffc0802065a4 <.Lpcrel_hi361>:
ffffffc0802065a4: 17 45 00 00  	auipc	a0, 4
ffffffc0802065a8: 13 05 c5 3f  	addi	a0, a0, 1020

ffffffc0802065ac <.Lpcrel_hi362>:
ffffffc0802065ac: 97 45 00 00  	auipc	a1, 4
ffffffc0802065b0: 13 86 45 46  	addi	a2, a1, 1124
ffffffc0802065b4: 93 05 a0 02  	li	a1, 42
ffffffc0802065b8: 97 d0 ff ff  	auipc	ra, 1048573
ffffffc0802065bc: e7 80 80 b3  	jalr	-1224(ra)

ffffffc0802065c0 <alloc::collections::btree::map::BTreeMap$LT$K$C$V$C$A$GT$::insert::h1b5685ddd0fed877>:
ffffffc0802065c0: 71 71	addi	sp, sp, -176
ffffffc0802065c2: 06 f5	sd	ra, 168(sp)
ffffffc0802065c4: 22 f1	sd	s0, 160(sp)
ffffffc0802065c6: 26 ed	sd	s1, 152(sp)
ffffffc0802065c8: 4a e9	sd	s2, 144(sp)
ffffffc0802065ca: 4e e5	sd	s3, 136(sp)
ffffffc0802065cc: 52 e1	sd	s4, 128(sp)
ffffffc0802065ce: d6 fc	sd	s5, 120(sp)
ffffffc0802065d0: da f8	sd	s6, 112(sp)
ffffffc0802065d2: de f4	sd	s7, 104(sp)
ffffffc0802065d4: e2 f0	sd	s8, 96(sp)
ffffffc0802065d6: e6 ec	sd	s9, 88(sp)
ffffffc0802065d8: ea e8	sd	s10, 80(sp)
ffffffc0802065da: ee e4	sd	s11, 72(sp)
ffffffc0802065dc: 00 19	addi	s0, sp, 176

ffffffc0802065de <.Lpcrel_hi367>:
ffffffc0802065de: 97 75 00 00  	auipc	a1, 7
ffffffc0802065e2: 13 8a 25 a3  	addi	s4, a1, -1486
ffffffc0802065e6: 83 3d 8a 03  	ld	s11, 56(s4)
ffffffc0802065ea: aa 8b	mv	s7, a0
ffffffc0802065ec: 63 8d 0d 04  	beqz	s11, 0xffffffc080206646 <.Lpcrel_hi368>
ffffffc0802065f0: 03 38 0a 04  	ld	a6, 64(s4)
ffffffc0802065f4: 85 45	li	a1, 1
ffffffc0802065f6: 03 d6 2d 06  	lhu	a2, 98(s11)
ffffffc0802065fa: 13 87 8d 00  	addi	a4, s11, 8
ffffffc0802065fe: 93 16 36 00  	slli	a3, a2, 3
ffffffc080206602: fd 54	li	s1, -1
ffffffc080206604: 85 c6	beqz	a3, 0xffffffc08020662c <.Lpcrel_hi367+0x4e>
ffffffc080206606: 1c 63	ld	a5, 0(a4)
ffffffc080206608: 21 07	addi	a4, a4, 8
ffffffc08020660a: 33 b5 fb 00  	sltu	a0, s7, a5
ffffffc08020660e: b3 c7 77 01  	xor	a5, a5, s7
ffffffc080206612: b3 37 f0 00  	snez	a5, a5
ffffffc080206616: 33 05 a0 40  	neg	a0, a0
ffffffc08020661a: c9 8f	or	a5, a5, a0
ffffffc08020661c: 85 04	addi	s1, s1, 1
ffffffc08020661e: e1 16	addi	a3, a3, -8
ffffffc080206620: e3 82 b7 fe  	beq	a5, a1, 0xffffffc080206604 <.Lpcrel_hi367+0x26>
ffffffc080206624: 13 f5 f7 0f  	andi	a0, a5, 255
ffffffc080206628: 19 e1	bnez	a0, 0xffffffc08020662e <.Lpcrel_hi367+0x50>
ffffffc08020662a: 11 a8	j	0xffffffc08020663e <.Lpcrel_hi367+0x60>
ffffffc08020662c: b2 84	mv	s1, a2
ffffffc08020662e: 63 07 08 06  	beqz	a6, 0xffffffc08020669c <.Lpcrel_hi368+0x56>
ffffffc080206632: 8e 04	slli	s1, s1, 3
ffffffc080206634: ee 94	add	s1, s1, s11
ffffffc080206636: 83 bd 04 07  	ld	s11, 112(s1)
ffffffc08020663a: 7d 18	addi	a6, a6, -1
ffffffc08020663c: 6d bf	j	0xffffffc0802065f6 <.Lpcrel_hi367+0x18>
ffffffc08020663e: ee 94	add	s1, s1, s11
ffffffc080206640: 23 82 04 06  	sb	zero, 100(s1)
ffffffc080206644: 2d a8	j	0xffffffc08020667e <.Lpcrel_hi368+0x38>

ffffffc080206646 <.Lpcrel_hi368>:
ffffffc080206646: 17 85 02 02  	auipc	a0, 8232
ffffffc08020664a: 03 45 a5 ae  	lbu	a0, -1302(a0)
ffffffc08020664e: 21 45	li	a0, 8
ffffffc080206650: 93 05 00 07  	li	a1, 112
ffffffc080206654: 97 d0 ff ff  	auipc	ra, 1048573
ffffffc080206658: e7 80 a0 4a  	jalr	1194(ra)
ffffffc08020665c: 63 07 05 52  	beqz	a0, 0xffffffc080206b8a <.Lpcrel_hi369+0x464>
ffffffc080206660: 23 30 05 00  	sd	zero, 0(a0)
ffffffc080206664: 85 45	li	a1, 1
ffffffc080206666: 23 11 b5 06  	sh	a1, 98(a0)
ffffffc08020666a: 23 34 75 01  	sd	s7, 8(a0)
ffffffc08020666e: 23 02 05 06  	sb	zero, 100(a0)
ffffffc080206672: 23 3c aa 02  	sd	a0, 56(s4)
ffffffc080206676: 23 30 0a 04  	sd	zero, 64(s4)
ffffffc08020667a: 23 34 ba 04  	sd	a1, 72(s4)
ffffffc08020667e: aa 70	ld	ra, 168(sp)
ffffffc080206680: 0a 74	ld	s0, 160(sp)
ffffffc080206682: ea 64	ld	s1, 152(sp)
ffffffc080206684: 4a 69	ld	s2, 144(sp)
ffffffc080206686: aa 69	ld	s3, 136(sp)
ffffffc080206688: 0a 6a	ld	s4, 128(sp)
ffffffc08020668a: e6 7a	ld	s5, 120(sp)
ffffffc08020668c: 46 7b	ld	s6, 112(sp)
ffffffc08020668e: a6 7b	ld	s7, 104(sp)
ffffffc080206690: 06 7c	ld	s8, 96(sp)
ffffffc080206692: e6 6c	ld	s9, 88(sp)
ffffffc080206694: 46 6d	ld	s10, 80(sp)
ffffffc080206696: a6 6d	ld	s11, 72(sp)
ffffffc080206698: 4d 61	addi	sp, sp, 176
ffffffc08020669a: 82 80	ret
ffffffc08020669c: 23 3c 44 f5  	sd	s4, -168(s0)
ffffffc0802066a0: 03 da 2d 06  	lhu	s4, 98(s11)
ffffffc0802066a4: 2d 45	li	a0, 11
ffffffc0802066a6: 63 7e aa 00  	bgeu	s4, a0, 0xffffffc0802066c2 <.Lpcrel_hi368+0x7c>
ffffffc0802066aa: 13 85 8d 00  	addi	a0, s11, 8
ffffffc0802066ae: 93 8a 14 00  	addi	s5, s1, 1
ffffffc0802066b2: 13 99 34 00  	slli	s2, s1, 3
ffffffc0802066b6: 2a 99	add	s2, s2, a0
ffffffc0802066b8: 63 73 5a 03  	bgeu	s4, s5, 0xffffffc0802066de <.Lpcrel_hi368+0x98>
ffffffc0802066bc: 23 30 79 01  	sd	s7, 0(s2)
ffffffc0802066c0: b9 a0	j	0xffffffc08020670e <.Lpcrel_hi368+0xc8>
ffffffc0802066c2: 05 4a	li	s4, 1
ffffffc0802066c4: 15 45	li	a0, 5
ffffffc0802066c6: 11 4c	li	s8, 4
ffffffc0802066c8: 63 ef a4 04  	bltu	s1, a0, 0xffffffc080206726 <.Lpcrel_hi369>
ffffffc0802066cc: 63 8a a4 04  	beq	s1, a0, 0xffffffc080206720 <.Lpcrel_hi368+0xda>
ffffffc0802066d0: 01 4a	li	s4, 0
ffffffc0802066d2: 19 4c	li	s8, 6
ffffffc0802066d4: 63 98 84 05  	bne	s1, s8, 0xffffffc080206724 <.Lpcrel_hi368+0xde>
ffffffc0802066d8: 81 44	li	s1, 0
ffffffc0802066da: 15 4c	li	s8, 5
ffffffc0802066dc: a9 a0	j	0xffffffc080206726 <.Lpcrel_hi369>
ffffffc0802066de: 93 95 3a 00  	slli	a1, s5, 3
ffffffc0802066e2: 2e 95	add	a0, a0, a1
ffffffc0802066e4: b3 09 9a 40  	sub	s3, s4, s1
ffffffc0802066e8: 13 96 39 00  	slli	a2, s3, 3
ffffffc0802066ec: ca 85	mv	a1, s2
ffffffc0802066ee: 97 20 00 00  	auipc	ra, 2
ffffffc0802066f2: e7 80 40 e7  	jalr	-396(ra)
ffffffc0802066f6: 23 30 79 01  	sd	s7, 0(s2)
ffffffc0802066fa: 13 85 4d 06  	addi	a0, s11, 100
ffffffc0802066fe: b3 05 95 00  	add	a1, a0, s1
ffffffc080206702: 56 95	add	a0, a0, s5
ffffffc080206704: 4e 86	mv	a2, s3
ffffffc080206706: 97 20 00 00  	auipc	ra, 2
ffffffc08020670a: e7 80 c0 e5  	jalr	-420(ra)
ffffffc08020670e: 05 2a	addiw	s4, s4, 1
ffffffc080206710: ee 94	add	s1, s1, s11
ffffffc080206712: 23 82 04 06  	sb	zero, 100(s1)
ffffffc080206716: 23 91 4d 07  	sh	s4, 98(s11)
ffffffc08020671a: 03 3a 84 f5  	ld	s4, -168(s0)
ffffffc08020671e: 6d a6	j	0xffffffc080206ac8 <.Lpcrel_hi369+0x3a2>
ffffffc080206720: 26 8c	mv	s8, s1
ffffffc080206722: 11 a0	j	0xffffffc080206726 <.Lpcrel_hi369>
ffffffc080206724: e5 14	addi	s1, s1, -7

ffffffc080206726 <.Lpcrel_hi369>:
ffffffc080206726: 17 85 02 02  	auipc	a0, 8232
ffffffc08020672a: 23 30 a4 f6  	sd	a0, -160(s0)
ffffffc08020672e: 03 45 a5 a0  	lbu	a0, -1526(a0)
ffffffc080206732: 21 45	li	a0, 8
ffffffc080206734: 93 05 00 07  	li	a1, 112
ffffffc080206738: 97 d0 ff ff  	auipc	ra, 1048573
ffffffc08020673c: e7 80 60 3c  	jalr	966(ra)
ffffffc080206740: 63 05 05 44  	beqz	a0, 0xffffffc080206b8a <.Lpcrel_hi369+0x464>
ffffffc080206744: 2a 89	mv	s2, a0
ffffffc080206746: 23 30 05 00  	sd	zero, 0(a0)
ffffffc08020674a: 23 11 05 06  	sh	zero, 98(a0)
ffffffc08020674e: 03 d5 2d 06  	lhu	a0, 98(s11)
ffffffc080206752: 93 49 fc ff  	not	s3, s8
ffffffc080206756: aa 99	add	s3, s3, a0
ffffffc080206758: b1 45	li	a1, 12
ffffffc08020675a: 23 11 39 07  	sh	s3, 98(s2)
ffffffc08020675e: 63 f3 b9 4a  	bgeu	s3, a1, 0xffffffc080206c04 <.Lpcrel_hi370>
ffffffc080206762: 93 0a 1c 00  	addi	s5, s8, 1
ffffffc080206766: 33 05 55 41  	sub	a0, a0, s5
ffffffc08020676a: 63 17 35 4b  	bne	a0, s3, 0xffffffc080206c18 <.Lpcrel_hi371>
ffffffc08020676e: 93 85 8d 00  	addi	a1, s11, 8
ffffffc080206772: 13 15 3c 00  	slli	a0, s8, 3
ffffffc080206776: 2e 95	add	a0, a0, a1
ffffffc080206778: 83 3c 05 00  	ld	s9, 0(a0)
ffffffc08020677c: 13 8b 4d 06  	addi	s6, s11, 100
ffffffc080206780: 33 05 8b 01  	add	a0, s6, s8
ffffffc080206784: 03 4d 05 00  	lbu	s10, 0(a0)
ffffffc080206788: 13 05 89 00  	addi	a0, s2, 8
ffffffc08020678c: 13 96 3a 00  	slli	a2, s5, 3
ffffffc080206790: b2 95	add	a1, a1, a2
ffffffc080206792: 13 96 39 00  	slli	a2, s3, 3
ffffffc080206796: 97 20 00 00  	auipc	ra, 2
ffffffc08020679a: e7 80 00 c2  	jalr	-992(ra)
ffffffc08020679e: b3 05 5b 01  	add	a1, s6, s5
ffffffc0802067a2: 13 05 49 06  	addi	a0, s2, 100
ffffffc0802067a6: 4e 86	mv	a2, s3
ffffffc0802067a8: 97 20 00 00  	auipc	ra, 2
ffffffc0802067ac: e7 80 e0 c0  	jalr	-1010(ra)
ffffffc0802067b0: 23 91 8d 07  	sh	s8, 98(s11)
ffffffc0802067b4: ee 8a	mv	s5, s11
ffffffc0802067b6: 63 13 0a 00  	bnez	s4, 0xffffffc0802067bc <.Lpcrel_hi369+0x96>
ffffffc0802067ba: ca 8a	mv	s5, s2
ffffffc0802067bc: 03 da 2a 06  	lhu	s4, 98(s5)
ffffffc0802067c0: 13 85 8a 00  	addi	a0, s5, 8
ffffffc0802067c4: 93 99 34 00  	slli	s3, s1, 3
ffffffc0802067c8: aa 99	add	s3, s3, a0
ffffffc0802067ca: 63 fd 44 03  	bgeu	s1, s4, 0xffffffc080206804 <.Lpcrel_hi369+0xde>
ffffffc0802067ce: 13 8b 14 00  	addi	s6, s1, 1
ffffffc0802067d2: 93 15 3b 00  	slli	a1, s6, 3
ffffffc0802067d6: 2e 95	add	a0, a0, a1
ffffffc0802067d8: 33 0c 9a 40  	sub	s8, s4, s1
ffffffc0802067dc: 13 16 3c 00  	slli	a2, s8, 3
ffffffc0802067e0: ce 85	mv	a1, s3
ffffffc0802067e2: 97 20 00 00  	auipc	ra, 2
ffffffc0802067e6: e7 80 00 d8  	jalr	-640(ra)
ffffffc0802067ea: 23 b0 79 01  	sd	s7, 0(s3)
ffffffc0802067ee: 13 85 4a 06  	addi	a0, s5, 100
ffffffc0802067f2: b3 05 95 00  	add	a1, a0, s1
ffffffc0802067f6: 5a 95	add	a0, a0, s6
ffffffc0802067f8: 62 86	mv	a2, s8
ffffffc0802067fa: 97 20 00 00  	auipc	ra, 2
ffffffc0802067fe: e7 80 80 d6  	jalr	-664(ra)
ffffffc080206802: 19 a0	j	0xffffffc080206808 <.Lpcrel_hi369+0xe2>
ffffffc080206804: 23 b0 79 01  	sd	s7, 0(s3)
ffffffc080206808: 05 2a	addiw	s4, s4, 1
ffffffc08020680a: d6 94	add	s1, s1, s5
ffffffc08020680c: 23 82 04 06  	sb	zero, 100(s1)
ffffffc080206810: 23 91 4a 07  	sh	s4, 98(s5)
ffffffc080206814: 03 b5 0d 00  	ld	a0, 0(s11)
ffffffc080206818: 63 01 05 22  	beqz	a0, 0xffffffc080206a3a <.Lpcrel_hi369+0x314>
ffffffc08020681c: 23 38 04 f8  	sd	zero, -112(s0)
ffffffc080206820: 15 46	li	a2, 5
ffffffc080206822: ca 84	mv	s1, s2
ffffffc080206824: ea 86	mv	a3, s10
ffffffc080206826: 66 87	mv	a4, s9
ffffffc080206828: 29 a8	j	0xffffffc080206842 <.Lpcrel_hi369+0x11c>
ffffffc08020682a: 03 b5 0d 00  	ld	a0, 0(s11)
ffffffc08020682e: ca 84	mv	s1, s2
ffffffc080206830: 03 3d 04 f7  	ld	s10, -144(s0)
ffffffc080206834: ea 86	mv	a3, s10
ffffffc080206836: 83 3c 84 f6  	ld	s9, -152(s0)
ffffffc08020683a: 66 87	mv	a4, s9
ffffffc08020683c: 15 46	li	a2, 5
ffffffc08020683e: 63 00 05 20  	beqz	a0, 0xffffffc080206a3e <.Lpcrel_hi369+0x318>
ffffffc080206842: ee 85	mv	a1, s11
ffffffc080206844: aa 8d	mv	s11, a0
ffffffc080206846: 83 59 25 06  	lhu	s3, 98(a0)
ffffffc08020684a: 03 da 05 06  	lhu	s4, 96(a1)
ffffffc08020684e: 2d 45	li	a0, 11
ffffffc080206850: 23 34 d4 f8  	sd	a3, -120(s0)
ffffffc080206854: 63 ee a9 26  	bltu	s3, a0, 0xffffffc080206ad0 <.Lpcrel_hi369+0x3aa>
ffffffc080206858: 85 4b	li	s7, 1
ffffffc08020685a: 23 30 e4 f8  	sd	a4, -128(s0)
ffffffc08020685e: 63 75 ca 00  	bgeu	s4, a2, 0xffffffc080206868 <.Lpcrel_hi369+0x142>
ffffffc080206862: 52 8d	mv	s10, s4
ffffffc080206864: 11 4a	li	s4, 4
ffffffc080206866: 39 a8	j	0xffffffc080206884 <.Lpcrel_hi369+0x15e>
ffffffc080206868: 63 09 ca 00  	beq	s4, a2, 0xffffffc08020687a <.Lpcrel_hi369+0x154>
ffffffc08020686c: 81 4b	li	s7, 0
ffffffc08020686e: 19 45	li	a0, 6
ffffffc080206870: 63 17 aa 00  	bne	s4, a0, 0xffffffc08020687e <.Lpcrel_hi369+0x158>
ffffffc080206874: 01 4d	li	s10, 0
ffffffc080206876: 15 4a	li	s4, 5
ffffffc080206878: 31 a0	j	0xffffffc080206884 <.Lpcrel_hi369+0x15e>
ffffffc08020687a: 52 8d	mv	s10, s4
ffffffc08020687c: 21 a0	j	0xffffffc080206884 <.Lpcrel_hi369+0x15e>
ffffffc08020687e: 13 0d 9a ff  	addi	s10, s4, -7
ffffffc080206882: 19 4a	li	s4, 6
ffffffc080206884: 03 35 04 f6  	ld	a0, -160(s0)
ffffffc080206888: 03 45 a5 a0  	lbu	a0, -1526(a0)
ffffffc08020688c: 21 45	li	a0, 8
ffffffc08020688e: 93 05 00 0d  	li	a1, 208
ffffffc080206892: 97 d0 ff ff  	auipc	ra, 1048573
ffffffc080206896: e7 80 c0 26  	jalr	620(ra)
ffffffc08020689a: 63 0f 05 2e  	beqz	a0, 0xffffffc080206b98 <.Lpcrel_hi369+0x472>
ffffffc08020689e: 2a 89	mv	s2, a0
ffffffc0802068a0: 23 30 05 00  	sd	zero, 0(a0)
ffffffc0802068a4: 23 11 05 06  	sh	zero, 98(a0)
ffffffc0802068a8: 03 d5 2d 06  	lhu	a0, 98(s11)
ffffffc0802068ac: 13 4b fa ff  	not	s6, s4
ffffffc0802068b0: 2a 9b	add	s6, s6, a0
ffffffc0802068b2: 23 11 69 07  	sh	s6, 98(s2)
ffffffc0802068b6: b1 45	li	a1, 12
ffffffc0802068b8: 63 77 bb 2e  	bgeu	s6, a1, 0xffffffc080206ba6 <.Lpcrel_hi373>
ffffffc0802068bc: 23 3c 94 f6  	sd	s1, -136(s0)
ffffffc0802068c0: 93 04 1a 00  	addi	s1, s4, 1
ffffffc0802068c4: 05 8d	sub	a0, a0, s1
ffffffc0802068c6: 63 1a 65 2f  	bne	a0, s6, 0xffffffc080206bba <.Lpcrel_hi374>
ffffffc0802068ca: 93 85 8d 00  	addi	a1, s11, 8
ffffffc0802068ce: 13 15 3a 00  	slli	a0, s4, 3
ffffffc0802068d2: 2e 95	add	a0, a0, a1
ffffffc0802068d4: 83 3c 05 00  	ld	s9, 0(a0)
ffffffc0802068d8: 13 8c 4d 06  	addi	s8, s11, 100
ffffffc0802068dc: 33 05 4c 01  	add	a0, s8, s4
ffffffc0802068e0: 03 45 05 00  	lbu	a0, 0(a0)
ffffffc0802068e4: 23 38 a4 f6  	sd	a0, -144(s0)
ffffffc0802068e8: 13 05 89 00  	addi	a0, s2, 8
ffffffc0802068ec: 93 9a 34 00  	slli	s5, s1, 3
ffffffc0802068f0: d6 95	add	a1, a1, s5
ffffffc0802068f2: 13 16 3b 00  	slli	a2, s6, 3
ffffffc0802068f6: 97 20 00 00  	auipc	ra, 2
ffffffc0802068fa: e7 80 00 ac  	jalr	-1344(ra)
ffffffc0802068fe: b3 05 9c 00  	add	a1, s8, s1
ffffffc080206902: 13 05 49 06  	addi	a0, s2, 100
ffffffc080206906: 5a 86	mv	a2, s6
ffffffc080206908: 97 20 00 00  	auipc	ra, 2
ffffffc08020690c: e7 80 e0 aa  	jalr	-1362(ra)
ffffffc080206910: 23 91 4d 07  	sh	s4, 98(s11)
ffffffc080206914: 83 54 29 06  	lhu	s1, 98(s2)
ffffffc080206918: 13 85 14 00  	addi	a0, s1, 1
ffffffc08020691c: b1 45	li	a1, 12
ffffffc08020691e: 63 fc b4 2a  	bgeu	s1, a1, 0xffffffc080206bd6 <.Lpcrel_hi376>
ffffffc080206922: 33 86 49 41  	sub	a2, s3, s4
ffffffc080206926: 63 11 a6 2c  	bne	a2, a0, 0xffffffc080206be8 <.Lpcrel_hi377>
ffffffc08020692a: 03 35 04 f9  	ld	a0, -112(s0)
ffffffc08020692e: 05 05	addi	a0, a0, 1
ffffffc080206930: 23 38 a4 f8  	sd	a0, -112(s0)
ffffffc080206934: ee 9a	add	s5, s5, s11
ffffffc080206936: 93 85 0a 07  	addi	a1, s5, 112
ffffffc08020693a: 93 09 09 07  	addi	s3, s2, 112
ffffffc08020693e: 0e 06	slli	a2, a2, 3
ffffffc080206940: 4e 85	mv	a0, s3
ffffffc080206942: 97 20 00 00  	auipc	ra, 2
ffffffc080206946: e7 80 40 a7  	jalr	-1420(ra)
ffffffc08020694a: 01 45	li	a0, 0
ffffffc08020694c: 93 15 35 00  	slli	a1, a0, 3
ffffffc080206950: ce 95	add	a1, a1, s3
ffffffc080206952: 8c 61	ld	a1, 0(a1)
ffffffc080206954: 33 36 95 00  	sltu	a2, a0, s1
ffffffc080206958: 93 46 16 00  	xori	a3, a2, 1
ffffffc08020695c: 23 90 a5 06  	sh	a0, 96(a1)
ffffffc080206960: 32 95	add	a0, a0, a2
ffffffc080206962: 33 b6 a4 00  	sltu	a2, s1, a0
ffffffc080206966: 55 8e	or	a2, a2, a3
ffffffc080206968: 23 b0 25 01  	sd	s2, 0(a1)
ffffffc08020696c: 65 d2	beqz	a2, 0xffffffc08020694c <.Lpcrel_hi369+0x226>
ffffffc08020696e: 23 34 94 f7  	sd	s9, -152(s0)
ffffffc080206972: 6e 8b	mv	s6, s11
ffffffc080206974: 63 93 0b 00  	bnez	s7, 0xffffffc08020697a <.Lpcrel_hi369+0x254>
ffffffc080206978: 4a 8b	mv	s6, s2
ffffffc08020697a: 83 5c 2b 06  	lhu	s9, 98(s6)
ffffffc08020697e: 13 05 8b 00  	addi	a0, s6, 8
ffffffc080206982: 93 04 1d 00  	addi	s1, s10, 1
ffffffc080206986: 13 1c 3d 00  	slli	s8, s10, 3
ffffffc08020698a: 33 0a 85 01  	add	s4, a0, s8
ffffffc08020698e: 93 9a 34 00  	slli	s5, s1, 3
ffffffc080206992: b3 89 ac 41  	sub	s3, s9, s10
ffffffc080206996: 63 f7 9c 00  	bgeu	s9, s1, 0xffffffc0802069a4 <.Lpcrel_hi369+0x27e>
ffffffc08020699a: 03 35 04 f8  	ld	a0, -128(s0)
ffffffc08020699e: 23 30 aa 00  	sd	a0, 0(s4)
ffffffc0802069a2: 3d a0	j	0xffffffc0802069d0 <.Lpcrel_hi369+0x2aa>
ffffffc0802069a4: 56 95	add	a0, a0, s5
ffffffc0802069a6: 13 96 39 00  	slli	a2, s3, 3
ffffffc0802069aa: d2 85	mv	a1, s4
ffffffc0802069ac: 97 20 00 00  	auipc	ra, 2
ffffffc0802069b0: e7 80 60 bb  	jalr	-1098(ra)
ffffffc0802069b4: 03 35 04 f8  	ld	a0, -128(s0)
ffffffc0802069b8: 23 30 aa 00  	sd	a0, 0(s4)
ffffffc0802069bc: 13 05 4b 06  	addi	a0, s6, 100
ffffffc0802069c0: b3 05 a5 01  	add	a1, a0, s10
ffffffc0802069c4: 26 95	add	a0, a0, s1
ffffffc0802069c6: 4e 86	mv	a2, s3
ffffffc0802069c8: 97 20 00 00  	auipc	ra, 2
ffffffc0802069cc: e7 80 a0 b9  	jalr	-1126(ra)
ffffffc0802069d0: 83 35 84 f8  	ld	a1, -120(s0)
ffffffc0802069d4: 33 05 ab 01  	add	a0, s6, s10
ffffffc0802069d8: 23 02 b5 06  	sb	a1, 100(a0)
ffffffc0802069dc: 13 8a 2c 00  	addi	s4, s9, 2
ffffffc0802069e0: 13 05 2d 00  	addi	a0, s10, 2
ffffffc0802069e4: 13 0d 0b 07  	addi	s10, s6, 112
ffffffc0802069e8: 63 7c 45 01  	bgeu	a0, s4, 0xffffffc080206a00 <.Lpcrel_hi369+0x2da>
ffffffc0802069ec: b3 05 5d 01  	add	a1, s10, s5
ffffffc0802069f0: 0e 05	slli	a0, a0, 3
ffffffc0802069f2: 6a 95	add	a0, a0, s10
ffffffc0802069f4: 13 96 39 00  	slli	a2, s3, 3
ffffffc0802069f8: 97 20 00 00  	auipc	ra, 2
ffffffc0802069fc: e7 80 a0 b6  	jalr	-1174(ra)
ffffffc080206a00: 13 85 1c 00  	addi	a0, s9, 1
ffffffc080206a04: ea 9a	add	s5, s5, s10
ffffffc080206a06: 83 35 84 f7  	ld	a1, -136(s0)
ffffffc080206a0a: 23 b0 ba 00  	sd	a1, 0(s5)
ffffffc080206a0e: 23 11 ab 06  	sh	a0, 98(s6)
ffffffc080206a12: 89 46	li	a3, 2
ffffffc080206a14: e3 fb 44 e1  	bgeu	s1, s4, 0xffffffc08020682a <.Lpcrel_hi369+0x104>
ffffffc080206a18: 5a 9c	add	s8, s8, s6
ffffffc080206a1a: 13 05 8c 07  	addi	a0, s8, 120
ffffffc080206a1e: b3 05 90 41  	neg	a1, s9
ffffffc080206a22: 10 61	ld	a2, 0(a0)
ffffffc080206a24: 23 10 96 06  	sh	s1, 96(a2)
ffffffc080206a28: 85 04	addi	s1, s1, 1
ffffffc080206a2a: 23 30 66 01  	sd	s6, 0(a2)
ffffffc080206a2e: 33 86 95 00  	add	a2, a1, s1
ffffffc080206a32: 21 05	addi	a0, a0, 8
ffffffc080206a34: e3 17 d6 fe  	bne	a2, a3, 0xffffffc080206a22 <.Lpcrel_hi369+0x2fc>
ffffffc080206a38: cd bb	j	0xffffffc08020682a <.Lpcrel_hi369+0x104>
ffffffc080206a3a: 23 38 04 f8  	sd	zero, -112(s0)
ffffffc080206a3e: 03 3a 84 f5  	ld	s4, -168(s0)
ffffffc080206a42: 83 34 8a 03  	ld	s1, 56(s4)
ffffffc080206a46: 63 87 04 1e  	beqz	s1, 0xffffffc080206c34 <.Lpcrel_hi379>
ffffffc080206a4a: 83 39 0a 04  	ld	s3, 64(s4)
ffffffc080206a4e: 03 35 04 f6  	ld	a0, -160(s0)
ffffffc080206a52: 03 45 a5 a0  	lbu	a0, -1526(a0)
ffffffc080206a56: 21 45	li	a0, 8
ffffffc080206a58: 93 05 00 0d  	li	a1, 208
ffffffc080206a5c: 97 d0 ff ff  	auipc	ra, 1048573
ffffffc080206a60: e7 80 20 0a  	jalr	162(ra)
ffffffc080206a64: 63 0a 05 12  	beqz	a0, 0xffffffc080206b98 <.Lpcrel_hi369+0x472>
ffffffc080206a68: 23 30 05 00  	sd	zero, 0(a0)
ffffffc080206a6c: 23 11 05 06  	sh	zero, 98(a0)
ffffffc080206a70: 24 f9	sd	s1, 112(a0)
ffffffc080206a72: 93 85 19 00  	addi	a1, s3, 1
ffffffc080206a76: 88 e0	sd	a0, 0(s1)
ffffffc080206a78: 23 90 04 06  	sh	zero, 96(s1)
ffffffc080206a7c: 23 3c aa 02  	sd	a0, 56(s4)
ffffffc080206a80: 23 30 ba 04  	sd	a1, 64(s4)
ffffffc080206a84: 83 35 04 f9  	ld	a1, -112(s0)
ffffffc080206a88: 63 9e b9 1a  	bne	s3, a1, 0xffffffc080206c44 <.Lpcrel_hi380>
ffffffc080206a8c: 83 55 25 06  	lhu	a1, 98(a0)
ffffffc080206a90: 2d 46	li	a2, 11
ffffffc080206a92: 63 f7 c5 1c  	bgeu	a1, a2, 0xffffffc080206c60 <.Lpcrel_hi382>
ffffffc080206a96: 13 06 05 07  	addi	a2, a0, 112
ffffffc080206a9a: 9b 86 15 00  	addiw	a3, a1, 1
ffffffc080206a9e: 23 11 d5 06  	sh	a3, 98(a0)
ffffffc080206aa2: 93 96 35 00  	slli	a3, a1, 3
ffffffc080206aa6: aa 96	add	a3, a3, a0
ffffffc080206aa8: 23 b4 96 01  	sd	s9, 8(a3)
ffffffc080206aac: b3 06 b5 00  	add	a3, a0, a1
ffffffc080206ab0: 23 82 a6 07  	sb	s10, 100(a3)
ffffffc080206ab4: 85 05	addi	a1, a1, 1
ffffffc080206ab6: 93 96 35 00  	slli	a3, a1, 3
ffffffc080206aba: 36 96	add	a2, a2, a3
ffffffc080206abc: 23 30 26 01  	sd	s2, 0(a2)
ffffffc080206ac0: 23 30 a9 00  	sd	a0, 0(s2)
ffffffc080206ac4: 23 10 b9 06  	sh	a1, 96(s2)
ffffffc080206ac8: 83 35 8a 04  	ld	a1, 72(s4)
ffffffc080206acc: 85 05	addi	a1, a1, 1
ffffffc080206ace: 75 b6	j	0xffffffc08020667a <.Lpcrel_hi368+0x34>
ffffffc080206ad0: 26 8d	mv	s10, s1
ffffffc080206ad2: 93 85 19 00  	addi	a1, s3, 1
ffffffc080206ad6: 13 85 8d 00  	addi	a0, s11, 8
ffffffc080206ada: 93 04 1a 00  	addi	s1, s4, 1
ffffffc080206ade: 13 1c 3a 00  	slli	s8, s4, 3
ffffffc080206ae2: 33 0b 85 01  	add	s6, a0, s8
ffffffc080206ae6: 93 9a 34 00  	slli	s5, s1, 3
ffffffc080206aea: 63 7e 3a 05  	bgeu	s4, s3, 0xffffffc080206b46 <.Lpcrel_hi369+0x420>
ffffffc080206aee: 56 95	add	a0, a0, s5
ffffffc080206af0: 33 89 49 41  	sub	s2, s3, s4
ffffffc080206af4: 93 1b 39 00  	slli	s7, s2, 3
ffffffc080206af8: 23 38 b4 f8  	sd	a1, -112(s0)
ffffffc080206afc: da 85	mv	a1, s6
ffffffc080206afe: 5e 86	mv	a2, s7
ffffffc080206b00: ba 8c	mv	s9, a4
ffffffc080206b02: 97 20 00 00  	auipc	ra, 2
ffffffc080206b06: e7 80 00 a6  	jalr	-1440(ra)
ffffffc080206b0a: 23 30 9b 01  	sd	s9, 0(s6)
ffffffc080206b0e: 13 85 4d 06  	addi	a0, s11, 100
ffffffc080206b12: 2a 9a	add	s4, s4, a0
ffffffc080206b14: 26 95	add	a0, a0, s1
ffffffc080206b16: d2 85	mv	a1, s4
ffffffc080206b18: 4a 86	mv	a2, s2
ffffffc080206b1a: 97 20 00 00  	auipc	ra, 2
ffffffc080206b1e: e7 80 80 a4  	jalr	-1464(ra)
ffffffc080206b22: 03 35 84 f8  	ld	a0, -120(s0)
ffffffc080206b26: 23 00 aa 00  	sb	a0, 0(s4)
ffffffc080206b2a: 13 85 0d 07  	addi	a0, s11, 112
ffffffc080206b2e: b3 05 55 01  	add	a1, a0, s5
ffffffc080206b32: 62 95	add	a0, a0, s8
ffffffc080206b34: 41 05	addi	a0, a0, 16
ffffffc080206b36: 5e 86	mv	a2, s7
ffffffc080206b38: 97 20 00 00  	auipc	ra, 2
ffffffc080206b3c: e7 80 a0 a2  	jalr	-1494(ra)
ffffffc080206b40: 83 35 04 f9  	ld	a1, -112(s0)
ffffffc080206b44: 31 a0	j	0xffffffc080206b50 <.Lpcrel_hi369+0x42a>
ffffffc080206b46: 23 30 eb 00  	sd	a4, 0(s6)
ffffffc080206b4a: 6e 9a	add	s4, s4, s11
ffffffc080206b4c: 23 02 da 06  	sb	a3, 100(s4)
ffffffc080206b50: ee 9a	add	s5, s5, s11
ffffffc080206b52: 13 85 29 00  	addi	a0, s3, 2
ffffffc080206b56: 23 b8 aa 07  	sd	s10, 112(s5)
ffffffc080206b5a: 23 91 bd 06  	sh	a1, 98(s11)
ffffffc080206b5e: 03 3a 84 f5  	ld	s4, -168(s0)
ffffffc080206b62: e3 f3 a4 f6  	bgeu	s1, a0, 0xffffffc080206ac8 <.Lpcrel_hi369+0x3a2>
ffffffc080206b66: 6e 9c	add	s8, s8, s11
ffffffc080206b68: 13 05 8c 07  	addi	a0, s8, 120
ffffffc080206b6c: b3 05 30 41  	neg	a1, s3
ffffffc080206b70: 09 46	li	a2, 2
ffffffc080206b72: 14 61	ld	a3, 0(a0)
ffffffc080206b74: 23 90 96 06  	sh	s1, 96(a3)
ffffffc080206b78: 85 04	addi	s1, s1, 1
ffffffc080206b7a: 23 b0 b6 01  	sd	s11, 0(a3)
ffffffc080206b7e: b3 86 95 00  	add	a3, a1, s1
ffffffc080206b82: 21 05	addi	a0, a0, 8
ffffffc080206b84: e3 97 c6 fe  	bne	a3, a2, 0xffffffc080206b72 <.Lpcrel_hi369+0x44c>
ffffffc080206b88: 81 b7	j	0xffffffc080206ac8 <.Lpcrel_hi369+0x3a2>
ffffffc080206b8a: 21 45	li	a0, 8
ffffffc080206b8c: 93 05 00 07  	li	a1, 112
ffffffc080206b90: 97 c0 ff ff  	auipc	ra, 1048572
ffffffc080206b94: e7 80 e0 94  	jalr	-1714(ra)
ffffffc080206b98: 21 45	li	a0, 8
ffffffc080206b9a: 93 05 00 0d  	li	a1, 208
ffffffc080206b9e: 97 c0 ff ff  	auipc	ra, 1048572
ffffffc080206ba2: e7 80 00 94  	jalr	-1728(ra)

ffffffc080206ba6 <.Lpcrel_hi373>:
ffffffc080206ba6: 17 35 00 00  	auipc	a0, 3
ffffffc080206baa: 13 06 25 78  	addi	a2, a0, 1922
ffffffc080206bae: ad 45	li	a1, 11
ffffffc080206bb0: 5a 85	mv	a0, s6
ffffffc080206bb2: 97 d0 ff ff  	auipc	ra, 1048573
ffffffc080206bb6: e7 80 40 e1  	jalr	-492(ra)

ffffffc080206bba <.Lpcrel_hi374>:
ffffffc080206bba: 17 35 00 00  	auipc	a0, 3
ffffffc080206bbe: 13 05 e5 72  	addi	a0, a0, 1838

ffffffc080206bc2 <.Lpcrel_hi375>:
ffffffc080206bc2: 97 35 00 00  	auipc	a1, 3
ffffffc080206bc6: 13 86 e5 74  	addi	a2, a1, 1870
ffffffc080206bca: 93 05 80 02  	li	a1, 40
ffffffc080206bce: 97 c0 ff ff  	auipc	ra, 1048572
ffffffc080206bd2: e7 80 20 52  	jalr	1314(ra)

ffffffc080206bd6 <.Lpcrel_hi376>:
ffffffc080206bd6: 97 35 00 00  	auipc	a1, 3
ffffffc080206bda: 13 86 a5 76  	addi	a2, a1, 1898
ffffffc080206bde: b1 45	li	a1, 12
ffffffc080206be0: 97 d0 ff ff  	auipc	ra, 1048573
ffffffc080206be4: e7 80 60 de  	jalr	-538(ra)

ffffffc080206be8 <.Lpcrel_hi377>:
ffffffc080206be8: 17 35 00 00  	auipc	a0, 3
ffffffc080206bec: 13 05 05 70  	addi	a0, a0, 1792

ffffffc080206bf0 <.Lpcrel_hi378>:
ffffffc080206bf0: 97 35 00 00  	auipc	a1, 3
ffffffc080206bf4: 13 86 05 72  	addi	a2, a1, 1824
ffffffc080206bf8: 93 05 80 02  	li	a1, 40
ffffffc080206bfc: 97 c0 ff ff  	auipc	ra, 1048572
ffffffc080206c00: e7 80 40 4f  	jalr	1268(ra)

ffffffc080206c04 <.Lpcrel_hi370>:
ffffffc080206c04: 17 35 00 00  	auipc	a0, 3
ffffffc080206c08: 13 06 45 72  	addi	a2, a0, 1828
ffffffc080206c0c: ad 45	li	a1, 11
ffffffc080206c0e: 4e 85	mv	a0, s3
ffffffc080206c10: 97 d0 ff ff  	auipc	ra, 1048573
ffffffc080206c14: e7 80 60 db  	jalr	-586(ra)

ffffffc080206c18 <.Lpcrel_hi371>:
ffffffc080206c18: 17 35 00 00  	auipc	a0, 3
ffffffc080206c1c: 13 05 05 6d  	addi	a0, a0, 1744

ffffffc080206c20 <.Lpcrel_hi372>:
ffffffc080206c20: 97 35 00 00  	auipc	a1, 3
ffffffc080206c24: 13 86 05 6f  	addi	a2, a1, 1776
ffffffc080206c28: 93 05 80 02  	li	a1, 40
ffffffc080206c2c: 97 c0 ff ff  	auipc	ra, 1048572
ffffffc080206c30: e7 80 40 4c  	jalr	1220(ra)

ffffffc080206c34 <.Lpcrel_hi379>:
ffffffc080206c34: 17 35 00 00  	auipc	a0, 3
ffffffc080206c38: 13 05 45 50  	addi	a0, a0, 1284
ffffffc080206c3c: 97 d0 ff ff  	auipc	ra, 1048573
ffffffc080206c40: e7 80 00 e5  	jalr	-432(ra)

ffffffc080206c44 <.Lpcrel_hi380>:
ffffffc080206c44: 17 35 00 00  	auipc	a0, 3
ffffffc080206c48: 13 05 85 59  	addi	a0, a0, 1432

ffffffc080206c4c <.Lpcrel_hi381>:
ffffffc080206c4c: 97 35 00 00  	auipc	a1, 3
ffffffc080206c50: 13 86 45 5c  	addi	a2, a1, 1476
ffffffc080206c54: 93 05 00 03  	li	a1, 48
ffffffc080206c58: 97 c0 ff ff  	auipc	ra, 1048572
ffffffc080206c5c: e7 80 80 49  	jalr	1176(ra)

ffffffc080206c60 <.Lpcrel_hi382>:
ffffffc080206c60: 17 35 00 00  	auipc	a0, 3
ffffffc080206c64: 13 05 05 a1  	addi	a0, a0, -1520

ffffffc080206c68 <.Lpcrel_hi383>:
ffffffc080206c68: 97 35 00 00  	auipc	a1, 3
ffffffc080206c6c: 13 86 05 5c  	addi	a2, a1, 1472
ffffffc080206c70: 93 05 00 02  	li	a1, 32
ffffffc080206c74: 97 c0 ff ff  	auipc	ra, 1048572
ffffffc080206c78: e7 80 c0 47  	jalr	1148(ra)

ffffffc080206c7c <alloc::collections::btree::map::BTreeMap$LT$K$C$V$C$A$GT$::insert::h2dea4d61cc25111c>:
ffffffc080206c7c: 71 71	addi	sp, sp, -176
ffffffc080206c7e: 06 f5	sd	ra, 168(sp)
ffffffc080206c80: 22 f1	sd	s0, 160(sp)
ffffffc080206c82: 26 ed	sd	s1, 152(sp)
ffffffc080206c84: 4a e9	sd	s2, 144(sp)
ffffffc080206c86: 4e e5	sd	s3, 136(sp)
ffffffc080206c88: 52 e1	sd	s4, 128(sp)
ffffffc080206c8a: d6 fc	sd	s5, 120(sp)
ffffffc080206c8c: da f8	sd	s6, 112(sp)
ffffffc080206c8e: de f4	sd	s7, 104(sp)
ffffffc080206c90: e2 f0	sd	s8, 96(sp)
ffffffc080206c92: e6 ec	sd	s9, 88(sp)
ffffffc080206c94: ea e8	sd	s10, 80(sp)
ffffffc080206c96: ee e4	sd	s11, 72(sp)
ffffffc080206c98: 00 19	addi	s0, sp, 176
ffffffc080206c9a: 2a 89	mv	s2, a0
ffffffc080206c9c: 03 3b 05 00  	ld	s6, 0(a0)
ffffffc080206ca0: b2 89	mv	s3, a2
ffffffc080206ca2: 2e 8c	mv	s8, a1
ffffffc080206ca4: 63 0f 0b 04  	beqz	s6, 0xffffffc080206d02 <.Lpcrel_hi384>
ffffffc080206ca8: 03 38 89 00  	ld	a6, 8(s2)
ffffffc080206cac: 85 45	li	a1, 1
ffffffc080206cae: 03 56 ab 0b  	lhu	a2, 186(s6)
ffffffc080206cb2: 13 07 8b 00  	addi	a4, s6, 8
ffffffc080206cb6: 93 16 36 00  	slli	a3, a2, 3
ffffffc080206cba: fd 54	li	s1, -1
ffffffc080206cbc: 85 c6	beqz	a3, 0xffffffc080206ce4 <alloc::collections::btree::map::BTreeMap$LT$K$C$V$C$A$GT$::insert::h2dea4d61cc25111c+0x68>
ffffffc080206cbe: 1c 63	ld	a5, 0(a4)
ffffffc080206cc0: 21 07	addi	a4, a4, 8
ffffffc080206cc2: 33 35 fc 00  	sltu	a0, s8, a5
ffffffc080206cc6: b3 c7 87 01  	xor	a5, a5, s8
ffffffc080206cca: b3 37 f0 00  	snez	a5, a5
ffffffc080206cce: 33 05 a0 40  	neg	a0, a0
ffffffc080206cd2: c9 8f	or	a5, a5, a0
ffffffc080206cd4: 85 04	addi	s1, s1, 1
ffffffc080206cd6: e1 16	addi	a3, a3, -8
ffffffc080206cd8: e3 82 b7 fe  	beq	a5, a1, 0xffffffc080206cbc <alloc::collections::btree::map::BTreeMap$LT$K$C$V$C$A$GT$::insert::h2dea4d61cc25111c+0x40>
ffffffc080206cdc: 13 f5 f7 0f  	andi	a0, a5, 255
ffffffc080206ce0: 19 c9	beqz	a0, 0xffffffc080206cf6 <alloc::collections::btree::map::BTreeMap$LT$K$C$V$C$A$GT$::insert::h2dea4d61cc25111c+0x7a>
ffffffc080206ce2: 11 a0	j	0xffffffc080206ce6 <alloc::collections::btree::map::BTreeMap$LT$K$C$V$C$A$GT$::insert::h2dea4d61cc25111c+0x6a>
ffffffc080206ce4: b2 84	mv	s1, a2
ffffffc080206ce6: 63 0b 08 06  	beqz	a6, 0xffffffc080206d5c <.Lpcrel_hi384+0x5a>
ffffffc080206cea: 8e 04	slli	s1, s1, 3
ffffffc080206cec: da 94	add	s1, s1, s6
ffffffc080206cee: 03 bb 04 0c  	ld	s6, 192(s1)
ffffffc080206cf2: 7d 18	addi	a6, a6, -1
ffffffc080206cf4: 6d bf	j	0xffffffc080206cae <alloc::collections::btree::map::BTreeMap$LT$K$C$V$C$A$GT$::insert::h2dea4d61cc25111c+0x32>
ffffffc080206cf6: 8e 04	slli	s1, s1, 3
ffffffc080206cf8: da 94	add	s1, s1, s6
ffffffc080206cfa: ac 70	ld	a1, 96(s1)
ffffffc080206cfc: 23 b0 34 07  	sd	s3, 96(s1)
ffffffc080206d00: 35 a8	j	0xffffffc080206d3c <.Lpcrel_hi384+0x3a>

ffffffc080206d02 <.Lpcrel_hi384>:
ffffffc080206d02: 17 75 02 02  	auipc	a0, 8231
ffffffc080206d06: 03 45 e5 42  	lbu	a0, 1070(a0)
ffffffc080206d0a: 21 45	li	a0, 8
ffffffc080206d0c: 93 05 00 0c  	li	a1, 192
ffffffc080206d10: 97 d0 ff ff  	auipc	ra, 1048573
ffffffc080206d14: e7 80 e0 de  	jalr	-530(ra)
ffffffc080206d18: 63 0d 05 52  	beqz	a0, 0xffffffc080207252 <.Lpcrel_hi385+0x474>
ffffffc080206d1c: 81 45	li	a1, 0
ffffffc080206d1e: 23 30 05 00  	sd	zero, 0(a0)
ffffffc080206d22: 23 34 85 01  	sd	s8, 8(a0)
ffffffc080206d26: 05 46	li	a2, 1
ffffffc080206d28: 23 1d c5 0a  	sh	a2, 186(a0)
ffffffc080206d2c: 23 30 35 07  	sd	s3, 96(a0)
ffffffc080206d30: 23 30 a9 00  	sd	a0, 0(s2)
ffffffc080206d34: 23 34 09 00  	sd	zero, 8(s2)
ffffffc080206d38: 23 38 c9 00  	sd	a2, 16(s2)
ffffffc080206d3c: 2e 85	mv	a0, a1
ffffffc080206d3e: aa 70	ld	ra, 168(sp)
ffffffc080206d40: 0a 74	ld	s0, 160(sp)
ffffffc080206d42: ea 64	ld	s1, 152(sp)
ffffffc080206d44: 4a 69	ld	s2, 144(sp)
ffffffc080206d46: aa 69	ld	s3, 136(sp)
ffffffc080206d48: 0a 6a	ld	s4, 128(sp)
ffffffc080206d4a: e6 7a	ld	s5, 120(sp)
ffffffc080206d4c: 46 7b	ld	s6, 112(sp)
ffffffc080206d4e: a6 7b	ld	s7, 104(sp)
ffffffc080206d50: 06 7c	ld	s8, 96(sp)
ffffffc080206d52: e6 6c	ld	s9, 88(sp)
ffffffc080206d54: 46 6d	ld	s10, 80(sp)
ffffffc080206d56: a6 6d	ld	s11, 72(sp)
ffffffc080206d58: 4d 61	addi	sp, sp, 176
ffffffc080206d5a: 82 80	ret
ffffffc080206d5c: 83 5a ab 0b  	lhu	s5, 186(s6)
ffffffc080206d60: 2d 45	li	a0, 11
ffffffc080206d62: 63 fd aa 04  	bgeu	s5, a0, 0xffffffc080206dbc <.Lpcrel_hi384+0xba>
ffffffc080206d66: 13 85 14 00  	addi	a0, s1, 1
ffffffc080206d6a: 93 0b 8b 00  	addi	s7, s6, 8
ffffffc080206d6e: 63 ec aa 02  	bltu	s5, a0, 0xffffffc080206da6 <.Lpcrel_hi384+0xa4>
ffffffc080206d72: 93 9c 34 00  	slli	s9, s1, 3
ffffffc080206d76: b3 85 9b 01  	add	a1, s7, s9
ffffffc080206d7a: 13 1d 35 00  	slli	s10, a0, 3
ffffffc080206d7e: 33 85 ab 01  	add	a0, s7, s10
ffffffc080206d82: 33 8a 9a 40  	sub	s4, s5, s1
ffffffc080206d86: 0e 0a	slli	s4, s4, 3
ffffffc080206d88: 52 86	mv	a2, s4
ffffffc080206d8a: 97 10 00 00  	auipc	ra, 1
ffffffc080206d8e: e7 80 80 7d  	jalr	2008(ra)
ffffffc080206d92: 13 05 0b 06  	addi	a0, s6, 96
ffffffc080206d96: b3 05 95 01  	add	a1, a0, s9
ffffffc080206d9a: 6a 95	add	a0, a0, s10
ffffffc080206d9c: 52 86	mv	a2, s4
ffffffc080206d9e: 97 10 00 00  	auipc	ra, 1
ffffffc080206da2: e7 80 40 7c  	jalr	1988(ra)
ffffffc080206da6: 8e 04	slli	s1, s1, 3
ffffffc080206da8: a6 9b	add	s7, s7, s1
ffffffc080206daa: 23 b0 8b 01  	sd	s8, 0(s7)
ffffffc080206dae: 85 2a	addiw	s5, s5, 1
ffffffc080206db0: da 94	add	s1, s1, s6
ffffffc080206db2: 23 b0 34 07  	sd	s3, 96(s1)
ffffffc080206db6: 23 1d 5b 0b  	sh	s5, 186(s6)
ffffffc080206dba: d9 ae	j	0xffffffc080207190 <.Lpcrel_hi385+0x3b2>
ffffffc080206dbc: 85 4b	li	s7, 1
ffffffc080206dbe: 15 45	li	a0, 5
ffffffc080206dc0: 91 4c	li	s9, 4
ffffffc080206dc2: 63 ee a4 00  	bltu	s1, a0, 0xffffffc080206dde <.Lpcrel_hi385>
ffffffc080206dc6: 63 89 a4 00  	beq	s1, a0, 0xffffffc080206dd8 <.Lpcrel_hi384+0xd6>
ffffffc080206dca: 81 4b	li	s7, 0
ffffffc080206dcc: 99 4c	li	s9, 6
ffffffc080206dce: 63 97 94 01  	bne	s1, s9, 0xffffffc080206ddc <.Lpcrel_hi384+0xda>
ffffffc080206dd2: 81 44	li	s1, 0
ffffffc080206dd4: 95 4c	li	s9, 5
ffffffc080206dd6: 21 a0	j	0xffffffc080206dde <.Lpcrel_hi385>
ffffffc080206dd8: a6 8c	mv	s9, s1
ffffffc080206dda: 11 a0	j	0xffffffc080206dde <.Lpcrel_hi385>
ffffffc080206ddc: e5 14	addi	s1, s1, -7

ffffffc080206dde <.Lpcrel_hi385>:
ffffffc080206dde: 17 75 02 02  	auipc	a0, 8231
ffffffc080206de2: 23 30 a4 f6  	sd	a0, -160(s0)
ffffffc080206de6: 03 45 25 35  	lbu	a0, 850(a0)
ffffffc080206dea: 21 45	li	a0, 8
ffffffc080206dec: 93 05 00 0c  	li	a1, 192
ffffffc080206df0: 97 d0 ff ff  	auipc	ra, 1048573
ffffffc080206df4: e7 80 e0 d0  	jalr	-754(ra)
ffffffc080206df8: 63 0d 05 44  	beqz	a0, 0xffffffc080207252 <.Lpcrel_hi385+0x474>
ffffffc080206dfc: 2a 8a	mv	s4, a0
ffffffc080206dfe: 23 30 05 00  	sd	zero, 0(a0)
ffffffc080206e02: 23 1d 05 0a  	sh	zero, 186(a0)
ffffffc080206e06: 03 56 ab 0b  	lhu	a2, 186(s6)
ffffffc080206e0a: 13 c5 fc ff  	not	a0, s9
ffffffc080206e0e: 32 95	add	a0, a0, a2
ffffffc080206e10: b1 45	li	a1, 12
ffffffc080206e12: 23 1d aa 0a  	sh	a0, 186(s4)
ffffffc080206e16: 63 7a b5 4a  	bgeu	a0, a1, 0xffffffc0802072ca <.Lpcrel_hi386>
ffffffc080206e1a: 23 3c 24 f5  	sd	s2, -168(s0)
ffffffc080206e1e: 93 85 1c 00  	addi	a1, s9, 1
ffffffc080206e22: 0d 8e	sub	a2, a2, a1
ffffffc080206e24: 63 1c a6 4a  	bne	a2, a0, 0xffffffc0802072dc <.Lpcrel_hi387>
ffffffc080206e28: 93 06 8b 00  	addi	a3, s6, 8
ffffffc080206e2c: 13 96 3c 00  	slli	a2, s9, 3
ffffffc080206e30: 33 87 c6 00  	add	a4, a3, a2
ffffffc080206e34: 18 63	ld	a4, 0(a4)
ffffffc080206e36: 23 34 e4 f8  	sd	a4, -120(s0)
ffffffc080206e3a: 13 0d 0b 06  	addi	s10, s6, 96
ffffffc080206e3e: 6a 96	add	a2, a2, s10
ffffffc080206e40: 10 62	ld	a2, 0(a2)
ffffffc080206e42: 23 30 c4 f8  	sd	a2, -128(s0)
ffffffc080206e46: 13 06 8a 00  	addi	a2, s4, 8
ffffffc080206e4a: 93 9d 35 00  	slli	s11, a1, 3
ffffffc080206e4e: b3 85 b6 01  	add	a1, a3, s11
ffffffc080206e52: 93 1a 35 00  	slli	s5, a0, 3
ffffffc080206e56: 32 85	mv	a0, a2
ffffffc080206e58: 56 86	mv	a2, s5
ffffffc080206e5a: 97 10 00 00  	auipc	ra, 1
ffffffc080206e5e: e7 80 c0 55  	jalr	1372(ra)
ffffffc080206e62: b3 05 bd 01  	add	a1, s10, s11
ffffffc080206e66: 13 05 0a 06  	addi	a0, s4, 96
ffffffc080206e6a: 56 86	mv	a2, s5
ffffffc080206e6c: 97 10 00 00  	auipc	ra, 1
ffffffc080206e70: e7 80 a0 54  	jalr	1354(ra)
ffffffc080206e74: 23 1d 9b 0b  	sh	s9, 186(s6)
ffffffc080206e78: da 8c	mv	s9, s6
ffffffc080206e7a: 63 93 0b 00  	bnez	s7, 0xffffffc080206e80 <.Lpcrel_hi385+0xa2>
ffffffc080206e7e: d2 8c	mv	s9, s4
ffffffc080206e80: 83 db ac 0b  	lhu	s7, 186(s9)
ffffffc080206e84: 93 8d 8c 00  	addi	s11, s9, 8
ffffffc080206e88: 13 9d 34 00  	slli	s10, s1, 3
ffffffc080206e8c: 63 fa 74 03  	bgeu	s1, s7, 0xffffffc080206ec0 <.Lpcrel_hi385+0xe2>
ffffffc080206e90: b3 85 ad 01  	add	a1, s11, s10
ffffffc080206e94: 93 0a 8d 00  	addi	s5, s10, 8
ffffffc080206e98: 33 85 5d 01  	add	a0, s11, s5
ffffffc080206e9c: b3 84 9b 40  	sub	s1, s7, s1
ffffffc080206ea0: 8e 04	slli	s1, s1, 3
ffffffc080206ea2: 26 86	mv	a2, s1
ffffffc080206ea4: 97 10 00 00  	auipc	ra, 1
ffffffc080206ea8: e7 80 e0 6b  	jalr	1726(ra)
ffffffc080206eac: 13 85 0c 06  	addi	a0, s9, 96
ffffffc080206eb0: b3 05 a5 01  	add	a1, a0, s10
ffffffc080206eb4: 56 95	add	a0, a0, s5
ffffffc080206eb6: 26 86	mv	a2, s1
ffffffc080206eb8: 97 10 00 00  	auipc	ra, 1
ffffffc080206ebc: e7 80 a0 6a  	jalr	1706(ra)
ffffffc080206ec0: ea 9d	add	s11, s11, s10
ffffffc080206ec2: 23 b0 8d 01  	sd	s8, 0(s11)
ffffffc080206ec6: 85 2b	addiw	s7, s7, 1
ffffffc080206ec8: 66 9d	add	s10, s10, s9
ffffffc080206eca: 23 30 3d 07  	sd	s3, 96(s10)
ffffffc080206ece: 23 9d 7c 0b  	sh	s7, 186(s9)
ffffffc080206ed2: 03 35 0b 00  	ld	a0, 0(s6)
ffffffc080206ed6: 63 03 05 22  	beqz	a0, 0xffffffc0802070fc <.Lpcrel_hi385+0x31e>
ffffffc080206eda: 23 3c 04 f6  	sd	zero, -136(s0)
ffffffc080206ede: 15 46	li	a2, 5
ffffffc080206ee0: 52 8c	mv	s8, s4
ffffffc080206ee2: 83 36 04 f8  	ld	a3, -128(s0)
ffffffc080206ee6: 03 39 84 f8  	ld	s2, -120(s0)
ffffffc080206eea: 29 a8	j	0xffffffc080206f04 <.Lpcrel_hi385+0x126>
ffffffc080206eec: 03 35 0b 00  	ld	a0, 0(s6)
ffffffc080206ef0: 52 8c	mv	s8, s4
ffffffc080206ef2: 83 3b 04 f8  	ld	s7, -128(s0)
ffffffc080206ef6: de 86	mv	a3, s7
ffffffc080206ef8: 83 34 84 f8  	ld	s1, -120(s0)
ffffffc080206efc: 26 89	mv	s2, s1
ffffffc080206efe: 15 46	li	a2, 5
ffffffc080206f00: 63 04 05 20  	beqz	a0, 0xffffffc080207108 <.Lpcrel_hi385+0x32a>
ffffffc080206f04: da 85	mv	a1, s6
ffffffc080206f06: 2a 8b	mv	s6, a0
ffffffc080206f08: 83 59 a5 0b  	lhu	s3, 186(a0)
ffffffc080206f0c: 03 dd 85 0b  	lhu	s10, 184(a1)
ffffffc080206f10: 2d 45	li	a0, 11
ffffffc080206f12: 63 e6 a9 28  	bltu	s3, a0, 0xffffffc08020719e <.Lpcrel_hi385+0x3c0>
ffffffc080206f16: 85 4b	li	s7, 1
ffffffc080206f18: 23 38 d4 f6  	sd	a3, -144(s0)
ffffffc080206f1c: 63 76 cd 00  	bgeu	s10, a2, 0xffffffc080206f28 <.Lpcrel_hi385+0x14a>
ffffffc080206f20: 23 38 a4 f9  	sd	s10, -112(s0)
ffffffc080206f24: 11 4d	li	s10, 4
ffffffc080206f26: 15 a0	j	0xffffffc080206f4a <.Lpcrel_hi385+0x16c>
ffffffc080206f28: 63 0a cd 00  	beq	s10, a2, 0xffffffc080206f3c <.Lpcrel_hi385+0x15e>
ffffffc080206f2c: 81 4b	li	s7, 0
ffffffc080206f2e: 19 45	li	a0, 6
ffffffc080206f30: 63 19 ad 00  	bne	s10, a0, 0xffffffc080206f42 <.Lpcrel_hi385+0x164>
ffffffc080206f34: 23 38 04 f8  	sd	zero, -112(s0)
ffffffc080206f38: 15 4d	li	s10, 5
ffffffc080206f3a: 01 a8	j	0xffffffc080206f4a <.Lpcrel_hi385+0x16c>
ffffffc080206f3c: 23 38 a4 f9  	sd	s10, -112(s0)
ffffffc080206f40: 29 a0	j	0xffffffc080206f4a <.Lpcrel_hi385+0x16c>
ffffffc080206f42: 65 1d	addi	s10, s10, -7
ffffffc080206f44: 23 38 a4 f9  	sd	s10, -112(s0)
ffffffc080206f48: 19 4d	li	s10, 6
ffffffc080206f4a: 03 35 04 f6  	ld	a0, -160(s0)
ffffffc080206f4e: 03 45 25 35  	lbu	a0, 850(a0)
ffffffc080206f52: 21 45	li	a0, 8
ffffffc080206f54: 93 05 00 12  	li	a1, 288
ffffffc080206f58: 97 d0 ff ff  	auipc	ra, 1048573
ffffffc080206f5c: e7 80 60 ba  	jalr	-1114(ra)
ffffffc080206f60: 63 00 05 30  	beqz	a0, 0xffffffc080207260 <.Lpcrel_hi385+0x482>
ffffffc080206f64: 2a 8a	mv	s4, a0
ffffffc080206f66: 23 34 84 f7  	sd	s8, -152(s0)
ffffffc080206f6a: 23 30 05 00  	sd	zero, 0(a0)
ffffffc080206f6e: 23 1d 05 0a  	sh	zero, 186(a0)
ffffffc080206f72: 83 55 ab 0b  	lhu	a1, 186(s6)
ffffffc080206f76: 13 45 fd ff  	not	a0, s10
ffffffc080206f7a: 2e 95	add	a0, a0, a1
ffffffc080206f7c: 23 1d aa 0a  	sh	a0, 186(s4)
ffffffc080206f80: 31 46	li	a2, 12
ffffffc080206f82: 63 76 c5 2e  	bgeu	a0, a2, 0xffffffc08020726e <.Lpcrel_hi389>
ffffffc080206f86: 13 0c 1d 00  	addi	s8, s10, 1
ffffffc080206f8a: b3 85 85 41  	sub	a1, a1, s8
ffffffc080206f8e: 63 99 a5 2e  	bne	a1, a0, 0xffffffc080207280 <.Lpcrel_hi390>
ffffffc080206f92: 93 05 8b 00  	addi	a1, s6, 8
ffffffc080206f96: 13 16 3d 00  	slli	a2, s10, 3
ffffffc080206f9a: b3 86 c5 00  	add	a3, a1, a2
ffffffc080206f9e: 83 bc 06 00  	ld	s9, 0(a3)
ffffffc080206fa2: 93 0a 0b 06  	addi	s5, s6, 96
ffffffc080206fa6: 56 96	add	a2, a2, s5
ffffffc080206fa8: 83 3d 06 00  	ld	s11, 0(a2)
ffffffc080206fac: 13 06 8a 00  	addi	a2, s4, 8
ffffffc080206fb0: 0e 0c	slli	s8, s8, 3
ffffffc080206fb2: e2 95	add	a1, a1, s8
ffffffc080206fb4: 93 14 35 00  	slli	s1, a0, 3
ffffffc080206fb8: 32 85	mv	a0, a2
ffffffc080206fba: 26 86	mv	a2, s1
ffffffc080206fbc: 97 10 00 00  	auipc	ra, 1
ffffffc080206fc0: e7 80 a0 3f  	jalr	1018(ra)
ffffffc080206fc4: b3 85 8a 01  	add	a1, s5, s8
ffffffc080206fc8: 13 05 0a 06  	addi	a0, s4, 96
ffffffc080206fcc: 26 86	mv	a2, s1
ffffffc080206fce: 97 10 00 00  	auipc	ra, 1
ffffffc080206fd2: e7 80 80 3e  	jalr	1000(ra)
ffffffc080206fd6: 23 1d ab 0b  	sh	s10, 186(s6)
ffffffc080206fda: 83 54 aa 0b  	lhu	s1, 186(s4)
ffffffc080206fde: 13 85 14 00  	addi	a0, s1, 1
ffffffc080206fe2: b1 45	li	a1, 12
ffffffc080206fe4: 63 fc b4 2a  	bgeu	s1, a1, 0xffffffc08020729c <.Lpcrel_hi392>
ffffffc080206fe8: 33 86 a9 41  	sub	a2, s3, s10
ffffffc080206fec: 63 11 a6 2c  	bne	a2, a0, 0xffffffc0802072ae <.Lpcrel_hi393>
ffffffc080206ff0: 03 35 84 f7  	ld	a0, -136(s0)
ffffffc080206ff4: 05 05	addi	a0, a0, 1
ffffffc080206ff6: 23 3c a4 f6  	sd	a0, -136(s0)
ffffffc080206ffa: 5a 9c	add	s8, s8, s6
ffffffc080206ffc: 93 05 0c 0c  	addi	a1, s8, 192
ffffffc080207000: 93 09 0a 0c  	addi	s3, s4, 192
ffffffc080207004: 0e 06	slli	a2, a2, 3
ffffffc080207006: 4e 85	mv	a0, s3
ffffffc080207008: 97 10 00 00  	auipc	ra, 1
ffffffc08020700c: e7 80 e0 3a  	jalr	942(ra)
ffffffc080207010: 01 45	li	a0, 0
ffffffc080207012: 93 15 35 00  	slli	a1, a0, 3
ffffffc080207016: ce 95	add	a1, a1, s3
ffffffc080207018: 8c 61	ld	a1, 0(a1)
ffffffc08020701a: 33 36 95 00  	sltu	a2, a0, s1
ffffffc08020701e: 93 46 16 00  	xori	a3, a2, 1
ffffffc080207022: 23 9c a5 0a  	sh	a0, 184(a1)
ffffffc080207026: 32 95	add	a0, a0, a2
ffffffc080207028: 33 b6 a4 00  	sltu	a2, s1, a0
ffffffc08020702c: 55 8e	or	a2, a2, a3
ffffffc08020702e: 23 b0 45 01  	sd	s4, 0(a1)
ffffffc080207032: 65 d2	beqz	a2, 0xffffffc080207012 <.Lpcrel_hi385+0x234>
ffffffc080207034: 23 30 b4 f9  	sd	s11, -128(s0)
ffffffc080207038: 23 34 94 f9  	sd	s9, -120(s0)
ffffffc08020703c: 5a 8d	mv	s10, s6
ffffffc08020703e: 63 93 0b 00  	bnez	s7, 0xffffffc080207044 <.Lpcrel_hi385+0x266>
ffffffc080207042: 52 8d	mv	s10, s4
ffffffc080207044: 83 5b ad 0b  	lhu	s7, 186(s10)
ffffffc080207048: 93 0a 8d 00  	addi	s5, s10, 8
ffffffc08020704c: 03 35 04 f9  	ld	a0, -112(s0)
ffffffc080207050: 93 04 15 00  	addi	s1, a0, 1
ffffffc080207054: 93 1d 35 00  	slli	s11, a0, 3
ffffffc080207058: 93 9c 34 00  	slli	s9, s1, 3
ffffffc08020705c: 33 8c ab 40  	sub	s8, s7, a0
ffffffc080207060: 63 e7 9b 02  	bltu	s7, s1, 0xffffffc08020708e <.Lpcrel_hi385+0x2b0>
ffffffc080207064: b3 85 ba 01  	add	a1, s5, s11
ffffffc080207068: 33 85 9a 01  	add	a0, s5, s9
ffffffc08020706c: 93 19 3c 00  	slli	s3, s8, 3
ffffffc080207070: 4e 86	mv	a2, s3
ffffffc080207072: 97 10 00 00  	auipc	ra, 1
ffffffc080207076: e7 80 00 4f  	jalr	1264(ra)
ffffffc08020707a: 13 05 0d 06  	addi	a0, s10, 96
ffffffc08020707e: b3 05 b5 01  	add	a1, a0, s11
ffffffc080207082: 66 95	add	a0, a0, s9
ffffffc080207084: 4e 86	mv	a2, s3
ffffffc080207086: 97 10 00 00  	auipc	ra, 1
ffffffc08020708a: e7 80 c0 4d  	jalr	1244(ra)
ffffffc08020708e: ee 9a	add	s5, s5, s11
ffffffc080207090: 23 b0 2a 01  	sd	s2, 0(s5)
ffffffc080207094: ea 9d	add	s11, s11, s10
ffffffc080207096: 03 35 04 f7  	ld	a0, -144(s0)
ffffffc08020709a: 23 b0 ad 06  	sd	a0, 96(s11)
ffffffc08020709e: 93 89 2b 00  	addi	s3, s7, 2
ffffffc0802070a2: 03 35 04 f9  	ld	a0, -112(s0)
ffffffc0802070a6: 09 05	addi	a0, a0, 2
ffffffc0802070a8: 93 0a 0d 0c  	addi	s5, s10, 192
ffffffc0802070ac: 63 7c 35 01  	bgeu	a0, s3, 0xffffffc0802070c4 <.Lpcrel_hi385+0x2e6>
ffffffc0802070b0: b3 85 9a 01  	add	a1, s5, s9
ffffffc0802070b4: 0e 05	slli	a0, a0, 3
ffffffc0802070b6: 56 95	add	a0, a0, s5
ffffffc0802070b8: 13 16 3c 00  	slli	a2, s8, 3
ffffffc0802070bc: 97 10 00 00  	auipc	ra, 1
ffffffc0802070c0: e7 80 60 4a  	jalr	1190(ra)
ffffffc0802070c4: 13 85 1b 00  	addi	a0, s7, 1
ffffffc0802070c8: e6 9a	add	s5, s5, s9
ffffffc0802070ca: 83 35 84 f6  	ld	a1, -152(s0)
ffffffc0802070ce: 23 b0 ba 00  	sd	a1, 0(s5)
ffffffc0802070d2: 23 1d ad 0a  	sh	a0, 186(s10)
ffffffc0802070d6: 89 46	li	a3, 2
ffffffc0802070d8: e3 fa 34 e1  	bgeu	s1, s3, 0xffffffc080206eec <.Lpcrel_hi385+0x10e>
ffffffc0802070dc: 13 85 8d 0c  	addi	a0, s11, 200
ffffffc0802070e0: b3 05 70 41  	neg	a1, s7
ffffffc0802070e4: 10 61	ld	a2, 0(a0)
ffffffc0802070e6: 23 1c 96 0a  	sh	s1, 184(a2)
ffffffc0802070ea: 85 04	addi	s1, s1, 1
ffffffc0802070ec: 23 30 a6 01  	sd	s10, 0(a2)
ffffffc0802070f0: 33 86 95 00  	add	a2, a1, s1
ffffffc0802070f4: 21 05	addi	a0, a0, 8
ffffffc0802070f6: e3 17 d6 fe  	bne	a2, a3, 0xffffffc0802070e4 <.Lpcrel_hi385+0x306>
ffffffc0802070fa: cd bb	j	0xffffffc080206eec <.Lpcrel_hi385+0x10e>
ffffffc0802070fc: 23 3c 04 f6  	sd	zero, -136(s0)
ffffffc080207100: 83 34 84 f8  	ld	s1, -120(s0)
ffffffc080207104: 83 3b 04 f8  	ld	s7, -128(s0)
ffffffc080207108: 03 39 84 f5  	ld	s2, -168(s0)
ffffffc08020710c: 83 3a 09 00  	ld	s5, 0(s2)
ffffffc080207110: 63 84 0a 1e  	beqz	s5, 0xffffffc0802072f8 <.Lpcrel_hi395>
ffffffc080207114: 83 39 89 00  	ld	s3, 8(s2)
ffffffc080207118: 03 35 04 f6  	ld	a0, -160(s0)
ffffffc08020711c: 03 45 25 35  	lbu	a0, 850(a0)
ffffffc080207120: 21 45	li	a0, 8
ffffffc080207122: 93 05 00 12  	li	a1, 288
ffffffc080207126: 97 d0 ff ff  	auipc	ra, 1048573
ffffffc08020712a: e7 80 80 9d  	jalr	-1576(ra)
ffffffc08020712e: 63 09 05 12  	beqz	a0, 0xffffffc080207260 <.Lpcrel_hi385+0x482>
ffffffc080207132: 23 30 05 00  	sd	zero, 0(a0)
ffffffc080207136: 23 1d 05 0a  	sh	zero, 186(a0)
ffffffc08020713a: 23 30 55 0d  	sd	s5, 192(a0)
ffffffc08020713e: 93 85 19 00  	addi	a1, s3, 1
ffffffc080207142: 23 b0 aa 00  	sd	a0, 0(s5)
ffffffc080207146: 23 9c 0a 0a  	sh	zero, 184(s5)
ffffffc08020714a: 23 30 a9 00  	sd	a0, 0(s2)
ffffffc08020714e: 23 34 b9 00  	sd	a1, 8(s2)
ffffffc080207152: 83 35 84 f7  	ld	a1, -136(s0)
ffffffc080207156: 63 99 b9 1a  	bne	s3, a1, 0xffffffc080207308 <.Lpcrel_hi396>
ffffffc08020715a: 83 55 a5 0b  	lhu	a1, 186(a0)
ffffffc08020715e: 2d 46	li	a2, 11
ffffffc080207160: 63 f2 c5 1c  	bgeu	a1, a2, 0xffffffc080207324 <.Lpcrel_hi398>
ffffffc080207164: 13 06 05 0c  	addi	a2, a0, 192
ffffffc080207168: 9b 86 15 00  	addiw	a3, a1, 1
ffffffc08020716c: 23 1d d5 0a  	sh	a3, 186(a0)
ffffffc080207170: 93 96 35 00  	slli	a3, a1, 3
ffffffc080207174: aa 96	add	a3, a3, a0
ffffffc080207176: 84 e6	sd	s1, 8(a3)
ffffffc080207178: 23 b0 76 07  	sd	s7, 96(a3)
ffffffc08020717c: 85 05	addi	a1, a1, 1
ffffffc08020717e: 93 96 35 00  	slli	a3, a1, 3
ffffffc080207182: 36 96	add	a2, a2, a3
ffffffc080207184: 23 30 46 01  	sd	s4, 0(a2)
ffffffc080207188: 23 30 aa 00  	sd	a0, 0(s4)
ffffffc08020718c: 23 1c ba 0a  	sh	a1, 184(s4)
ffffffc080207190: 03 35 09 01  	ld	a0, 16(s2)
ffffffc080207194: 81 45	li	a1, 0
ffffffc080207196: 05 05	addi	a0, a0, 1
ffffffc080207198: 23 38 a9 00  	sd	a0, 16(s2)
ffffffc08020719c: 45 b6	j	0xffffffc080206d3c <.Lpcrel_hi384+0x3a>
ffffffc08020719e: 93 85 19 00  	addi	a1, s3, 1
ffffffc0802071a2: 13 05 8b 00  	addi	a0, s6, 8
ffffffc0802071a6: 93 04 1d 00  	addi	s1, s10, 1
ffffffc0802071aa: 93 1d 3d 00  	slli	s11, s10, 3
ffffffc0802071ae: b3 0a b5 01  	add	s5, a0, s11
ffffffc0802071b2: 93 9c 34 00  	slli	s9, s1, 3
ffffffc0802071b6: 63 7c 3d 05  	bgeu	s10, s3, 0xffffffc08020720e <.Lpcrel_hi385+0x430>
ffffffc0802071ba: 66 95	add	a0, a0, s9
ffffffc0802071bc: b3 8b a9 41  	sub	s7, s3, s10
ffffffc0802071c0: 8e 0b	slli	s7, s7, 3
ffffffc0802071c2: 23 38 b4 f8  	sd	a1, -112(s0)
ffffffc0802071c6: d6 85	mv	a1, s5
ffffffc0802071c8: 5e 86	mv	a2, s7
ffffffc0802071ca: 36 8d	mv	s10, a3
ffffffc0802071cc: 97 10 00 00  	auipc	ra, 1
ffffffc0802071d0: e7 80 60 39  	jalr	918(ra)
ffffffc0802071d4: 13 05 0b 06  	addi	a0, s6, 96
ffffffc0802071d8: 33 0a b5 01  	add	s4, a0, s11
ffffffc0802071dc: 66 95	add	a0, a0, s9
ffffffc0802071de: d2 85	mv	a1, s4
ffffffc0802071e0: 5e 86	mv	a2, s7
ffffffc0802071e2: 97 10 00 00  	auipc	ra, 1
ffffffc0802071e6: e7 80 00 38  	jalr	896(ra)
ffffffc0802071ea: 23 b0 2a 01  	sd	s2, 0(s5)
ffffffc0802071ee: 23 30 aa 01  	sd	s10, 0(s4)
ffffffc0802071f2: 13 05 0b 0c  	addi	a0, s6, 192
ffffffc0802071f6: b3 05 95 01  	add	a1, a0, s9
ffffffc0802071fa: 6e 95	add	a0, a0, s11
ffffffc0802071fc: 41 05	addi	a0, a0, 16
ffffffc0802071fe: 5e 86	mv	a2, s7
ffffffc080207200: 97 10 00 00  	auipc	ra, 1
ffffffc080207204: e7 80 20 36  	jalr	866(ra)
ffffffc080207208: 83 35 04 f9  	ld	a1, -112(s0)
ffffffc08020720c: 31 a0	j	0xffffffc080207218 <.Lpcrel_hi385+0x43a>
ffffffc08020720e: 23 b0 2a 01  	sd	s2, 0(s5)
ffffffc080207212: 33 05 bb 01  	add	a0, s6, s11
ffffffc080207216: 34 f1	sd	a3, 96(a0)
ffffffc080207218: 03 39 84 f5  	ld	s2, -168(s0)
ffffffc08020721c: da 9c	add	s9, s9, s6
ffffffc08020721e: 13 85 29 00  	addi	a0, s3, 2
ffffffc080207222: 23 b0 8c 0d  	sd	s8, 192(s9)
ffffffc080207226: 23 1d bb 0a  	sh	a1, 186(s6)
ffffffc08020722a: e3 f3 a4 f6  	bgeu	s1, a0, 0xffffffc080207190 <.Lpcrel_hi385+0x3b2>
ffffffc08020722e: da 9d	add	s11, s11, s6
ffffffc080207230: 13 85 8d 0c  	addi	a0, s11, 200
ffffffc080207234: b3 05 30 41  	neg	a1, s3
ffffffc080207238: 09 46	li	a2, 2
ffffffc08020723a: 14 61	ld	a3, 0(a0)
ffffffc08020723c: 23 9c 96 0a  	sh	s1, 184(a3)
ffffffc080207240: 85 04	addi	s1, s1, 1
ffffffc080207242: 23 b0 66 01  	sd	s6, 0(a3)
ffffffc080207246: b3 86 95 00  	add	a3, a1, s1
ffffffc08020724a: 21 05	addi	a0, a0, 8
ffffffc08020724c: e3 97 c6 fe  	bne	a3, a2, 0xffffffc08020723a <.Lpcrel_hi385+0x45c>
ffffffc080207250: 81 b7	j	0xffffffc080207190 <.Lpcrel_hi385+0x3b2>
ffffffc080207252: 21 45	li	a0, 8
ffffffc080207254: 93 05 00 0c  	li	a1, 192
ffffffc080207258: 97 b0 ff ff  	auipc	ra, 1048571
ffffffc08020725c: e7 80 60 28  	jalr	646(ra)
ffffffc080207260: 21 45	li	a0, 8
ffffffc080207262: 93 05 00 12  	li	a1, 288
ffffffc080207266: 97 b0 ff ff  	auipc	ra, 1048571
ffffffc08020726a: e7 80 80 27  	jalr	632(ra)

ffffffc08020726e <.Lpcrel_hi389>:
ffffffc08020726e: 97 35 00 00  	auipc	a1, 3
ffffffc080207272: 13 86 a5 0b  	addi	a2, a1, 186
ffffffc080207276: ad 45	li	a1, 11
ffffffc080207278: 97 c0 ff ff  	auipc	ra, 1048572
ffffffc08020727c: e7 80 e0 74  	jalr	1870(ra)

ffffffc080207280 <.Lpcrel_hi390>:
ffffffc080207280: 17 35 00 00  	auipc	a0, 3
ffffffc080207284: 13 05 85 06  	addi	a0, a0, 104

ffffffc080207288 <.Lpcrel_hi391>:
ffffffc080207288: 97 35 00 00  	auipc	a1, 3
ffffffc08020728c: 13 86 85 08  	addi	a2, a1, 136
ffffffc080207290: 93 05 80 02  	li	a1, 40
ffffffc080207294: 97 c0 ff ff  	auipc	ra, 1048572
ffffffc080207298: e7 80 c0 e5  	jalr	-420(ra)

ffffffc08020729c <.Lpcrel_hi392>:
ffffffc08020729c: 97 35 00 00  	auipc	a1, 3
ffffffc0802072a0: 13 86 45 0a  	addi	a2, a1, 164
ffffffc0802072a4: b1 45	li	a1, 12
ffffffc0802072a6: 97 c0 ff ff  	auipc	ra, 1048572
ffffffc0802072aa: e7 80 00 72  	jalr	1824(ra)

ffffffc0802072ae <.Lpcrel_hi393>:
ffffffc0802072ae: 17 35 00 00  	auipc	a0, 3
ffffffc0802072b2: 13 05 a5 03  	addi	a0, a0, 58

ffffffc0802072b6 <.Lpcrel_hi394>:
ffffffc0802072b6: 97 35 00 00  	auipc	a1, 3
ffffffc0802072ba: 13 86 a5 05  	addi	a2, a1, 90
ffffffc0802072be: 93 05 80 02  	li	a1, 40
ffffffc0802072c2: 97 c0 ff ff  	auipc	ra, 1048572
ffffffc0802072c6: e7 80 e0 e2  	jalr	-466(ra)

ffffffc0802072ca <.Lpcrel_hi386>:
ffffffc0802072ca: 97 35 00 00  	auipc	a1, 3
ffffffc0802072ce: 13 86 e5 05  	addi	a2, a1, 94
ffffffc0802072d2: ad 45	li	a1, 11
ffffffc0802072d4: 97 c0 ff ff  	auipc	ra, 1048572
ffffffc0802072d8: e7 80 20 6f  	jalr	1778(ra)

ffffffc0802072dc <.Lpcrel_hi387>:
ffffffc0802072dc: 17 35 00 00  	auipc	a0, 3
ffffffc0802072e0: 13 05 c5 00  	addi	a0, a0, 12

ffffffc0802072e4 <.Lpcrel_hi388>:
ffffffc0802072e4: 97 35 00 00  	auipc	a1, 3
ffffffc0802072e8: 13 86 c5 02  	addi	a2, a1, 44
ffffffc0802072ec: 93 05 80 02  	li	a1, 40
ffffffc0802072f0: 97 c0 ff ff  	auipc	ra, 1048572
ffffffc0802072f4: e7 80 00 e0  	jalr	-512(ra)

ffffffc0802072f8 <.Lpcrel_hi395>:
ffffffc0802072f8: 17 35 00 00  	auipc	a0, 3
ffffffc0802072fc: 13 05 05 e4  	addi	a0, a0, -448
ffffffc080207300: 97 c0 ff ff  	auipc	ra, 1048572
ffffffc080207304: e7 80 c0 78  	jalr	1932(ra)

ffffffc080207308 <.Lpcrel_hi396>:
ffffffc080207308: 17 35 00 00  	auipc	a0, 3
ffffffc08020730c: 13 05 45 ed  	addi	a0, a0, -300

ffffffc080207310 <.Lpcrel_hi397>:
ffffffc080207310: 97 35 00 00  	auipc	a1, 3
ffffffc080207314: 13 86 05 f0  	addi	a2, a1, -256
ffffffc080207318: 93 05 00 03  	li	a1, 48
ffffffc08020731c: 97 c0 ff ff  	auipc	ra, 1048572
ffffffc080207320: e7 80 40 dd  	jalr	-556(ra)

ffffffc080207324 <.Lpcrel_hi398>:
ffffffc080207324: 17 25 00 00  	auipc	a0, 2
ffffffc080207328: 13 05 c5 34  	addi	a0, a0, 844

ffffffc08020732c <.Lpcrel_hi399>:
ffffffc08020732c: 97 35 00 00  	auipc	a1, 3
ffffffc080207330: 13 86 c5 ef  	addi	a2, a1, -260
ffffffc080207334: 93 05 00 02  	li	a1, 32
ffffffc080207338: 97 c0 ff ff  	auipc	ra, 1048572
ffffffc08020733c: e7 80 80 db  	jalr	-584(ra)

ffffffc080207340 <core::ops::function::FnOnce::call_once::h60444a55d2d35952>:
ffffffc080207340: 13 01 01 c9  	addi	sp, sp, -880
ffffffc080207344: 23 34 11 36  	sd	ra, 872(sp)
ffffffc080207348: 23 30 81 36  	sd	s0, 864(sp)
ffffffc08020734c: 23 3c 91 34  	sd	s1, 856(sp)
ffffffc080207350: 23 38 21 35  	sd	s2, 848(sp)
ffffffc080207354: 23 34 31 35  	sd	s3, 840(sp)
ffffffc080207358: 23 30 41 35  	sd	s4, 832(sp)
ffffffc08020735c: 23 3c 51 33  	sd	s5, 824(sp)
ffffffc080207360: 23 38 61 33  	sd	s6, 816(sp)
ffffffc080207364: 23 34 71 33  	sd	s7, 808(sp)
ffffffc080207368: 23 30 81 33  	sd	s8, 800(sp)
ffffffc08020736c: 23 3c 91 31  	sd	s9, 792(sp)
ffffffc080207370: 23 38 a1 31  	sd	s10, 784(sp)
ffffffc080207374: 23 34 b1 31  	sd	s11, 776(sp)
ffffffc080207378: 80 1e	addi	s0, sp, 880
ffffffc08020737a: 2a 8a	mv	s4, a0
ffffffc08020737c: 13 05 84 cc  	addi	a0, s0, -824
ffffffc080207380: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080207384: e7 80 20 98  	jalr	-1662(ra)
ffffffc080207388: 03 35 84 cc  	ld	a0, -824(s0)
ffffffc08020738c: e3 00 05 42  	beqz	a0, 0xffffffc080207fac <.Lpcrel_hi400>
ffffffc080207390: 83 39 04 cd  	ld	s3, -816(s0)

ffffffc080207394 <.Lpcrel_hi401>:
ffffffc080207394: 17 79 02 02  	auipc	s2, 8231
ffffffc080207398: 03 45 c9 d9  	lbu	a0, -612(s2)
ffffffc08020739c: 21 45	li	a0, 8
ffffffc08020739e: a1 45	li	a1, 8
ffffffc0802073a0: 97 c0 ff ff  	auipc	ra, 1048572
ffffffc0802073a4: e7 80 e0 75  	jalr	1886(ra)
ffffffc0802073a8: e3 0a 05 40  	beqz	a0, 0xffffffc080207fbc <.Lpcrel_hi400+0x10>
ffffffc0802073ac: aa 84	mv	s1, a0
ffffffc0802073ae: 23 30 35 01  	sd	s3, 0(a0)
ffffffc0802073b2: 03 45 c9 d9  	lbu	a0, -612(s2)
ffffffc0802073b6: 21 45	li	a0, 8
ffffffc0802073b8: 93 05 00 03  	li	a1, 48
ffffffc0802073bc: 21 49	li	s2, 8
ffffffc0802073be: 97 c0 ff ff  	auipc	ra, 1048572
ffffffc0802073c2: e7 80 00 74  	jalr	1856(ra)
ffffffc0802073c6: e3 01 05 40  	beqz	a0, 0xffffffc080207fc8 <.Lpcrel_hi400+0x1c>
ffffffc0802073ca: 85 45	li	a1, 1
ffffffc0802073cc: 0c e1	sd	a1, 0(a0)
ffffffc0802073ce: 0c e5	sd	a1, 8(a0)
ffffffc0802073d0: 0c e9	sd	a1, 16(a0)
ffffffc0802073d2: 04 ed	sd	s1, 24(a0)
ffffffc0802073d4: 0c f1	sd	a1, 32(a0)
ffffffc0802073d6: 23 34 35 03  	sd	s3, 40(a0)
ffffffc0802073da: 23 30 04 ce  	sd	zero, -800(s0)
ffffffc0802073de: 23 34 04 ce  	sd	zero, -792(s0)
ffffffc0802073e2: b7 05 00 01  	lui	a1, 4096
ffffffc0802073e6: d9 25	addiw	a1, a1, 22
ffffffc0802073e8: 23 20 b4 d2  	sw	a1, -736(s0)
ffffffc0802073ec: 23 38 04 ce  	sd	zero, -784(s0)
ffffffc0802073f0: 23 3c 04 d0  	sd	zero, -744(s0)
ffffffc0802073f4: 23 30 04 d0  	sd	zero, -768(s0)
ffffffc0802073f8: 23 34 04 d0  	sd	zero, -760(s0)
ffffffc0802073fc: 23 34 04 d2  	sd	zero, -728(s0)
ffffffc080207400: 23 38 04 d2  	sd	zero, -720(s0)
ffffffc080207404: b7 05 01 01  	lui	a1, 4112
ffffffc080207408: d9 25	addiw	a1, a1, 22
ffffffc08020740a: 23 24 b4 d6  	sw	a1, -664(s0)
ffffffc08020740e: 23 3c 04 d2  	sd	zero, -712(s0)
ffffffc080207412: 23 30 04 d6  	sd	zero, -672(s0)
ffffffc080207416: 23 34 04 d4  	sd	zero, -696(s0)
ffffffc08020741a: 23 38 04 d4  	sd	zero, -688(s0)
ffffffc08020741e: 23 38 a4 d6  	sd	a0, -656(s0)
ffffffc080207422: 23 34 04 cc  	sd	zero, -824(s0)
ffffffc080207426: 23 38 24 cd  	sd	s2, -816(s0)
ffffffc08020742a: 23 3c 04 cc  	sd	zero, -808(s0)
ffffffc08020742e: 37 05 00 60  	lui	a0, 393216
ffffffc080207432: 23 3c a4 d6  	sd	a0, -648(s0)
ffffffc080207436: 23 30 a4 d8  	sd	a0, -640(s0)
ffffffc08020743a: 23 34 04 d8  	sd	zero, -632(s0)
ffffffc08020743e: 23 30 04 da  	sd	zero, -608(s0)
ffffffc080207442: 23 3c 04 d8  	sd	zero, -616(s0)
ffffffc080207446: 23 38 04 da  	sd	zero, -592(s0)
ffffffc08020744a: 23 3c 04 da  	sd	zero, -584(s0)
ffffffc08020744e: 23 30 04 dc  	sd	zero, -576(s0)
ffffffc080207452: 23 34 04 dc  	sd	zero, -568(s0)

ffffffc080207456 <.Lpcrel_hi402>:
ffffffc080207456: 17 95 ff ff  	auipc	a0, 1048569
ffffffc08020745a: 93 0a a5 ba  	addi	s5, a0, -1110
ffffffc08020745e: 13 d5 7a 42  	srai	a0, s5, 39
ffffffc080207462: 93 05 15 00  	addi	a1, a0, 1
ffffffc080207466: 09 45	li	a0, 2
ffffffc080207468: 23 38 04 dc  	sd	zero, -560(s0)
ffffffc08020746c: e3 f5 a5 36  	bgeu	a1, a0, 0xffffffc080207fd6 <.Lpcrel_hi403>

ffffffc080207470 <.Lpcrel_hi405>:
ffffffc080207470: 97 25 00 00  	auipc	a1, 2
ffffffc080207474: 13 8c 05 b9  	addi	s8, a1, -1136
ffffffc080207478: 93 55 7c 42  	srai	a1, s8, 39
ffffffc08020747c: 85 05	addi	a1, a1, 1
ffffffc08020747e: e3 fa a5 36  	bgeu	a1, a0, 0xffffffc080207ff2 <.Lpcrel_hi406>
ffffffc080207482: 13 d5 ca 00  	srli	a0, s5, 12
ffffffc080207486: 23 38 a4 f0  	sd	a0, -240(s0)
ffffffc08020748a: 85 65	lui	a1, 1
ffffffc08020748c: fd 35	addiw	a1, a1, -1
ffffffc08020748e: e2 95	add	a1, a1, s8
ffffffc080207490: b1 81	srli	a1, a1, 12
ffffffc080207492: 33 36 b5 00  	sltu	a2, a0, a1
ffffffc080207496: 33 06 c0 40  	neg	a2, a2
ffffffc08020749a: b3 46 b5 00  	xor	a3, a0, a1
ffffffc08020749e: b3 36 d0 00  	snez	a3, a3
ffffffc0802074a2: 55 8e	or	a2, a2, a3
ffffffc0802074a4: 23 3c b4 dc  	sd	a1, -552(s0)
ffffffc0802074a8: 19 c6	beqz	a2, 0xffffffc0802074b6 <.Lpcrel_hi405+0x46>
ffffffc0802074aa: 13 76 f6 0f  	andi	a2, a2, 255
ffffffc0802074ae: 93 06 f0 0f  	li	a3, 255
ffffffc0802074b2: e3 1e d6 34  	bne	a2, a3, 0xffffffc08020800e <.Lpcrel_hi407+0x14>
ffffffc0802074b6: 23 34 a4 e2  	sd	a0, -472(s0)
ffffffc0802074ba: 23 38 b4 e2  	sd	a1, -464(s0)
ffffffc0802074be: 37 05 06 02  	lui	a0, 8288
ffffffc0802074c2: 29 25	addiw	a0, a0, 10
ffffffc0802074c4: 23 24 a4 e6  	sw	a0, -408(s0)
ffffffc0802074c8: 23 3c 04 e2  	sd	zero, -456(s0)
ffffffc0802074cc: 23 30 04 e6  	sd	zero, -416(s0)
ffffffc0802074d0: 23 34 04 e4  	sd	zero, -440(s0)
ffffffc0802074d4: 23 38 04 e4  	sd	zero, -432(s0)
ffffffc0802074d8: 23 3c 04 f0  	sd	zero, -232(s0)
ffffffc0802074dc: 13 05 84 cc  	addi	a0, s0, -824
ffffffc0802074e0: 93 05 84 e2  	addi	a1, s0, -472
ffffffc0802074e4: 13 06 84 f1  	addi	a2, s0, -232
ffffffc0802074e8: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc0802074ec: e7 80 60 dd  	jalr	-554(ra)

ffffffc0802074f0 <.Lpcrel_hi411>:
ffffffc0802074f0: 17 25 00 00  	auipc	a0, 2
ffffffc0802074f4: 93 0c 05 b1  	addi	s9, a0, -1264
ffffffc0802074f8: 13 d5 7c 42  	srai	a0, s9, 39
ffffffc0802074fc: 93 05 15 00  	addi	a1, a0, 1
ffffffc080207500: 09 45	li	a0, 2
ffffffc080207502: e3 f2 a5 36  	bgeu	a1, a0, 0xffffffc080208066 <.Lpcrel_hi412>

ffffffc080207506 <.Lpcrel_hi414>:
ffffffc080207506: 97 55 00 00  	auipc	a1, 5
ffffffc08020750a: 93 89 a5 af  	addi	s3, a1, -1286
ffffffc08020750e: 93 d5 79 42  	srai	a1, s3, 39
ffffffc080207512: 85 05	addi	a1, a1, 1
ffffffc080207514: e3 f7 a5 36  	bgeu	a1, a0, 0xffffffc080208082 <.Lpcrel_hi415>
ffffffc080207518: 13 d5 cc 00  	srli	a0, s9, 12
ffffffc08020751c: 23 38 a4 f0  	sd	a0, -240(s0)
ffffffc080207520: 85 65	lui	a1, 1
ffffffc080207522: fd 35	addiw	a1, a1, -1
ffffffc080207524: ce 95	add	a1, a1, s3
ffffffc080207526: b1 81	srli	a1, a1, 12
ffffffc080207528: 33 36 b5 00  	sltu	a2, a0, a1
ffffffc08020752c: 33 06 c0 40  	neg	a2, a2
ffffffc080207530: b3 46 b5 00  	xor	a3, a0, a1
ffffffc080207534: b3 36 d0 00  	snez	a3, a3
ffffffc080207538: 55 8e	or	a2, a2, a3
ffffffc08020753a: 23 3c b4 dc  	sd	a1, -552(s0)
ffffffc08020753e: 19 c6	beqz	a2, 0xffffffc08020754c <.Lpcrel_hi414+0x46>
ffffffc080207540: 13 76 f6 0f  	andi	a2, a2, 255
ffffffc080207544: 93 06 f0 0f  	li	a3, 255
ffffffc080207548: e3 1b d6 34  	bne	a2, a3, 0xffffffc08020809e <.Lpcrel_hi416+0x14>
ffffffc08020754c: 23 34 a4 e2  	sd	a0, -472(s0)
ffffffc080207550: 23 38 b4 e2  	sd	a1, -464(s0)
ffffffc080207554: 37 05 06 02  	lui	a0, 8288
ffffffc080207558: 09 25	addiw	a0, a0, 2
ffffffc08020755a: 23 24 a4 e6  	sw	a0, -408(s0)
ffffffc08020755e: 23 3c 04 e2  	sd	zero, -456(s0)
ffffffc080207562: 23 30 04 e6  	sd	zero, -416(s0)
ffffffc080207566: 23 34 04 e4  	sd	zero, -440(s0)
ffffffc08020756a: 23 38 04 e4  	sd	zero, -432(s0)
ffffffc08020756e: 23 3c 04 f0  	sd	zero, -232(s0)
ffffffc080207572: 13 05 84 cc  	addi	a0, s0, -824
ffffffc080207576: 93 05 84 e2  	addi	a1, s0, -472
ffffffc08020757a: 13 06 84 f1  	addi	a2, s0, -232
ffffffc08020757e: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc080207582: e7 80 00 d4  	jalr	-704(ra)

ffffffc080207586 <.Lpcrel_hi420>:
ffffffc080207586: 17 55 00 00  	auipc	a0, 5
ffffffc08020758a: 13 0b a5 a7  	addi	s6, a0, -1414
ffffffc08020758e: 13 55 7b 42  	srai	a0, s6, 39
ffffffc080207592: 93 05 15 00  	addi	a1, a0, 1
ffffffc080207596: 09 45	li	a0, 2
ffffffc080207598: e3 ff a5 34  	bgeu	a1, a0, 0xffffffc0802080f6 <.Lpcrel_hi421>

ffffffc08020759c <.Lpcrel_hi423>:
ffffffc08020759c: 97 75 00 00  	auipc	a1, 7
ffffffc0802075a0: 93 8b 45 a6  	addi	s7, a1, -1436
ffffffc0802075a4: 93 d5 7b 42  	srai	a1, s7, 39
ffffffc0802075a8: 85 05	addi	a1, a1, 1
ffffffc0802075aa: e3 f4 a5 36  	bgeu	a1, a0, 0xffffffc080208112 <.Lpcrel_hi424>
ffffffc0802075ae: 13 55 cb 00  	srli	a0, s6, 12
ffffffc0802075b2: 23 38 a4 f0  	sd	a0, -240(s0)
ffffffc0802075b6: 85 65	lui	a1, 1
ffffffc0802075b8: fd 35	addiw	a1, a1, -1
ffffffc0802075ba: de 95	add	a1, a1, s7
ffffffc0802075bc: b1 81	srli	a1, a1, 12
ffffffc0802075be: 33 36 b5 00  	sltu	a2, a0, a1
ffffffc0802075c2: 33 06 c0 40  	neg	a2, a2
ffffffc0802075c6: b3 46 b5 00  	xor	a3, a0, a1
ffffffc0802075ca: b3 36 d0 00  	snez	a3, a3
ffffffc0802075ce: 55 8e	or	a2, a2, a3
ffffffc0802075d0: 23 3c b4 dc  	sd	a1, -552(s0)
ffffffc0802075d4: 19 c6	beqz	a2, 0xffffffc0802075e2 <.Lpcrel_hi423+0x46>
ffffffc0802075d6: 13 76 f6 0f  	andi	a2, a2, 255
ffffffc0802075da: 93 06 f0 0f  	li	a3, 255
ffffffc0802075de: e3 18 d6 34  	bne	a2, a3, 0xffffffc08020812e <.Lpcrel_hi425+0x14>
ffffffc0802075e2: 23 34 a4 e2  	sd	a0, -472(s0)
ffffffc0802075e6: 23 38 b4 e2  	sd	a1, -464(s0)
ffffffc0802075ea: 37 05 06 02  	lui	a0, 8288
ffffffc0802075ee: 19 25	addiw	a0, a0, 6
ffffffc0802075f0: 23 24 a4 e6  	sw	a0, -408(s0)
ffffffc0802075f4: 23 3c 04 e2  	sd	zero, -456(s0)
ffffffc0802075f8: 23 30 04 e6  	sd	zero, -416(s0)
ffffffc0802075fc: 23 34 04 e4  	sd	zero, -440(s0)
ffffffc080207600: 23 38 04 e4  	sd	zero, -432(s0)
ffffffc080207604: 23 3c 04 f0  	sd	zero, -232(s0)
ffffffc080207608: 13 05 84 cc  	addi	a0, s0, -824
ffffffc08020760c: 93 05 84 e2  	addi	a1, s0, -472
ffffffc080207610: 13 06 84 f1  	addi	a2, s0, -232
ffffffc080207614: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc080207618: e7 80 a0 ca  	jalr	-854(ra)

ffffffc08020761c <.Lpcrel_hi429>:
ffffffc08020761c: 17 75 00 00  	auipc	a0, 7
ffffffc080207620: 13 09 45 9e  	addi	s2, a0, -1564
ffffffc080207624: 13 55 79 42  	srai	a0, s2, 39
ffffffc080207628: 93 05 15 00  	addi	a1, a0, 1
ffffffc08020762c: 09 45	li	a0, 2
ffffffc08020762e: e3 fc a5 34  	bgeu	a1, a0, 0xffffffc080208186 <.Lpcrel_hi430>

ffffffc080207632 <.Lpcrel_hi432>:
ffffffc080207632: 97 85 02 02  	auipc	a1, 8232
ffffffc080207636: 93 84 e5 9c  	addi	s1, a1, -1586
ffffffc08020763a: 93 d5 74 42  	srai	a1, s1, 39
ffffffc08020763e: 85 05	addi	a1, a1, 1
ffffffc080207640: e3 f1 a5 36  	bgeu	a1, a0, 0xffffffc0802081a2 <.Lpcrel_hi433>
ffffffc080207644: 13 55 c9 00  	srli	a0, s2, 12
ffffffc080207648: 23 38 a4 f0  	sd	a0, -240(s0)
ffffffc08020764c: 85 65	lui	a1, 1
ffffffc08020764e: fd 35	addiw	a1, a1, -1
ffffffc080207650: a6 95	add	a1, a1, s1
ffffffc080207652: b1 81	srli	a1, a1, 12
ffffffc080207654: 33 36 b5 00  	sltu	a2, a0, a1
ffffffc080207658: 33 06 c0 40  	neg	a2, a2
ffffffc08020765c: b3 46 b5 00  	xor	a3, a0, a1
ffffffc080207660: b3 36 d0 00  	snez	a3, a3
ffffffc080207664: 55 8e	or	a2, a2, a3
ffffffc080207666: 23 3c b4 dc  	sd	a1, -552(s0)
ffffffc08020766a: 19 c6	beqz	a2, 0xffffffc080207678 <.Lpcrel_hi432+0x46>
ffffffc08020766c: 13 76 f6 0f  	andi	a2, a2, 255
ffffffc080207670: 93 06 f0 0f  	li	a3, 255
ffffffc080207674: e3 15 d6 34  	bne	a2, a3, 0xffffffc0802081be <.Lpcrel_hi434+0x14>
ffffffc080207678: 23 34 a4 e2  	sd	a0, -472(s0)
ffffffc08020767c: 23 38 b4 e2  	sd	a1, -464(s0)
ffffffc080207680: 37 05 06 02  	lui	a0, 8288
ffffffc080207684: 19 25	addiw	a0, a0, 6
ffffffc080207686: 23 24 a4 e6  	sw	a0, -408(s0)
ffffffc08020768a: 23 3c 04 e2  	sd	zero, -456(s0)
ffffffc08020768e: 23 30 04 e6  	sd	zero, -416(s0)
ffffffc080207692: 23 34 04 e4  	sd	zero, -440(s0)
ffffffc080207696: 23 38 04 e4  	sd	zero, -432(s0)
ffffffc08020769a: 23 3c 04 f0  	sd	zero, -232(s0)
ffffffc08020769e: 13 05 84 cc  	addi	a0, s0, -824
ffffffc0802076a2: 93 05 84 e2  	addi	a1, s0, -472
ffffffc0802076a6: 13 06 84 f1  	addi	a2, s0, -232
ffffffc0802076aa: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc0802076ae: e7 80 40 c1  	jalr	-1004(ra)

ffffffc0802076b2 <.Lpcrel_hi438>:
ffffffc0802076b2: 17 85 02 02  	auipc	a0, 8232
ffffffc0802076b6: 13 06 e5 94  	addi	a2, a0, -1714
ffffffc0802076ba: 13 55 76 42  	srai	a0, a2, 39
ffffffc0802076be: 05 05	addi	a0, a0, 1
ffffffc0802076c0: 89 45	li	a1, 2
ffffffc0802076c2: e3 7a b5 34  	bgeu	a0, a1, 0xffffffc080208216 <.Lpcrel_hi439>
ffffffc0802076c6: 23 38 94 c9  	sd	s9, -880(s0)
ffffffc0802076ca: 23 3c 74 c9  	sd	s7, -872(s0)
ffffffc0802076ce: 23 30 64 cb  	sd	s6, -864(s0)
ffffffc0802076d2: 23 34 94 ca  	sd	s1, -856(s0)
ffffffc0802076d6: 23 38 24 cb  	sd	s2, -848(s0)
ffffffc0802076da: 23 30 44 cd  	sd	s4, -832(s0)
ffffffc0802076de: 23 3c c4 ca  	sd	a2, -840(s0)
ffffffc0802076e2: 13 55 c6 00  	srli	a0, a2, 12
ffffffc0802076e6: 23 38 a4 f0  	sd	a0, -240(s0)
ffffffc0802076ea: 93 05 10 81  	li	a1, -2031
ffffffc0802076ee: ee 05	slli	a1, a1, 27
ffffffc0802076f0: b1 81	srli	a1, a1, 12
ffffffc0802076f2: 33 36 b5 00  	sltu	a2, a0, a1
ffffffc0802076f6: 33 06 c0 40  	neg	a2, a2
ffffffc0802076fa: b3 46 b5 00  	xor	a3, a0, a1
ffffffc0802076fe: b3 36 d0 00  	snez	a3, a3
ffffffc080207702: 55 8e	or	a2, a2, a3
ffffffc080207704: 23 3c b4 dc  	sd	a1, -552(s0)
ffffffc080207708: 19 c6	beqz	a2, 0xffffffc080207716 <.Lpcrel_hi438+0x64>
ffffffc08020770a: 13 76 f6 0f  	andi	a2, a2, 255
ffffffc08020770e: 93 06 f0 0f  	li	a3, 255
ffffffc080207712: e3 10 d6 32  	bne	a2, a3, 0xffffffc080208232 <.Lpcrel_hi440+0x14>
ffffffc080207716: 23 34 a4 e2  	sd	a0, -472(s0)
ffffffc08020771a: 23 38 b4 e2  	sd	a1, -464(s0)
ffffffc08020771e: 37 05 06 02  	lui	a0, 8288
ffffffc080207722: 19 25	addiw	a0, a0, 6
ffffffc080207724: 23 24 a4 e6  	sw	a0, -408(s0)
ffffffc080207728: 23 3c 04 e2  	sd	zero, -456(s0)
ffffffc08020772c: 23 30 04 e6  	sd	zero, -416(s0)
ffffffc080207730: 23 34 04 e4  	sd	zero, -440(s0)
ffffffc080207734: 23 38 04 e4  	sd	zero, -432(s0)
ffffffc080207738: 23 3c 04 f0  	sd	zero, -232(s0)
ffffffc08020773c: 13 05 84 cc  	addi	a0, s0, -824
ffffffc080207740: 93 05 84 e2  	addi	a1, s0, -472
ffffffc080207744: 13 06 84 f1  	addi	a2, s0, -232
ffffffc080207748: 97 e0 ff ff  	auipc	ra, 1048574
ffffffc08020774c: e7 80 60 b7  	jalr	-1162(ra)

ffffffc080207750 <.Lpcrel_hi444>:
ffffffc080207750: 17 7d 02 02  	auipc	s10, 8231
ffffffc080207754: 03 35 8d 9d  	ld	a0, -1576(s10)
ffffffc080207758: 93 35 45 00  	sltiu	a1, a0, 4
ffffffc08020775c: 75 15	addi	a0, a0, -3
ffffffc08020775e: 33 35 a0 00  	snez	a0, a0
ffffffc080207762: fd 15	addi	a1, a1, -1
ffffffc080207764: 4d 8d	or	a0, a0, a1
ffffffc080207766: fd 55	li	a1, -1

ffffffc080207768 <.Lpcrel_hi445>:
ffffffc080207768: 17 a6 ff ff  	auipc	a2, 1048570
ffffffc08020776c: 93 0d 86 89  	addi	s11, a2, -1896

ffffffc080207770 <.Lpcrel_hi446>:
ffffffc080207770: 17 a6 ff ff  	auipc	a2, 1048570
ffffffc080207774: 13 09 06 89  	addi	s2, a2, -1904

ffffffc080207778 <.Lpcrel_hi447>:
ffffffc080207778: 17 b6 ff ff  	auipc	a2, 1048571
ffffffc08020777c: 93 04 e6 db  	addi	s1, a2, -578

ffffffc080207780 <.Lpcrel_hi448>:
ffffffc080207780: 97 7b 02 02  	auipc	s7, 8231

ffffffc080207784 <.Lpcrel_hi449>:
ffffffc080207784: 17 6b 00 00  	auipc	s6, 6

ffffffc080207788 <.Lpcrel_hi450>:
ffffffc080207788: 17 36 00 00  	auipc	a2, 3
ffffffc08020778c: 93 0c 06 3b  	addi	s9, a2, 944

ffffffc080207790 <.Lpcrel_hi451>:
ffffffc080207790: 17 36 00 00  	auipc	a2, 3
ffffffc080207794: 13 0a 26 3b  	addi	s4, a2, 946
ffffffc080207798: 63 06 b5 00  	beq	a0, a1, 0xffffffc0802077a4 <.Lpcrel_hi451+0x14>
ffffffc08020779c: 13 75 f5 0f  	andi	a0, a0, 255
ffffffc0802077a0: 63 1a 05 12  	bnez	a0, 0xffffffc0802078d4 <.Lpcrel_hi455+0x5a>
ffffffc0802077a4: 23 3c 54 e1  	sd	s5, -488(s0)
ffffffc0802077a8: 23 30 b4 e3  	sd	s11, -480(s0)
ffffffc0802077ac: 23 34 24 f1  	sd	s2, -248(s0)
ffffffc0802077b0: 23 38 84 f1  	sd	s8, -240(s0)
ffffffc0802077b4: 13 05 84 e1  	addi	a0, s0, -488
ffffffc0802077b8: 23 3c a4 dc  	sd	a0, -552(s0)
ffffffc0802077bc: 23 30 94 de  	sd	s1, -544(s0)
ffffffc0802077c0: 13 05 04 e2  	addi	a0, s0, -480
ffffffc0802077c4: 23 34 a4 de  	sd	a0, -536(s0)
ffffffc0802077c8: 23 38 94 de  	sd	s1, -528(s0)
ffffffc0802077cc: 13 05 84 f0  	addi	a0, s0, -248
ffffffc0802077d0: 23 3c a4 de  	sd	a0, -520(s0)
ffffffc0802077d4: 23 30 94 e0  	sd	s1, -512(s0)
ffffffc0802077d8: 13 05 04 f1  	addi	a0, s0, -240
ffffffc0802077dc: 23 34 a4 e0  	sd	a0, -504(s0)
ffffffc0802077e0: 23 38 94 e0  	sd	s1, -496(s0)
ffffffc0802077e4: 09 45	li	a0, 2
ffffffc0802077e6: 23 34 a4 e2  	sd	a0, -472(s0)
ffffffc0802077ea: 23 3c a4 e2  	sd	a0, -456(s0)
ffffffc0802077ee: 23 34 04 e4  	sd	zero, -440(s0)
ffffffc0802077f2: 85 45	li	a1, 1
ffffffc0802077f4: 13 96 25 02  	slli	a2, a1, 34
ffffffc0802077f8: 93 06 06 02  	addi	a3, a2, 32
ffffffc0802077fc: 23 38 d4 e4  	sd	a3, -432(s0)
ffffffc080207800: 0d 46	li	a2, 3
ffffffc080207802: 23 0c c4 e4  	sb	a2, -424(s0)
ffffffc080207806: 23 30 a4 e6  	sd	a0, -416(s0)
ffffffc08020780a: 23 38 a4 e6  	sd	a0, -400(s0)
ffffffc08020780e: 23 30 b4 e8  	sd	a1, -384(s0)
ffffffc080207812: 23 34 d4 e8  	sd	a3, -376(s0)
ffffffc080207816: 23 08 c4 e8  	sb	a2, -368(s0)
ffffffc08020781a: 23 3c a4 e8  	sd	a0, -360(s0)
ffffffc08020781e: 23 34 a4 ea  	sd	a0, -344(s0)
ffffffc080207822: 23 3c a4 ea  	sd	a0, -328(s0)
ffffffc080207826: 23 30 d4 ec  	sd	a3, -320(s0)
ffffffc08020782a: 23 04 c4 ec  	sb	a2, -312(s0)
ffffffc08020782e: 23 38 a4 ec  	sd	a0, -304(s0)
ffffffc080207832: 23 30 a4 ee  	sd	a0, -288(s0)
ffffffc080207836: 23 38 c4 ee  	sd	a2, -272(s0)
ffffffc08020783a: 23 3c d4 ee  	sd	a3, -264(s0)
ffffffc08020783e: 23 00 c4 f0  	sb	a2, -256(s0)
ffffffc080207842: 83 b5 0b 9a  	ld	a1, -1632(s7)
ffffffc080207846: 0f 00 30 02  	fence	r, rw
ffffffc08020784a: 63 8b a5 00  	beq	a1, a0, 0xffffffc080207860 <.Lpcrel_hi454+0xa>

ffffffc08020784e <.Lpcrel_hi453>:
ffffffc08020784e: 17 35 00 00  	auipc	a0, 3
ffffffc080207852: 93 05 25 5f  	addi	a1, a0, 1522

ffffffc080207856 <.Lpcrel_hi454>:
ffffffc080207856: 17 35 00 00  	auipc	a0, 3
ffffffc08020785a: 13 05 25 69  	addi	a0, a0, 1682
ffffffc08020785e: 39 a0	j	0xffffffc08020786c <.Lpcrel_hi452+0x8>
ffffffc080207860: 83 35 cb a4  	ld	a1, -1460(s6)

ffffffc080207864 <.Lpcrel_hi452>:
ffffffc080207864: 17 35 00 00  	auipc	a0, 3
ffffffc080207868: 13 05 c5 5d  	addi	a0, a0, 1500
ffffffc08020786c: 23 34 c4 f4  	sd	a2, -184(s0)
ffffffc080207870: 23 38 94 f5  	sd	s9, -176(s0)
ffffffc080207874: 29 46	li	a2, 10
ffffffc080207876: 23 3c c4 f4  	sd	a2, -168(s0)

ffffffc08020787a <.Lpcrel_hi455>:
ffffffc08020787a: 97 36 00 00  	auipc	a3, 3
ffffffc08020787e: 93 86 e6 26  	addi	a3, a3, 622
ffffffc080207882: 23 34 d4 f6  	sd	a3, -152(s0)
ffffffc080207886: 95 46	li	a3, 5
ffffffc080207888: 23 38 d4 f6  	sd	a3, -144(s0)
ffffffc08020788c: 93 06 84 dd  	addi	a3, s0, -552
ffffffc080207890: 23 3c d4 f6  	sd	a3, -136(s0)
ffffffc080207894: 91 46	li	a3, 4
ffffffc080207896: 23 30 d4 f8  	sd	a3, -128(s0)
ffffffc08020789a: 13 07 84 e2  	addi	a4, s0, -472
ffffffc08020789e: 23 34 e4 f8  	sd	a4, -120(s0)
ffffffc0802078a2: 23 38 d4 f8  	sd	a3, -112(s0)
ffffffc0802078a6: 23 3c 04 f0  	sd	zero, -232(s0)
ffffffc0802078aa: 23 30 94 f3  	sd	s9, -224(s0)
ffffffc0802078ae: 23 34 c4 f2  	sd	a2, -216(s0)
ffffffc0802078b2: 23 38 04 f2  	sd	zero, -208(s0)
ffffffc0802078b6: 23 3c 44 f3  	sd	s4, -200(s0)
ffffffc0802078ba: 75 46	li	a2, 29
ffffffc0802078bc: 23 30 c4 f4  	sd	a2, -192(s0)
ffffffc0802078c0: 13 06 10 03  	li	a2, 49
ffffffc0802078c4: 06 16	slli	a2, a2, 33
ffffffc0802078c6: 05 06	addi	a2, a2, 1
ffffffc0802078c8: 23 30 c4 f6  	sd	a2, -160(s0)
ffffffc0802078cc: 90 71	ld	a2, 32(a1)
ffffffc0802078ce: 93 05 84 f1  	addi	a1, s0, -232
ffffffc0802078d2: 02 96	jalr	a2
ffffffc0802078d4: 03 35 8d 9d  	ld	a0, -1576(s10)
ffffffc0802078d8: 93 35 45 00  	sltiu	a1, a0, 4
ffffffc0802078dc: 75 15	addi	a0, a0, -3
ffffffc0802078de: 33 35 a0 00  	snez	a0, a0
ffffffc0802078e2: fd 15	addi	a1, a1, -1
ffffffc0802078e4: 4d 8d	or	a0, a0, a1
ffffffc0802078e6: fd 55	li	a1, -1
ffffffc0802078e8: 63 05 b5 00  	beq	a0, a1, 0xffffffc0802078f2 <.Lpcrel_hi455+0x78>
ffffffc0802078ec: 13 75 f5 0f  	andi	a0, a0, 255
ffffffc0802078f0: 7d e1	bnez	a0, 0xffffffc0802079d6 <.Lpcrel_hi459+0x56>
ffffffc0802078f2: 23 34 b4 f1  	sd	s11, -248(s0)
ffffffc0802078f6: 23 38 24 f1  	sd	s2, -240(s0)
ffffffc0802078fa: 13 05 84 f0  	addi	a0, s0, -248
ffffffc0802078fe: 23 3c a4 dc  	sd	a0, -552(s0)
ffffffc080207902: 23 30 94 de  	sd	s1, -544(s0)
ffffffc080207906: 13 05 04 f1  	addi	a0, s0, -240
ffffffc08020790a: 23 34 a4 de  	sd	a0, -536(s0)
ffffffc08020790e: 23 38 94 de  	sd	s1, -528(s0)
ffffffc080207912: 89 45	li	a1, 2
ffffffc080207914: 23 3c b4 f0  	sd	a1, -232(s0)
ffffffc080207918: 23 34 b4 f2  	sd	a1, -216(s0)
ffffffc08020791c: 23 3c 04 f2  	sd	zero, -200(s0)
ffffffc080207920: 05 45	li	a0, 1
ffffffc080207922: 13 16 25 02  	slli	a2, a0, 34
ffffffc080207926: 13 06 06 02  	addi	a2, a2, 32
ffffffc08020792a: 23 30 c4 f4  	sd	a2, -192(s0)
ffffffc08020792e: 8d 46	li	a3, 3
ffffffc080207930: 23 04 d4 f4  	sb	a3, -184(s0)
ffffffc080207934: 23 38 b4 f4  	sd	a1, -176(s0)
ffffffc080207938: 23 30 b4 f6  	sd	a1, -160(s0)
ffffffc08020793c: 23 38 a4 f6  	sd	a0, -144(s0)
ffffffc080207940: 23 3c c4 f6  	sd	a2, -136(s0)
ffffffc080207944: 23 00 d4 f8  	sb	a3, -128(s0)
ffffffc080207948: 03 b5 0b 9a  	ld	a0, -1632(s7)
ffffffc08020794c: 0f 00 30 02  	fence	r, rw
ffffffc080207950: 63 0b b5 00  	beq	a0, a1, 0xffffffc080207966 <.Lpcrel_hi458+0xa>

ffffffc080207954 <.Lpcrel_hi457>:
ffffffc080207954: 17 35 00 00  	auipc	a0, 3
ffffffc080207958: 13 06 c5 4e  	addi	a2, a0, 1260

ffffffc08020795c <.Lpcrel_hi458>:
ffffffc08020795c: 17 35 00 00  	auipc	a0, 3
ffffffc080207960: 13 05 c5 58  	addi	a0, a0, 1420
ffffffc080207964: 39 a0	j	0xffffffc080207972 <.Lpcrel_hi456+0x8>
ffffffc080207966: 03 36 cb a4  	ld	a2, -1460(s6)

ffffffc08020796a <.Lpcrel_hi456>:
ffffffc08020796a: 17 35 00 00  	auipc	a0, 3
ffffffc08020796e: 13 05 65 4d  	addi	a0, a0, 1238
ffffffc080207972: 23 3c d4 e4  	sd	a3, -424(s0)
ffffffc080207976: 23 30 94 e7  	sd	s9, -416(s0)
ffffffc08020797a: 29 47	li	a4, 10
ffffffc08020797c: 23 34 e4 e6  	sd	a4, -408(s0)

ffffffc080207980 <.Lpcrel_hi459>:
ffffffc080207980: 97 37 00 00  	auipc	a5, 3
ffffffc080207984: 93 87 07 20  	addi	a5, a5, 512
ffffffc080207988: 23 3c f4 e6  	sd	a5, -392(s0)
ffffffc08020798c: 23 30 d4 e8  	sd	a3, -384(s0)
ffffffc080207990: 93 06 84 dd  	addi	a3, s0, -552
ffffffc080207994: 23 34 d4 e8  	sd	a3, -376(s0)
ffffffc080207998: 23 38 b4 e8  	sd	a1, -368(s0)
ffffffc08020799c: 93 06 84 f1  	addi	a3, s0, -232
ffffffc0802079a0: 23 3c d4 e8  	sd	a3, -360(s0)
ffffffc0802079a4: 23 30 b4 ea  	sd	a1, -352(s0)
ffffffc0802079a8: 23 34 04 e2  	sd	zero, -472(s0)
ffffffc0802079ac: 23 38 94 e3  	sd	s9, -464(s0)
ffffffc0802079b0: 23 3c e4 e2  	sd	a4, -456(s0)
ffffffc0802079b4: 23 30 04 e4  	sd	zero, -448(s0)
ffffffc0802079b8: 23 34 44 e5  	sd	s4, -440(s0)
ffffffc0802079bc: f5 45	li	a1, 29
ffffffc0802079be: 23 38 b4 e4  	sd	a1, -432(s0)
ffffffc0802079c2: 93 05 30 03  	li	a1, 51
ffffffc0802079c6: 86 15	slli	a1, a1, 33
ffffffc0802079c8: 85 05	addi	a1, a1, 1
ffffffc0802079ca: 23 38 b4 e6  	sd	a1, -400(s0)
ffffffc0802079ce: 10 72	ld	a2, 32(a2)
ffffffc0802079d0: 93 05 84 e2  	addi	a1, s0, -472
ffffffc0802079d4: 02 96	jalr	a2
ffffffc0802079d6: 03 35 8d 9d  	ld	a0, -1576(s10)
ffffffc0802079da: 93 35 45 00  	sltiu	a1, a0, 4
ffffffc0802079de: 75 15	addi	a0, a0, -3
ffffffc0802079e0: 33 35 a0 00  	snez	a0, a0
ffffffc0802079e4: fd 15	addi	a1, a1, -1
ffffffc0802079e6: 4d 8d	or	a0, a0, a1
ffffffc0802079e8: fd 55	li	a1, -1
ffffffc0802079ea: 63 05 b5 00  	beq	a0, a1, 0xffffffc0802079f4 <.Lpcrel_hi459+0x74>
ffffffc0802079ee: 13 75 f5 0f  	andi	a0, a0, 255
ffffffc0802079f2: 6d e5	bnez	a0, 0xffffffc080207adc <.Lpcrel_hi463+0x56>
ffffffc0802079f4: 03 35 04 c9  	ld	a0, -880(s0)
ffffffc0802079f8: 23 34 a4 f0  	sd	a0, -248(s0)
ffffffc0802079fc: 23 38 34 f1  	sd	s3, -240(s0)
ffffffc080207a00: 13 05 84 f0  	addi	a0, s0, -248
ffffffc080207a04: 23 3c a4 dc  	sd	a0, -552(s0)
ffffffc080207a08: 23 30 94 de  	sd	s1, -544(s0)
ffffffc080207a0c: 13 05 04 f1  	addi	a0, s0, -240
ffffffc080207a10: 23 34 a4 de  	sd	a0, -536(s0)
ffffffc080207a14: 23 38 94 de  	sd	s1, -528(s0)
ffffffc080207a18: 89 45	li	a1, 2
ffffffc080207a1a: 23 3c b4 f0  	sd	a1, -232(s0)
ffffffc080207a1e: 23 34 b4 f2  	sd	a1, -216(s0)
ffffffc080207a22: 23 3c 04 f2  	sd	zero, -200(s0)
ffffffc080207a26: 05 45	li	a0, 1
ffffffc080207a28: 13 16 25 02  	slli	a2, a0, 34
ffffffc080207a2c: 13 06 06 02  	addi	a2, a2, 32
ffffffc080207a30: 23 30 c4 f4  	sd	a2, -192(s0)
ffffffc080207a34: 8d 46	li	a3, 3
ffffffc080207a36: 23 04 d4 f4  	sb	a3, -184(s0)
ffffffc080207a3a: 23 38 b4 f4  	sd	a1, -176(s0)
ffffffc080207a3e: 23 30 b4 f6  	sd	a1, -160(s0)
ffffffc080207a42: 23 38 a4 f6  	sd	a0, -144(s0)
ffffffc080207a46: 23 3c c4 f6  	sd	a2, -136(s0)
ffffffc080207a4a: 23 00 d4 f8  	sb	a3, -128(s0)
ffffffc080207a4e: 03 b5 0b 9a  	ld	a0, -1632(s7)
ffffffc080207a52: 0f 00 30 02  	fence	r, rw
ffffffc080207a56: 63 0b b5 00  	beq	a0, a1, 0xffffffc080207a6c <.Lpcrel_hi462+0xa>

ffffffc080207a5a <.Lpcrel_hi461>:
ffffffc080207a5a: 17 35 00 00  	auipc	a0, 3
ffffffc080207a5e: 13 06 65 3e  	addi	a2, a0, 998

ffffffc080207a62 <.Lpcrel_hi462>:
ffffffc080207a62: 17 35 00 00  	auipc	a0, 3
ffffffc080207a66: 13 05 65 48  	addi	a0, a0, 1158
ffffffc080207a6a: 39 a0	j	0xffffffc080207a78 <.Lpcrel_hi460+0x8>
ffffffc080207a6c: 03 36 cb a4  	ld	a2, -1460(s6)

ffffffc080207a70 <.Lpcrel_hi460>:
ffffffc080207a70: 17 35 00 00  	auipc	a0, 3
ffffffc080207a74: 13 05 05 3d  	addi	a0, a0, 976
ffffffc080207a78: 23 3c d4 e4  	sd	a3, -424(s0)
ffffffc080207a7c: 23 30 94 e7  	sd	s9, -416(s0)
ffffffc080207a80: 29 47	li	a4, 10
ffffffc080207a82: 23 34 e4 e6  	sd	a4, -408(s0)

ffffffc080207a86 <.Lpcrel_hi463>:
ffffffc080207a86: 97 37 00 00  	auipc	a5, 3
ffffffc080207a8a: 93 87 27 14  	addi	a5, a5, 322
ffffffc080207a8e: 23 3c f4 e6  	sd	a5, -392(s0)
ffffffc080207a92: 23 30 d4 e8  	sd	a3, -384(s0)
ffffffc080207a96: 93 06 84 dd  	addi	a3, s0, -552
ffffffc080207a9a: 23 34 d4 e8  	sd	a3, -376(s0)
ffffffc080207a9e: 23 38 b4 e8  	sd	a1, -368(s0)
ffffffc080207aa2: 93 06 84 f1  	addi	a3, s0, -232
ffffffc080207aa6: 23 3c d4 e8  	sd	a3, -360(s0)
ffffffc080207aaa: 23 30 b4 ea  	sd	a1, -352(s0)
ffffffc080207aae: 23 34 04 e2  	sd	zero, -472(s0)
ffffffc080207ab2: 23 38 94 e3  	sd	s9, -464(s0)
ffffffc080207ab6: 23 3c e4 e2  	sd	a4, -456(s0)
ffffffc080207aba: 23 30 04 e4  	sd	zero, -448(s0)
ffffffc080207abe: 23 34 44 e5  	sd	s4, -440(s0)
ffffffc080207ac2: f5 45	li	a1, 29
ffffffc080207ac4: 23 38 b4 e4  	sd	a1, -432(s0)
ffffffc080207ac8: 93 05 50 03  	li	a1, 53
ffffffc080207acc: 86 15	slli	a1, a1, 33
ffffffc080207ace: 85 05	addi	a1, a1, 1
ffffffc080207ad0: 23 38 b4 e6  	sd	a1, -400(s0)
ffffffc080207ad4: 10 72	ld	a2, 32(a2)
ffffffc080207ad6: 93 05 84 e2  	addi	a1, s0, -472
ffffffc080207ada: 02 96	jalr	a2
ffffffc080207adc: 03 35 8d 9d  	ld	a0, -1576(s10)
ffffffc080207ae0: 93 35 45 00  	sltiu	a1, a0, 4
ffffffc080207ae4: 75 15	addi	a0, a0, -3
ffffffc080207ae6: 33 35 a0 00  	snez	a0, a0
ffffffc080207aea: fd 15	addi	a1, a1, -1
ffffffc080207aec: 4d 8d	or	a0, a0, a1
ffffffc080207aee: fd 55	li	a1, -1
ffffffc080207af0: 63 05 b5 00  	beq	a0, a1, 0xffffffc080207afa <.Lpcrel_hi463+0x74>
ffffffc080207af4: 13 75 f5 0f  	andi	a0, a0, 255
ffffffc080207af8: 7d e5	bnez	a0, 0xffffffc080207be6 <.Lpcrel_hi467+0x56>
ffffffc080207afa: 03 35 04 ca  	ld	a0, -864(s0)
ffffffc080207afe: 23 34 a4 f0  	sd	a0, -248(s0)
ffffffc080207b02: 03 35 84 c9  	ld	a0, -872(s0)
ffffffc080207b06: 23 38 a4 f0  	sd	a0, -240(s0)
ffffffc080207b0a: 13 05 84 f0  	addi	a0, s0, -248
ffffffc080207b0e: 23 3c a4 dc  	sd	a0, -552(s0)
ffffffc080207b12: 23 30 94 de  	sd	s1, -544(s0)
ffffffc080207b16: 13 05 04 f1  	addi	a0, s0, -240
ffffffc080207b1a: 23 34 a4 de  	sd	a0, -536(s0)
ffffffc080207b1e: 23 38 94 de  	sd	s1, -528(s0)
ffffffc080207b22: 89 45	li	a1, 2
ffffffc080207b24: 23 3c b4 f0  	sd	a1, -232(s0)
ffffffc080207b28: 23 34 b4 f2  	sd	a1, -216(s0)
ffffffc080207b2c: 23 3c 04 f2  	sd	zero, -200(s0)
ffffffc080207b30: 05 45	li	a0, 1
ffffffc080207b32: 13 16 25 02  	slli	a2, a0, 34
ffffffc080207b36: 13 06 06 02  	addi	a2, a2, 32
ffffffc080207b3a: 23 30 c4 f4  	sd	a2, -192(s0)
ffffffc080207b3e: 8d 46	li	a3, 3
ffffffc080207b40: 23 04 d4 f4  	sb	a3, -184(s0)
ffffffc080207b44: 23 38 b4 f4  	sd	a1, -176(s0)
ffffffc080207b48: 23 30 b4 f6  	sd	a1, -160(s0)
ffffffc080207b4c: 23 38 a4 f6  	sd	a0, -144(s0)
ffffffc080207b50: 23 3c c4 f6  	sd	a2, -136(s0)
ffffffc080207b54: 23 00 d4 f8  	sb	a3, -128(s0)
ffffffc080207b58: 03 b5 0b 9a  	ld	a0, -1632(s7)
ffffffc080207b5c: 0f 00 30 02  	fence	r, rw
ffffffc080207b60: 63 0b b5 00  	beq	a0, a1, 0xffffffc080207b76 <.Lpcrel_hi466+0xa>

ffffffc080207b64 <.Lpcrel_hi465>:
ffffffc080207b64: 17 35 00 00  	auipc	a0, 3
ffffffc080207b68: 13 06 c5 2d  	addi	a2, a0, 732

ffffffc080207b6c <.Lpcrel_hi466>:
ffffffc080207b6c: 17 35 00 00  	auipc	a0, 3
ffffffc080207b70: 13 05 c5 37  	addi	a0, a0, 892
ffffffc080207b74: 39 a0	j	0xffffffc080207b82 <.Lpcrel_hi464+0x8>
ffffffc080207b76: 03 36 cb a4  	ld	a2, -1460(s6)

ffffffc080207b7a <.Lpcrel_hi464>:
ffffffc080207b7a: 17 35 00 00  	auipc	a0, 3
ffffffc080207b7e: 13 05 65 2c  	addi	a0, a0, 710
ffffffc080207b82: 23 3c d4 e4  	sd	a3, -424(s0)
ffffffc080207b86: 23 30 94 e7  	sd	s9, -416(s0)
ffffffc080207b8a: 29 47	li	a4, 10
ffffffc080207b8c: 23 34 e4 e6  	sd	a4, -408(s0)

ffffffc080207b90 <.Lpcrel_hi467>:
ffffffc080207b90: 97 37 00 00  	auipc	a5, 3
ffffffc080207b94: 93 87 87 07  	addi	a5, a5, 120
ffffffc080207b98: 23 3c f4 e6  	sd	a5, -392(s0)
ffffffc080207b9c: 23 30 d4 e8  	sd	a3, -384(s0)
ffffffc080207ba0: 93 06 84 dd  	addi	a3, s0, -552
ffffffc080207ba4: 23 34 d4 e8  	sd	a3, -376(s0)
ffffffc080207ba8: 23 38 b4 e8  	sd	a1, -368(s0)
ffffffc080207bac: 93 06 84 f1  	addi	a3, s0, -232
ffffffc080207bb0: 23 3c d4 e8  	sd	a3, -360(s0)
ffffffc080207bb4: 23 30 b4 ea  	sd	a1, -352(s0)
ffffffc080207bb8: 23 34 04 e2  	sd	zero, -472(s0)
ffffffc080207bbc: 23 38 94 e3  	sd	s9, -464(s0)
ffffffc080207bc0: 23 3c e4 e2  	sd	a4, -456(s0)
ffffffc080207bc4: 23 30 04 e4  	sd	zero, -448(s0)
ffffffc080207bc8: 23 34 44 e5  	sd	s4, -440(s0)
ffffffc080207bcc: f5 45	li	a1, 29
ffffffc080207bce: 23 38 b4 e4  	sd	a1, -432(s0)
ffffffc080207bd2: 93 05 70 03  	li	a1, 55
ffffffc080207bd6: 86 15	slli	a1, a1, 33
ffffffc080207bd8: 85 05	addi	a1, a1, 1
ffffffc080207bda: 23 38 b4 e6  	sd	a1, -400(s0)
ffffffc080207bde: 10 72	ld	a2, 32(a2)
ffffffc080207be0: 93 05 84 e2  	addi	a1, s0, -472
ffffffc080207be4: 02 96	jalr	a2
ffffffc080207be6: 03 35 8d 9d  	ld	a0, -1576(s10)
ffffffc080207bea: 93 35 45 00  	sltiu	a1, a0, 4
ffffffc080207bee: 75 15	addi	a0, a0, -3
ffffffc080207bf0: 33 35 a0 00  	snez	a0, a0
ffffffc080207bf4: fd 15	addi	a1, a1, -1
ffffffc080207bf6: 4d 8d	or	a0, a0, a1
ffffffc080207bf8: fd 55	li	a1, -1
ffffffc080207bfa: 63 05 b5 00  	beq	a0, a1, 0xffffffc080207c04 <.Lpcrel_hi468>
ffffffc080207bfe: 13 75 f5 0f  	andi	a0, a0, 255
ffffffc080207c02: 7d e9	bnez	a0, 0xffffffc080207cf8 <.Lpcrel_hi473+0x56>

ffffffc080207c04 <.Lpcrel_hi468>:
ffffffc080207c04: 17 65 00 00  	auipc	a0, 6
ffffffc080207c08: 13 05 c5 3f  	addi	a0, a0, 1020
ffffffc080207c0c: 23 34 a4 f0  	sd	a0, -248(s0)

ffffffc080207c10 <.Lpcrel_hi469>:
ffffffc080207c10: 17 65 02 00  	auipc	a0, 38
ffffffc080207c14: 13 05 05 3f  	addi	a0, a0, 1008
ffffffc080207c18: 23 38 a4 f0  	sd	a0, -240(s0)
ffffffc080207c1c: 13 05 84 f0  	addi	a0, s0, -248
ffffffc080207c20: 23 3c a4 dc  	sd	a0, -552(s0)
ffffffc080207c24: 23 30 94 de  	sd	s1, -544(s0)
ffffffc080207c28: 13 05 04 f1  	addi	a0, s0, -240
ffffffc080207c2c: 23 34 a4 de  	sd	a0, -536(s0)
ffffffc080207c30: 23 38 94 de  	sd	s1, -528(s0)
ffffffc080207c34: 89 45	li	a1, 2
ffffffc080207c36: 23 3c b4 f0  	sd	a1, -232(s0)
ffffffc080207c3a: 23 34 b4 f2  	sd	a1, -216(s0)
ffffffc080207c3e: 23 3c 04 f2  	sd	zero, -200(s0)
ffffffc080207c42: 05 45	li	a0, 1
ffffffc080207c44: 13 16 25 02  	slli	a2, a0, 34
ffffffc080207c48: 13 06 06 02  	addi	a2, a2, 32
ffffffc080207c4c: 23 30 c4 f4  	sd	a2, -192(s0)
ffffffc080207c50: 8d 46	li	a3, 3
ffffffc080207c52: 23 04 d4 f4  	sb	a3, -184(s0)
ffffffc080207c56: 23 38 b4 f4  	sd	a1, -176(s0)
ffffffc080207c5a: 23 30 b4 f6  	sd	a1, -160(s0)
ffffffc080207c5e: 23 38 a4 f6  	sd	a0, -144(s0)
ffffffc080207c62: 23 3c c4 f6  	sd	a2, -136(s0)
ffffffc080207c66: 23 00 d4 f8  	sb	a3, -128(s0)
ffffffc080207c6a: 03 b5 0b 9a  	ld	a0, -1632(s7)
ffffffc080207c6e: 0f 00 30 02  	fence	r, rw
ffffffc080207c72: 63 0b b5 00  	beq	a0, a1, 0xffffffc080207c88 <.Lpcrel_hi472+0xa>

ffffffc080207c76 <.Lpcrel_hi471>:
ffffffc080207c76: 17 35 00 00  	auipc	a0, 3
ffffffc080207c7a: 13 06 a5 1c  	addi	a2, a0, 458

ffffffc080207c7e <.Lpcrel_hi472>:
ffffffc080207c7e: 17 35 00 00  	auipc	a0, 3
ffffffc080207c82: 13 05 a5 26  	addi	a0, a0, 618
ffffffc080207c86: 39 a0	j	0xffffffc080207c94 <.Lpcrel_hi470+0x8>
ffffffc080207c88: 03 36 cb a4  	ld	a2, -1460(s6)

ffffffc080207c8c <.Lpcrel_hi470>:
ffffffc080207c8c: 17 35 00 00  	auipc	a0, 3
ffffffc080207c90: 13 05 45 1b  	addi	a0, a0, 436
ffffffc080207c94: 23 3c d4 e4  	sd	a3, -424(s0)
ffffffc080207c98: 23 30 94 e7  	sd	s9, -416(s0)
ffffffc080207c9c: 29 47	li	a4, 10
ffffffc080207c9e: 23 34 e4 e6  	sd	a4, -408(s0)

ffffffc080207ca2 <.Lpcrel_hi473>:
ffffffc080207ca2: 97 37 00 00  	auipc	a5, 3
ffffffc080207ca6: 93 87 67 f9  	addi	a5, a5, -106
ffffffc080207caa: 23 3c f4 e6  	sd	a5, -392(s0)
ffffffc080207cae: 23 30 d4 e8  	sd	a3, -384(s0)
ffffffc080207cb2: 93 06 84 dd  	addi	a3, s0, -552
ffffffc080207cb6: 23 34 d4 e8  	sd	a3, -376(s0)
ffffffc080207cba: 23 38 b4 e8  	sd	a1, -368(s0)
ffffffc080207cbe: 93 06 84 f1  	addi	a3, s0, -232
ffffffc080207cc2: 23 3c d4 e8  	sd	a3, -360(s0)
ffffffc080207cc6: 23 30 b4 ea  	sd	a1, -352(s0)
ffffffc080207cca: 23 34 04 e2  	sd	zero, -472(s0)
ffffffc080207cce: 23 38 94 e3  	sd	s9, -464(s0)
ffffffc080207cd2: 23 3c e4 e2  	sd	a4, -456(s0)
ffffffc080207cd6: 23 30 04 e4  	sd	zero, -448(s0)
ffffffc080207cda: 23 34 44 e5  	sd	s4, -440(s0)
ffffffc080207cde: f5 45	li	a1, 29
ffffffc080207ce0: 23 38 b4 e4  	sd	a1, -432(s0)
ffffffc080207ce4: 93 05 90 03  	li	a1, 57
ffffffc080207ce8: 86 15	slli	a1, a1, 33
ffffffc080207cea: 85 05	addi	a1, a1, 1
ffffffc080207cec: 23 38 b4 e6  	sd	a1, -400(s0)
ffffffc080207cf0: 10 72	ld	a2, 32(a2)
ffffffc080207cf2: 93 05 84 e2  	addi	a1, s0, -472
ffffffc080207cf6: 02 96	jalr	a2
ffffffc080207cf8: 03 35 8d 9d  	ld	a0, -1576(s10)
ffffffc080207cfc: 93 35 45 00  	sltiu	a1, a0, 4
ffffffc080207d00: 75 15	addi	a0, a0, -3
ffffffc080207d02: 33 35 a0 00  	snez	a0, a0
ffffffc080207d06: fd 15	addi	a1, a1, -1
ffffffc080207d08: 4d 8d	or	a0, a0, a1
ffffffc080207d0a: fd 55	li	a1, -1
ffffffc080207d0c: 63 05 b5 00  	beq	a0, a1, 0xffffffc080207d16 <.Lpcrel_hi473+0x74>
ffffffc080207d10: 13 75 f5 0f  	andi	a0, a0, 255
ffffffc080207d14: 7d e5	bnez	a0, 0xffffffc080207e02 <.Lpcrel_hi477+0x56>
ffffffc080207d16: 03 35 04 cb  	ld	a0, -848(s0)
ffffffc080207d1a: 23 34 a4 f0  	sd	a0, -248(s0)
ffffffc080207d1e: 03 35 84 ca  	ld	a0, -856(s0)
ffffffc080207d22: 23 38 a4 f0  	sd	a0, -240(s0)
ffffffc080207d26: 13 05 84 f0  	addi	a0, s0, -248
ffffffc080207d2a: 23 3c a4 dc  	sd	a0, -552(s0)
ffffffc080207d2e: 23 30 94 de  	sd	s1, -544(s0)
ffffffc080207d32: 13 05 04 f1  	addi	a0, s0, -240
ffffffc080207d36: 23 34 a4 de  	sd	a0, -536(s0)
ffffffc080207d3a: 23 38 94 de  	sd	s1, -528(s0)
ffffffc080207d3e: 89 45	li	a1, 2
ffffffc080207d40: 23 3c b4 f0  	sd	a1, -232(s0)
ffffffc080207d44: 23 34 b4 f2  	sd	a1, -216(s0)
ffffffc080207d48: 23 3c 04 f2  	sd	zero, -200(s0)
ffffffc080207d4c: 05 45	li	a0, 1
ffffffc080207d4e: 13 16 25 02  	slli	a2, a0, 34
ffffffc080207d52: 13 06 06 02  	addi	a2, a2, 32
ffffffc080207d56: 23 30 c4 f4  	sd	a2, -192(s0)
ffffffc080207d5a: 8d 46	li	a3, 3
ffffffc080207d5c: 23 04 d4 f4  	sb	a3, -184(s0)
ffffffc080207d60: 23 38 b4 f4  	sd	a1, -176(s0)
ffffffc080207d64: 23 30 b4 f6  	sd	a1, -160(s0)
ffffffc080207d68: 23 38 a4 f6  	sd	a0, -144(s0)
ffffffc080207d6c: 23 3c c4 f6  	sd	a2, -136(s0)
ffffffc080207d70: 23 00 d4 f8  	sb	a3, -128(s0)
ffffffc080207d74: 03 b5 0b 9a  	ld	a0, -1632(s7)
ffffffc080207d78: 0f 00 30 02  	fence	r, rw
ffffffc080207d7c: 63 0b b5 00  	beq	a0, a1, 0xffffffc080207d92 <.Lpcrel_hi476+0xa>

ffffffc080207d80 <.Lpcrel_hi475>:
ffffffc080207d80: 17 35 00 00  	auipc	a0, 3
ffffffc080207d84: 13 06 05 0c  	addi	a2, a0, 192

ffffffc080207d88 <.Lpcrel_hi476>:
ffffffc080207d88: 17 35 00 00  	auipc	a0, 3
ffffffc080207d8c: 13 05 05 16  	addi	a0, a0, 352
ffffffc080207d90: 39 a0	j	0xffffffc080207d9e <.Lpcrel_hi474+0x8>
ffffffc080207d92: 03 36 cb a4  	ld	a2, -1460(s6)

ffffffc080207d96 <.Lpcrel_hi474>:
ffffffc080207d96: 17 35 00 00  	auipc	a0, 3
ffffffc080207d9a: 13 05 a5 0a  	addi	a0, a0, 170
ffffffc080207d9e: 23 3c d4 e4  	sd	a3, -424(s0)
ffffffc080207da2: 23 30 94 e7  	sd	s9, -416(s0)
ffffffc080207da6: 29 47	li	a4, 10
ffffffc080207da8: 23 34 e4 e6  	sd	a4, -408(s0)

ffffffc080207dac <.Lpcrel_hi477>:
ffffffc080207dac: 97 37 00 00  	auipc	a5, 3
ffffffc080207db0: 93 87 c7 ec  	addi	a5, a5, -308
ffffffc080207db4: 23 3c f4 e6  	sd	a5, -392(s0)
ffffffc080207db8: 23 30 d4 e8  	sd	a3, -384(s0)
ffffffc080207dbc: 93 06 84 dd  	addi	a3, s0, -552
ffffffc080207dc0: 23 34 d4 e8  	sd	a3, -376(s0)
ffffffc080207dc4: 23 38 b4 e8  	sd	a1, -368(s0)
ffffffc080207dc8: 93 06 84 f1  	addi	a3, s0, -232
ffffffc080207dcc: 23 3c d4 e8  	sd	a3, -360(s0)
ffffffc080207dd0: 23 30 b4 ea  	sd	a1, -352(s0)
ffffffc080207dd4: 23 34 04 e2  	sd	zero, -472(s0)
ffffffc080207dd8: 23 38 94 e3  	sd	s9, -464(s0)
ffffffc080207ddc: 23 3c e4 e2  	sd	a4, -456(s0)
ffffffc080207de0: 23 30 04 e4  	sd	zero, -448(s0)
ffffffc080207de4: 23 34 44 e5  	sd	s4, -440(s0)
ffffffc080207de8: f5 45	li	a1, 29
ffffffc080207dea: 23 38 b4 e4  	sd	a1, -432(s0)
ffffffc080207dee: 93 05 b0 03  	li	a1, 59
ffffffc080207df2: 86 15	slli	a1, a1, 33
ffffffc080207df4: 85 05	addi	a1, a1, 1
ffffffc080207df6: 23 38 b4 e6  	sd	a1, -400(s0)
ffffffc080207dfa: 10 72	ld	a2, 32(a2)
ffffffc080207dfc: 93 05 84 e2  	addi	a1, s0, -472
ffffffc080207e00: 02 96	jalr	a2
ffffffc080207e02: 03 35 8d 9d  	ld	a0, -1576(s10)
ffffffc080207e06: 93 35 45 00  	sltiu	a1, a0, 4
ffffffc080207e0a: 75 15	addi	a0, a0, -3
ffffffc080207e0c: 33 35 a0 00  	snez	a0, a0
ffffffc080207e10: fd 15	addi	a1, a1, -1
ffffffc080207e12: 4d 8d	or	a0, a0, a1
ffffffc080207e14: fd 55	li	a1, -1
ffffffc080207e16: 63 05 b5 00  	beq	a0, a1, 0xffffffc080207e20 <.Lpcrel_hi477+0x74>
ffffffc080207e1a: 13 75 f5 0f  	andi	a0, a0, 255
ffffffc080207e1e: 6d e5	bnez	a0, 0xffffffc080207f08 <.Lpcrel_hi482+0x56>
ffffffc080207e20: 03 35 84 cb  	ld	a0, -840(s0)
ffffffc080207e24: 23 38 a4 f0  	sd	a0, -240(s0)
ffffffc080207e28: 13 05 04 f1  	addi	a0, s0, -240
ffffffc080207e2c: 23 3c a4 dc  	sd	a0, -552(s0)
ffffffc080207e30: 23 30 94 de  	sd	s1, -544(s0)

ffffffc080207e34 <.Lpcrel_hi478>:
ffffffc080207e34: 17 15 00 00  	auipc	a0, 1
ffffffc080207e38: 13 05 45 72  	addi	a0, a0, 1828
ffffffc080207e3c: 23 34 a4 de  	sd	a0, -536(s0)
ffffffc080207e40: 23 38 94 de  	sd	s1, -528(s0)
ffffffc080207e44: 89 45	li	a1, 2
ffffffc080207e46: 23 3c b4 f0  	sd	a1, -232(s0)
ffffffc080207e4a: 23 34 b4 f2  	sd	a1, -216(s0)
ffffffc080207e4e: 23 3c 04 f2  	sd	zero, -200(s0)
ffffffc080207e52: 05 45	li	a0, 1
ffffffc080207e54: 13 16 25 02  	slli	a2, a0, 34
ffffffc080207e58: 13 06 06 02  	addi	a2, a2, 32
ffffffc080207e5c: 23 30 c4 f4  	sd	a2, -192(s0)
ffffffc080207e60: 8d 46	li	a3, 3
ffffffc080207e62: 23 04 d4 f4  	sb	a3, -184(s0)
ffffffc080207e66: 23 38 b4 f4  	sd	a1, -176(s0)
ffffffc080207e6a: 23 30 b4 f6  	sd	a1, -160(s0)
ffffffc080207e6e: 23 38 a4 f6  	sd	a0, -144(s0)
ffffffc080207e72: 23 3c c4 f6  	sd	a2, -136(s0)
ffffffc080207e76: 23 00 d4 f8  	sb	a3, -128(s0)
ffffffc080207e7a: 03 b5 0b 9a  	ld	a0, -1632(s7)
ffffffc080207e7e: 0f 00 30 02  	fence	r, rw
ffffffc080207e82: 63 0b b5 00  	beq	a0, a1, 0xffffffc080207e98 <.Lpcrel_hi481+0xa>

ffffffc080207e86 <.Lpcrel_hi480>:
ffffffc080207e86: 17 35 00 00  	auipc	a0, 3
ffffffc080207e8a: 13 06 a5 fb  	addi	a2, a0, -70

ffffffc080207e8e <.Lpcrel_hi481>:
ffffffc080207e8e: 17 35 00 00  	auipc	a0, 3
ffffffc080207e92: 13 05 a5 05  	addi	a0, a0, 90
ffffffc080207e96: 39 a0	j	0xffffffc080207ea4 <.Lpcrel_hi479+0x8>
ffffffc080207e98: 03 36 cb a4  	ld	a2, -1460(s6)

ffffffc080207e9c <.Lpcrel_hi479>:
ffffffc080207e9c: 17 35 00 00  	auipc	a0, 3
ffffffc080207ea0: 13 05 45 fa  	addi	a0, a0, -92
ffffffc080207ea4: 23 3c d4 e4  	sd	a3, -424(s0)
ffffffc080207ea8: 23 30 94 e7  	sd	s9, -416(s0)
ffffffc080207eac: 29 47	li	a4, 10
ffffffc080207eae: 23 34 e4 e6  	sd	a4, -408(s0)

ffffffc080207eb2 <.Lpcrel_hi482>:
ffffffc080207eb2: 97 37 00 00  	auipc	a5, 3
ffffffc080207eb6: 93 87 e7 e0  	addi	a5, a5, -498
ffffffc080207eba: 23 3c f4 e6  	sd	a5, -392(s0)
ffffffc080207ebe: 23 30 d4 e8  	sd	a3, -384(s0)
ffffffc080207ec2: 93 06 84 dd  	addi	a3, s0, -552
ffffffc080207ec6: 23 34 d4 e8  	sd	a3, -376(s0)
ffffffc080207eca: 23 38 b4 e8  	sd	a1, -368(s0)
ffffffc080207ece: 93 06 84 f1  	addi	a3, s0, -232
ffffffc080207ed2: 23 3c d4 e8  	sd	a3, -360(s0)
ffffffc080207ed6: 23 30 b4 ea  	sd	a1, -352(s0)
ffffffc080207eda: 23 34 04 e2  	sd	zero, -472(s0)
ffffffc080207ede: 23 38 94 e3  	sd	s9, -464(s0)
ffffffc080207ee2: 23 3c e4 e2  	sd	a4, -456(s0)
ffffffc080207ee6: 23 30 04 e4  	sd	zero, -448(s0)
ffffffc080207eea: 23 34 44 e5  	sd	s4, -440(s0)
ffffffc080207eee: f5 45	li	a1, 29
ffffffc080207ef0: 23 38 b4 e4  	sd	a1, -432(s0)
ffffffc080207ef4: 93 05 70 07  	li	a1, 119
ffffffc080207ef8: 82 15	slli	a1, a1, 32
ffffffc080207efa: 85 05	addi	a1, a1, 1
ffffffc080207efc: 23 38 b4 e6  	sd	a1, -400(s0)
ffffffc080207f00: 10 72	ld	a2, 32(a2)
ffffffc080207f02: 93 05 84 e2  	addi	a1, s0, -472
ffffffc080207f06: 02 96	jalr	a2
ffffffc080207f08: 37 05 01 fc  	lui	a0, 1032208
ffffffc080207f0c: 05 25	addiw	a0, a0, 1
ffffffc080207f0e: 32 05	slli	a0, a0, 12
ffffffc080207f10: 31 81	srli	a0, a0, 12
ffffffc080207f12: 23 34 a4 e2  	sd	a0, -472(s0)
ffffffc080207f16: 37 85 00 fe  	lui	a0, 1040392
ffffffc080207f1a: 05 25	addiw	a0, a0, 1
ffffffc080207f1c: 36 05	slli	a0, a0, 13
ffffffc080207f1e: 31 81	srli	a0, a0, 12
ffffffc080207f20: 23 38 a4 e2  	sd	a0, -464(s0)
ffffffc080207f24: 37 05 06 02  	lui	a0, 8288
ffffffc080207f28: 19 25	addiw	a0, a0, 6
ffffffc080207f2a: 23 24 a4 e6  	sw	a0, -408(s0)
ffffffc080207f2e: 23 3c 04 e2  	sd	zero, -456(s0)
ffffffc080207f32: 23 30 04 e6  	sd	zero, -416(s0)
ffffffc080207f36: 23 34 04 e4  	sd	zero, -440(s0)
ffffffc080207f3a: 23 38 04 e4  	sd	zero, -432(s0)
ffffffc080207f3e: 23 3c 04 f0  	sd	zero, -232(s0)
ffffffc080207f42: 13 05 84 cc  	addi	a0, s0, -824
ffffffc080207f46: 93 05 84 e2  	addi	a1, s0, -472
ffffffc080207f4a: 13 06 84 f1  	addi	a2, s0, -232
ffffffc080207f4e: 97 d0 ff ff  	auipc	ra, 1048573
ffffffc080207f52: e7 80 00 37  	jalr	880(ra)
ffffffc080207f56: 83 34 04 cc  	ld	s1, -832(s0)
ffffffc080207f5a: 13 85 84 00  	addi	a0, s1, 8
ffffffc080207f5e: 93 05 84 cc  	addi	a1, s0, -824
ffffffc080207f62: 13 06 00 11  	li	a2, 272
ffffffc080207f66: 97 00 00 00  	auipc	ra, 0
ffffffc080207f6a: e7 80 00 45  	jalr	1104(ra)
ffffffc080207f6e: 23 80 04 00  	sb	zero, 0(s1)
ffffffc080207f72: 83 30 81 36  	ld	ra, 872(sp)
ffffffc080207f76: 03 34 01 36  	ld	s0, 864(sp)
ffffffc080207f7a: 83 34 81 35  	ld	s1, 856(sp)
ffffffc080207f7e: 03 39 01 35  	ld	s2, 848(sp)
ffffffc080207f82: 83 39 81 34  	ld	s3, 840(sp)
ffffffc080207f86: 03 3a 01 34  	ld	s4, 832(sp)
ffffffc080207f8a: 83 3a 81 33  	ld	s5, 824(sp)
ffffffc080207f8e: 03 3b 01 33  	ld	s6, 816(sp)
ffffffc080207f92: 83 3b 81 32  	ld	s7, 808(sp)
ffffffc080207f96: 03 3c 01 32  	ld	s8, 800(sp)
ffffffc080207f9a: 83 3c 81 31  	ld	s9, 792(sp)
ffffffc080207f9e: 03 3d 01 31  	ld	s10, 784(sp)
ffffffc080207fa2: 83 3d 81 30  	ld	s11, 776(sp)
ffffffc080207fa6: 13 01 01 37  	addi	sp, sp, 880
ffffffc080207faa: 82 80	ret

ffffffc080207fac <.Lpcrel_hi400>:
ffffffc080207fac: 17 25 00 00  	auipc	a0, 2
ffffffc080207fb0: 13 05 c5 7a  	addi	a0, a0, 1964
ffffffc080207fb4: 97 c0 ff ff  	auipc	ra, 1048572
ffffffc080207fb8: e7 80 80 ad  	jalr	-1320(ra)
ffffffc080207fbc: 21 45	li	a0, 8
ffffffc080207fbe: a1 45	li	a1, 8
ffffffc080207fc0: 97 a0 ff ff  	auipc	ra, 1048570
ffffffc080207fc4: e7 80 e0 51  	jalr	1310(ra)
ffffffc080207fc8: 21 45	li	a0, 8
ffffffc080207fca: 93 05 00 03  	li	a1, 48
ffffffc080207fce: 97 a0 ff ff  	auipc	ra, 1048570
ffffffc080207fd2: e7 80 00 51  	jalr	1296(ra)

ffffffc080207fd6 <.Lpcrel_hi403>:
ffffffc080207fd6: 17 35 00 00  	auipc	a0, 3
ffffffc080207fda: 13 05 d5 89  	addi	a0, a0, -1891

ffffffc080207fde <.Lpcrel_hi404>:
ffffffc080207fde: 97 35 00 00  	auipc	a1, 3
ffffffc080207fe2: 13 86 25 8c  	addi	a2, a1, -1854
ffffffc080207fe6: 93 05 70 02  	li	a1, 39
ffffffc080207fea: 97 b0 ff ff  	auipc	ra, 1048571
ffffffc080207fee: e7 80 60 10  	jalr	262(ra)

ffffffc080207ff2 <.Lpcrel_hi406>:
ffffffc080207ff2: 17 35 00 00  	auipc	a0, 3
ffffffc080207ff6: 13 05 15 88  	addi	a0, a0, -1919

ffffffc080207ffa <.Lpcrel_hi407>:
ffffffc080207ffa: 97 35 00 00  	auipc	a1, 3
ffffffc080207ffe: 13 86 65 8a  	addi	a2, a1, -1882
ffffffc080208002: 93 05 70 02  	li	a1, 39
ffffffc080208006: 97 b0 ff ff  	auipc	ra, 1048571
ffffffc08020800a: e7 80 a0 0e  	jalr	234(ra)
ffffffc08020800e: 13 05 04 f1  	addi	a0, s0, -240
ffffffc080208012: 23 3c a4 f0  	sd	a0, -232(s0)

ffffffc080208016 <.Lpcrel_hi408>:
ffffffc080208016: 17 e5 ff ff  	auipc	a0, 1048574
ffffffc08020801a: 13 05 25 fd  	addi	a0, a0, -46
ffffffc08020801e: 23 30 a4 f2  	sd	a0, -224(s0)
ffffffc080208022: 93 05 84 dd  	addi	a1, s0, -552
ffffffc080208026: 23 34 b4 f2  	sd	a1, -216(s0)
ffffffc08020802a: 23 38 a4 f2  	sd	a0, -208(s0)

ffffffc08020802e <.Lpcrel_hi409>:
ffffffc08020802e: 17 25 00 00  	auipc	a0, 2
ffffffc080208032: 13 05 25 7f  	addi	a0, a0, 2034
ffffffc080208036: 23 34 a4 e2  	sd	a0, -472(s0)
ffffffc08020803a: 0d 45	li	a0, 3
ffffffc08020803c: 23 38 a4 e2  	sd	a0, -464(s0)
ffffffc080208040: 23 34 04 e4  	sd	zero, -440(s0)
ffffffc080208044: 13 05 84 f1  	addi	a0, s0, -232
ffffffc080208048: 23 3c a4 e2  	sd	a0, -456(s0)
ffffffc08020804c: 09 45	li	a0, 2
ffffffc08020804e: 23 30 a4 e4  	sd	a0, -448(s0)

ffffffc080208052 <.Lpcrel_hi410>:
ffffffc080208052: 17 25 00 00  	auipc	a0, 2
ffffffc080208056: 93 05 e5 7f  	addi	a1, a0, 2046
ffffffc08020805a: 13 05 84 e2  	addi	a0, s0, -472
ffffffc08020805e: 97 b0 ff ff  	auipc	ra, 1048571
ffffffc080208062: e7 80 80 05  	jalr	88(ra)

ffffffc080208066 <.Lpcrel_hi412>:
ffffffc080208066: 17 35 00 00  	auipc	a0, 3
ffffffc08020806a: 13 05 d5 80  	addi	a0, a0, -2035

ffffffc08020806e <.Lpcrel_hi413>:
ffffffc08020806e: 97 35 00 00  	auipc	a1, 3
ffffffc080208072: 13 86 25 83  	addi	a2, a1, -1998
ffffffc080208076: 93 05 70 02  	li	a1, 39
ffffffc08020807a: 97 b0 ff ff  	auipc	ra, 1048571
ffffffc08020807e: e7 80 60 07  	jalr	118(ra)

ffffffc080208082 <.Lpcrel_hi415>:
ffffffc080208082: 17 25 00 00  	auipc	a0, 2
ffffffc080208086: 13 05 15 7f  	addi	a0, a0, 2033

ffffffc08020808a <.Lpcrel_hi416>:
ffffffc08020808a: 97 35 00 00  	auipc	a1, 3
ffffffc08020808e: 13 86 65 81  	addi	a2, a1, -2026
ffffffc080208092: 93 05 70 02  	li	a1, 39
ffffffc080208096: 97 b0 ff ff  	auipc	ra, 1048571
ffffffc08020809a: e7 80 a0 05  	jalr	90(ra)
ffffffc08020809e: 13 05 04 f1  	addi	a0, s0, -240
ffffffc0802080a2: 23 3c a4 f0  	sd	a0, -232(s0)

ffffffc0802080a6 <.Lpcrel_hi417>:
ffffffc0802080a6: 17 e5 ff ff  	auipc	a0, 1048574
ffffffc0802080aa: 13 05 25 f4  	addi	a0, a0, -190
ffffffc0802080ae: 23 30 a4 f2  	sd	a0, -224(s0)
ffffffc0802080b2: 93 05 84 dd  	addi	a1, s0, -552
ffffffc0802080b6: 23 34 b4 f2  	sd	a1, -216(s0)
ffffffc0802080ba: 23 38 a4 f2  	sd	a0, -208(s0)

ffffffc0802080be <.Lpcrel_hi418>:
ffffffc0802080be: 17 25 00 00  	auipc	a0, 2
ffffffc0802080c2: 13 05 25 76  	addi	a0, a0, 1890
ffffffc0802080c6: 23 34 a4 e2  	sd	a0, -472(s0)
ffffffc0802080ca: 0d 45	li	a0, 3
ffffffc0802080cc: 23 38 a4 e2  	sd	a0, -464(s0)
ffffffc0802080d0: 23 34 04 e4  	sd	zero, -440(s0)
ffffffc0802080d4: 13 05 84 f1  	addi	a0, s0, -232
ffffffc0802080d8: 23 3c a4 e2  	sd	a0, -456(s0)
ffffffc0802080dc: 09 45	li	a0, 2
ffffffc0802080de: 23 30 a4 e4  	sd	a0, -448(s0)

ffffffc0802080e2 <.Lpcrel_hi419>:
ffffffc0802080e2: 17 25 00 00  	auipc	a0, 2
ffffffc0802080e6: 93 05 e5 76  	addi	a1, a0, 1902
ffffffc0802080ea: 13 05 84 e2  	addi	a0, s0, -472
ffffffc0802080ee: 97 b0 ff ff  	auipc	ra, 1048571
ffffffc0802080f2: e7 80 80 fc  	jalr	-56(ra)

ffffffc0802080f6 <.Lpcrel_hi421>:
ffffffc0802080f6: 17 25 00 00  	auipc	a0, 2
ffffffc0802080fa: 13 05 d5 77  	addi	a0, a0, 1917

ffffffc0802080fe <.Lpcrel_hi422>:
ffffffc0802080fe: 97 25 00 00  	auipc	a1, 2
ffffffc080208102: 13 86 25 7a  	addi	a2, a1, 1954
ffffffc080208106: 93 05 70 02  	li	a1, 39
ffffffc08020810a: 97 b0 ff ff  	auipc	ra, 1048571
ffffffc08020810e: e7 80 60 fe  	jalr	-26(ra)

ffffffc080208112 <.Lpcrel_hi424>:
ffffffc080208112: 17 25 00 00  	auipc	a0, 2
ffffffc080208116: 13 05 15 76  	addi	a0, a0, 1889

ffffffc08020811a <.Lpcrel_hi425>:
ffffffc08020811a: 97 25 00 00  	auipc	a1, 2
ffffffc08020811e: 13 86 65 78  	addi	a2, a1, 1926
ffffffc080208122: 93 05 70 02  	li	a1, 39
ffffffc080208126: 97 b0 ff ff  	auipc	ra, 1048571
ffffffc08020812a: e7 80 a0 fc  	jalr	-54(ra)
ffffffc08020812e: 13 05 04 f1  	addi	a0, s0, -240
ffffffc080208132: 23 3c a4 f0  	sd	a0, -232(s0)

ffffffc080208136 <.Lpcrel_hi426>:
ffffffc080208136: 17 e5 ff ff  	auipc	a0, 1048574
ffffffc08020813a: 13 05 25 eb  	addi	a0, a0, -334
ffffffc08020813e: 23 30 a4 f2  	sd	a0, -224(s0)
ffffffc080208142: 93 05 84 dd  	addi	a1, s0, -552
ffffffc080208146: 23 34 b4 f2  	sd	a1, -216(s0)
ffffffc08020814a: 23 38 a4 f2  	sd	a0, -208(s0)

ffffffc08020814e <.Lpcrel_hi427>:
ffffffc08020814e: 17 25 00 00  	auipc	a0, 2
ffffffc080208152: 13 05 25 6d  	addi	a0, a0, 1746
ffffffc080208156: 23 34 a4 e2  	sd	a0, -472(s0)
ffffffc08020815a: 0d 45	li	a0, 3
ffffffc08020815c: 23 38 a4 e2  	sd	a0, -464(s0)
ffffffc080208160: 23 34 04 e4  	sd	zero, -440(s0)
ffffffc080208164: 13 05 84 f1  	addi	a0, s0, -232
ffffffc080208168: 23 3c a4 e2  	sd	a0, -456(s0)
ffffffc08020816c: 09 45	li	a0, 2
ffffffc08020816e: 23 30 a4 e4  	sd	a0, -448(s0)

ffffffc080208172 <.Lpcrel_hi428>:
ffffffc080208172: 17 25 00 00  	auipc	a0, 2
ffffffc080208176: 93 05 e5 6d  	addi	a1, a0, 1758
ffffffc08020817a: 13 05 84 e2  	addi	a0, s0, -472
ffffffc08020817e: 97 b0 ff ff  	auipc	ra, 1048571
ffffffc080208182: e7 80 80 f3  	jalr	-200(ra)

ffffffc080208186 <.Lpcrel_hi430>:
ffffffc080208186: 17 25 00 00  	auipc	a0, 2
ffffffc08020818a: 13 05 d5 6e  	addi	a0, a0, 1773

ffffffc08020818e <.Lpcrel_hi431>:
ffffffc08020818e: 97 25 00 00  	auipc	a1, 2
ffffffc080208192: 13 86 25 71  	addi	a2, a1, 1810
ffffffc080208196: 93 05 70 02  	li	a1, 39
ffffffc08020819a: 97 b0 ff ff  	auipc	ra, 1048571
ffffffc08020819e: e7 80 60 f5  	jalr	-170(ra)

ffffffc0802081a2 <.Lpcrel_hi433>:
ffffffc0802081a2: 17 25 00 00  	auipc	a0, 2
ffffffc0802081a6: 13 05 15 6d  	addi	a0, a0, 1745

ffffffc0802081aa <.Lpcrel_hi434>:
ffffffc0802081aa: 97 25 00 00  	auipc	a1, 2
ffffffc0802081ae: 13 86 65 6f  	addi	a2, a1, 1782
ffffffc0802081b2: 93 05 70 02  	li	a1, 39
ffffffc0802081b6: 97 b0 ff ff  	auipc	ra, 1048571
ffffffc0802081ba: e7 80 a0 f3  	jalr	-198(ra)
ffffffc0802081be: 13 05 04 f1  	addi	a0, s0, -240
ffffffc0802081c2: 23 3c a4 f0  	sd	a0, -232(s0)

ffffffc0802081c6 <.Lpcrel_hi435>:
ffffffc0802081c6: 17 e5 ff ff  	auipc	a0, 1048574
ffffffc0802081ca: 13 05 25 e2  	addi	a0, a0, -478
ffffffc0802081ce: 23 30 a4 f2  	sd	a0, -224(s0)
ffffffc0802081d2: 93 05 84 dd  	addi	a1, s0, -552
ffffffc0802081d6: 23 34 b4 f2  	sd	a1, -216(s0)
ffffffc0802081da: 23 38 a4 f2  	sd	a0, -208(s0)

ffffffc0802081de <.Lpcrel_hi436>:
ffffffc0802081de: 17 25 00 00  	auipc	a0, 2
ffffffc0802081e2: 13 05 25 64  	addi	a0, a0, 1602
ffffffc0802081e6: 23 34 a4 e2  	sd	a0, -472(s0)
ffffffc0802081ea: 0d 45	li	a0, 3
ffffffc0802081ec: 23 38 a4 e2  	sd	a0, -464(s0)
ffffffc0802081f0: 23 34 04 e4  	sd	zero, -440(s0)
ffffffc0802081f4: 13 05 84 f1  	addi	a0, s0, -232
ffffffc0802081f8: 23 3c a4 e2  	sd	a0, -456(s0)
ffffffc0802081fc: 09 45	li	a0, 2
ffffffc0802081fe: 23 30 a4 e4  	sd	a0, -448(s0)

ffffffc080208202 <.Lpcrel_hi437>:
ffffffc080208202: 17 25 00 00  	auipc	a0, 2
ffffffc080208206: 93 05 e5 64  	addi	a1, a0, 1614
ffffffc08020820a: 13 05 84 e2  	addi	a0, s0, -472
ffffffc08020820e: 97 b0 ff ff  	auipc	ra, 1048571
ffffffc080208212: e7 80 80 ea  	jalr	-344(ra)

ffffffc080208216 <.Lpcrel_hi439>:
ffffffc080208216: 17 25 00 00  	auipc	a0, 2
ffffffc08020821a: 13 05 d5 65  	addi	a0, a0, 1629

ffffffc08020821e <.Lpcrel_hi440>:
ffffffc08020821e: 97 25 00 00  	auipc	a1, 2
ffffffc080208222: 13 86 25 68  	addi	a2, a1, 1666
ffffffc080208226: 93 05 70 02  	li	a1, 39
ffffffc08020822a: 97 b0 ff ff  	auipc	ra, 1048571
ffffffc08020822e: e7 80 60 ec  	jalr	-314(ra)
ffffffc080208232: 13 05 04 f1  	addi	a0, s0, -240
ffffffc080208236: 23 3c a4 f0  	sd	a0, -232(s0)

ffffffc08020823a <.Lpcrel_hi441>:
ffffffc08020823a: 17 e5 ff ff  	auipc	a0, 1048574
ffffffc08020823e: 13 05 e5 da  	addi	a0, a0, -594
ffffffc080208242: 23 30 a4 f2  	sd	a0, -224(s0)
ffffffc080208246: 93 05 84 dd  	addi	a1, s0, -552
ffffffc08020824a: 23 34 b4 f2  	sd	a1, -216(s0)
ffffffc08020824e: 23 38 a4 f2  	sd	a0, -208(s0)

ffffffc080208252 <.Lpcrel_hi442>:
ffffffc080208252: 17 25 00 00  	auipc	a0, 2
ffffffc080208256: 13 05 e5 5c  	addi	a0, a0, 1486
ffffffc08020825a: 23 34 a4 e2  	sd	a0, -472(s0)
ffffffc08020825e: 0d 45	li	a0, 3
ffffffc080208260: 23 38 a4 e2  	sd	a0, -464(s0)
ffffffc080208264: 23 34 04 e4  	sd	zero, -440(s0)
ffffffc080208268: 13 05 84 f1  	addi	a0, s0, -232
ffffffc08020826c: 23 3c a4 e2  	sd	a0, -456(s0)
ffffffc080208270: 09 45	li	a0, 2
ffffffc080208272: 23 30 a4 e4  	sd	a0, -448(s0)

ffffffc080208276 <.Lpcrel_hi443>:
ffffffc080208276: 17 25 00 00  	auipc	a0, 2
ffffffc08020827a: 93 05 a5 5d  	addi	a1, a0, 1498
ffffffc08020827e: 13 05 84 e2  	addi	a0, s0, -472
ffffffc080208282: 97 b0 ff ff  	auipc	ra, 1048571
ffffffc080208286: e7 80 40 e3  	jalr	-460(ra)

ffffffc08020828a <_$LT$log..Level$u20$as$u20$core..fmt..Display$GT$::fmt::hc68f2056f5bff633>:
ffffffc08020828a: 41 11	addi	sp, sp, -16
ffffffc08020828c: 06 e4	sd	ra, 8(sp)
ffffffc08020828e: 22 e0	sd	s0, 0(sp)
ffffffc080208290: 00 08	addi	s0, sp, 16
ffffffc080208292: 08 61	ld	a0, 0(a0)
ffffffc080208294: 12 05	slli	a0, a0, 4

ffffffc080208296 <.Lpcrel_hi483>:
ffffffc080208296: 17 36 00 00  	auipc	a2, 3
ffffffc08020829a: 13 06 26 bf  	addi	a2, a2, -1038
ffffffc08020829e: 32 95	add	a0, a0, a2
ffffffc0802082a0: 14 61	ld	a3, 0(a0)
ffffffc0802082a2: 10 65	ld	a2, 8(a0)
ffffffc0802082a4: 2e 85	mv	a0, a1
ffffffc0802082a6: b6 85	mv	a1, a3
ffffffc0802082a8: a2 60	ld	ra, 8(sp)
ffffffc0802082aa: 02 64	ld	s0, 0(sp)
ffffffc0802082ac: 41 01	addi	sp, sp, 16
ffffffc0802082ae: 17 a3 ff ff  	auipc	t1, 1048570
ffffffc0802082b2: 67 00 e3 74  	jr	1870(t1)
ffffffc0802082b6: 41 11	addi	sp, sp, -16
ffffffc0802082b8: 06 e4	sd	ra, 8(sp)
ffffffc0802082ba: 22 e0	sd	s0, 0(sp)
ffffffc0802082bc: 00 08	addi	s0, sp, 16
ffffffc0802082be: a2 60	ld	ra, 8(sp)
ffffffc0802082c0: 02 64	ld	s0, 0(sp)
ffffffc0802082c2: 41 01	addi	sp, sp, 16
ffffffc0802082c4: 82 80	ret
ffffffc0802082c6: 41 11	addi	sp, sp, -16
ffffffc0802082c8: 06 e4	sd	ra, 8(sp)
ffffffc0802082ca: 22 e0	sd	s0, 0(sp)
ffffffc0802082cc: 00 08	addi	s0, sp, 16
ffffffc0802082ce: 01 45	li	a0, 0
ffffffc0802082d0: a2 60	ld	ra, 8(sp)
ffffffc0802082d2: 02 64	ld	s0, 0(sp)
ffffffc0802082d4: 41 01	addi	sp, sp, 16
ffffffc0802082d6: 82 80	ret
ffffffc0802082d8: 41 11	addi	sp, sp, -16
ffffffc0802082da: 06 e4	sd	ra, 8(sp)
ffffffc0802082dc: 22 e0	sd	s0, 0(sp)
ffffffc0802082de: 00 08	addi	s0, sp, 16
ffffffc0802082e0: a2 60	ld	ra, 8(sp)
ffffffc0802082e2: 02 64	ld	s0, 0(sp)
ffffffc0802082e4: 41 01	addi	sp, sp, 16
ffffffc0802082e6: 82 80	ret
ffffffc0802082e8: 41 11	addi	sp, sp, -16
ffffffc0802082ea: 06 e4	sd	ra, 8(sp)
ffffffc0802082ec: 22 e0	sd	s0, 0(sp)
ffffffc0802082ee: 00 08	addi	s0, sp, 16
ffffffc0802082f0: a2 60	ld	ra, 8(sp)
ffffffc0802082f2: 02 64	ld	s0, 0(sp)
ffffffc0802082f4: 41 01	addi	sp, sp, 16
ffffffc0802082f6: 82 80	ret

ffffffc0802082f8 <compiler_builtins::mem::memcpy::hbd5e93c52dc2df3f>:
ffffffc0802082f8: 41 11	addi	sp, sp, -16
ffffffc0802082fa: 06 e4	sd	ra, 8(sp)
ffffffc0802082fc: 22 e0	sd	s0, 0(sp)
ffffffc0802082fe: 00 08	addi	s0, sp, 16
ffffffc080208300: c1 46	li	a3, 16
ffffffc080208302: 63 6b d6 06  	bltu	a2, a3, 0xffffffc080208378 <compiler_builtins::mem::memcpy::hbd5e93c52dc2df3f+0x80>
ffffffc080208306: bb 06 a0 40  	negw	a3, a0
ffffffc08020830a: 13 f8 76 00  	andi	a6, a3, 7
ffffffc08020830e: b3 03 05 01  	add	t2, a0, a6
ffffffc080208312: 63 0c 08 00  	beqz	a6, 0xffffffc08020832a <compiler_builtins::mem::memcpy::hbd5e93c52dc2df3f+0x32>
ffffffc080208316: aa 87	mv	a5, a0
ffffffc080208318: ae 86	mv	a3, a1
ffffffc08020831a: 03 c7 06 00  	lbu	a4, 0(a3)
ffffffc08020831e: 23 80 e7 00  	sb	a4, 0(a5)
ffffffc080208322: 85 07	addi	a5, a5, 1
ffffffc080208324: 85 06	addi	a3, a3, 1
ffffffc080208326: e3 ea 77 fe  	bltu	a5, t2, 0xffffffc08020831a <compiler_builtins::mem::memcpy::hbd5e93c52dc2df3f+0x22>
ffffffc08020832a: b3 88 05 01  	add	a7, a1, a6
ffffffc08020832e: 33 08 06 41  	sub	a6, a2, a6
ffffffc080208332: 93 72 88 ff  	andi	t0, a6, -8
ffffffc080208336: 93 f5 78 00  	andi	a1, a7, 7
ffffffc08020833a: b3 86 53 00  	add	a3, t2, t0
ffffffc08020833e: a1 c1	beqz	a1, 0xffffffc08020837e <compiler_builtins::mem::memcpy::hbd5e93c52dc2df3f+0x86>
ffffffc080208340: 63 59 50 04  	blez	t0, 0xffffffc080208392 <compiler_builtins::mem::memcpy::hbd5e93c52dc2df3f+0x9a>
ffffffc080208344: 93 95 38 00  	slli	a1, a7, 3
ffffffc080208348: 13 f3 85 03  	andi	t1, a1, 56
ffffffc08020834c: 93 f7 88 ff  	andi	a5, a7, -8
ffffffc080208350: 90 63	ld	a2, 0(a5)
ffffffc080208352: bb 05 b0 40  	negw	a1, a1
ffffffc080208356: 13 fe 85 03  	andi	t3, a1, 56
ffffffc08020835a: a1 07	addi	a5, a5, 8
ffffffc08020835c: 98 63	ld	a4, 0(a5)
ffffffc08020835e: 33 56 66 00  	srl	a2, a2, t1
ffffffc080208362: b3 15 c7 01  	sll	a1, a4, t3
ffffffc080208366: d1 8d	or	a1, a1, a2
ffffffc080208368: 23 b0 b3 00  	sd	a1, 0(t2)
ffffffc08020836c: a1 03	addi	t2, t2, 8
ffffffc08020836e: a1 07	addi	a5, a5, 8
ffffffc080208370: 3a 86	mv	a2, a4
ffffffc080208372: e3 e5 d3 fe  	bltu	t2, a3, 0xffffffc08020835c <compiler_builtins::mem::memcpy::hbd5e93c52dc2df3f+0x64>
ffffffc080208376: 31 a8	j	0xffffffc080208392 <compiler_builtins::mem::memcpy::hbd5e93c52dc2df3f+0x9a>
ffffffc080208378: aa 86	mv	a3, a0
ffffffc08020837a: 0d e2	bnez	a2, 0xffffffc08020839c <compiler_builtins::mem::memcpy::hbd5e93c52dc2df3f+0xa4>
ffffffc08020837c: 0d a8	j	0xffffffc0802083ae <compiler_builtins::mem::memcpy::hbd5e93c52dc2df3f+0xb6>
ffffffc08020837e: 63 5a 50 00  	blez	t0, 0xffffffc080208392 <compiler_builtins::mem::memcpy::hbd5e93c52dc2df3f+0x9a>
ffffffc080208382: c6 85	mv	a1, a7
ffffffc080208384: 90 61	ld	a2, 0(a1)
ffffffc080208386: 23 b0 c3 00  	sd	a2, 0(t2)
ffffffc08020838a: a1 03	addi	t2, t2, 8
ffffffc08020838c: a1 05	addi	a1, a1, 8
ffffffc08020838e: e3 eb d3 fe  	bltu	t2, a3, 0xffffffc080208384 <compiler_builtins::mem::memcpy::hbd5e93c52dc2df3f+0x8c>
ffffffc080208392: b3 85 58 00  	add	a1, a7, t0
ffffffc080208396: 13 76 78 00  	andi	a2, a6, 7
ffffffc08020839a: 11 ca	beqz	a2, 0xffffffc0802083ae <compiler_builtins::mem::memcpy::hbd5e93c52dc2df3f+0xb6>
ffffffc08020839c: 36 96	add	a2, a2, a3
ffffffc08020839e: 03 c7 05 00  	lbu	a4, 0(a1)
ffffffc0802083a2: 23 80 e6 00  	sb	a4, 0(a3)
ffffffc0802083a6: 85 06	addi	a3, a3, 1
ffffffc0802083a8: 85 05	addi	a1, a1, 1
ffffffc0802083aa: e3 ea c6 fe  	bltu	a3, a2, 0xffffffc08020839e <compiler_builtins::mem::memcpy::hbd5e93c52dc2df3f+0xa6>
ffffffc0802083ae: a2 60	ld	ra, 8(sp)
ffffffc0802083b0: 02 64	ld	s0, 0(sp)
ffffffc0802083b2: 41 01	addi	sp, sp, 16
ffffffc0802083b4: 82 80	ret

ffffffc0802083b6 <memcpy>:
ffffffc0802083b6: 41 11	addi	sp, sp, -16
ffffffc0802083b8: 06 e4	sd	ra, 8(sp)
ffffffc0802083ba: 22 e0	sd	s0, 0(sp)
ffffffc0802083bc: 00 08	addi	s0, sp, 16
ffffffc0802083be: a2 60	ld	ra, 8(sp)
ffffffc0802083c0: 02 64	ld	s0, 0(sp)
ffffffc0802083c2: 41 01	addi	sp, sp, 16
ffffffc0802083c4: 17 03 00 00  	auipc	t1, 0
ffffffc0802083c8: 67 00 43 f3  	jr	-204(t1)

ffffffc0802083cc <compiler_builtins::mem::memmove::h4c4958e42e2de587>:
ffffffc0802083cc: 41 11	addi	sp, sp, -16
ffffffc0802083ce: 06 e4	sd	ra, 8(sp)
ffffffc0802083d0: 22 e0	sd	s0, 0(sp)
ffffffc0802083d2: 00 08	addi	s0, sp, 16
ffffffc0802083d4: b3 06 b5 40  	sub	a3, a0, a1
ffffffc0802083d8: 63 f7 c6 08  	bgeu	a3, a2, 0xffffffc080208466 <compiler_builtins::mem::memmove::h4c4958e42e2de587+0x9a>
ffffffc0802083dc: b3 06 c5 00  	add	a3, a0, a2
ffffffc0802083e0: 41 47	li	a4, 16
ffffffc0802083e2: 33 88 c5 00  	add	a6, a1, a2
ffffffc0802083e6: 63 6c e6 0e  	bltu	a2, a4, 0xffffffc0802084de <compiler_builtins::mem::memmove::h4c4958e42e2de587+0x112>
ffffffc0802083ea: 93 f2 76 00  	andi	t0, a3, 7
ffffffc0802083ee: b3 08 50 40  	neg	a7, t0
ffffffc0802083f2: 93 f3 86 ff  	andi	t2, a3, -8
ffffffc0802083f6: 63 8f 02 00  	beqz	t0, 0xffffffc080208414 <compiler_builtins::mem::memmove::h4c4958e42e2de587+0x48>
ffffffc0802083fa: b3 87 c5 00  	add	a5, a1, a2
ffffffc0802083fe: fd 17	addi	a5, a5, -1
ffffffc080208400: 03 c3 07 00  	lbu	t1, 0(a5)
ffffffc080208404: 13 87 f6 ff  	addi	a4, a3, -1
ffffffc080208408: a3 8f 66 fe  	sb	t1, -1(a3)
ffffffc08020840c: fd 17	addi	a5, a5, -1
ffffffc08020840e: ba 86	mv	a3, a4
ffffffc080208410: e3 e8 e3 fe  	bltu	t2, a4, 0xffffffc080208400 <compiler_builtins::mem::memmove::h4c4958e42e2de587+0x34>
ffffffc080208414: 46 98	add	a6, a6, a7
ffffffc080208416: b3 08 56 40  	sub	a7, a2, t0
ffffffc08020841a: 93 f2 88 ff  	andi	t0, a7, -8
ffffffc08020841e: 13 76 78 00  	andi	a2, a6, 7
ffffffc080208422: b3 86 53 40  	sub	a3, t2, t0
ffffffc080208426: 69 c2	beqz	a2, 0xffffffc0802084e8 <compiler_builtins::mem::memmove::h4c4958e42e2de587+0x11c>
ffffffc080208428: 63 5d 50 0c  	blez	t0, 0xffffffc080208502 <compiler_builtins::mem::memmove::h4c4958e42e2de587+0x136>
ffffffc08020842c: 13 16 38 00  	slli	a2, a6, 3
ffffffc080208430: 13 73 86 03  	andi	t1, a2, 56
ffffffc080208434: 13 77 88 ff  	andi	a4, a6, -8
ffffffc080208438: 0c 63	ld	a1, 0(a4)
ffffffc08020843a: 3b 06 c0 40  	negw	a2, a2
ffffffc08020843e: 13 7e 86 03  	andi	t3, a2, 56
ffffffc080208442: 13 06 87 ff  	addi	a2, a4, -8
ffffffc080208446: 18 62	ld	a4, 0(a2)
ffffffc080208448: b3 95 c5 01  	sll	a1, a1, t3
ffffffc08020844c: b3 57 67 00  	srl	a5, a4, t1
ffffffc080208450: dd 8d	or	a1, a1, a5
ffffffc080208452: 93 87 83 ff  	addi	a5, t2, -8
ffffffc080208456: 23 bc b3 fe  	sd	a1, -8(t2)
ffffffc08020845a: 61 16	addi	a2, a2, -8
ffffffc08020845c: be 83	mv	t2, a5
ffffffc08020845e: ba 85	mv	a1, a4
ffffffc080208460: e3 e3 f6 fe  	bltu	a3, a5, 0xffffffc080208446 <compiler_builtins::mem::memmove::h4c4958e42e2de587+0x7a>
ffffffc080208464: 79 a8	j	0xffffffc080208502 <compiler_builtins::mem::memmove::h4c4958e42e2de587+0x136>
ffffffc080208466: c1 46	li	a3, 16
ffffffc080208468: 63 6d d6 06  	bltu	a2, a3, 0xffffffc0802084e2 <compiler_builtins::mem::memmove::h4c4958e42e2de587+0x116>
ffffffc08020846c: bb 06 a0 40  	negw	a3, a0
ffffffc080208470: 13 f8 76 00  	andi	a6, a3, 7
ffffffc080208474: b3 03 05 01  	add	t2, a0, a6
ffffffc080208478: 63 0c 08 00  	beqz	a6, 0xffffffc080208490 <compiler_builtins::mem::memmove::h4c4958e42e2de587+0xc4>
ffffffc08020847c: aa 87	mv	a5, a0
ffffffc08020847e: ae 86	mv	a3, a1
ffffffc080208480: 03 c7 06 00  	lbu	a4, 0(a3)
ffffffc080208484: 23 80 e7 00  	sb	a4, 0(a5)
ffffffc080208488: 85 07	addi	a5, a5, 1
ffffffc08020848a: 85 06	addi	a3, a3, 1
ffffffc08020848c: e3 ea 77 fe  	bltu	a5, t2, 0xffffffc080208480 <compiler_builtins::mem::memmove::h4c4958e42e2de587+0xb4>
ffffffc080208490: b3 88 05 01  	add	a7, a1, a6
ffffffc080208494: 33 08 06 41  	sub	a6, a2, a6
ffffffc080208498: 93 72 88 ff  	andi	t0, a6, -8
ffffffc08020849c: 93 f5 78 00  	andi	a1, a7, 7
ffffffc0802084a0: b3 86 53 00  	add	a3, t2, t0
ffffffc0802084a4: d9 c1	beqz	a1, 0xffffffc08020852a <compiler_builtins::mem::memmove::h4c4958e42e2de587+0x15e>
ffffffc0802084a6: 63 5c 50 08  	blez	t0, 0xffffffc08020853e <compiler_builtins::mem::memmove::h4c4958e42e2de587+0x172>
ffffffc0802084aa: 93 95 38 00  	slli	a1, a7, 3
ffffffc0802084ae: 13 f3 85 03  	andi	t1, a1, 56
ffffffc0802084b2: 93 f7 88 ff  	andi	a5, a7, -8
ffffffc0802084b6: 90 63	ld	a2, 0(a5)
ffffffc0802084b8: bb 05 b0 40  	negw	a1, a1
ffffffc0802084bc: 13 fe 85 03  	andi	t3, a1, 56
ffffffc0802084c0: a1 07	addi	a5, a5, 8
ffffffc0802084c2: 98 63	ld	a4, 0(a5)
ffffffc0802084c4: 33 56 66 00  	srl	a2, a2, t1
ffffffc0802084c8: b3 15 c7 01  	sll	a1, a4, t3
ffffffc0802084cc: d1 8d	or	a1, a1, a2
ffffffc0802084ce: 23 b0 b3 00  	sd	a1, 0(t2)
ffffffc0802084d2: a1 03	addi	t2, t2, 8
ffffffc0802084d4: a1 07	addi	a5, a5, 8
ffffffc0802084d6: 3a 86	mv	a2, a4
ffffffc0802084d8: e3 e5 d3 fe  	bltu	t2, a3, 0xffffffc0802084c2 <compiler_builtins::mem::memmove::h4c4958e42e2de587+0xf6>
ffffffc0802084dc: 8d a0	j	0xffffffc08020853e <compiler_builtins::mem::memmove::h4c4958e42e2de587+0x172>
ffffffc0802084de: aa 85	mv	a1, a0
ffffffc0802084e0: 0d a8	j	0xffffffc080208512 <compiler_builtins::mem::memmove::h4c4958e42e2de587+0x146>
ffffffc0802084e2: aa 86	mv	a3, a0
ffffffc0802084e4: 35 e2	bnez	a2, 0xffffffc080208548 <compiler_builtins::mem::memmove::h4c4958e42e2de587+0x17c>
ffffffc0802084e6: 95 a8	j	0xffffffc08020855a <compiler_builtins::mem::memmove::h4c4958e42e2de587+0x18e>
ffffffc0802084e8: 63 5d 50 00  	blez	t0, 0xffffffc080208502 <compiler_builtins::mem::memmove::h4c4958e42e2de587+0x136>
ffffffc0802084ec: c6 95	add	a1, a1, a7
ffffffc0802084ee: e1 15	addi	a1, a1, -8
ffffffc0802084f0: 90 61	ld	a2, 0(a1)
ffffffc0802084f2: 13 87 83 ff  	addi	a4, t2, -8
ffffffc0802084f6: 23 bc c3 fe  	sd	a2, -8(t2)
ffffffc0802084fa: e1 15	addi	a1, a1, -8
ffffffc0802084fc: ba 83	mv	t2, a4
ffffffc0802084fe: e3 e9 e6 fe  	bltu	a3, a4, 0xffffffc0802084f0 <compiler_builtins::mem::memmove::h4c4958e42e2de587+0x124>
ffffffc080208502: 93 f5 78 00  	andi	a1, a7, 7
ffffffc080208506: b1 c9	beqz	a1, 0xffffffc08020855a <compiler_builtins::mem::memmove::h4c4958e42e2de587+0x18e>
ffffffc080208508: 33 06 50 40  	neg	a2, t0
ffffffc08020850c: 32 98	add	a6, a6, a2
ffffffc08020850e: b3 85 b6 40  	sub	a1, a3, a1
ffffffc080208512: 7d 18	addi	a6, a6, -1
ffffffc080208514: 03 46 08 00  	lbu	a2, 0(a6)
ffffffc080208518: 13 87 f6 ff  	addi	a4, a3, -1
ffffffc08020851c: a3 8f c6 fe  	sb	a2, -1(a3)
ffffffc080208520: 7d 18	addi	a6, a6, -1
ffffffc080208522: ba 86	mv	a3, a4
ffffffc080208524: e3 e8 e5 fe  	bltu	a1, a4, 0xffffffc080208514 <compiler_builtins::mem::memmove::h4c4958e42e2de587+0x148>
ffffffc080208528: 0d a8	j	0xffffffc08020855a <compiler_builtins::mem::memmove::h4c4958e42e2de587+0x18e>
ffffffc08020852a: 63 5a 50 00  	blez	t0, 0xffffffc08020853e <compiler_builtins::mem::memmove::h4c4958e42e2de587+0x172>
ffffffc08020852e: c6 85	mv	a1, a7
ffffffc080208530: 90 61	ld	a2, 0(a1)
ffffffc080208532: 23 b0 c3 00  	sd	a2, 0(t2)
ffffffc080208536: a1 03	addi	t2, t2, 8
ffffffc080208538: a1 05	addi	a1, a1, 8
ffffffc08020853a: e3 eb d3 fe  	bltu	t2, a3, 0xffffffc080208530 <compiler_builtins::mem::memmove::h4c4958e42e2de587+0x164>
ffffffc08020853e: b3 85 58 00  	add	a1, a7, t0
ffffffc080208542: 13 76 78 00  	andi	a2, a6, 7
ffffffc080208546: 11 ca	beqz	a2, 0xffffffc08020855a <compiler_builtins::mem::memmove::h4c4958e42e2de587+0x18e>
ffffffc080208548: 36 96	add	a2, a2, a3
ffffffc08020854a: 03 c7 05 00  	lbu	a4, 0(a1)
ffffffc08020854e: 23 80 e6 00  	sb	a4, 0(a3)
ffffffc080208552: 85 06	addi	a3, a3, 1
ffffffc080208554: 85 05	addi	a1, a1, 1
ffffffc080208556: e3 ea c6 fe  	bltu	a3, a2, 0xffffffc08020854a <compiler_builtins::mem::memmove::h4c4958e42e2de587+0x17e>
ffffffc08020855a: a2 60	ld	ra, 8(sp)
ffffffc08020855c: 02 64	ld	s0, 0(sp)
ffffffc08020855e: 41 01	addi	sp, sp, 16
ffffffc080208560: 82 80	ret

ffffffc080208562 <memmove>:
ffffffc080208562: 41 11	addi	sp, sp, -16
ffffffc080208564: 06 e4	sd	ra, 8(sp)
ffffffc080208566: 22 e0	sd	s0, 0(sp)
ffffffc080208568: 00 08	addi	s0, sp, 16
ffffffc08020856a: a2 60	ld	ra, 8(sp)
ffffffc08020856c: 02 64	ld	s0, 0(sp)
ffffffc08020856e: 41 01	addi	sp, sp, 16
ffffffc080208570: 17 03 00 00  	auipc	t1, 0
ffffffc080208574: 67 00 c3 e5  	jr	-420(t1)

ffffffc080208578 <compiler_builtins::mem::memset::he522703117e0004c>:
ffffffc080208578: 41 11	addi	sp, sp, -16
ffffffc08020857a: 06 e4	sd	ra, 8(sp)
ffffffc08020857c: 22 e0	sd	s0, 0(sp)
ffffffc08020857e: 00 08	addi	s0, sp, 16
ffffffc080208580: c1 46	li	a3, 16
ffffffc080208582: 63 69 d6 04  	bltu	a2, a3, 0xffffffc0802085d4 <compiler_builtins::mem::memset::he522703117e0004c+0x5c>
ffffffc080208586: bb 06 a0 40  	negw	a3, a0
ffffffc08020858a: 9d 8a	andi	a3, a3, 7
ffffffc08020858c: 33 07 d5 00  	add	a4, a0, a3
ffffffc080208590: 99 c6	beqz	a3, 0xffffffc08020859e <compiler_builtins::mem::memset::he522703117e0004c+0x26>
ffffffc080208592: aa 87	mv	a5, a0
ffffffc080208594: 23 80 b7 00  	sb	a1, 0(a5)
ffffffc080208598: 85 07	addi	a5, a5, 1
ffffffc08020859a: e3 ed e7 fe  	bltu	a5, a4, 0xffffffc080208594 <compiler_builtins::mem::memset::he522703117e0004c+0x1c>
ffffffc08020859e: b3 08 d6 40  	sub	a7, a2, a3
ffffffc0802085a2: 93 f7 88 ff  	andi	a5, a7, -8
ffffffc0802085a6: b3 06 f7 00  	add	a3, a4, a5
ffffffc0802085aa: 63 51 f0 02  	blez	a5, 0xffffffc0802085cc <compiler_builtins::mem::memset::he522703117e0004c+0x54>
ffffffc0802085ae: 13 f8 f5 0f  	andi	a6, a1, 255
ffffffc0802085b2: b7 07 01 01  	lui	a5, 4112
ffffffc0802085b6: 1b 86 17 10  	addiw	a2, a5, 257
ffffffc0802085ba: 93 17 06 02  	slli	a5, a2, 32
ffffffc0802085be: 3e 96	add	a2, a2, a5
ffffffc0802085c0: b3 07 c8 02  	mul	a5, a6, a2
ffffffc0802085c4: 1c e3	sd	a5, 0(a4)
ffffffc0802085c6: 21 07	addi	a4, a4, 8
ffffffc0802085c8: e3 6e d7 fe  	bltu	a4, a3, 0xffffffc0802085c4 <compiler_builtins::mem::memset::he522703117e0004c+0x4c>
ffffffc0802085cc: 13 f6 78 00  	andi	a2, a7, 7
ffffffc0802085d0: 01 e6	bnez	a2, 0xffffffc0802085d8 <compiler_builtins::mem::memset::he522703117e0004c+0x60>
ffffffc0802085d2: 09 a8	j	0xffffffc0802085e4 <compiler_builtins::mem::memset::he522703117e0004c+0x6c>
ffffffc0802085d4: aa 86	mv	a3, a0
ffffffc0802085d6: 19 c6	beqz	a2, 0xffffffc0802085e4 <compiler_builtins::mem::memset::he522703117e0004c+0x6c>
ffffffc0802085d8: 36 96	add	a2, a2, a3
ffffffc0802085da: 23 80 b6 00  	sb	a1, 0(a3)
ffffffc0802085de: 85 06	addi	a3, a3, 1
ffffffc0802085e0: e3 ed c6 fe  	bltu	a3, a2, 0xffffffc0802085da <compiler_builtins::mem::memset::he522703117e0004c+0x62>
ffffffc0802085e4: a2 60	ld	ra, 8(sp)
ffffffc0802085e6: 02 64	ld	s0, 0(sp)
ffffffc0802085e8: 41 01	addi	sp, sp, 16
ffffffc0802085ea: 82 80	ret

ffffffc0802085ec <memset>:
ffffffc0802085ec: 41 11	addi	sp, sp, -16
ffffffc0802085ee: 06 e4	sd	ra, 8(sp)
ffffffc0802085f0: 22 e0	sd	s0, 0(sp)
ffffffc0802085f2: 00 08	addi	s0, sp, 16
ffffffc0802085f4: a2 60	ld	ra, 8(sp)
ffffffc0802085f6: 02 64	ld	s0, 0(sp)
ffffffc0802085f8: 41 01	addi	sp, sp, 16
ffffffc0802085fa: 17 03 00 00  	auipc	t1, 0
ffffffc0802085fe: 67 00 e3 f7  	jr	-130(t1)

Disassembly of section .plt:

ffffffc080208610 <.plt>:
ffffffc080208610: 97 53 00 00  	auipc	t2, 5
ffffffc080208614: 33 03 c3 41  	sub	t1, t1, t3
ffffffc080208618: 03 be 83 bc  	ld	t3, -1080(t2)
ffffffc08020861c: 13 03 43 fd  	addi	t1, t1, -44
ffffffc080208620: 93 82 83 bc  	addi	t0, t2, -1080
ffffffc080208624: 13 53 13 00  	srli	t1, t1, 1
ffffffc080208628: 83 b2 82 00  	ld	t0, 8(t0)
ffffffc08020862c: 67 00 0e 00  	jr	t3
ffffffc080208630: 17 5e 00 00  	auipc	t3, 5
ffffffc080208634: 03 3e 8e bb  	ld	t3, -1096(t3)
ffffffc080208638: 67 03 0e 00  	jalr	t1, t3
ffffffc08020863c: 13 00 00 00  	nop
ffffffc080208640: 17 5e 00 00  	auipc	t3, 5
ffffffc080208644: 03 3e 0e bb  	ld	t3, -1104(t3)
ffffffc080208648: 67 03 0e 00  	jalr	t1, t3
ffffffc08020864c: 13 00 00 00  	nop
ffffffc080208650: 17 5e 00 00  	auipc	t3, 5
ffffffc080208654: 03 3e 8e ba  	ld	t3, -1112(t3)
ffffffc080208658: 67 03 0e 00  	jalr	t1, t3
ffffffc08020865c: 13 00 00 00  	nop
ffffffc080208660: 17 5e 00 00  	auipc	t3, 5
ffffffc080208664: 03 3e 0e ba  	ld	t3, -1120(t3)
ffffffc080208668: 67 03 0e 00  	jalr	t1, t3
ffffffc08020866c: 13 00 00 00  	nop
ffffffc080208670: 17 5e 00 00  	auipc	t3, 5
ffffffc080208674: 03 3e 8e b9  	ld	t3, -1128(t3)
ffffffc080208678: 67 03 0e 00  	jalr	t1, t3
ffffffc08020867c: 13 00 00 00  	nop
ffffffc080208680: 17 5e 00 00  	auipc	t3, 5
ffffffc080208684: 03 3e 0e b9  	ld	t3, -1136(t3)
ffffffc080208688: 67 03 0e 00  	jalr	t1, t3
ffffffc08020868c: 13 00 00 00  	nop
ffffffc080208690: 17 5e 00 00  	auipc	t3, 5
ffffffc080208694: 03 3e 8e b8  	ld	t3, -1144(t3)
ffffffc080208698: 67 03 0e 00  	jalr	t1, t3
ffffffc08020869c: 13 00 00 00  	nop
ffffffc0802086a0: 17 5e 00 00  	auipc	t3, 5
ffffffc0802086a4: 03 3e 0e b8  	ld	t3, -1152(t3)
ffffffc0802086a8: 67 03 0e 00  	jalr	t1, t3
ffffffc0802086ac: 13 00 00 00  	nop
ffffffc0802086b0: 17 5e 00 00  	auipc	t3, 5
ffffffc0802086b4: 03 3e 8e b7  	ld	t3, -1160(t3)
ffffffc0802086b8: 67 03 0e 00  	jalr	t1, t3
ffffffc0802086bc: 13 00 00 00  	nop
ffffffc0802086c0: 17 5e 00 00  	auipc	t3, 5
ffffffc0802086c4: 03 3e 0e b7  	ld	t3, -1168(t3)
ffffffc0802086c8: 67 03 0e 00  	jalr	t1, t3
ffffffc0802086cc: 13 00 00 00  	nop
ffffffc0802086d0: 17 5e 00 00  	auipc	t3, 5
ffffffc0802086d4: 03 3e 8e b6  	ld	t3, -1176(t3)
ffffffc0802086d8: 67 03 0e 00  	jalr	t1, t3
ffffffc0802086dc: 13 00 00 00  	nop
ffffffc0802086e0: 17 5e 00 00  	auipc	t3, 5
ffffffc0802086e4: 03 3e 0e b6  	ld	t3, -1184(t3)
ffffffc0802086e8: 67 03 0e 00  	jalr	t1, t3
ffffffc0802086ec: 13 00 00 00  	nop
ffffffc0802086f0: 17 5e 00 00  	auipc	t3, 5
ffffffc0802086f4: 03 3e 8e b5  	ld	t3, -1192(t3)
ffffffc0802086f8: 67 03 0e 00  	jalr	t1, t3
ffffffc0802086fc: 13 00 00 00  	nop
ffffffc080208700: 17 5e 00 00  	auipc	t3, 5
ffffffc080208704: 03 3e 0e b5  	ld	t3, -1200(t3)
ffffffc080208708: 67 03 0e 00  	jalr	t1, t3
ffffffc08020870c: 13 00 00 00  	nop
ffffffc080208710: 17 5e 00 00  	auipc	t3, 5
ffffffc080208714: 03 3e 8e b4  	ld	t3, -1208(t3)
ffffffc080208718: 67 03 0e 00  	jalr	t1, t3
ffffffc08020871c: 13 00 00 00  	nop
ffffffc080208720: 17 5e 00 00  	auipc	t3, 5
ffffffc080208724: 03 3e 0e b4  	ld	t3, -1216(t3)
ffffffc080208728: 67 03 0e 00  	jalr	t1, t3
ffffffc08020872c: 13 00 00 00  	nop
ffffffc080208730: 17 5e 00 00  	auipc	t3, 5
ffffffc080208734: 03 3e 8e b3  	ld	t3, -1224(t3)
ffffffc080208738: 67 03 0e 00  	jalr	t1, t3
ffffffc08020873c: 13 00 00 00  	nop
ffffffc080208740: 17 5e 00 00  	auipc	t3, 5
ffffffc080208744: 03 3e 0e b3  	ld	t3, -1232(t3)
ffffffc080208748: 67 03 0e 00  	jalr	t1, t3
ffffffc08020874c: 13 00 00 00  	nop
ffffffc080208750: 17 5e 00 00  	auipc	t3, 5
ffffffc080208754: 03 3e 8e b2  	ld	t3, -1240(t3)
ffffffc080208758: 67 03 0e 00  	jalr	t1, t3
ffffffc08020875c: 13 00 00 00  	nop
ffffffc080208760: 17 5e 00 00  	auipc	t3, 5
ffffffc080208764: 03 3e 0e b2  	ld	t3, -1248(t3)
ffffffc080208768: 67 03 0e 00  	jalr	t1, t3
ffffffc08020876c: 13 00 00 00  	nop
