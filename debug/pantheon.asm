
/home/kawaii/WorkSpace/Pantheon/kernel-qemu:	file format elf64-littleriscv

Disassembly of section .text:

ffffffc080200000 <stext>:
ffffffc080200000: 93 12 05 01  	slli	t0, a0, 16

ffffffc080200004 <.Lpcrel_hi0>:
ffffffc080200004: 17 71 00 00  	auipc	sp, 7
ffffffc080200008: 13 01 c1 ff  	addi	sp, sp, -4
ffffffc08020000c: 16 91	add	sp, sp, t0

ffffffc08020000e <.Lpcrel_hi1>:
ffffffc08020000e: 97 52 00 00  	auipc	t0, 5
ffffffc080200012: 93 82 22 ff  	addi	t0, t0, -14
ffffffc080200016: 93 d2 c2 00  	srli	t0, t0, 12
ffffffc08020001a: 7d 53	li	t1, -1
ffffffc08020001c: 7e 13	slli	t1, t1, 63
ffffffc08020001e: b3 e2 62 00  	or	t0, t0, t1
ffffffc080200022: 73 90 02 18  	csrw	satp, t0
ffffffc080200026: 73 00 00 12  	sfence.vma
ffffffc08020002a: 97 10 00 00  	auipc	ra, 1
ffffffc08020002e: e7 80 60 fd  	jalr	-42(ra)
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
ffffffc080201034: 00 02	addi	s0, sp, 256

ffffffc080201036 <.LBB1_53>:
ffffffc080201036: 17 55 00 00  	auipc	a0, 5
ffffffc08020103a: 13 05 25 07  	addi	a0, a0, 114
ffffffc08020103e: 93 75 35 00  	andi	a1, a0, 3
ffffffc080201042: 9b 95 35 00  	slliw	a1, a1, 3
ffffffc080201046: 13 06 f0 0f  	li	a2, 255
ffffffc08020104a: 3b 16 b6 00  	sllw	a2, a2, a1
ffffffc08020104e: 85 46	li	a3, 1
ffffffc080201050: bb 95 b6 00  	sllw	a1, a3, a1
ffffffc080201054: 93 96 05 02  	slli	a3, a1, 32
ffffffc080201058: 81 92	srli	a3, a3, 32
ffffffc08020105a: 71 99	andi	a0, a0, -4
ffffffc08020105c: 2f 27 05 16  	lr.w.aqrl	a4, (a0)
ffffffc080201060: b3 77 c7 00  	and	a5, a4, a2
ffffffc080201064: 63 99 d7 00  	bne	a5, a3, 0xffffffc080201076 <.LBB1_53+0x40>
ffffffc080201068: b3 47 07 00  	xor	a5, a4, zero
ffffffc08020106c: f1 8f	and	a5, a5, a2
ffffffc08020106e: b9 8f	xor	a5, a5, a4
ffffffc080201070: af 27 f5 1e  	sc.w.aqrl	a5, a5, (a0)
ffffffc080201074: e5 f7	bnez	a5, 0xffffffc08020105c <.LBB1_53+0x26>
ffffffc080201076: 33 75 c7 00  	and	a0, a4, a2
ffffffc08020107a: 01 25	sext.w	a0, a0
ffffffc08020107c: 63 9a a5 50  	bne	a1, a0, 0xffffffc080201590 <.LBB1_91+0x26>

ffffffc080201080 <.LBB1_54>:
ffffffc080201080: 17 65 02 00  	auipc	a0, 38
ffffffc080201084: 13 05 05 f8  	addi	a0, a0, -128

ffffffc080201088 <.LBB1_55>:
ffffffc080201088: 97 75 02 02  	auipc	a1, 8231
ffffffc08020108c: 93 85 85 f7  	addi	a1, a1, -136
ffffffc080201090: 89 8d	sub	a1, a1, a0
ffffffc080201092: 81 c9	beqz	a1, 0xffffffc0802010a2 <.LBB1_56>
ffffffc080201094: 13 06 15 00  	addi	a2, a0, 1
ffffffc080201098: fd 15	addi	a1, a1, -1
ffffffc08020109a: 23 00 05 00  	sb	zero, 0(a0)
ffffffc08020109e: 32 85	mv	a0, a2
ffffffc0802010a0: f5 f9	bnez	a1, 0xffffffc080201094 <.LBB1_55+0xc>

ffffffc0802010a2 <.LBB1_56>:
ffffffc0802010a2: 17 6a 02 02  	auipc	s4, 8230
ffffffc0802010a6: 13 0a ea 07  	addi	s4, s4, 126
ffffffc0802010aa: 05 45	li	a0, 1
ffffffc0802010ac: af 35 0a 16  	lr.d.aqrl	a1, (s4)
ffffffc0802010b0: 81 e5	bnez	a1, 0xffffffc0802010b8 <.LBB1_56+0x16>
ffffffc0802010b2: 2f 36 aa 1e  	sc.d.aqrl	a2, a0, (s4)
ffffffc0802010b6: 7d fa	bnez	a2, 0xffffffc0802010ac <.LBB1_56+0xa>
ffffffc0802010b8: 63 98 05 50  	bnez	a1, 0xffffffc0802015c8 <.LBB1_94+0xa>

ffffffc0802010bc <.LBB1_57>:
ffffffc0802010bc: 17 59 00 00  	auipc	s2, 5
ffffffc0802010c0: 13 09 49 ff  	addi	s2, s2, -12

ffffffc0802010c4 <.LBB1_58>:
ffffffc0802010c4: 17 45 00 00  	auipc	a0, 4
ffffffc0802010c8: 13 05 c5 94  	addi	a0, a0, -1716
ffffffc0802010cc: 23 30 a9 00  	sd	a0, 0(s2)
ffffffc0802010d0: 0f 00 10 03  	fence	rw, w
ffffffc0802010d4: 09 45	li	a0, 2
ffffffc0802010d6: 23 30 aa 00  	sd	a0, 0(s4)

ffffffc0802010da <.LBB1_59>:
ffffffc0802010da: 97 69 02 02  	auipc	s3, 8230
ffffffc0802010de: 93 89 e9 04  	addi	s3, s3, 78
ffffffc0802010e2: 8d 45	li	a1, 3
ffffffc0802010e4: 23 b0 b9 00  	sd	a1, 0(s3)
ffffffc0802010e8: 73 30 05 10  	csrc	sstatus, a0
ffffffc0802010ec: f3 25 00 10  	csrr	a1, sstatus
ffffffc0802010f0: 89 89	andi	a1, a1, 2
ffffffc0802010f2: 99 c1	beqz	a1, 0xffffffc0802010f8 <.LBB1_60>
ffffffc0802010f4: 73 20 05 10  	csrs	sstatus, a0

ffffffc0802010f8 <.LBB1_60>:
ffffffc0802010f8: 97 65 02 02  	auipc	a1, 8230
ffffffc0802010fc: 93 85 85 f0  	addi	a1, a1, -248
ffffffc080201100: 13 f5 c5 ff  	andi	a0, a1, -4
ffffffc080201104: 13 06 f0 0f  	li	a2, 255
ffffffc080201108: 85 46	li	a3, 1
ffffffc08020110a: 2f 27 05 14  	lr.w.aq	a4, (a0)
ffffffc08020110e: b3 77 c7 00  	and	a5, a4, a2
ffffffc080201112: 81 eb	bnez	a5, 0xffffffc080201122 <.LBB1_60+0x2a>
ffffffc080201114: b3 47 d7 00  	xor	a5, a4, a3
ffffffc080201118: f1 8f	and	a5, a5, a2
ffffffc08020111a: b9 8f	xor	a5, a5, a4
ffffffc08020111c: af 27 f5 18  	sc.w	a5, a5, (a0)
ffffffc080201120: ed f7	bnez	a5, 0xffffffc08020110a <.LBB1_60+0x12>
ffffffc080201122: 13 77 f7 0f  	andi	a4, a4, 255
ffffffc080201126: 01 e7	bnez	a4, 0xffffffc08020112e <.LBB1_60+0x36>
ffffffc080201128: 39 a0	j	0xffffffc080201136 <.LBB1_61>
ffffffc08020112a: 0f 00 00 01  	fence	w, 0
ffffffc08020112e: 03 87 05 00  	lb	a4, 0(a1)
ffffffc080201132: 65 ff	bnez	a4, 0xffffffc08020112a <.LBB1_60+0x32>
ffffffc080201134: d9 bf	j	0xffffffc08020110a <.LBB1_60+0x12>

ffffffc080201136 <.LBB1_61>:
ffffffc080201136: 17 65 02 00  	auipc	a0, 38
ffffffc08020113a: 13 05 a5 ec  	addi	a0, a0, -310
ffffffc08020113e: 37 06 00 02  	lui	a2, 8192
ffffffc080201142: 2a 96	add	a2, a2, a0
ffffffc080201144: 93 76 86 ff  	andi	a3, a2, -8
ffffffc080201148: 13 06 75 00  	addi	a2, a0, 7
ffffffc08020114c: 61 9a	andi	a2, a2, -8
ffffffc08020114e: 63 e5 c6 4c  	bltu	a3, a2, 0xffffffc080201618 <.LBB1_98>
ffffffc080201152: 13 07 86 00  	addi	a4, a2, 8
ffffffc080201156: 63 f4 e6 00  	bgeu	a3, a4, 0xffffffc08020115e <.LBB1_61+0x28>
ffffffc08020115a: 81 46	li	a3, 0
ffffffc08020115c: 11 a2	j	0xffffffc080201260 <.LBB1_65+0xd4>
ffffffc08020115e: 81 46	li	a3, 0
ffffffc080201160: 37 07 00 02  	lui	a4, 8192
ffffffc080201164: 3a 95	add	a0, a0, a4
ffffffc080201166: 93 7e 85 ff  	andi	t4, a0, -8

ffffffc08020116a <.LBB1_62>:
ffffffc08020116a: 17 55 00 00  	auipc	a0, 5
ffffffc08020116e: 13 05 65 ee  	addi	a0, a0, -282
ffffffc080201172: 03 38 05 00  	ld	a6, 0(a0)

ffffffc080201176 <.LBB1_63>:
ffffffc080201176: 17 55 00 00  	auipc	a0, 5
ffffffc08020117a: 13 05 25 ee  	addi	a0, a0, -286
ffffffc08020117e: 04 61	ld	s1, 0(a0)

ffffffc080201180 <.LBB1_64>:
ffffffc080201180: 17 55 00 00  	auipc	a0, 5
ffffffc080201184: 13 05 05 ee  	addi	a0, a0, -288
ffffffc080201188: 83 38 05 00  	ld	a7, 0(a0)

ffffffc08020118c <.LBB1_65>:
ffffffc08020118c: 17 55 00 00  	auipc	a0, 5
ffffffc080201190: 13 05 c5 ed  	addi	a0, a0, -292
ffffffc080201194: 03 3e 05 00  	ld	t3, 0(a0)
ffffffc080201198: 93 02 f0 03  	li	t0, 63
ffffffc08020119c: 05 43	li	t1, 1
ffffffc08020119e: fd 43	li	t2, 31
ffffffc0802011a0: 33 85 ce 40  	sub	a0, t4, a2
ffffffc0802011a4: 21 c9	beqz	a0, 0xffffffc0802011f4 <.LBB1_65+0x68>
ffffffc0802011a6: 93 57 15 00  	srli	a5, a0, 1
ffffffc0802011aa: 5d 8d	or	a0, a0, a5
ffffffc0802011ac: 93 57 25 00  	srli	a5, a0, 2
ffffffc0802011b0: 5d 8d	or	a0, a0, a5
ffffffc0802011b2: 93 57 45 00  	srli	a5, a0, 4
ffffffc0802011b6: 5d 8d	or	a0, a0, a5
ffffffc0802011b8: 93 57 85 00  	srli	a5, a0, 8
ffffffc0802011bc: 5d 8d	or	a0, a0, a5
ffffffc0802011be: 93 57 05 01  	srli	a5, a0, 16
ffffffc0802011c2: 5d 8d	or	a0, a0, a5
ffffffc0802011c4: 93 57 05 02  	srli	a5, a0, 32
ffffffc0802011c8: 5d 8d	or	a0, a0, a5
ffffffc0802011ca: 13 45 f5 ff  	not	a0, a0
ffffffc0802011ce: 93 57 15 00  	srli	a5, a0, 1
ffffffc0802011d2: b3 f7 07 01  	and	a5, a5, a6
ffffffc0802011d6: 1d 8d	sub	a0, a0, a5
ffffffc0802011d8: b3 77 95 00  	and	a5, a0, s1
ffffffc0802011dc: 09 81	srli	a0, a0, 2
ffffffc0802011de: 65 8d	and	a0, a0, s1
ffffffc0802011e0: 3e 95	add	a0, a0, a5
ffffffc0802011e2: 93 57 45 00  	srli	a5, a0, 4
ffffffc0802011e6: 3e 95	add	a0, a0, a5
ffffffc0802011e8: 33 75 15 01  	and	a0, a0, a7
ffffffc0802011ec: 33 05 c5 03  	mul	a0, a0, t3
ffffffc0802011f0: 61 91	srli	a0, a0, 56
ffffffc0802011f2: 19 a0	j	0xffffffc0802011f8 <.LBB1_65+0x6c>
ffffffc0802011f4: 13 05 00 04  	li	a0, 64
ffffffc0802011f8: b3 07 c0 40  	neg	a5, a2
ffffffc0802011fc: f1 8f	and	a5, a5, a2
ffffffc0802011fe: 33 85 a2 40  	sub	a0, t0, a0
ffffffc080201202: 33 15 a3 00  	sll	a0, t1, a0
ffffffc080201206: 63 e3 a7 00  	bltu	a5, a0, 0xffffffc08020120c <.LBB1_65+0x80>
ffffffc08020120a: aa 87	mv	a5, a0
ffffffc08020120c: 9d cb	beqz	a5, 0xffffffc080201242 <.LBB1_65+0xb6>
ffffffc08020120e: 13 85 f7 ff  	addi	a0, a5, -1
ffffffc080201212: 13 c7 f7 ff  	not	a4, a5
ffffffc080201216: 79 8d	and	a0, a0, a4
ffffffc080201218: 13 57 15 00  	srli	a4, a0, 1
ffffffc08020121c: 33 77 07 01  	and	a4, a4, a6
ffffffc080201220: 19 8d	sub	a0, a0, a4
ffffffc080201222: 33 77 95 00  	and	a4, a0, s1
ffffffc080201226: 09 81	srli	a0, a0, 2
ffffffc080201228: 65 8d	and	a0, a0, s1
ffffffc08020122a: 3a 95	add	a0, a0, a4
ffffffc08020122c: 13 57 45 00  	srli	a4, a0, 4
ffffffc080201230: 3a 95	add	a0, a0, a4
ffffffc080201232: 33 75 15 01  	and	a0, a0, a7
ffffffc080201236: 33 05 c5 03  	mul	a0, a0, t3
ffffffc08020123a: 61 91	srli	a0, a0, 56
ffffffc08020123c: 63 f7 a3 00  	bgeu	t2, a0, 0xffffffc08020124a <.LBB1_65+0xbe>
ffffffc080201240: 95 a6	j	0xffffffc0802015a4 <.LBB1_91+0x3a>
ffffffc080201242: 13 05 00 04  	li	a0, 64
ffffffc080201246: 63 ef a3 34  	bltu	t2, a0, 0xffffffc0802015a4 <.LBB1_91+0x3a>
ffffffc08020124a: 0e 05	slli	a0, a0, 3
ffffffc08020124c: 2e 95	add	a0, a0, a1
ffffffc08020124e: 18 65	ld	a4, 8(a0)
ffffffc080201250: 18 e2	sd	a4, 0(a2)
ffffffc080201252: 10 e5	sd	a2, 8(a0)
ffffffc080201254: 3e 96	add	a2, a2, a5
ffffffc080201256: 13 05 86 00  	addi	a0, a2, 8
ffffffc08020125a: be 96	add	a3, a3, a5
ffffffc08020125c: e3 f2 ae f4  	bgeu	t4, a0, 0xffffffc0802011a0 <.LBB1_65+0x14>
ffffffc080201260: 03 b5 85 11  	ld	a0, 280(a1)
ffffffc080201264: 36 95	add	a0, a0, a3
ffffffc080201266: 23 bc a5 10  	sd	a0, 280(a1)
ffffffc08020126a: 0f 00 10 03  	fence	rw, w
ffffffc08020126e: 23 80 05 00  	sb	zero, 0(a1)
ffffffc080201272: 09 45	li	a0, 2
ffffffc080201274: 73 30 05 10  	csrc	sstatus, a0
ffffffc080201278: f3 25 00 10  	csrr	a1, sstatus
ffffffc08020127c: 89 89	andi	a1, a1, 2
ffffffc08020127e: 99 c1	beqz	a1, 0xffffffc080201284 <.LBB1_66>
ffffffc080201280: 73 20 05 10  	csrs	sstatus, a0

ffffffc080201284 <.LBB1_66>:
ffffffc080201284: 17 55 00 00  	auipc	a0, 5
ffffffc080201288: 13 05 c5 d7  	addi	a0, a0, -644
ffffffc08020128c: 93 75 c5 ff  	andi	a1, a0, -4
ffffffc080201290: 13 06 f0 0f  	li	a2, 255
ffffffc080201294: 85 46	li	a3, 1
ffffffc080201296: 2f a7 05 14  	lr.w.aq	a4, (a1)
ffffffc08020129a: b3 77 c7 00  	and	a5, a4, a2
ffffffc08020129e: 81 eb	bnez	a5, 0xffffffc0802012ae <.LBB1_66+0x2a>
ffffffc0802012a0: b3 47 d7 00  	xor	a5, a4, a3
ffffffc0802012a4: f1 8f	and	a5, a5, a2
ffffffc0802012a6: b9 8f	xor	a5, a5, a4
ffffffc0802012a8: af a7 f5 18  	sc.w	a5, a5, (a1)
ffffffc0802012ac: ed f7	bnez	a5, 0xffffffc080201296 <.LBB1_66+0x12>
ffffffc0802012ae: 13 77 f7 0f  	andi	a4, a4, 255
ffffffc0802012b2: 11 cb	beqz	a4, 0xffffffc0802012c6 <.LBB1_67>
ffffffc0802012b4: 03 07 05 00  	lb	a4, 0(a0)
ffffffc0802012b8: 79 df	beqz	a4, 0xffffffc080201296 <.LBB1_66+0x12>
ffffffc0802012ba: 0f 00 00 01  	fence	w, 0
ffffffc0802012be: 03 07 05 00  	lb	a4, 0(a0)
ffffffc0802012c2: 65 ff	bnez	a4, 0xffffffc0802012ba <.LBB1_66+0x36>
ffffffc0802012c4: c9 bf	j	0xffffffc080201296 <.LBB1_66+0x12>

ffffffc0802012c6 <.LBB1_67>:
ffffffc0802012c6: 97 75 02 02  	auipc	a1, 8231
ffffffc0802012ca: 93 85 a5 d3  	addi	a1, a1, -710
ffffffc0802012ce: 37 16 00 c0  	lui	a2, 786433
ffffffc0802012d2: 6a 06	slli	a2, a2, 26
ffffffc0802012d4: 2e 96	add	a2, a2, a1
ffffffc0802012d6: 65 92	srli	a2, a2, 57
ffffffc0802012d8: 93 06 e0 07  	li	a3, 126
ffffffc0802012dc: 63 fc c6 34  	bgeu	a3, a2, 0xffffffc080201634 <.LBB1_100>
ffffffc0802012e0: 37 06 00 04  	lui	a2, 16384
ffffffc0802012e4: 05 26	addiw	a2, a2, 1
ffffffc0802012e6: 32 06	slli	a2, a2, 12
ffffffc0802012e8: 7d 16	addi	a2, a2, -1
ffffffc0802012ea: 2e 96	add	a2, a2, a1
ffffffc0802012ec: 31 82	srli	a2, a2, 12
ffffffc0802012ee: 10 ed	sd	a2, 24(a0)
ffffffc0802012f0: b7 86 08 00  	lui	a3, 136
ffffffc0802012f4: 14 e9	sd	a3, 16(a0)
ffffffc0802012f6: 10 e5	sd	a2, 8(a0)
ffffffc0802012f8: 0f 00 10 03  	fence	rw, w
ffffffc0802012fc: 23 00 05 00  	sb	zero, 0(a0)
ffffffc080201300: 03 b5 09 00  	ld	a0, 0(s3)
ffffffc080201304: 0d 46	li	a2, 3
ffffffc080201306: 63 6a c5 0c  	bltu	a0, a2, 0xffffffc0802013da <.LBB1_77>
ffffffc08020130a: 23 38 b4 f2  	sd	a1, -208(s0)
ffffffc08020130e: 13 05 04 f3  	addi	a0, s0, -208
ffffffc080201312: 23 38 a4 f0  	sd	a0, -240(s0)

ffffffc080201316 <.LBB1_68>:
ffffffc080201316: 17 05 00 00  	auipc	a0, 0
ffffffc08020131a: 13 05 c5 33  	addi	a0, a0, 828
ffffffc08020131e: 23 3c a4 f0  	sd	a0, -232(s0)

ffffffc080201322 <.LBB1_69>:
ffffffc080201322: 97 35 00 00  	auipc	a1, 3
ffffffc080201326: 93 85 65 ee  	addi	a1, a1, -282
ffffffc08020132a: 23 30 b4 f2  	sd	a1, -224(s0)
ffffffc08020132e: 23 34 a4 f2  	sd	a0, -216(s0)
ffffffc080201332: 03 35 0a 00  	ld	a0, 0(s4)
ffffffc080201336: 09 46	li	a2, 2
ffffffc080201338: 0f 00 30 02  	fence	r, rw
ffffffc08020133c: 63 0b c5 00  	beq	a0, a2, 0xffffffc080201352 <.LBB1_71+0xa>

ffffffc080201340 <.LBB1_70>:
ffffffc080201340: 97 45 00 00  	auipc	a1, 4
ffffffc080201344: 93 85 85 8c  	addi	a1, a1, -1848

ffffffc080201348 <.LBB1_71>:
ffffffc080201348: 17 45 00 00  	auipc	a0, 4
ffffffc08020134c: 13 05 05 97  	addi	a0, a0, -1680
ffffffc080201350: 39 a0	j	0xffffffc08020135e <.LBB1_72+0x8>
ffffffc080201352: 83 35 09 00  	ld	a1, 0(s2)

ffffffc080201356 <.LBB1_72>:
ffffffc080201356: 17 45 00 00  	auipc	a0, 4
ffffffc08020135a: 13 05 a5 89  	addi	a0, a0, -1894
ffffffc08020135e: 8d 46	li	a3, 3
ffffffc080201360: 23 3c d4 f2  	sd	a3, -200(s0)

ffffffc080201364 <.LBB1_73>:
ffffffc080201364: 97 46 00 00  	auipc	a3, 4
ffffffc080201368: 93 86 46 83  	addi	a3, a3, -1996
ffffffc08020136c: 23 30 d4 f4  	sd	a3, -192(s0)
ffffffc080201370: 55 47	li	a4, 21
ffffffc080201372: 23 34 e4 f4  	sd	a4, -184(s0)

ffffffc080201376 <.LBB1_74>:
ffffffc080201376: 97 37 00 00  	auipc	a5, 3
ffffffc08020137a: 93 87 27 79  	addi	a5, a5, 1938
ffffffc08020137e: 23 38 f4 f4  	sd	a5, -176(s0)
ffffffc080201382: 23 3c c4 f4  	sd	a2, -168(s0)

ffffffc080201386 <.LBB1_75>:
ffffffc080201386: 97 37 00 00  	auipc	a5, 3
ffffffc08020138a: 93 87 27 7a  	addi	a5, a5, 1954
ffffffc08020138e: 23 30 f4 f6  	sd	a5, -160(s0)
ffffffc080201392: 23 34 c4 f6  	sd	a2, -152(s0)
ffffffc080201396: 93 07 04 f1  	addi	a5, s0, -240
ffffffc08020139a: 23 38 f4 f6  	sd	a5, -144(s0)
ffffffc08020139e: 23 3c c4 f6  	sd	a2, -136(s0)
ffffffc0802013a2: 23 30 04 f8  	sd	zero, -128(s0)
ffffffc0802013a6: 23 34 d4 f8  	sd	a3, -120(s0)
ffffffc0802013aa: 23 38 e4 f8  	sd	a4, -112(s0)
ffffffc0802013ae: 23 3c 04 f8  	sd	zero, -104(s0)

ffffffc0802013b2 <.LBB1_76>:
ffffffc0802013b2: 17 36 00 00  	auipc	a2, 3
ffffffc0802013b6: 13 06 e6 6f  	addi	a2, a2, 1790
ffffffc0802013ba: 23 30 c4 fa  	sd	a2, -96(s0)
ffffffc0802013be: 13 06 80 02  	li	a2, 40
ffffffc0802013c2: 23 34 c4 fa  	sd	a2, -88(s0)
ffffffc0802013c6: 13 06 d0 02  	li	a2, 45
ffffffc0802013ca: 0a 16	slli	a2, a2, 34
ffffffc0802013cc: 05 06	addi	a2, a2, 1
ffffffc0802013ce: 23 38 c4 fa  	sd	a2, -80(s0)
ffffffc0802013d2: 90 75	ld	a2, 40(a1)
ffffffc0802013d4: 93 05 84 f3  	addi	a1, s0, -200
ffffffc0802013d8: 02 96	jalr	a2

ffffffc0802013da <.LBB1_77>:
ffffffc0802013da: 17 35 00 00  	auipc	a0, 3
ffffffc0802013de: 13 05 e5 d8  	addi	a0, a0, -626
ffffffc0802013e2: 23 38 a4 f0  	sd	a0, -240(s0)

ffffffc0802013e6 <.LBB1_78>:
ffffffc0802013e6: 17 15 00 00  	auipc	a0, 1
ffffffc0802013ea: 13 05 a5 27  	addi	a0, a0, 634
ffffffc0802013ee: 23 3c a4 f0  	sd	a0, -232(s0)
ffffffc0802013f2: 13 0b 84 fb  	addi	s6, s0, -72
ffffffc0802013f6: 23 38 64 f3  	sd	s6, -208(s0)

ffffffc0802013fa <.LBB1_79>:
ffffffc0802013fa: 17 35 00 00  	auipc	a0, 3
ffffffc0802013fe: 13 05 65 c0  	addi	a0, a0, -1018
ffffffc080201402: 23 3c a4 f2  	sd	a0, -200(s0)
ffffffc080201406: 09 45	li	a0, 2
ffffffc080201408: 23 30 a4 f4  	sd	a0, -192(s0)
ffffffc08020140c: 23 34 04 f4  	sd	zero, -184(s0)
ffffffc080201410: 13 05 04 f1  	addi	a0, s0, -240
ffffffc080201414: 23 3c a4 f4  	sd	a0, -168(s0)
ffffffc080201418: 85 44	li	s1, 1
ffffffc08020141a: 23 30 94 f6  	sd	s1, -160(s0)

ffffffc08020141e <.LBB1_80>:
ffffffc08020141e: 97 35 00 00  	auipc	a1, 3
ffffffc080201422: 93 85 a5 28  	addi	a1, a1, 650
ffffffc080201426: 13 05 04 f3  	addi	a0, s0, -208
ffffffc08020142a: 13 06 84 f3  	addi	a2, s0, -200
ffffffc08020142e: 97 10 00 00  	auipc	ra, 1
ffffffc080201432: e7 80 20 9a  	jalr	-1630(ra)
ffffffc080201436: 63 1c 05 16  	bnez	a0, 0xffffffc0802015ae <.LBB1_92>

ffffffc08020143a <.LBB1_81>:
ffffffc08020143a: 97 3a 00 00  	auipc	s5, 3
ffffffc08020143e: 93 8a 6a 7b  	addi	s5, s5, 1974
ffffffc080201442: 23 38 64 f1  	sd	s6, -240(s0)

ffffffc080201446 <.LBB1_82>:
ffffffc080201446: 17 35 00 00  	auipc	a0, 3
ffffffc08020144a: 13 05 a5 d4  	addi	a0, a0, -694
ffffffc08020144e: 23 3c a4 f2  	sd	a0, -200(s0)
ffffffc080201452: 23 30 94 f4  	sd	s1, -192(s0)
ffffffc080201456: 23 34 04 f4  	sd	zero, -184(s0)
ffffffc08020145a: 23 3c 54 f5  	sd	s5, -168(s0)
ffffffc08020145e: 23 30 04 f6  	sd	zero, -160(s0)

ffffffc080201462 <.LBB1_83>:
ffffffc080201462: 97 35 00 00  	auipc	a1, 3
ffffffc080201466: 93 85 65 24  	addi	a1, a1, 582
ffffffc08020146a: 13 05 04 f1  	addi	a0, s0, -240
ffffffc08020146e: 13 06 84 f3  	addi	a2, s0, -200
ffffffc080201472: 93 04 04 f1  	addi	s1, s0, -240
ffffffc080201476: 97 10 00 00  	auipc	ra, 1
ffffffc08020147a: e7 80 a0 95  	jalr	-1702(ra)
ffffffc08020147e: 63 18 05 12  	bnez	a0, 0xffffffc0802015ae <.LBB1_92>
ffffffc080201482: 12 85	mv	a0, tp
ffffffc080201484: 23 34 a4 f0  	sd	a0, -248(s0)
ffffffc080201488: 13 05 84 f0  	addi	a0, s0, -248
ffffffc08020148c: 23 38 a4 f0  	sd	a0, -240(s0)

ffffffc080201490 <.LBB1_84>:
ffffffc080201490: 17 15 00 00  	auipc	a0, 1
ffffffc080201494: 13 05 45 8a  	addi	a0, a0, -1884
ffffffc080201498: 23 3c a4 f0  	sd	a0, -232(s0)
ffffffc08020149c: 13 05 84 fb  	addi	a0, s0, -72
ffffffc0802014a0: 23 38 a4 f2  	sd	a0, -208(s0)

ffffffc0802014a4 <.LBB1_85>:
ffffffc0802014a4: 17 35 00 00  	auipc	a0, 3
ffffffc0802014a8: 13 05 45 d2  	addi	a0, a0, -732
ffffffc0802014ac: 23 3c a4 f2  	sd	a0, -200(s0)
ffffffc0802014b0: 09 45	li	a0, 2
ffffffc0802014b2: 23 30 a4 f4  	sd	a0, -192(s0)
ffffffc0802014b6: 23 34 04 f4  	sd	zero, -184(s0)
ffffffc0802014ba: 23 3c 94 f4  	sd	s1, -168(s0)
ffffffc0802014be: 05 45	li	a0, 1
ffffffc0802014c0: 23 30 a4 f6  	sd	a0, -160(s0)

ffffffc0802014c4 <.LBB1_86>:
ffffffc0802014c4: 97 35 00 00  	auipc	a1, 3
ffffffc0802014c8: 93 85 45 1e  	addi	a1, a1, 484
ffffffc0802014cc: 13 05 04 f3  	addi	a0, s0, -208
ffffffc0802014d0: 13 06 84 f3  	addi	a2, s0, -200
ffffffc0802014d4: 97 10 00 00  	auipc	ra, 1
ffffffc0802014d8: e7 80 c0 8f  	jalr	-1796(ra)
ffffffc0802014dc: 69 e9	bnez	a0, 0xffffffc0802015ae <.LBB1_92>
ffffffc0802014de: 73 25 10 c0  	rdtime	a0
ffffffc0802014e2: fd 65	lui	a1, 31
ffffffc0802014e4: 9b 85 85 84  	addiw	a1, a1, -1976
ffffffc0802014e8: 2e 95	add	a0, a0, a1
ffffffc0802014ea: 81 45	li	a1, 0
ffffffc0802014ec: 01 46	li	a2, 0
ffffffc0802014ee: 81 48	li	a7, 0
ffffffc0802014f0: 73 00 00 00  	ecall	
ffffffc0802014f4: 03 b5 09 00  	ld	a0, 0(s3)
ffffffc0802014f8: 8d 45	li	a1, 3
ffffffc0802014fa: 63 6b b5 08  	bltu	a0, a1, 0xffffffc080201590 <.LBB1_91+0x26>
ffffffc0802014fe: 03 35 0a 00  	ld	a0, 0(s4)
ffffffc080201502: 89 45	li	a1, 2
ffffffc080201504: 0f 00 30 02  	fence	r, rw
ffffffc080201508: 63 0b b5 00  	beq	a0, a1, 0xffffffc08020151e <.LBB1_88+0xa>

ffffffc08020150c <.LBB1_87>:
ffffffc08020150c: 97 35 00 00  	auipc	a1, 3
ffffffc080201510: 93 85 c5 6f  	addi	a1, a1, 1788

ffffffc080201514 <.LBB1_88>:
ffffffc080201514: 17 35 00 00  	auipc	a0, 3
ffffffc080201518: 13 05 45 7a  	addi	a0, a0, 1956
ffffffc08020151c: 21 a0	j	0xffffffc080201524 <.LBB1_88+0x10>
ffffffc08020151e: 83 35 09 00  	ld	a1, 0(s2)
ffffffc080201522: 56 85	mv	a0, s5
ffffffc080201524: 0d 46	li	a2, 3
ffffffc080201526: 23 3c c4 f2  	sd	a2, -200(s0)

ffffffc08020152a <.LBB1_89>:
ffffffc08020152a: 17 36 00 00  	auipc	a2, 3
ffffffc08020152e: 13 06 66 cd  	addi	a2, a2, -810
ffffffc080201532: 23 30 c4 f4  	sd	a2, -192(s0)
ffffffc080201536: a1 46	li	a3, 8
ffffffc080201538: 23 34 d4 f4  	sd	a3, -184(s0)

ffffffc08020153c <.LBB1_90>:
ffffffc08020153c: 17 37 00 00  	auipc	a4, 3
ffffffc080201540: 13 07 47 cb  	addi	a4, a4, -844
ffffffc080201544: 23 38 e4 f4  	sd	a4, -176(s0)
ffffffc080201548: 05 47	li	a4, 1
ffffffc08020154a: 23 3c e4 f4  	sd	a4, -168(s0)
ffffffc08020154e: 23 30 04 f6  	sd	zero, -160(s0)
ffffffc080201552: 23 38 54 f7  	sd	s5, -144(s0)
ffffffc080201556: 23 3c 04 f6  	sd	zero, -136(s0)
ffffffc08020155a: 23 30 04 f8  	sd	zero, -128(s0)
ffffffc08020155e: 23 34 c4 f8  	sd	a2, -120(s0)
ffffffc080201562: 23 38 d4 f8  	sd	a3, -112(s0)
ffffffc080201566: 23 3c 04 f8  	sd	zero, -104(s0)

ffffffc08020156a <.LBB1_91>:
ffffffc08020156a: 17 36 00 00  	auipc	a2, 3
ffffffc08020156e: 13 06 66 ca  	addi	a2, a2, -858
ffffffc080201572: 23 30 c4 fa  	sd	a2, -96(s0)
ffffffc080201576: 6d 46	li	a2, 27
ffffffc080201578: 23 34 c4 fa  	sd	a2, -88(s0)
ffffffc08020157c: 13 06 90 04  	li	a2, 73
ffffffc080201580: 02 16	slli	a2, a2, 32
ffffffc080201582: 05 06	addi	a2, a2, 1
ffffffc080201584: 23 38 c4 fa  	sd	a2, -80(s0)
ffffffc080201588: 90 75	ld	a2, 40(a1)
ffffffc08020158a: 93 05 84 f3  	addi	a1, s0, -200
ffffffc08020158e: 02 96	jalr	a2
ffffffc080201590: ee 70	ld	ra, 248(sp)
ffffffc080201592: 4e 74	ld	s0, 240(sp)
ffffffc080201594: ae 74	ld	s1, 232(sp)
ffffffc080201596: 0e 79	ld	s2, 224(sp)
ffffffc080201598: ee 69	ld	s3, 216(sp)
ffffffc08020159a: 4e 6a	ld	s4, 208(sp)
ffffffc08020159c: ae 6a	ld	s5, 200(sp)
ffffffc08020159e: 0e 6b	ld	s6, 192(sp)
ffffffc0802015a0: 11 61	addi	sp, sp, 256
ffffffc0802015a2: 82 80	ret
ffffffc0802015a4: 97 10 00 00  	auipc	ra, 1
ffffffc0802015a8: e7 80 c0 11  	jalr	284(ra)
ffffffc0802015ac: 00 00	unimp	

ffffffc0802015ae <.LBB1_92>:
ffffffc0802015ae: 17 35 00 00  	auipc	a0, 3
ffffffc0802015b2: 13 05 a5 49  	addi	a0, a0, 1178

ffffffc0802015b6 <.LBB1_93>:
ffffffc0802015b6: 17 36 00 00  	auipc	a2, 3
ffffffc0802015ba: 13 06 26 12  	addi	a2, a2, 290

ffffffc0802015be <.LBB1_94>:
ffffffc0802015be: 97 36 00 00  	auipc	a3, 3
ffffffc0802015c2: 93 86 a6 13  	addi	a3, a3, 314
ffffffc0802015c6: 91 a0	j	0xffffffc08020160a <.LBB1_97+0x8>
ffffffc0802015c8: 63 95 a5 02  	bne	a1, a0, 0xffffffc0802015f2 <.LBB1_95>
ffffffc0802015cc: 0f 00 30 03  	fence	rw, rw
ffffffc0802015d0: 83 35 0a 00  	ld	a1, 0(s4)
ffffffc0802015d4: 05 45	li	a0, 1
ffffffc0802015d6: 0f 00 30 02  	fence	r, rw
ffffffc0802015da: 63 9c a5 00  	bne	a1, a0, 0xffffffc0802015f2 <.LBB1_95>
ffffffc0802015de: 0f 00 00 01  	fence	w, 0
ffffffc0802015e2: 0f 00 30 03  	fence	rw, rw
ffffffc0802015e6: 83 35 0a 00  	ld	a1, 0(s4)
ffffffc0802015ea: 0f 00 30 02  	fence	r, rw
ffffffc0802015ee: e3 88 a5 fe  	beq	a1, a0, 0xffffffc0802015de <.LBB1_94+0x20>

ffffffc0802015f2 <.LBB1_95>:
ffffffc0802015f2: 17 35 00 00  	auipc	a0, 3
ffffffc0802015f6: 13 05 65 45  	addi	a0, a0, 1110

ffffffc0802015fa <.LBB1_96>:
ffffffc0802015fa: 17 36 00 00  	auipc	a2, 3
ffffffc0802015fe: 13 06 e6 47  	addi	a2, a2, 1150

ffffffc080201602 <.LBB1_97>:
ffffffc080201602: 97 36 00 00  	auipc	a3, 3
ffffffc080201606: 93 86 66 49  	addi	a3, a3, 1174
ffffffc08020160a: 93 05 84 fb  	addi	a1, s0, -72
ffffffc08020160e: 97 10 00 00  	auipc	ra, 1
ffffffc080201612: e7 80 a0 15  	jalr	346(ra)
ffffffc080201616: 00 00	unimp	

ffffffc080201618 <.LBB1_98>:
ffffffc080201618: 17 35 00 00  	auipc	a0, 3
ffffffc08020161c: 13 05 85 fe  	addi	a0, a0, -24

ffffffc080201620 <.LBB1_99>:
ffffffc080201620: 17 36 00 00  	auipc	a2, 3
ffffffc080201624: 13 06 86 05  	addi	a2, a2, 88
ffffffc080201628: f9 45	li	a1, 30
ffffffc08020162a: 97 10 00 00  	auipc	ra, 1
ffffffc08020162e: e7 80 40 05  	jalr	84(ra)
ffffffc080201632: 00 00	unimp	

ffffffc080201634 <.LBB1_100>:
ffffffc080201634: 17 35 00 00  	auipc	a0, 3
ffffffc080201638: 13 05 95 57  	addi	a0, a0, 1401

ffffffc08020163c <.LBB1_101>:
ffffffc08020163c: 17 36 00 00  	auipc	a2, 3
ffffffc080201640: 13 06 c6 59  	addi	a2, a2, 1436
ffffffc080201644: 93 05 70 02  	li	a1, 39
ffffffc080201648: 97 10 00 00  	auipc	ra, 1
ffffffc08020164c: e7 80 60 03  	jalr	54(ra)
ffffffc080201650: 00 00	unimp	

ffffffc080201652 <core::fmt::num::_$LT$impl$u20$core..fmt..LowerHex$u20$for$u20$usize$GT$::fmt::h013a40a83c8701cc>:
ffffffc080201652: 75 71	addi	sp, sp, -144
ffffffc080201654: 06 e5	sd	ra, 136(sp)
ffffffc080201656: 22 e1	sd	s0, 128(sp)
ffffffc080201658: 00 09	addi	s0, sp, 144
ffffffc08020165a: 2e 88	mv	a6, a1
ffffffc08020165c: 81 45	li	a1, 0
ffffffc08020165e: 18 61	ld	a4, 0(a0)
ffffffc080201660: 93 08 04 f7  	addi	a7, s0, -144
ffffffc080201664: a9 42	li	t0, 10
ffffffc080201666: 3d 43	li	t1, 15
ffffffc080201668: 19 a8	j	0xffffffc08020167e <core::fmt::num::_$LT$impl$u20$core..fmt..LowerHex$u20$for$u20$usize$GT$::fmt::h013a40a83c8701cc+0x2c>
ffffffc08020166a: b3 86 b8 00  	add	a3, a7, a1
ffffffc08020166e: 13 57 45 00  	srli	a4, a0, 4
ffffffc080201672: 3d 9e	addw	a2, a2, a5
ffffffc080201674: a3 8f c6 06  	sb	a2, 127(a3)
ffffffc080201678: fd 15	addi	a1, a1, -1
ffffffc08020167a: 63 7c a3 00  	bgeu	t1, a0, 0xffffffc080201692 <core::fmt::num::_$LT$impl$u20$core..fmt..LowerHex$u20$for$u20$usize$GT$::fmt::h013a40a83c8701cc+0x40>
ffffffc08020167e: 3a 85	mv	a0, a4
ffffffc080201680: 93 77 f7 00  	andi	a5, a4, 15
ffffffc080201684: 13 06 00 03  	li	a2, 48
ffffffc080201688: e3 e1 57 fe  	bltu	a5, t0, 0xffffffc08020166a <core::fmt::num::_$LT$impl$u20$core..fmt..LowerHex$u20$for$u20$usize$GT$::fmt::h013a40a83c8701cc+0x18>
ffffffc08020168c: 13 06 70 05  	li	a2, 87
ffffffc080201690: e9 bf	j	0xffffffc08020166a <core::fmt::num::_$LT$impl$u20$core..fmt..LowerHex$u20$for$u20$usize$GT$::fmt::h013a40a83c8701cc+0x18>
ffffffc080201692: 13 85 05 08  	addi	a0, a1, 128
ffffffc080201696: 13 06 10 08  	li	a2, 129
ffffffc08020169a: 63 78 c5 02  	bgeu	a0, a2, 0xffffffc0802016ca <.LBB2_8>
ffffffc08020169e: 13 05 04 f7  	addi	a0, s0, -144
ffffffc0802016a2: 2e 95	add	a0, a0, a1
ffffffc0802016a4: 13 07 05 08  	addi	a4, a0, 128
ffffffc0802016a8: b3 07 b0 40  	neg	a5, a1

ffffffc0802016ac <.LBB2_7>:
ffffffc0802016ac: 17 36 00 00  	auipc	a2, 3
ffffffc0802016b0: 13 06 46 c1  	addi	a2, a2, -1004
ffffffc0802016b4: 85 45	li	a1, 1
ffffffc0802016b6: 89 46	li	a3, 2
ffffffc0802016b8: 42 85	mv	a0, a6
ffffffc0802016ba: 97 10 00 00  	auipc	ra, 1
ffffffc0802016be: e7 80 c0 91  	jalr	-1764(ra)
ffffffc0802016c2: aa 60	ld	ra, 136(sp)
ffffffc0802016c4: 0a 64	ld	s0, 128(sp)
ffffffc0802016c6: 49 61	addi	sp, sp, 144
ffffffc0802016c8: 82 80	ret

ffffffc0802016ca <.LBB2_8>:
ffffffc0802016ca: 17 36 00 00  	auipc	a2, 3
ffffffc0802016ce: 13 06 e6 bd  	addi	a2, a2, -1058
ffffffc0802016d2: 93 05 00 08  	li	a1, 128
ffffffc0802016d6: 97 00 00 00  	auipc	ra, 0
ffffffc0802016da: e7 80 a0 67  	jalr	1658(ra)
ffffffc0802016de: 00 00	unimp	
ffffffc0802016e0: 15 71	addi	sp, sp, -224
ffffffc0802016e2: 86 ed	sd	ra, 216(sp)
ffffffc0802016e4: a2 e9	sd	s0, 208(sp)
ffffffc0802016e6: a6 e5	sd	s1, 200(sp)
ffffffc0802016e8: ca e1	sd	s2, 192(sp)
ffffffc0802016ea: 4e fd	sd	s3, 184(sp)
ffffffc0802016ec: 52 f9	sd	s4, 176(sp)
ffffffc0802016ee: 56 f5	sd	s5, 168(sp)
ffffffc0802016f0: 5a f1	sd	s6, 160(sp)
ffffffc0802016f2: 5e ed	sd	s7, 152(sp)
ffffffc0802016f4: 62 e9	sd	s8, 144(sp)
ffffffc0802016f6: 66 e5	sd	s9, 136(sp)
ffffffc0802016f8: 6a e1	sd	s10, 128(sp)
ffffffc0802016fa: ee fc	sd	s11, 120(sp)
ffffffc0802016fc: 80 11	addi	s0, sp, 224
ffffffc0802016fe: 32 8c	mv	s8, a2
ffffffc080201700: ae 84	mv	s1, a1
ffffffc080201702: 01 4d	li	s10, 0
ffffffc080201704: 23 34 04 f4  	sd	zero, -184(s0)
ffffffc080201708: 01 49	li	s2, 0
ffffffc08020170a: 81 49	li	s3, 0

ffffffc08020170c <.LBB3_42>:
ffffffc08020170c: 97 55 00 00  	auipc	a1, 5
ffffffc080201710: 93 85 45 96  	addi	a1, a1, -1692
ffffffc080201714: 03 bb 05 00  	ld	s6, 0(a1)

ffffffc080201718 <.LBB3_43>:
ffffffc080201718: 97 55 00 00  	auipc	a1, 5
ffffffc08020171c: 93 85 05 96  	addi	a1, a1, -1696
ffffffc080201720: 83 bb 05 00  	ld	s7, 0(a1)

ffffffc080201724 <.LBB3_44>:
ffffffc080201724: 97 55 00 00  	auipc	a1, 5
ffffffc080201728: 93 85 c5 95  	addi	a1, a1, -1700
ffffffc08020172c: 83 bc 05 00  	ld	s9, 0(a1)
ffffffc080201730: 23 38 04 f4  	sd	zero, -176(s0)
ffffffc080201734: 23 3c c4 f4  	sd	a2, -168(s0)
ffffffc080201738: 23 30 94 f6  	sd	s1, -160(s0)
ffffffc08020173c: 23 34 c4 f6  	sd	a2, -152(s0)
ffffffc080201740: 23 38 04 f6  	sd	zero, -144(s0)
ffffffc080201744: 23 3c c4 f6  	sd	a2, -136(s0)
ffffffc080201748: 85 45	li	a1, 1
ffffffc08020174a: 23 30 b4 f8  	sd	a1, -128(s0)
ffffffc08020174e: 95 45	li	a1, 5
ffffffc080201750: 86 15	slli	a1, a1, 33
ffffffc080201752: a9 05	addi	a1, a1, 10
ffffffc080201754: 23 34 b4 f8  	sd	a1, -120(s0)
ffffffc080201758: 0c 69	ld	a1, 16(a0)
ffffffc08020175a: 23 30 b4 f4  	sd	a1, -192(s0)
ffffffc08020175e: 0c 61	ld	a1, 0(a0)
ffffffc080201760: 23 3c b4 f2  	sd	a1, -200(s0)
ffffffc080201764: 08 65	ld	a0, 8(a0)
ffffffc080201766: 23 38 a4 f2  	sd	a0, -208(s0)

ffffffc08020176a <.LBB3_45>:
ffffffc08020176a: 17 35 00 00  	auipc	a0, 3
ffffffc08020176e: 13 05 05 c2  	addi	a0, a0, -992
ffffffc080201772: 23 34 a4 f2  	sd	a0, -216(s0)
ffffffc080201776: 29 4a	li	s4, 10
ffffffc080201778: 2d a0	j	0xffffffc0802017a2 <.LBB3_45+0x38>
ffffffc08020177a: 33 05 b6 00  	add	a0, a2, a1
ffffffc08020177e: 03 45 f5 ff  	lbu	a0, -1(a0)
ffffffc080201782: 59 15	addi	a0, a0, -10
ffffffc080201784: 13 35 15 00  	seqz	a0, a0
ffffffc080201788: 83 36 04 f4  	ld	a3, -192(s0)
ffffffc08020178c: 23 80 a6 00  	sb	a0, 0(a3)
ffffffc080201790: 03 35 04 f3  	ld	a0, -208(s0)
ffffffc080201794: 14 6d	ld	a3, 24(a0)
ffffffc080201796: 03 35 84 f3  	ld	a0, -200(s0)
ffffffc08020179a: 82 96	jalr	a3
ffffffc08020179c: 6e 8d	mv	s10, s11
ffffffc08020179e: 63 13 05 14  	bnez	a0, 0xffffffc0802018e4 <.LBB3_45+0x17a>
ffffffc0802017a2: 13 f5 f9 0f  	andi	a0, s3, 255
ffffffc0802017a6: 63 1d 05 12  	bnez	a0, 0xffffffc0802018e0 <.LBB3_45+0x176>
ffffffc0802017aa: 63 75 2c 01  	bgeu	s8, s2, 0xffffffc0802017b4 <.LBB3_45+0x4a>
ffffffc0802017ae: d5 a0	j	0xffffffc080201892 <.LBB3_45+0x128>
ffffffc0802017b0: 63 61 2c 0f  	bltu	s8, s2, 0xffffffc080201892 <.LBB3_45+0x128>
ffffffc0802017b4: b3 05 2c 41  	sub	a1, s8, s2
ffffffc0802017b8: 33 86 24 01  	add	a2, s1, s2
ffffffc0802017bc: 41 45	li	a0, 16
ffffffc0802017be: 63 ff a5 00  	bgeu	a1, a0, 0xffffffc0802017dc <.LBB3_45+0x72>
ffffffc0802017c2: 63 07 89 0d  	beq	s2, s8, 0xffffffc080201890 <.LBB3_45+0x126>
ffffffc0802017c6: 81 46	li	a3, 0
ffffffc0802017c8: 33 05 d6 00  	add	a0, a2, a3
ffffffc0802017cc: 03 45 05 00  	lbu	a0, 0(a0)
ffffffc0802017d0: 63 0b 45 09  	beq	a0, s4, 0xffffffc080201866 <.LBB3_45+0xfc>
ffffffc0802017d4: 85 06	addi	a3, a3, 1
ffffffc0802017d6: e3 99 d5 fe  	bne	a1, a3, 0xffffffc0802017c8 <.LBB3_45+0x5e>
ffffffc0802017da: 5d a8	j	0xffffffc080201890 <.LBB3_45+0x126>
ffffffc0802017dc: 13 05 76 00  	addi	a0, a2, 7
ffffffc0802017e0: 61 99	andi	a0, a0, -8
ffffffc0802017e2: 63 1e c5 04  	bne	a0, a2, 0xffffffc08020183e <.LBB3_45+0xd4>
ffffffc0802017e6: 01 45	li	a0, 0
ffffffc0802017e8: 93 86 05 ff  	addi	a3, a1, -16
ffffffc0802017ec: 26 88	mv	a6, s1
ffffffc0802017ee: 33 07 a6 00  	add	a4, a2, a0
ffffffc0802017f2: 1c 63	ld	a5, 0(a4)
ffffffc0802017f4: 93 c4 f7 ff  	not	s1, a5
ffffffc0802017f8: b3 c7 97 01  	xor	a5, a5, s9
ffffffc0802017fc: da 97	add	a5, a5, s6
ffffffc0802017fe: b3 f4 74 01  	and	s1, s1, s7
ffffffc080201802: e5 8f	and	a5, a5, s1
ffffffc080201804: 91 ef	bnez	a5, 0xffffffc080201820 <.LBB3_45+0xb6>
ffffffc080201806: 18 67	ld	a4, 8(a4)
ffffffc080201808: 93 47 f7 ff  	not	a5, a4
ffffffc08020180c: 33 47 97 01  	xor	a4, a4, s9
ffffffc080201810: 5a 97	add	a4, a4, s6
ffffffc080201812: b3 f7 77 01  	and	a5, a5, s7
ffffffc080201816: 7d 8f	and	a4, a4, a5
ffffffc080201818: 01 e7	bnez	a4, 0xffffffc080201820 <.LBB3_45+0xb6>
ffffffc08020181a: 41 05	addi	a0, a0, 16
ffffffc08020181c: e3 f9 a6 fc  	bgeu	a3, a0, 0xffffffc0802017ee <.LBB3_45+0x84>
ffffffc080201820: 63 e2 a5 0e  	bltu	a1, a0, 0xffffffc080201904 <.LBB3_46>
ffffffc080201824: c2 84	mv	s1, a6
ffffffc080201826: 63 85 a5 06  	beq	a1, a0, 0xffffffc080201890 <.LBB3_45+0x126>
ffffffc08020182a: b3 06 a6 00  	add	a3, a2, a0
ffffffc08020182e: 83 c6 06 00  	lbu	a3, 0(a3)
ffffffc080201832: 63 89 46 03  	beq	a3, s4, 0xffffffc080201864 <.LBB3_45+0xfa>
ffffffc080201836: 05 05	addi	a0, a0, 1
ffffffc080201838: e3 99 a5 fe  	bne	a1, a0, 0xffffffc08020182a <.LBB3_45+0xc0>
ffffffc08020183c: 91 a8	j	0xffffffc080201890 <.LBB3_45+0x126>
ffffffc08020183e: 11 8d	sub	a0, a0, a2
ffffffc080201840: 63 63 b5 00  	bltu	a0, a1, 0xffffffc080201846 <.LBB3_45+0xdc>
ffffffc080201844: 2e 85	mv	a0, a1
ffffffc080201846: 81 46	li	a3, 0
ffffffc080201848: 33 07 d6 00  	add	a4, a2, a3
ffffffc08020184c: 03 47 07 00  	lbu	a4, 0(a4)
ffffffc080201850: 63 0b 47 01  	beq	a4, s4, 0xffffffc080201866 <.LBB3_45+0xfc>
ffffffc080201854: 85 06	addi	a3, a3, 1
ffffffc080201856: e3 19 d5 fe  	bne	a0, a3, 0xffffffc080201848 <.LBB3_45+0xde>
ffffffc08020185a: 93 86 05 ff  	addi	a3, a1, -16
ffffffc08020185e: e3 f7 a6 f8  	bgeu	a3, a0, 0xffffffc0802017ec <.LBB3_45+0x82>
ffffffc080201862: d1 b7	j	0xffffffc080201826 <.LBB3_45+0xbc>
ffffffc080201864: aa 86	mv	a3, a0
ffffffc080201866: 33 85 26 01  	add	a0, a3, s2
ffffffc08020186a: 13 09 15 00  	addi	s2, a0, 1
ffffffc08020186e: 93 35 19 00  	seqz	a1, s2
ffffffc080201872: 33 36 2c 01  	sltu	a2, s8, s2
ffffffc080201876: d1 8d	or	a1, a1, a2
ffffffc080201878: 85 fd	bnez	a1, 0xffffffc0802017b0 <.LBB3_45+0x46>
ffffffc08020187a: 26 95	add	a0, a0, s1
ffffffc08020187c: 03 45 05 00  	lbu	a0, 0(a0)
ffffffc080201880: 83 45 c4 f8  	lbu	a1, -116(s0)
ffffffc080201884: e3 16 b5 f2  	bne	a0, a1, 0xffffffc0802017b0 <.LBB3_45+0x46>
ffffffc080201888: 81 49	li	s3, 0
ffffffc08020188a: ca 8d	mv	s11, s2
ffffffc08020188c: ca 8a	mv	s5, s2
ffffffc08020188e: 15 a0	j	0xffffffc0802018b2 <.LBB3_45+0x148>
ffffffc080201890: 62 89	mv	s2, s8
ffffffc080201892: 03 45 84 f4  	lbu	a0, -184(s0)
ffffffc080201896: 33 35 a0 00  	snez	a0, a0
ffffffc08020189a: b3 45 8d 01  	xor	a1, s10, s8
ffffffc08020189e: 93 b5 15 00  	seqz	a1, a1
ffffffc0802018a2: 4d 8d	or	a0, a0, a1
ffffffc0802018a4: 85 45	li	a1, 1
ffffffc0802018a6: 23 34 b4 f4  	sd	a1, -184(s0)
ffffffc0802018aa: ea 8d	mv	s11, s10
ffffffc0802018ac: 85 49	li	s3, 1
ffffffc0802018ae: e2 8a	mv	s5, s8
ffffffc0802018b0: 05 e9	bnez	a0, 0xffffffc0802018e0 <.LBB3_45+0x176>
ffffffc0802018b2: 03 35 04 f4  	ld	a0, -192(s0)
ffffffc0802018b6: 03 45 05 00  	lbu	a0, 0(a0)
ffffffc0802018ba: 19 c9	beqz	a0, 0xffffffc0802018d0 <.LBB3_45+0x166>
ffffffc0802018bc: 03 35 04 f3  	ld	a0, -208(s0)
ffffffc0802018c0: 14 6d	ld	a3, 24(a0)
ffffffc0802018c2: 11 46	li	a2, 4
ffffffc0802018c4: 03 35 84 f3  	ld	a0, -200(s0)
ffffffc0802018c8: 83 35 84 f2  	ld	a1, -216(s0)
ffffffc0802018cc: 82 96	jalr	a3
ffffffc0802018ce: 19 e9	bnez	a0, 0xffffffc0802018e4 <.LBB3_45+0x17a>
ffffffc0802018d0: b3 85 a4 01  	add	a1, s1, s10
ffffffc0802018d4: 33 86 aa 41  	sub	a2, s5, s10
ffffffc0802018d8: e3 91 aa eb  	bne	s5, s10, 0xffffffc08020177a <.LBB3_45+0x10>
ffffffc0802018dc: 01 45	li	a0, 0
ffffffc0802018de: 6d b5	j	0xffffffc080201788 <.LBB3_45+0x1e>
ffffffc0802018e0: 01 45	li	a0, 0
ffffffc0802018e2: 11 a0	j	0xffffffc0802018e6 <.LBB3_45+0x17c>
ffffffc0802018e4: 05 45	li	a0, 1
ffffffc0802018e6: ee 60	ld	ra, 216(sp)
ffffffc0802018e8: 4e 64	ld	s0, 208(sp)
ffffffc0802018ea: ae 64	ld	s1, 200(sp)
ffffffc0802018ec: 0e 69	ld	s2, 192(sp)
ffffffc0802018ee: ea 79	ld	s3, 184(sp)
ffffffc0802018f0: 4a 7a	ld	s4, 176(sp)
ffffffc0802018f2: aa 7a	ld	s5, 168(sp)
ffffffc0802018f4: 0a 7b	ld	s6, 160(sp)
ffffffc0802018f6: ea 6b	ld	s7, 152(sp)
ffffffc0802018f8: 4a 6c	ld	s8, 144(sp)
ffffffc0802018fa: aa 6c	ld	s9, 136(sp)
ffffffc0802018fc: 0a 6d	ld	s10, 128(sp)
ffffffc0802018fe: e6 7d	ld	s11, 120(sp)
ffffffc080201900: 2d 61	addi	sp, sp, 224
ffffffc080201902: 82 80	ret

ffffffc080201904 <.LBB3_46>:
ffffffc080201904: 17 36 00 00  	auipc	a2, 3
ffffffc080201908: 13 06 46 b5  	addi	a2, a2, -1196
ffffffc08020190c: 97 00 00 00  	auipc	ra, 0
ffffffc080201910: e7 80 40 44  	jalr	1092(ra)
ffffffc080201914: 00 00	unimp	
ffffffc080201916: 01 11	addi	sp, sp, -32
ffffffc080201918: 06 ec	sd	ra, 24(sp)
ffffffc08020191a: 22 e8	sd	s0, 16(sp)
ffffffc08020191c: 00 10	addi	s0, sp, 32
ffffffc08020191e: 1b 86 05 00  	sext.w	a2, a1
ffffffc080201922: 93 06 00 08  	li	a3, 128
ffffffc080201926: 23 26 04 fe  	sw	zero, -20(s0)
ffffffc08020192a: 63 76 d6 00  	bgeu	a2, a3, 0xffffffc080201936 <.LBB3_46+0x32>
ffffffc08020192e: 23 06 b4 fe  	sb	a1, -20(s0)
ffffffc080201932: 05 46	li	a2, 1
ffffffc080201934: 51 a8	j	0xffffffc0802019c8 <.LBB3_46+0xc4>
ffffffc080201936: 1b d6 b5 00  	srliw	a2, a1, 11
ffffffc08020193a: 19 ee	bnez	a2, 0xffffffc080201958 <.LBB3_46+0x54>
ffffffc08020193c: 13 d6 65 00  	srli	a2, a1, 6
ffffffc080201940: 13 66 06 0c  	ori	a2, a2, 192
ffffffc080201944: 23 06 c4 fe  	sb	a2, -20(s0)
ffffffc080201948: 93 f5 f5 03  	andi	a1, a1, 63
ffffffc08020194c: 93 e5 05 08  	ori	a1, a1, 128
ffffffc080201950: a3 06 b4 fe  	sb	a1, -19(s0)
ffffffc080201954: 09 46	li	a2, 2
ffffffc080201956: 8d a8	j	0xffffffc0802019c8 <.LBB3_46+0xc4>
ffffffc080201958: 1b d6 05 01  	srliw	a2, a1, 16
ffffffc08020195c: 05 ea	bnez	a2, 0xffffffc08020198c <.LBB3_46+0x88>
ffffffc08020195e: 13 96 05 02  	slli	a2, a1, 32
ffffffc080201962: 01 92	srli	a2, a2, 32
ffffffc080201964: 9b d6 c5 00  	srliw	a3, a1, 12
ffffffc080201968: 93 e6 06 0e  	ori	a3, a3, 224
ffffffc08020196c: 23 06 d4 fe  	sb	a3, -20(s0)
ffffffc080201970: 52 16	slli	a2, a2, 52
ffffffc080201972: 69 92	srli	a2, a2, 58
ffffffc080201974: 13 66 06 08  	ori	a2, a2, 128
ffffffc080201978: a3 06 c4 fe  	sb	a2, -19(s0)
ffffffc08020197c: 93 f5 f5 03  	andi	a1, a1, 63
ffffffc080201980: 93 e5 05 08  	ori	a1, a1, 128
ffffffc080201984: 23 07 b4 fe  	sb	a1, -18(s0)
ffffffc080201988: 0d 46	li	a2, 3
ffffffc08020198a: 3d a8	j	0xffffffc0802019c8 <.LBB3_46+0xc4>
ffffffc08020198c: 13 96 05 02  	slli	a2, a1, 32
ffffffc080201990: 01 92	srli	a2, a2, 32
ffffffc080201992: 93 16 b6 02  	slli	a3, a2, 43
ffffffc080201996: f5 92	srli	a3, a3, 61
ffffffc080201998: 93 e6 06 0f  	ori	a3, a3, 240
ffffffc08020199c: 23 06 d4 fe  	sb	a3, -20(s0)
ffffffc0802019a0: 93 16 e6 02  	slli	a3, a2, 46
ffffffc0802019a4: e9 92	srli	a3, a3, 58
ffffffc0802019a6: 93 e6 06 08  	ori	a3, a3, 128
ffffffc0802019aa: a3 06 d4 fe  	sb	a3, -19(s0)
ffffffc0802019ae: 52 16	slli	a2, a2, 52
ffffffc0802019b0: 69 92	srli	a2, a2, 58
ffffffc0802019b2: 13 66 06 08  	ori	a2, a2, 128
ffffffc0802019b6: 23 07 c4 fe  	sb	a2, -18(s0)
ffffffc0802019ba: 93 f5 f5 03  	andi	a1, a1, 63
ffffffc0802019be: 93 e5 05 08  	ori	a1, a1, 128
ffffffc0802019c2: a3 07 b4 fe  	sb	a1, -17(s0)
ffffffc0802019c6: 11 46	li	a2, 4
ffffffc0802019c8: 93 05 c4 fe  	addi	a1, s0, -20
ffffffc0802019cc: 97 00 00 00  	auipc	ra, 0
ffffffc0802019d0: e7 80 40 d1  	jalr	-748(ra)
ffffffc0802019d4: e2 60	ld	ra, 24(sp)
ffffffc0802019d6: 42 64	ld	s0, 16(sp)
ffffffc0802019d8: 05 61	addi	sp, sp, 32
ffffffc0802019da: 82 80	ret
ffffffc0802019dc: 5d 71	addi	sp, sp, -80
ffffffc0802019de: 86 e4	sd	ra, 72(sp)
ffffffc0802019e0: a2 e0	sd	s0, 64(sp)
ffffffc0802019e2: 80 08	addi	s0, sp, 80
ffffffc0802019e4: 90 75	ld	a2, 40(a1)
ffffffc0802019e6: 94 71	ld	a3, 32(a1)
ffffffc0802019e8: 23 3c a4 fa  	sd	a0, -72(s0)
ffffffc0802019ec: 23 34 c4 fe  	sd	a2, -24(s0)
ffffffc0802019f0: 23 30 d4 fe  	sd	a3, -32(s0)
ffffffc0802019f4: 88 6d	ld	a0, 24(a1)
ffffffc0802019f6: 90 69	ld	a2, 16(a1)
ffffffc0802019f8: 94 65	ld	a3, 8(a1)
ffffffc0802019fa: 8c 61	ld	a1, 0(a1)
ffffffc0802019fc: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc080201a00: 23 38 c4 fc  	sd	a2, -48(s0)
ffffffc080201a04: 23 34 d4 fc  	sd	a3, -56(s0)
ffffffc080201a08: 23 30 b4 fc  	sd	a1, -64(s0)

ffffffc080201a0c <.LBB5_1>:
ffffffc080201a0c: 97 35 00 00  	auipc	a1, 3
ffffffc080201a10: 93 85 45 99  	addi	a1, a1, -1644
ffffffc080201a14: 13 05 84 fb  	addi	a0, s0, -72
ffffffc080201a18: 13 06 04 fc  	addi	a2, s0, -64
ffffffc080201a1c: 97 00 00 00  	auipc	ra, 0
ffffffc080201a20: e7 80 40 3b  	jalr	948(ra)
ffffffc080201a24: a6 60	ld	ra, 72(sp)
ffffffc080201a26: 06 64	ld	s0, 64(sp)
ffffffc080201a28: 61 61	addi	sp, sp, 80
ffffffc080201a2a: 82 80	ret
ffffffc080201a2c: 41 11	addi	sp, sp, -16
ffffffc080201a2e: 06 e4	sd	ra, 8(sp)
ffffffc080201a30: 22 e0	sd	s0, 0(sp)
ffffffc080201a32: 00 08	addi	s0, sp, 16
ffffffc080201a34: 08 61	ld	a0, 0(a0)
ffffffc080201a36: a2 60	ld	ra, 8(sp)
ffffffc080201a38: 02 64	ld	s0, 0(sp)
ffffffc080201a3a: 41 01	addi	sp, sp, 16
ffffffc080201a3c: 17 03 00 00  	auipc	t1, 0
ffffffc080201a40: 67 00 43 ca  	jr	-860(t1)
ffffffc080201a44: 01 11	addi	sp, sp, -32
ffffffc080201a46: 06 ec	sd	ra, 24(sp)
ffffffc080201a48: 22 e8	sd	s0, 16(sp)
ffffffc080201a4a: 00 10	addi	s0, sp, 32
ffffffc080201a4c: 08 61	ld	a0, 0(a0)
ffffffc080201a4e: 1b 86 05 00  	sext.w	a2, a1
ffffffc080201a52: 93 06 00 08  	li	a3, 128
ffffffc080201a56: 23 26 04 fe  	sw	zero, -20(s0)
ffffffc080201a5a: 63 76 d6 00  	bgeu	a2, a3, 0xffffffc080201a66 <.LBB5_1+0x5a>
ffffffc080201a5e: 23 06 b4 fe  	sb	a1, -20(s0)
ffffffc080201a62: 05 46	li	a2, 1
ffffffc080201a64: 51 a8	j	0xffffffc080201af8 <.LBB5_1+0xec>
ffffffc080201a66: 1b d6 b5 00  	srliw	a2, a1, 11
ffffffc080201a6a: 19 ee	bnez	a2, 0xffffffc080201a88 <.LBB5_1+0x7c>
ffffffc080201a6c: 13 d6 65 00  	srli	a2, a1, 6
ffffffc080201a70: 13 66 06 0c  	ori	a2, a2, 192
ffffffc080201a74: 23 06 c4 fe  	sb	a2, -20(s0)
ffffffc080201a78: 93 f5 f5 03  	andi	a1, a1, 63
ffffffc080201a7c: 93 e5 05 08  	ori	a1, a1, 128
ffffffc080201a80: a3 06 b4 fe  	sb	a1, -19(s0)
ffffffc080201a84: 09 46	li	a2, 2
ffffffc080201a86: 8d a8	j	0xffffffc080201af8 <.LBB5_1+0xec>
ffffffc080201a88: 1b d6 05 01  	srliw	a2, a1, 16
ffffffc080201a8c: 05 ea	bnez	a2, 0xffffffc080201abc <.LBB5_1+0xb0>
ffffffc080201a8e: 13 96 05 02  	slli	a2, a1, 32
ffffffc080201a92: 01 92	srli	a2, a2, 32
ffffffc080201a94: 9b d6 c5 00  	srliw	a3, a1, 12
ffffffc080201a98: 93 e6 06 0e  	ori	a3, a3, 224
ffffffc080201a9c: 23 06 d4 fe  	sb	a3, -20(s0)
ffffffc080201aa0: 52 16	slli	a2, a2, 52
ffffffc080201aa2: 69 92	srli	a2, a2, 58
ffffffc080201aa4: 13 66 06 08  	ori	a2, a2, 128
ffffffc080201aa8: a3 06 c4 fe  	sb	a2, -19(s0)
ffffffc080201aac: 93 f5 f5 03  	andi	a1, a1, 63
ffffffc080201ab0: 93 e5 05 08  	ori	a1, a1, 128
ffffffc080201ab4: 23 07 b4 fe  	sb	a1, -18(s0)
ffffffc080201ab8: 0d 46	li	a2, 3
ffffffc080201aba: 3d a8	j	0xffffffc080201af8 <.LBB5_1+0xec>
ffffffc080201abc: 13 96 05 02  	slli	a2, a1, 32
ffffffc080201ac0: 01 92	srli	a2, a2, 32
ffffffc080201ac2: 93 16 b6 02  	slli	a3, a2, 43
ffffffc080201ac6: f5 92	srli	a3, a3, 61
ffffffc080201ac8: 93 e6 06 0f  	ori	a3, a3, 240
ffffffc080201acc: 23 06 d4 fe  	sb	a3, -20(s0)
ffffffc080201ad0: 93 16 e6 02  	slli	a3, a2, 46
ffffffc080201ad4: e9 92	srli	a3, a3, 58
ffffffc080201ad6: 93 e6 06 08  	ori	a3, a3, 128
ffffffc080201ada: a3 06 d4 fe  	sb	a3, -19(s0)
ffffffc080201ade: 52 16	slli	a2, a2, 52
ffffffc080201ae0: 69 92	srli	a2, a2, 58
ffffffc080201ae2: 13 66 06 08  	ori	a2, a2, 128
ffffffc080201ae6: 23 07 c4 fe  	sb	a2, -18(s0)
ffffffc080201aea: 93 f5 f5 03  	andi	a1, a1, 63
ffffffc080201aee: 93 e5 05 08  	ori	a1, a1, 128
ffffffc080201af2: a3 07 b4 fe  	sb	a1, -17(s0)
ffffffc080201af6: 11 46	li	a2, 4
ffffffc080201af8: 93 05 c4 fe  	addi	a1, s0, -20
ffffffc080201afc: 97 00 00 00  	auipc	ra, 0
ffffffc080201b00: e7 80 40 be  	jalr	-1052(ra)
ffffffc080201b04: e2 60	ld	ra, 24(sp)
ffffffc080201b06: 42 64	ld	s0, 16(sp)
ffffffc080201b08: 05 61	addi	sp, sp, 32
ffffffc080201b0a: 82 80	ret
ffffffc080201b0c: 5d 71	addi	sp, sp, -80
ffffffc080201b0e: 86 e4	sd	ra, 72(sp)
ffffffc080201b10: a2 e0	sd	s0, 64(sp)
ffffffc080201b12: 80 08	addi	s0, sp, 80
ffffffc080201b14: 08 61	ld	a0, 0(a0)
ffffffc080201b16: 90 75	ld	a2, 40(a1)
ffffffc080201b18: 94 71	ld	a3, 32(a1)
ffffffc080201b1a: 23 3c a4 fa  	sd	a0, -72(s0)
ffffffc080201b1e: 23 34 c4 fe  	sd	a2, -24(s0)
ffffffc080201b22: 23 30 d4 fe  	sd	a3, -32(s0)
ffffffc080201b26: 88 6d	ld	a0, 24(a1)
ffffffc080201b28: 90 69	ld	a2, 16(a1)
ffffffc080201b2a: 94 65	ld	a3, 8(a1)
ffffffc080201b2c: 8c 61	ld	a1, 0(a1)
ffffffc080201b2e: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc080201b32: 23 38 c4 fc  	sd	a2, -48(s0)
ffffffc080201b36: 23 34 d4 fc  	sd	a3, -56(s0)
ffffffc080201b3a: 23 30 b4 fc  	sd	a1, -64(s0)

ffffffc080201b3e <.LBB8_1>:
ffffffc080201b3e: 97 35 00 00  	auipc	a1, 3
ffffffc080201b42: 93 85 25 86  	addi	a1, a1, -1950
ffffffc080201b46: 13 05 84 fb  	addi	a0, s0, -72
ffffffc080201b4a: 13 06 04 fc  	addi	a2, s0, -64
ffffffc080201b4e: 97 00 00 00  	auipc	ra, 0
ffffffc080201b52: e7 80 20 28  	jalr	642(ra)
ffffffc080201b56: a6 60	ld	ra, 72(sp)
ffffffc080201b58: 06 64	ld	s0, 64(sp)
ffffffc080201b5a: 61 61	addi	sp, sp, 80
ffffffc080201b5c: 82 80	ret
ffffffc080201b5e: 41 11	addi	sp, sp, -16
ffffffc080201b60: 06 e4	sd	ra, 8(sp)
ffffffc080201b62: 22 e0	sd	s0, 0(sp)
ffffffc080201b64: 00 08	addi	s0, sp, 16

ffffffc080201b66 <.LBB9_1>:
ffffffc080201b66: 17 45 00 00  	auipc	a0, 4
ffffffc080201b6a: 13 05 25 52  	addi	a0, a0, 1314
ffffffc080201b6e: 08 61	ld	a0, 0(a0)
ffffffc080201b70: a2 60	ld	ra, 8(sp)
ffffffc080201b72: 02 64	ld	s0, 0(sp)
ffffffc080201b74: 41 01	addi	sp, sp, 16
ffffffc080201b76: 82 80	ret

ffffffc080201b78 <core::fmt::num::imp::fmt_u64::h7d364eecd25b6e87>:
ffffffc080201b78: 5d 71	addi	sp, sp, -80
ffffffc080201b7a: 86 e4	sd	ra, 72(sp)
ffffffc080201b7c: a2 e0	sd	s0, 64(sp)
ffffffc080201b7e: 26 fc	sd	s1, 56(sp)
ffffffc080201b80: 4a f8	sd	s2, 48(sp)
ffffffc080201b82: 80 08	addi	s0, sp, 80
ffffffc080201b84: 32 88	mv	a6, a2
ffffffc080201b86: 93 56 45 00  	srli	a3, a0, 4
ffffffc080201b8a: 13 07 70 02  	li	a4, 39
ffffffc080201b8e: 93 07 10 27  	li	a5, 625

ffffffc080201b92 <.LBB10_10>:
ffffffc080201b92: 17 2e 00 00  	auipc	t3, 2
ffffffc080201b96: 13 0e 0e 73  	addi	t3, t3, 1840
ffffffc080201b9a: 63 f3 f6 02  	bgeu	a3, a5, 0xffffffc080201bc0 <.LBB10_10+0x2e>
ffffffc080201b9e: 93 06 30 06  	li	a3, 99
ffffffc080201ba2: 63 e9 a6 0a  	bltu	a3, a0, 0xffffffc080201c54 <.LBB10_11+0x92>
ffffffc080201ba6: 29 46	li	a2, 10
ffffffc080201ba8: 63 77 c5 0e  	bgeu	a0, a2, 0xffffffc080201c96 <.LBB10_11+0xd4>
ffffffc080201bac: 93 06 f7 ff  	addi	a3, a4, -1
ffffffc080201bb0: 13 06 94 fb  	addi	a2, s0, -71
ffffffc080201bb4: 36 96	add	a2, a2, a3
ffffffc080201bb6: 1b 05 05 03  	addiw	a0, a0, 48
ffffffc080201bba: 23 00 a6 00  	sb	a0, 0(a2)
ffffffc080201bbe: dd a8	j	0xffffffc080201cb4 <.LBB10_11+0xf2>
ffffffc080201bc0: 01 47	li	a4, 0

ffffffc080201bc2 <.LBB10_11>:
ffffffc080201bc2: 97 46 00 00  	auipc	a3, 4
ffffffc080201bc6: 93 86 e6 4c  	addi	a3, a3, 1230
ffffffc080201bca: 83 b8 06 00  	ld	a7, 0(a3)
ffffffc080201bce: 89 66	lui	a3, 2
ffffffc080201bd0: 9b 83 06 71  	addiw	t2, a3, 1808
ffffffc080201bd4: 85 66	lui	a3, 1
ffffffc080201bd6: 9b 8e b6 47  	addiw	t4, a3, 1147
ffffffc080201bda: 93 02 40 06  	li	t0, 100
ffffffc080201bde: 13 03 94 fb  	addi	t1, s0, -71
ffffffc080201be2: b7 e6 f5 05  	lui	a3, 24414
ffffffc080201be6: 1b 8f f6 0f  	addiw	t5, a3, 255
ffffffc080201bea: 2a 86	mv	a2, a0
ffffffc080201bec: 33 35 15 03  	mulhu	a0, a0, a7
ffffffc080201bf0: 2d 81	srli	a0, a0, 11
ffffffc080201bf2: bb 07 75 02  	mulw	a5, a0, t2
ffffffc080201bf6: bb 07 f6 40  	subw	a5, a2, a5
ffffffc080201bfa: 93 96 07 03  	slli	a3, a5, 48
ffffffc080201bfe: c9 92	srli	a3, a3, 50
ffffffc080201c00: b3 86 d6 03  	mul	a3, a3, t4
ffffffc080201c04: c5 82	srli	a3, a3, 17
ffffffc080201c06: 93 9f 16 00  	slli	t6, a3, 1
ffffffc080201c0a: bb 86 56 02  	mulw	a3, a3, t0
ffffffc080201c0e: bb 86 d7 40  	subw	a3, a5, a3
ffffffc080201c12: c6 16	slli	a3, a3, 49
ffffffc080201c14: 93 d4 06 03  	srli	s1, a3, 48
ffffffc080201c18: b3 07 fe 01  	add	a5, t3, t6
ffffffc080201c1c: b3 06 e3 00  	add	a3, t1, a4
ffffffc080201c20: 83 cf 07 00  	lbu	t6, 0(a5)
ffffffc080201c24: 03 89 17 00  	lb	s2, 1(a5)
ffffffc080201c28: f2 94	add	s1, s1, t3
ffffffc080201c2a: 83 87 14 00  	lb	a5, 1(s1)
ffffffc080201c2e: 83 c4 04 00  	lbu	s1, 0(s1)
ffffffc080201c32: 23 82 26 03  	sb	s2, 36(a3)
ffffffc080201c36: a3 81 f6 03  	sb	t6, 35(a3)
ffffffc080201c3a: 23 83 f6 02  	sb	a5, 38(a3)
ffffffc080201c3e: a3 82 96 02  	sb	s1, 37(a3)
ffffffc080201c42: 71 17	addi	a4, a4, -4
ffffffc080201c44: e3 63 cf fa  	bltu	t5, a2, 0xffffffc080201bea <.LBB10_11+0x28>
ffffffc080201c48: 13 07 77 02  	addi	a4, a4, 39
ffffffc080201c4c: 93 06 30 06  	li	a3, 99
ffffffc080201c50: e3 fb a6 f4  	bgeu	a3, a0, 0xffffffc080201ba6 <.LBB10_10+0x14>
ffffffc080201c54: 13 16 05 03  	slli	a2, a0, 48
ffffffc080201c58: 49 92	srli	a2, a2, 50
ffffffc080201c5a: 85 66	lui	a3, 1
ffffffc080201c5c: 9b 86 b6 47  	addiw	a3, a3, 1147
ffffffc080201c60: 33 06 d6 02  	mul	a2, a2, a3
ffffffc080201c64: 45 82	srli	a2, a2, 17
ffffffc080201c66: 93 06 40 06  	li	a3, 100
ffffffc080201c6a: bb 06 d6 02  	mulw	a3, a2, a3
ffffffc080201c6e: 15 9d	subw	a0, a0, a3
ffffffc080201c70: 46 15	slli	a0, a0, 49
ffffffc080201c72: 41 91	srli	a0, a0, 48
ffffffc080201c74: 79 17	addi	a4, a4, -2
ffffffc080201c76: 72 95	add	a0, a0, t3
ffffffc080201c78: 83 06 15 00  	lb	a3, 1(a0)
ffffffc080201c7c: 03 45 05 00  	lbu	a0, 0(a0)
ffffffc080201c80: 93 07 94 fb  	addi	a5, s0, -71
ffffffc080201c84: ba 97	add	a5, a5, a4
ffffffc080201c86: a3 80 d7 00  	sb	a3, 1(a5)
ffffffc080201c8a: 23 80 a7 00  	sb	a0, 0(a5)
ffffffc080201c8e: 32 85	mv	a0, a2
ffffffc080201c90: 29 46	li	a2, 10
ffffffc080201c92: e3 6d c5 f0  	bltu	a0, a2, 0xffffffc080201bac <.LBB10_10+0x1a>
ffffffc080201c96: 06 05	slli	a0, a0, 1
ffffffc080201c98: 93 06 e7 ff  	addi	a3, a4, -2
ffffffc080201c9c: 72 95	add	a0, a0, t3
ffffffc080201c9e: 03 06 15 00  	lb	a2, 1(a0)
ffffffc080201ca2: 03 45 05 00  	lbu	a0, 0(a0)
ffffffc080201ca6: 13 07 94 fb  	addi	a4, s0, -71
ffffffc080201caa: 36 97	add	a4, a4, a3
ffffffc080201cac: a3 00 c7 00  	sb	a2, 1(a4)
ffffffc080201cb0: 23 00 a7 00  	sb	a0, 0(a4)
ffffffc080201cb4: 13 05 94 fb  	addi	a0, s0, -71
ffffffc080201cb8: 33 07 d5 00  	add	a4, a0, a3
ffffffc080201cbc: 13 05 70 02  	li	a0, 39
ffffffc080201cc0: b3 07 d5 40  	sub	a5, a0, a3

ffffffc080201cc4 <.LBB10_12>:
ffffffc080201cc4: 17 36 00 00  	auipc	a2, 3
ffffffc080201cc8: 13 06 c6 f2  	addi	a2, a2, -212
ffffffc080201ccc: 42 85	mv	a0, a6
ffffffc080201cce: 81 46	li	a3, 0
ffffffc080201cd0: 97 00 00 00  	auipc	ra, 0
ffffffc080201cd4: e7 80 60 30  	jalr	774(ra)
ffffffc080201cd8: a6 60	ld	ra, 72(sp)
ffffffc080201cda: 06 64	ld	s0, 64(sp)
ffffffc080201cdc: e2 74	ld	s1, 56(sp)
ffffffc080201cde: 42 79	ld	s2, 48(sp)
ffffffc080201ce0: 61 61	addi	sp, sp, 80
ffffffc080201ce2: 82 80	ret

ffffffc080201ce4 <core::fmt::num::imp::_$LT$impl$u20$core..fmt..Display$u20$for$u20$i32$GT$::fmt::h8ec2644a07ba279b>:
ffffffc080201ce4: 41 11	addi	sp, sp, -16
ffffffc080201ce6: 06 e4	sd	ra, 8(sp)
ffffffc080201ce8: 22 e0	sd	s0, 0(sp)
ffffffc080201cea: 00 08	addi	s0, sp, 16
ffffffc080201cec: 08 41	lw	a0, 0(a0)
ffffffc080201cee: 13 26 05 00  	slti	a2, a0, 0
ffffffc080201cf2: 13 46 16 00  	xori	a2, a2, 1
ffffffc080201cf6: 9b 56 f5 41  	sraiw	a3, a0, 31
ffffffc080201cfa: 35 8d	xor	a0, a0, a3
ffffffc080201cfc: 15 9d	subw	a0, a0, a3
ffffffc080201cfe: 02 15	slli	a0, a0, 32
ffffffc080201d00: 01 91	srli	a0, a0, 32
ffffffc080201d02: ae 86	mv	a3, a1
ffffffc080201d04: b2 85	mv	a1, a2
ffffffc080201d06: 36 86	mv	a2, a3
ffffffc080201d08: a2 60	ld	ra, 8(sp)
ffffffc080201d0a: 02 64	ld	s0, 0(sp)
ffffffc080201d0c: 41 01	addi	sp, sp, 16
ffffffc080201d0e: 17 03 00 00  	auipc	t1, 0
ffffffc080201d12: 67 00 a3 e6  	jr	-406(t1)

ffffffc080201d16 <core::fmt::num::imp::_$LT$impl$u20$core..fmt..Display$u20$for$u20$u32$GT$::fmt::h6a3c50fa003e5343>:
ffffffc080201d16: 41 11	addi	sp, sp, -16
ffffffc080201d18: 06 e4	sd	ra, 8(sp)
ffffffc080201d1a: 22 e0	sd	s0, 0(sp)
ffffffc080201d1c: 00 08	addi	s0, sp, 16
ffffffc080201d1e: 03 65 05 00  	lwu	a0, 0(a0)
ffffffc080201d22: 2e 86	mv	a2, a1
ffffffc080201d24: 85 45	li	a1, 1
ffffffc080201d26: a2 60	ld	ra, 8(sp)
ffffffc080201d28: 02 64	ld	s0, 0(sp)
ffffffc080201d2a: 41 01	addi	sp, sp, 16
ffffffc080201d2c: 17 03 00 00  	auipc	t1, 0
ffffffc080201d30: 67 00 c3 e4  	jr	-436(t1)

ffffffc080201d34 <core::fmt::num::imp::_$LT$impl$u20$core..fmt..Display$u20$for$u20$usize$GT$::fmt::h348bc1358fb0ba2d>:
ffffffc080201d34: 41 11	addi	sp, sp, -16
ffffffc080201d36: 06 e4	sd	ra, 8(sp)
ffffffc080201d38: 22 e0	sd	s0, 0(sp)
ffffffc080201d3a: 00 08	addi	s0, sp, 16
ffffffc080201d3c: 08 61	ld	a0, 0(a0)
ffffffc080201d3e: 2e 86	mv	a2, a1
ffffffc080201d40: 85 45	li	a1, 1
ffffffc080201d42: a2 60	ld	ra, 8(sp)
ffffffc080201d44: 02 64	ld	s0, 0(sp)
ffffffc080201d46: 41 01	addi	sp, sp, 16
ffffffc080201d48: 17 03 00 00  	auipc	t1, 0
ffffffc080201d4c: 67 00 03 e3  	jr	-464(t1)

ffffffc080201d50 <core::slice::index::slice_start_index_len_fail::hfc3e7a9468c23c18>:
ffffffc080201d50: 41 11	addi	sp, sp, -16
ffffffc080201d52: 06 e4	sd	ra, 8(sp)
ffffffc080201d54: 22 e0	sd	s0, 0(sp)
ffffffc080201d56: 00 08	addi	s0, sp, 16
ffffffc080201d58: 97 00 00 00  	auipc	ra, 0
ffffffc080201d5c: e7 80 a0 00  	jalr	10(ra)
ffffffc080201d60: 00 00	unimp	

ffffffc080201d62 <core::slice::index::slice_start_index_len_fail_rt::h9ca40b0f1c1d8693>:
ffffffc080201d62: 59 71	addi	sp, sp, -112
ffffffc080201d64: 86 f4	sd	ra, 104(sp)
ffffffc080201d66: a2 f0	sd	s0, 96(sp)
ffffffc080201d68: 80 18	addi	s0, sp, 112
ffffffc080201d6a: 23 38 a4 f8  	sd	a0, -112(s0)
ffffffc080201d6e: 23 3c b4 f8  	sd	a1, -104(s0)
ffffffc080201d72: 13 05 04 f9  	addi	a0, s0, -112
ffffffc080201d76: 23 38 a4 fc  	sd	a0, -48(s0)

ffffffc080201d7a <.LBB15_1>:
ffffffc080201d7a: 17 05 00 00  	auipc	a0, 0
ffffffc080201d7e: 13 05 a5 fb  	addi	a0, a0, -70
ffffffc080201d82: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc080201d86: 93 05 84 f9  	addi	a1, s0, -104
ffffffc080201d8a: 23 30 b4 fe  	sd	a1, -32(s0)
ffffffc080201d8e: 23 34 a4 fe  	sd	a0, -24(s0)

ffffffc080201d92 <.LBB15_2>:
ffffffc080201d92: 17 25 00 00  	auipc	a0, 2
ffffffc080201d96: 13 05 65 71  	addi	a0, a0, 1814
ffffffc080201d9a: 23 30 a4 fa  	sd	a0, -96(s0)
ffffffc080201d9e: 09 45	li	a0, 2
ffffffc080201da0: 23 34 a4 fa  	sd	a0, -88(s0)
ffffffc080201da4: 23 38 04 fa  	sd	zero, -80(s0)
ffffffc080201da8: 93 05 04 fd  	addi	a1, s0, -48
ffffffc080201dac: 23 30 b4 fc  	sd	a1, -64(s0)
ffffffc080201db0: 23 34 a4 fc  	sd	a0, -56(s0)
ffffffc080201db4: 13 05 04 fa  	addi	a0, s0, -96
ffffffc080201db8: b2 85	mv	a1, a2
ffffffc080201dba: 97 10 00 00  	auipc	ra, 1
ffffffc080201dbe: e7 80 20 97  	jalr	-1678(ra)
ffffffc080201dc2: 00 00	unimp	

ffffffc080201dc4 <core::ops::function::FnOnce::call_once::h2b598354d344480a>:
ffffffc080201dc4: 41 11	addi	sp, sp, -16
ffffffc080201dc6: 06 e4	sd	ra, 8(sp)
ffffffc080201dc8: 22 e0	sd	s0, 0(sp)
ffffffc080201dca: 00 08	addi	s0, sp, 16
ffffffc080201dcc: 08 61	ld	a0, 0(a0)
ffffffc080201dce: 01 a0	j	0xffffffc080201dce <core::ops::function::FnOnce::call_once::h2b598354d344480a+0xa>

ffffffc080201dd0 <core::fmt::write::h5f20ddc3cea1147d>:
ffffffc080201dd0: 75 71	addi	sp, sp, -144
ffffffc080201dd2: 06 e5	sd	ra, 136(sp)
ffffffc080201dd4: 22 e1	sd	s0, 128(sp)
ffffffc080201dd6: a6 fc	sd	s1, 120(sp)
ffffffc080201dd8: ca f8	sd	s2, 112(sp)
ffffffc080201dda: ce f4	sd	s3, 104(sp)
ffffffc080201ddc: d2 f0	sd	s4, 96(sp)
ffffffc080201dde: d6 ec	sd	s5, 88(sp)
ffffffc080201de0: da e8	sd	s6, 80(sp)
ffffffc080201de2: de e4	sd	s7, 72(sp)
ffffffc080201de4: 00 09	addi	s0, sp, 144
ffffffc080201de6: b2 89	mv	s3, a2
ffffffc080201de8: 05 46	li	a2, 1
ffffffc080201dea: 16 16	slli	a2, a2, 37
ffffffc080201dec: 23 34 c4 fa  	sd	a2, -88(s0)
ffffffc080201df0: 0d 46	li	a2, 3
ffffffc080201df2: 23 08 c4 fa  	sb	a2, -80(s0)
ffffffc080201df6: 03 b6 09 01  	ld	a2, 16(s3)
ffffffc080201dfa: 23 3c 04 f6  	sd	zero, -136(s0)
ffffffc080201dfe: 23 34 04 f8  	sd	zero, -120(s0)
ffffffc080201e02: 23 3c a4 f8  	sd	a0, -104(s0)
ffffffc080201e06: 23 30 b4 fa  	sd	a1, -96(s0)
ffffffc080201e0a: 79 ce	beqz	a2, 0xffffffc080201ee8 <.LBB17_32+0xb2>
ffffffc080201e0c: 03 b5 89 01  	ld	a0, 24(s3)
ffffffc080201e10: 63 08 05 12  	beqz	a0, 0xffffffc080201f40 <.LBB17_32+0x10a>
ffffffc080201e14: 83 b5 09 00  	ld	a1, 0(s3)
ffffffc080201e18: 93 06 f5 ff  	addi	a3, a0, -1
ffffffc080201e1c: 8e 06	slli	a3, a3, 3
ffffffc080201e1e: 8d 82	srli	a3, a3, 3
ffffffc080201e20: 13 89 16 00  	addi	s2, a3, 1
ffffffc080201e24: 93 8a 85 00  	addi	s5, a1, 8
ffffffc080201e28: 93 05 80 03  	li	a1, 56
ffffffc080201e2c: 33 0a b5 02  	mul	s4, a0, a1
ffffffc080201e30: 93 04 86 01  	addi	s1, a2, 24
ffffffc080201e34: 05 4b	li	s6, 1

ffffffc080201e36 <.LBB17_32>:
ffffffc080201e36: 97 0b 00 00  	auipc	s7, 0
ffffffc080201e3a: 93 8b eb f8  	addi	s7, s7, -114
ffffffc080201e3e: 03 b6 0a 00  	ld	a2, 0(s5)
ffffffc080201e42: 19 ca	beqz	a2, 0xffffffc080201e58 <.LBB17_32+0x22>
ffffffc080201e44: 83 36 04 fa  	ld	a3, -96(s0)
ffffffc080201e48: 03 35 84 f9  	ld	a0, -104(s0)
ffffffc080201e4c: 83 b5 8a ff  	ld	a1, -8(s5)
ffffffc080201e50: 94 6e	ld	a3, 24(a3)
ffffffc080201e52: 82 96	jalr	a3
ffffffc080201e54: 63 10 05 12  	bnez	a0, 0xffffffc080201f74 <.LBB17_32+0x13e>
ffffffc080201e58: 88 48	lw	a0, 16(s1)
ffffffc080201e5a: 23 26 a4 fa  	sw	a0, -84(s0)
ffffffc080201e5e: 03 85 84 01  	lb	a0, 24(s1)
ffffffc080201e62: 23 08 a4 fa  	sb	a0, -80(s0)
ffffffc080201e66: cc 48	lw	a1, 20(s1)
ffffffc080201e68: 03 b5 09 02  	ld	a0, 32(s3)
ffffffc080201e6c: 23 24 b4 fa  	sw	a1, -88(s0)
ffffffc080201e70: 94 60	ld	a3, 0(s1)
ffffffc080201e72: 8c 64	ld	a1, 8(s1)
ffffffc080201e74: 89 ce	beqz	a3, 0xffffffc080201e8e <.LBB17_32+0x58>
ffffffc080201e76: 01 46	li	a2, 0
ffffffc080201e78: 63 9c 66 01  	bne	a3, s6, 0xffffffc080201e90 <.LBB17_32+0x5a>
ffffffc080201e7c: 92 05	slli	a1, a1, 4
ffffffc080201e7e: aa 95	add	a1, a1, a0
ffffffc080201e80: 90 65	ld	a2, 8(a1)
ffffffc080201e82: 63 04 76 01  	beq	a2, s7, 0xffffffc080201e8a <.LBB17_32+0x54>
ffffffc080201e86: 01 46	li	a2, 0
ffffffc080201e88: 21 a0	j	0xffffffc080201e90 <.LBB17_32+0x5a>
ffffffc080201e8a: 8c 61	ld	a1, 0(a1)
ffffffc080201e8c: 8c 61	ld	a1, 0(a1)
ffffffc080201e8e: 05 46	li	a2, 1
ffffffc080201e90: 23 3c c4 f6  	sd	a2, -136(s0)
ffffffc080201e94: 23 30 b4 f8  	sd	a1, -128(s0)
ffffffc080201e98: 83 b6 04 ff  	ld	a3, -16(s1)
ffffffc080201e9c: 83 b5 84 ff  	ld	a1, -8(s1)
ffffffc080201ea0: 89 ce	beqz	a3, 0xffffffc080201eba <.LBB17_32+0x84>
ffffffc080201ea2: 01 46	li	a2, 0
ffffffc080201ea4: 63 9c 66 01  	bne	a3, s6, 0xffffffc080201ebc <.LBB17_32+0x86>
ffffffc080201ea8: 92 05	slli	a1, a1, 4
ffffffc080201eaa: aa 95	add	a1, a1, a0
ffffffc080201eac: 90 65	ld	a2, 8(a1)
ffffffc080201eae: 63 04 76 01  	beq	a2, s7, 0xffffffc080201eb6 <.LBB17_32+0x80>
ffffffc080201eb2: 01 46	li	a2, 0
ffffffc080201eb4: 21 a0	j	0xffffffc080201ebc <.LBB17_32+0x86>
ffffffc080201eb6: 8c 61	ld	a1, 0(a1)
ffffffc080201eb8: 8c 61	ld	a1, 0(a1)
ffffffc080201eba: 05 46	li	a2, 1
ffffffc080201ebc: 23 34 c4 f8  	sd	a2, -120(s0)
ffffffc080201ec0: 23 38 b4 f8  	sd	a1, -112(s0)
ffffffc080201ec4: 83 b5 84 fe  	ld	a1, -24(s1)
ffffffc080201ec8: 92 05	slli	a1, a1, 4
ffffffc080201eca: 2e 95	add	a0, a0, a1
ffffffc080201ecc: 10 65	ld	a2, 8(a0)
ffffffc080201ece: 08 61	ld	a0, 0(a0)
ffffffc080201ed0: 93 05 84 f7  	addi	a1, s0, -136
ffffffc080201ed4: 02 96	jalr	a2
ffffffc080201ed6: 59 ed	bnez	a0, 0xffffffc080201f74 <.LBB17_32+0x13e>
ffffffc080201ed8: c1 0a	addi	s5, s5, 16
ffffffc080201eda: 13 0a 8a fc  	addi	s4, s4, -56
ffffffc080201ede: 93 84 84 03  	addi	s1, s1, 56
ffffffc080201ee2: e3 1e 0a f4  	bnez	s4, 0xffffffc080201e3e <.LBB17_32+0x8>
ffffffc080201ee6: b1 a8	j	0xffffffc080201f42 <.LBB17_32+0x10c>
ffffffc080201ee8: 03 b5 89 02  	ld	a0, 40(s3)
ffffffc080201eec: 25 c1	beqz	a0, 0xffffffc080201f4c <.LBB17_32+0x116>
ffffffc080201eee: 83 b5 09 02  	ld	a1, 32(s3)
ffffffc080201ef2: 03 b6 09 00  	ld	a2, 0(s3)
ffffffc080201ef6: 93 06 f5 ff  	addi	a3, a0, -1
ffffffc080201efa: 92 06	slli	a3, a3, 4
ffffffc080201efc: 91 82	srli	a3, a3, 4
ffffffc080201efe: 13 89 16 00  	addi	s2, a3, 1
ffffffc080201f02: 13 0a 86 00  	addi	s4, a2, 8
ffffffc080201f06: 93 84 85 00  	addi	s1, a1, 8
ffffffc080201f0a: 93 1a 45 00  	slli	s5, a0, 4
ffffffc080201f0e: 03 36 0a 00  	ld	a2, 0(s4)
ffffffc080201f12: 11 ca	beqz	a2, 0xffffffc080201f26 <.LBB17_32+0xf0>
ffffffc080201f14: 83 36 04 fa  	ld	a3, -96(s0)
ffffffc080201f18: 03 35 84 f9  	ld	a0, -104(s0)
ffffffc080201f1c: 83 35 8a ff  	ld	a1, -8(s4)
ffffffc080201f20: 94 6e	ld	a3, 24(a3)
ffffffc080201f22: 82 96	jalr	a3
ffffffc080201f24: 21 e9	bnez	a0, 0xffffffc080201f74 <.LBB17_32+0x13e>
ffffffc080201f26: 90 60	ld	a2, 0(s1)
ffffffc080201f28: 03 b5 84 ff  	ld	a0, -8(s1)
ffffffc080201f2c: 93 05 84 f7  	addi	a1, s0, -136
ffffffc080201f30: 02 96	jalr	a2
ffffffc080201f32: 29 e1	bnez	a0, 0xffffffc080201f74 <.LBB17_32+0x13e>
ffffffc080201f34: 41 0a	addi	s4, s4, 16
ffffffc080201f36: c1 1a	addi	s5, s5, -16
ffffffc080201f38: c1 04	addi	s1, s1, 16
ffffffc080201f3a: e3 9a 0a fc  	bnez	s5, 0xffffffc080201f0e <.LBB17_32+0xd8>
ffffffc080201f3e: 11 a0	j	0xffffffc080201f42 <.LBB17_32+0x10c>
ffffffc080201f40: 01 49	li	s2, 0
ffffffc080201f42: 03 b5 89 00  	ld	a0, 8(s3)
ffffffc080201f46: 63 68 a9 00  	bltu	s2, a0, 0xffffffc080201f56 <.LBB17_32+0x120>
ffffffc080201f4a: 3d a0	j	0xffffffc080201f78 <.LBB17_32+0x142>
ffffffc080201f4c: 01 49	li	s2, 0
ffffffc080201f4e: 03 b5 89 00  	ld	a0, 8(s3)
ffffffc080201f52: 63 73 a9 02  	bgeu	s2, a0, 0xffffffc080201f78 <.LBB17_32+0x142>
ffffffc080201f56: 03 b5 09 00  	ld	a0, 0(s3)
ffffffc080201f5a: 93 15 49 00  	slli	a1, s2, 4
ffffffc080201f5e: 33 06 b5 00  	add	a2, a0, a1
ffffffc080201f62: 83 36 04 fa  	ld	a3, -96(s0)
ffffffc080201f66: 03 35 84 f9  	ld	a0, -104(s0)
ffffffc080201f6a: 0c 62	ld	a1, 0(a2)
ffffffc080201f6c: 10 66	ld	a2, 8(a2)
ffffffc080201f6e: 94 6e	ld	a3, 24(a3)
ffffffc080201f70: 82 96	jalr	a3
ffffffc080201f72: 19 c1	beqz	a0, 0xffffffc080201f78 <.LBB17_32+0x142>
ffffffc080201f74: 05 45	li	a0, 1
ffffffc080201f76: 11 a0	j	0xffffffc080201f7a <.LBB17_32+0x144>
ffffffc080201f78: 01 45	li	a0, 0
ffffffc080201f7a: aa 60	ld	ra, 136(sp)
ffffffc080201f7c: 0a 64	ld	s0, 128(sp)
ffffffc080201f7e: e6 74	ld	s1, 120(sp)
ffffffc080201f80: 46 79	ld	s2, 112(sp)
ffffffc080201f82: a6 79	ld	s3, 104(sp)
ffffffc080201f84: 06 7a	ld	s4, 96(sp)
ffffffc080201f86: e6 6a	ld	s5, 88(sp)
ffffffc080201f88: 46 6b	ld	s6, 80(sp)
ffffffc080201f8a: a6 6b	ld	s7, 72(sp)
ffffffc080201f8c: 49 61	addi	sp, sp, 144
ffffffc080201f8e: 82 80	ret

ffffffc080201f90 <_$LT$core..fmt..Arguments$u20$as$u20$core..fmt..Display$GT$::fmt::hbc49178a34fae159>:
ffffffc080201f90: 39 71	addi	sp, sp, -64
ffffffc080201f92: 06 fc	sd	ra, 56(sp)
ffffffc080201f94: 22 f8	sd	s0, 48(sp)
ffffffc080201f96: 80 00	addi	s0, sp, 64
ffffffc080201f98: 10 75	ld	a2, 40(a0)
ffffffc080201f9a: 18 71	ld	a4, 32(a0)
ffffffc080201f9c: 1c 6d	ld	a5, 24(a0)
ffffffc080201f9e: 23 34 c4 fe  	sd	a2, -24(s0)
ffffffc080201fa2: 94 71	ld	a3, 32(a1)
ffffffc080201fa4: 23 30 e4 fe  	sd	a4, -32(s0)
ffffffc080201fa8: 23 3c f4 fc  	sd	a5, -40(s0)
ffffffc080201fac: 10 69	ld	a2, 16(a0)
ffffffc080201fae: 18 65	ld	a4, 8(a0)
ffffffc080201fb0: 08 61	ld	a0, 0(a0)
ffffffc080201fb2: 8c 75	ld	a1, 40(a1)
ffffffc080201fb4: 23 38 c4 fc  	sd	a2, -48(s0)
ffffffc080201fb8: 23 34 e4 fc  	sd	a4, -56(s0)
ffffffc080201fbc: 23 30 a4 fc  	sd	a0, -64(s0)
ffffffc080201fc0: 13 06 04 fc  	addi	a2, s0, -64
ffffffc080201fc4: 36 85	mv	a0, a3
ffffffc080201fc6: 97 00 00 00  	auipc	ra, 0
ffffffc080201fca: e7 80 a0 e0  	jalr	-502(ra)
ffffffc080201fce: e2 70	ld	ra, 56(sp)
ffffffc080201fd0: 42 74	ld	s0, 48(sp)
ffffffc080201fd2: 21 61	addi	sp, sp, 64
ffffffc080201fd4: 82 80	ret

ffffffc080201fd6 <core::fmt::Formatter::pad_integral::h05b5426713aa08de>:
ffffffc080201fd6: 19 71	addi	sp, sp, -128
ffffffc080201fd8: 86 fc	sd	ra, 120(sp)
ffffffc080201fda: a2 f8	sd	s0, 112(sp)
ffffffc080201fdc: a6 f4	sd	s1, 104(sp)
ffffffc080201fde: ca f0	sd	s2, 96(sp)
ffffffc080201fe0: ce ec	sd	s3, 88(sp)
ffffffc080201fe2: d2 e8	sd	s4, 80(sp)
ffffffc080201fe4: d6 e4	sd	s5, 72(sp)
ffffffc080201fe6: da e0	sd	s6, 64(sp)
ffffffc080201fe8: 5e fc	sd	s7, 56(sp)
ffffffc080201fea: 62 f8	sd	s8, 48(sp)
ffffffc080201fec: 66 f4	sd	s9, 40(sp)
ffffffc080201fee: 6a f0	sd	s10, 32(sp)
ffffffc080201ff0: 6e ec	sd	s11, 24(sp)
ffffffc080201ff2: 00 01	addi	s0, sp, 128
ffffffc080201ff4: be 89	mv	s3, a5
ffffffc080201ff6: ba 8c	mv	s9, a4
ffffffc080201ff8: 36 8a	mv	s4, a3
ffffffc080201ffa: b2 8a	mv	s5, a2
ffffffc080201ffc: 2a 89	mv	s2, a0
ffffffc080201ffe: b9 c1	beqz	a1, 0xffffffc080202044 <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0x6e>
ffffffc080202000: 03 65 09 03  	lwu	a0, 48(s2)
ffffffc080202004: 93 75 15 00  	andi	a1, a0, 1
ffffffc080202008: 37 0b 11 00  	lui	s6, 272
ffffffc08020200c: 99 c1	beqz	a1, 0xffffffc080202012 <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0x3c>
ffffffc08020200e: 13 0b b0 02  	li	s6, 43
ffffffc080202012: 33 8d 35 01  	add	s10, a1, s3
ffffffc080202016: 93 75 45 00  	andi	a1, a0, 4
ffffffc08020201a: 95 cd	beqz	a1, 0xffffffc080202056 <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0x80>
ffffffc08020201c: 81 45	li	a1, 0
ffffffc08020201e: 63 0e 0a 00  	beqz	s4, 0xffffffc08020203a <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0x64>
ffffffc080202022: 52 86	mv	a2, s4
ffffffc080202024: d6 86	mv	a3, s5
ffffffc080202026: 03 87 06 00  	lb	a4, 0(a3)
ffffffc08020202a: 85 06	addi	a3, a3, 1
ffffffc08020202c: 13 27 07 fc  	slti	a4, a4, -64
ffffffc080202030: 13 47 17 00  	xori	a4, a4, 1
ffffffc080202034: 7d 16	addi	a2, a2, -1
ffffffc080202036: ba 95	add	a1, a1, a4
ffffffc080202038: 7d f6	bnez	a2, 0xffffffc080202026 <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0x50>
ffffffc08020203a: 2e 9d	add	s10, s10, a1
ffffffc08020203c: 83 35 09 00  	ld	a1, 0(s2)
ffffffc080202040: 99 ed	bnez	a1, 0xffffffc08020205e <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0x88>
ffffffc080202042: b1 a0	j	0xffffffc08020208e <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0xb8>
ffffffc080202044: 03 25 09 03  	lw	a0, 48(s2)
ffffffc080202048: 13 8d 19 00  	addi	s10, s3, 1
ffffffc08020204c: 13 0b d0 02  	li	s6, 45
ffffffc080202050: 93 75 45 00  	andi	a1, a0, 4
ffffffc080202054: e1 f5	bnez	a1, 0xffffffc08020201c <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0x46>
ffffffc080202056: 81 4a	li	s5, 0
ffffffc080202058: 83 35 09 00  	ld	a1, 0(s2)
ffffffc08020205c: 8d c9	beqz	a1, 0xffffffc08020208e <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0xb8>
ffffffc08020205e: 83 3d 89 00  	ld	s11, 8(s2)
ffffffc080202062: 63 76 bd 03  	bgeu	s10, s11, 0xffffffc08020208e <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0xb8>
ffffffc080202066: 21 89	andi	a0, a0, 8
ffffffc080202068: 49 e5	bnez	a0, 0xffffffc0802020f2 <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0x11c>
ffffffc08020206a: 83 45 89 03  	lbu	a1, 56(s2)
ffffffc08020206e: 0d 46	li	a2, 3
ffffffc080202070: 05 45	li	a0, 1
ffffffc080202072: 63 83 c5 00  	beq	a1, a2, 0xffffffc080202078 <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0xa2>
ffffffc080202076: 2e 85	mv	a0, a1
ffffffc080202078: 93 75 35 00  	andi	a1, a0, 3
ffffffc08020207c: 33 85 ad 41  	sub	a0, s11, s10
ffffffc080202080: e6 8d	mv	s11, s9
ffffffc080202082: e1 c5	beqz	a1, 0xffffffc08020214a <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0x174>
ffffffc080202084: 05 46	li	a2, 1
ffffffc080202086: 63 95 c5 0c  	bne	a1, a2, 0xffffffc080202150 <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0x17a>
ffffffc08020208a: 01 4d	li	s10, 0
ffffffc08020208c: f9 a0	j	0xffffffc08020215a <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0x184>
ffffffc08020208e: 03 3c 09 02  	ld	s8, 32(s2)
ffffffc080202092: 83 34 89 02  	ld	s1, 40(s2)
ffffffc080202096: 62 85	mv	a0, s8
ffffffc080202098: a6 85	mv	a1, s1
ffffffc08020209a: 5a 86	mv	a2, s6
ffffffc08020209c: d6 86	mv	a3, s5
ffffffc08020209e: 52 87	mv	a4, s4
ffffffc0802020a0: 97 00 00 00  	auipc	ra, 0
ffffffc0802020a4: e7 80 e0 14  	jalr	334(ra)
ffffffc0802020a8: 85 4b	li	s7, 1
ffffffc0802020aa: 0d c1	beqz	a0, 0xffffffc0802020cc <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0xf6>
ffffffc0802020ac: 5e 85	mv	a0, s7
ffffffc0802020ae: e6 70	ld	ra, 120(sp)
ffffffc0802020b0: 46 74	ld	s0, 112(sp)
ffffffc0802020b2: a6 74	ld	s1, 104(sp)
ffffffc0802020b4: 06 79	ld	s2, 96(sp)
ffffffc0802020b6: e6 69	ld	s3, 88(sp)
ffffffc0802020b8: 46 6a	ld	s4, 80(sp)
ffffffc0802020ba: a6 6a	ld	s5, 72(sp)
ffffffc0802020bc: 06 6b	ld	s6, 64(sp)
ffffffc0802020be: e2 7b	ld	s7, 56(sp)
ffffffc0802020c0: 42 7c	ld	s8, 48(sp)
ffffffc0802020c2: a2 7c	ld	s9, 40(sp)
ffffffc0802020c4: 02 7d	ld	s10, 32(sp)
ffffffc0802020c6: e2 6d	ld	s11, 24(sp)
ffffffc0802020c8: 09 61	addi	sp, sp, 128
ffffffc0802020ca: 82 80	ret
ffffffc0802020cc: 9c 6c	ld	a5, 24(s1)
ffffffc0802020ce: 62 85	mv	a0, s8
ffffffc0802020d0: e6 85	mv	a1, s9
ffffffc0802020d2: 4e 86	mv	a2, s3
ffffffc0802020d4: e6 70	ld	ra, 120(sp)
ffffffc0802020d6: 46 74	ld	s0, 112(sp)
ffffffc0802020d8: a6 74	ld	s1, 104(sp)
ffffffc0802020da: 06 79	ld	s2, 96(sp)
ffffffc0802020dc: e6 69	ld	s3, 88(sp)
ffffffc0802020de: 46 6a	ld	s4, 80(sp)
ffffffc0802020e0: a6 6a	ld	s5, 72(sp)
ffffffc0802020e2: 06 6b	ld	s6, 64(sp)
ffffffc0802020e4: e2 7b	ld	s7, 56(sp)
ffffffc0802020e6: 42 7c	ld	s8, 48(sp)
ffffffc0802020e8: a2 7c	ld	s9, 40(sp)
ffffffc0802020ea: 02 7d	ld	s10, 32(sp)
ffffffc0802020ec: e2 6d	ld	s11, 24(sp)
ffffffc0802020ee: 09 61	addi	sp, sp, 128
ffffffc0802020f0: 82 87	jr	a5
ffffffc0802020f2: 23 38 94 f9  	sd	s9, -112(s0)
ffffffc0802020f6: 83 24 49 03  	lw	s1, 52(s2)
ffffffc0802020fa: 13 05 00 03  	li	a0, 48
ffffffc0802020fe: 83 45 89 03  	lbu	a1, 56(s2)
ffffffc080202102: 23 34 b4 f8  	sd	a1, -120(s0)
ffffffc080202106: 03 3c 09 02  	ld	s8, 32(s2)
ffffffc08020210a: 83 3c 89 02  	ld	s9, 40(s2)
ffffffc08020210e: 23 2a a9 02  	sw	a0, 52(s2)
ffffffc080202112: 85 4b	li	s7, 1
ffffffc080202114: 23 0c 79 03  	sb	s7, 56(s2)
ffffffc080202118: 62 85	mv	a0, s8
ffffffc08020211a: e6 85	mv	a1, s9
ffffffc08020211c: 5a 86	mv	a2, s6
ffffffc08020211e: d6 86	mv	a3, s5
ffffffc080202120: 52 87	mv	a4, s4
ffffffc080202122: 97 00 00 00  	auipc	ra, 0
ffffffc080202126: e7 80 c0 0c  	jalr	204(ra)
ffffffc08020212a: 49 f1	bnez	a0, 0xffffffc0802020ac <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0xd6>
ffffffc08020212c: 26 8a	mv	s4, s1
ffffffc08020212e: 33 85 ad 41  	sub	a0, s11, s10
ffffffc080202132: 93 04 15 00  	addi	s1, a0, 1
ffffffc080202136: fd 14	addi	s1, s1, -1
ffffffc080202138: d1 c4	beqz	s1, 0xffffffc0802021c4 <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0x1ee>
ffffffc08020213a: 03 b6 0c 02  	ld	a2, 32(s9)
ffffffc08020213e: 93 05 00 03  	li	a1, 48
ffffffc080202142: 62 85	mv	a0, s8
ffffffc080202144: 02 96	jalr	a2
ffffffc080202146: 65 d9	beqz	a0, 0xffffffc080202136 <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0x160>
ffffffc080202148: 95 b7	j	0xffffffc0802020ac <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0xd6>
ffffffc08020214a: 2a 8d	mv	s10, a0
ffffffc08020214c: 2e 85	mv	a0, a1
ffffffc08020214e: 31 a0	j	0xffffffc08020215a <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0x184>
ffffffc080202150: 93 05 15 00  	addi	a1, a0, 1
ffffffc080202154: 05 81	srli	a0, a0, 1
ffffffc080202156: 13 dd 15 00  	srli	s10, a1, 1
ffffffc08020215a: 03 3c 09 02  	ld	s8, 32(s2)
ffffffc08020215e: 83 3c 89 02  	ld	s9, 40(s2)
ffffffc080202162: 03 29 49 03  	lw	s2, 52(s2)
ffffffc080202166: 93 04 15 00  	addi	s1, a0, 1
ffffffc08020216a: fd 14	addi	s1, s1, -1
ffffffc08020216c: 89 c8	beqz	s1, 0xffffffc08020217e <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0x1a8>
ffffffc08020216e: 03 b6 0c 02  	ld	a2, 32(s9)
ffffffc080202172: 62 85	mv	a0, s8
ffffffc080202174: ca 85	mv	a1, s2
ffffffc080202176: 02 96	jalr	a2
ffffffc080202178: 6d d9	beqz	a0, 0xffffffc08020216a <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0x194>
ffffffc08020217a: 85 4b	li	s7, 1
ffffffc08020217c: 05 bf	j	0xffffffc0802020ac <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0xd6>
ffffffc08020217e: 37 05 11 00  	lui	a0, 272
ffffffc080202182: 85 4b	li	s7, 1
ffffffc080202184: e3 04 a9 f2  	beq	s2, a0, 0xffffffc0802020ac <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0xd6>
ffffffc080202188: 62 85	mv	a0, s8
ffffffc08020218a: e6 85	mv	a1, s9
ffffffc08020218c: 5a 86	mv	a2, s6
ffffffc08020218e: d6 86	mv	a3, s5
ffffffc080202190: 52 87	mv	a4, s4
ffffffc080202192: 97 00 00 00  	auipc	ra, 0
ffffffc080202196: e7 80 c0 05  	jalr	92(ra)
ffffffc08020219a: 09 f9	bnez	a0, 0xffffffc0802020ac <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0xd6>
ffffffc08020219c: 83 b6 8c 01  	ld	a3, 24(s9)
ffffffc0802021a0: 62 85	mv	a0, s8
ffffffc0802021a2: ee 85	mv	a1, s11
ffffffc0802021a4: 4e 86	mv	a2, s3
ffffffc0802021a6: 82 96	jalr	a3
ffffffc0802021a8: 11 f1	bnez	a0, 0xffffffc0802020ac <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0xd6>
ffffffc0802021aa: 81 44	li	s1, 0
ffffffc0802021ac: 63 0d 9d 02  	beq	s10, s1, 0xffffffc0802021e6 <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0x210>
ffffffc0802021b0: 03 b6 0c 02  	ld	a2, 32(s9)
ffffffc0802021b4: 85 04	addi	s1, s1, 1
ffffffc0802021b6: 62 85	mv	a0, s8
ffffffc0802021b8: ca 85	mv	a1, s2
ffffffc0802021ba: 02 96	jalr	a2
ffffffc0802021bc: 65 d9	beqz	a0, 0xffffffc0802021ac <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0x1d6>
ffffffc0802021be: 13 85 f4 ff  	addi	a0, s1, -1
ffffffc0802021c2: 1d a0	j	0xffffffc0802021e8 <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0x212>
ffffffc0802021c4: 83 b6 8c 01  	ld	a3, 24(s9)
ffffffc0802021c8: 62 85	mv	a0, s8
ffffffc0802021ca: 83 35 04 f9  	ld	a1, -112(s0)
ffffffc0802021ce: 4e 86	mv	a2, s3
ffffffc0802021d0: 82 96	jalr	a3
ffffffc0802021d2: e3 1d 05 ec  	bnez	a0, 0xffffffc0802020ac <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0xd6>
ffffffc0802021d6: 81 4b	li	s7, 0
ffffffc0802021d8: 23 2a 49 03  	sw	s4, 52(s2)
ffffffc0802021dc: 03 35 84 f8  	ld	a0, -120(s0)
ffffffc0802021e0: 23 0c a9 02  	sb	a0, 56(s2)
ffffffc0802021e4: e1 b5	j	0xffffffc0802020ac <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0xd6>
ffffffc0802021e6: 6a 85	mv	a0, s10
ffffffc0802021e8: b3 3b a5 01  	sltu	s7, a0, s10
ffffffc0802021ec: c1 b5	j	0xffffffc0802020ac <core::fmt::Formatter::pad_integral::h05b5426713aa08de+0xd6>

ffffffc0802021ee <core::fmt::Formatter::pad_integral::write_prefix::h22b9269c3da895e1>:
ffffffc0802021ee: 79 71	addi	sp, sp, -48
ffffffc0802021f0: 06 f4	sd	ra, 40(sp)
ffffffc0802021f2: 22 f0	sd	s0, 32(sp)
ffffffc0802021f4: 26 ec	sd	s1, 24(sp)
ffffffc0802021f6: 4a e8	sd	s2, 16(sp)
ffffffc0802021f8: 4e e4	sd	s3, 8(sp)
ffffffc0802021fa: 52 e0	sd	s4, 0(sp)
ffffffc0802021fc: 00 18	addi	s0, sp, 48
ffffffc0802021fe: 9b 07 06 00  	sext.w	a5, a2
ffffffc080202202: 37 08 11 00  	lui	a6, 272
ffffffc080202206: 3a 89	mv	s2, a4
ffffffc080202208: b6 84	mv	s1, a3
ffffffc08020220a: 2e 8a	mv	s4, a1
ffffffc08020220c: aa 89	mv	s3, a0
ffffffc08020220e: 63 8a 07 01  	beq	a5, a6, 0xffffffc080202222 <core::fmt::Formatter::pad_integral::write_prefix::h22b9269c3da895e1+0x34>
ffffffc080202212: 83 36 0a 02  	ld	a3, 32(s4)
ffffffc080202216: 4e 85	mv	a0, s3
ffffffc080202218: b2 85	mv	a1, a2
ffffffc08020221a: 82 96	jalr	a3
ffffffc08020221c: aa 85	mv	a1, a0
ffffffc08020221e: 05 45	li	a0, 1
ffffffc080202220: 85 e1	bnez	a1, 0xffffffc080202240 <core::fmt::Formatter::pad_integral::write_prefix::h22b9269c3da895e1+0x52>
ffffffc080202222: 91 cc	beqz	s1, 0xffffffc08020223e <core::fmt::Formatter::pad_integral::write_prefix::h22b9269c3da895e1+0x50>
ffffffc080202224: 83 37 8a 01  	ld	a5, 24(s4)
ffffffc080202228: 4e 85	mv	a0, s3
ffffffc08020222a: a6 85	mv	a1, s1
ffffffc08020222c: 4a 86	mv	a2, s2
ffffffc08020222e: a2 70	ld	ra, 40(sp)
ffffffc080202230: 02 74	ld	s0, 32(sp)
ffffffc080202232: e2 64	ld	s1, 24(sp)
ffffffc080202234: 42 69	ld	s2, 16(sp)
ffffffc080202236: a2 69	ld	s3, 8(sp)
ffffffc080202238: 02 6a	ld	s4, 0(sp)
ffffffc08020223a: 45 61	addi	sp, sp, 48
ffffffc08020223c: 82 87	jr	a5
ffffffc08020223e: 01 45	li	a0, 0
ffffffc080202240: a2 70	ld	ra, 40(sp)
ffffffc080202242: 02 74	ld	s0, 32(sp)
ffffffc080202244: e2 64	ld	s1, 24(sp)
ffffffc080202246: 42 69	ld	s2, 16(sp)
ffffffc080202248: a2 69	ld	s3, 8(sp)
ffffffc08020224a: 02 6a	ld	s4, 0(sp)
ffffffc08020224c: 45 61	addi	sp, sp, 48
ffffffc08020224e: 82 80	ret

ffffffc080202250 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3>:
ffffffc080202250: 5d 71	addi	sp, sp, -80
ffffffc080202252: 86 e4	sd	ra, 72(sp)
ffffffc080202254: a2 e0	sd	s0, 64(sp)
ffffffc080202256: 26 fc	sd	s1, 56(sp)
ffffffc080202258: 4a f8	sd	s2, 48(sp)
ffffffc08020225a: 4e f4	sd	s3, 40(sp)
ffffffc08020225c: 52 f0	sd	s4, 32(sp)
ffffffc08020225e: 56 ec	sd	s5, 24(sp)
ffffffc080202260: 5a e8	sd	s6, 16(sp)
ffffffc080202262: 5e e4	sd	s7, 8(sp)
ffffffc080202264: 62 e0	sd	s8, 0(sp)
ffffffc080202266: 80 08	addi	s0, sp, 80
ffffffc080202268: 83 32 05 00  	ld	t0, 0(a0)
ffffffc08020226c: 14 69	ld	a3, 16(a0)
ffffffc08020226e: 13 87 f2 ff  	addi	a4, t0, -1
ffffffc080202272: 33 37 e0 00  	snez	a4, a4
ffffffc080202276: 93 87 f6 ff  	addi	a5, a3, -1
ffffffc08020227a: b3 37 f0 00  	snez	a5, a5
ffffffc08020227e: 7d 8f	and	a4, a4, a5
ffffffc080202280: b2 89	mv	s3, a2
ffffffc080202282: 2e 89	mv	s2, a1
ffffffc080202284: 63 18 07 1a  	bnez	a4, 0xffffffc080202434 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1e4>
ffffffc080202288: 85 45	li	a1, 1
ffffffc08020228a: 63 9a b6 10  	bne	a3, a1, 0xffffffc08020239e <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc08020228e: 10 6d	ld	a2, 24(a0)
ffffffc080202290: 81 45	li	a1, 0
ffffffc080202292: b3 03 39 01  	add	t2, s2, s3
ffffffc080202296: 93 07 16 00  	addi	a5, a2, 1
ffffffc08020229a: 37 03 11 00  	lui	t1, 272
ffffffc08020229e: 13 08 f0 0d  	li	a6, 223
ffffffc0802022a2: 93 08 00 0f  	li	a7, 240
ffffffc0802022a6: 4a 86	mv	a2, s2
ffffffc0802022a8: 01 a8	j	0xffffffc0802022b8 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x68>
ffffffc0802022aa: 93 04 16 00  	addi	s1, a2, 1
ffffffc0802022ae: 91 8d	sub	a1, a1, a2
ffffffc0802022b0: a6 95	add	a1, a1, s1
ffffffc0802022b2: 26 86	mv	a2, s1
ffffffc0802022b4: 63 85 66 0e  	beq	a3, t1, 0xffffffc08020239e <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc0802022b8: fd 17	addi	a5, a5, -1
ffffffc0802022ba: bd c7	beqz	a5, 0xffffffc080202328 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0xd8>
ffffffc0802022bc: 63 01 76 0e  	beq	a2, t2, 0xffffffc08020239e <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc0802022c0: 03 07 06 00  	lb	a4, 0(a2)
ffffffc0802022c4: 93 76 f7 0f  	andi	a3, a4, 255
ffffffc0802022c8: e3 51 07 fe  	bgez	a4, 0xffffffc0802022aa <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x5a>
ffffffc0802022cc: 03 47 16 00  	lbu	a4, 1(a2)
ffffffc0802022d0: 93 fe f6 01  	andi	t4, a3, 31
ffffffc0802022d4: 13 77 f7 03  	andi	a4, a4, 63
ffffffc0802022d8: 63 7b d8 02  	bgeu	a6, a3, 0xffffffc08020230e <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0xbe>
ffffffc0802022dc: 83 44 26 00  	lbu	s1, 2(a2)
ffffffc0802022e0: 1a 07	slli	a4, a4, 6
ffffffc0802022e2: 93 f4 f4 03  	andi	s1, s1, 63
ffffffc0802022e6: 33 6e 97 00  	or	t3, a4, s1
ffffffc0802022ea: 63 e8 16 03  	bltu	a3, a7, 0xffffffc08020231a <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0xca>
ffffffc0802022ee: 83 46 36 00  	lbu	a3, 3(a2)
ffffffc0802022f2: 13 97 de 03  	slli	a4, t4, 61
ffffffc0802022f6: 2d 93	srli	a4, a4, 43
ffffffc0802022f8: 93 14 6e 00  	slli	s1, t3, 6
ffffffc0802022fc: 93 f6 f6 03  	andi	a3, a3, 63
ffffffc080202300: c5 8e	or	a3, a3, s1
ffffffc080202302: d9 8e	or	a3, a3, a4
ffffffc080202304: 63 8d 66 08  	beq	a3, t1, 0xffffffc08020239e <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc080202308: 93 04 46 00  	addi	s1, a2, 4
ffffffc08020230c: 4d b7	j	0xffffffc0802022ae <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x5e>
ffffffc08020230e: 93 04 26 00  	addi	s1, a2, 2
ffffffc080202312: 93 96 6e 00  	slli	a3, t4, 6
ffffffc080202316: d9 8e	or	a3, a3, a4
ffffffc080202318: 59 bf	j	0xffffffc0802022ae <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x5e>
ffffffc08020231a: 93 04 36 00  	addi	s1, a2, 3
ffffffc08020231e: 93 96 ce 00  	slli	a3, t4, 12
ffffffc080202322: b3 66 de 00  	or	a3, t3, a3
ffffffc080202326: 61 b7	j	0xffffffc0802022ae <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x5e>
ffffffc080202328: 63 0b 76 06  	beq	a2, t2, 0xffffffc08020239e <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc08020232c: 83 06 06 00  	lb	a3, 0(a2)
ffffffc080202330: 63 d3 06 04  	bgez	a3, 0xffffffc080202376 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x126>
ffffffc080202334: 93 f6 f6 0f  	andi	a3, a3, 255
ffffffc080202338: 13 07 00 0e  	li	a4, 224
ffffffc08020233c: 63 ed e6 02  	bltu	a3, a4, 0xffffffc080202376 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x126>
ffffffc080202340: 13 07 00 0f  	li	a4, 240
ffffffc080202344: 63 e9 e6 02  	bltu	a3, a4, 0xffffffc080202376 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x126>
ffffffc080202348: 03 47 16 00  	lbu	a4, 1(a2)
ffffffc08020234c: 83 47 26 00  	lbu	a5, 2(a2)
ffffffc080202350: 13 77 f7 03  	andi	a4, a4, 63
ffffffc080202354: 93 f7 f7 03  	andi	a5, a5, 63
ffffffc080202358: 03 46 36 00  	lbu	a2, 3(a2)
ffffffc08020235c: f6 16	slli	a3, a3, 61
ffffffc08020235e: ad 92	srli	a3, a3, 43
ffffffc080202360: 32 07	slli	a4, a4, 12
ffffffc080202362: 9a 07	slli	a5, a5, 6
ffffffc080202364: 5d 8f	or	a4, a4, a5
ffffffc080202366: 13 76 f6 03  	andi	a2, a2, 63
ffffffc08020236a: 59 8e	or	a2, a2, a4
ffffffc08020236c: 55 8e	or	a2, a2, a3
ffffffc08020236e: b7 06 11 00  	lui	a3, 272
ffffffc080202372: 63 06 d6 02  	beq	a2, a3, 0xffffffc08020239e <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc080202376: 85 c1	beqz	a1, 0xffffffc080202396 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x146>
ffffffc080202378: 63 fd 35 01  	bgeu	a1, s3, 0xffffffc080202392 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x142>
ffffffc08020237c: 33 06 b9 00  	add	a2, s2, a1
ffffffc080202380: 03 06 06 00  	lb	a2, 0(a2)
ffffffc080202384: 93 06 00 fc  	li	a3, -64
ffffffc080202388: 63 57 d6 00  	bge	a2, a3, 0xffffffc080202396 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x146>
ffffffc08020238c: 01 46	li	a2, 0
ffffffc08020238e: 11 e6	bnez	a2, 0xffffffc08020239a <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14a>
ffffffc080202390: 39 a0	j	0xffffffc08020239e <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc080202392: e3 9d 35 ff  	bne	a1, s3, 0xffffffc08020238c <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x13c>
ffffffc080202396: 4a 86	mv	a2, s2
ffffffc080202398: 19 c2	beqz	a2, 0xffffffc08020239e <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x14e>
ffffffc08020239a: ae 89	mv	s3, a1
ffffffc08020239c: 32 89	mv	s2, a2
ffffffc08020239e: 63 8b 02 08  	beqz	t0, 0xffffffc080202434 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1e4>
ffffffc0802023a2: 03 38 85 00  	ld	a6, 8(a0)
ffffffc0802023a6: 93 05 00 02  	li	a1, 32
ffffffc0802023aa: 63 f2 b9 02  	bgeu	s3, a1, 0xffffffc0802023ce <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x17e>
ffffffc0802023ae: 81 4f	li	t6, 0
ffffffc0802023b0: 63 80 09 06  	beqz	s3, 0xffffffc080202410 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1c0>
ffffffc0802023b4: ce 85	mv	a1, s3
ffffffc0802023b6: ca 86	mv	a3, s2
ffffffc0802023b8: 03 86 06 00  	lb	a2, 0(a3)
ffffffc0802023bc: 85 06	addi	a3, a3, 1
ffffffc0802023be: 13 26 06 fc  	slti	a2, a2, -64
ffffffc0802023c2: 13 46 16 00  	xori	a2, a2, 1
ffffffc0802023c6: fd 15	addi	a1, a1, -1
ffffffc0802023c8: b2 9f	add	t6, t6, a2
ffffffc0802023ca: fd f5	bnez	a1, 0xffffffc0802023b8 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x168>
ffffffc0802023cc: 91 a0	j	0xffffffc080202410 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1c0>
ffffffc0802023ce: 93 05 79 00  	addi	a1, s2, 7
ffffffc0802023d2: 93 f7 85 ff  	andi	a5, a1, -8
ffffffc0802023d6: 33 87 27 41  	sub	a4, a5, s2
ffffffc0802023da: 63 ee e9 00  	bltu	s3, a4, 0xffffffc0802023f6 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1a6>
ffffffc0802023de: b3 88 e9 40  	sub	a7, s3, a4
ffffffc0802023e2: 13 d3 38 00  	srli	t1, a7, 3
ffffffc0802023e6: 93 35 13 00  	seqz	a1, t1
ffffffc0802023ea: 13 36 97 00  	sltiu	a2, a4, 9
ffffffc0802023ee: 13 46 16 00  	xori	a2, a2, 1
ffffffc0802023f2: d1 8d	or	a1, a1, a2
ffffffc0802023f4: e9 c5	beqz	a1, 0xffffffc0802024be <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x26e>
ffffffc0802023f6: 81 4f	li	t6, 0
ffffffc0802023f8: ce 85	mv	a1, s3
ffffffc0802023fa: ca 86	mv	a3, s2
ffffffc0802023fc: 03 87 06 00  	lb	a4, 0(a3)
ffffffc080202400: 85 06	addi	a3, a3, 1
ffffffc080202402: 13 27 07 fc  	slti	a4, a4, -64
ffffffc080202406: 13 47 17 00  	xori	a4, a4, 1
ffffffc08020240a: fd 15	addi	a1, a1, -1
ffffffc08020240c: ba 9f	add	t6, t6, a4
ffffffc08020240e: fd f5	bnez	a1, 0xffffffc0802023fc <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1ac>
ffffffc080202410: 63 f2 0f 03  	bgeu	t6, a6, 0xffffffc080202434 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1e4>
ffffffc080202414: 83 45 85 03  	lbu	a1, 56(a0)
ffffffc080202418: 0d 46	li	a2, 3
ffffffc08020241a: 81 46	li	a3, 0
ffffffc08020241c: 63 83 c5 00  	beq	a1, a2, 0xffffffc080202422 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1d2>
ffffffc080202420: ae 86	mv	a3, a1
ffffffc080202422: 8d 8a	andi	a3, a3, 3
ffffffc080202424: b3 05 f8 41  	sub	a1, a6, t6
ffffffc080202428: 9d c6	beqz	a3, 0xffffffc080202456 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x206>
ffffffc08020242a: 05 46	li	a2, 1
ffffffc08020242c: 63 98 c6 02  	bne	a3, a2, 0xffffffc08020245c <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x20c>
ffffffc080202430: 01 4b	li	s6, 0
ffffffc080202432: 15 a8	j	0xffffffc080202466 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x216>
ffffffc080202434: 0c 75	ld	a1, 40(a0)
ffffffc080202436: 08 71	ld	a0, 32(a0)
ffffffc080202438: 9c 6d	ld	a5, 24(a1)
ffffffc08020243a: ca 85	mv	a1, s2
ffffffc08020243c: 4e 86	mv	a2, s3
ffffffc08020243e: a6 60	ld	ra, 72(sp)
ffffffc080202440: 06 64	ld	s0, 64(sp)
ffffffc080202442: e2 74	ld	s1, 56(sp)
ffffffc080202444: 42 79	ld	s2, 48(sp)
ffffffc080202446: a2 79	ld	s3, 40(sp)
ffffffc080202448: 02 7a	ld	s4, 32(sp)
ffffffc08020244a: e2 6a	ld	s5, 24(sp)
ffffffc08020244c: 42 6b	ld	s6, 16(sp)
ffffffc08020244e: a2 6b	ld	s7, 8(sp)
ffffffc080202450: 02 6c	ld	s8, 0(sp)
ffffffc080202452: 61 61	addi	sp, sp, 80
ffffffc080202454: 82 87	jr	a5
ffffffc080202456: 2e 8b	mv	s6, a1
ffffffc080202458: b6 85	mv	a1, a3
ffffffc08020245a: 31 a0	j	0xffffffc080202466 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x216>
ffffffc08020245c: 13 86 15 00  	addi	a2, a1, 1
ffffffc080202460: 85 81	srli	a1, a1, 1
ffffffc080202462: 13 5b 16 00  	srli	s6, a2, 1
ffffffc080202466: 03 3a 05 02  	ld	s4, 32(a0)
ffffffc08020246a: 83 3b 85 02  	ld	s7, 40(a0)
ffffffc08020246e: 03 2c 45 03  	lw	s8, 52(a0)
ffffffc080202472: 93 84 15 00  	addi	s1, a1, 1
ffffffc080202476: fd 14	addi	s1, s1, -1
ffffffc080202478: 89 c8	beqz	s1, 0xffffffc08020248a <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x23a>
ffffffc08020247a: 03 b6 0b 02  	ld	a2, 32(s7)
ffffffc08020247e: 52 85	mv	a0, s4
ffffffc080202480: e2 85	mv	a1, s8
ffffffc080202482: 02 96	jalr	a2
ffffffc080202484: 6d d9	beqz	a0, 0xffffffc080202476 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x226>
ffffffc080202486: 85 4a	li	s5, 1
ffffffc080202488: 61 a2	j	0xffffffc080202610 <.LBB21_77+0x104>
ffffffc08020248a: 37 05 11 00  	lui	a0, 272
ffffffc08020248e: 85 4a	li	s5, 1
ffffffc080202490: 63 00 ac 18  	beq	s8, a0, 0xffffffc080202610 <.LBB21_77+0x104>
ffffffc080202494: 83 b6 8b 01  	ld	a3, 24(s7)
ffffffc080202498: 52 85	mv	a0, s4
ffffffc08020249a: ca 85	mv	a1, s2
ffffffc08020249c: 4e 86	mv	a2, s3
ffffffc08020249e: 82 96	jalr	a3
ffffffc0802024a0: 63 18 05 16  	bnez	a0, 0xffffffc080202610 <.LBB21_77+0x104>
ffffffc0802024a4: 81 44	li	s1, 0
ffffffc0802024a6: 63 02 9b 16  	beq	s6, s1, 0xffffffc08020260a <.LBB21_77+0xfe>
ffffffc0802024aa: 03 b6 0b 02  	ld	a2, 32(s7)
ffffffc0802024ae: 85 04	addi	s1, s1, 1
ffffffc0802024b0: 52 85	mv	a0, s4
ffffffc0802024b2: e2 85	mv	a1, s8
ffffffc0802024b4: 02 96	jalr	a2
ffffffc0802024b6: 65 d9	beqz	a0, 0xffffffc0802024a6 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x256>
ffffffc0802024b8: 13 85 f4 ff  	addi	a0, s1, -1
ffffffc0802024bc: 81 aa	j	0xffffffc08020260c <.LBB21_77+0x100>
ffffffc0802024be: 13 f6 78 00  	andi	a2, a7, 7
ffffffc0802024c2: 81 45	li	a1, 0
ffffffc0802024c4: 11 cf	beqz	a4, 0xffffffc0802024e0 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x290>
ffffffc0802024c6: b3 07 f9 40  	sub	a5, s2, a5
ffffffc0802024ca: ca 84	mv	s1, s2
ffffffc0802024cc: 83 86 04 00  	lb	a3, 0(s1)
ffffffc0802024d0: 85 04	addi	s1, s1, 1
ffffffc0802024d2: 93 a6 06 fc  	slti	a3, a3, -64
ffffffc0802024d6: 93 c6 16 00  	xori	a3, a3, 1
ffffffc0802024da: 85 07	addi	a5, a5, 1
ffffffc0802024dc: b6 95	add	a1, a1, a3
ffffffc0802024de: fd f7	bnez	a5, 0xffffffc0802024cc <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x27c>
ffffffc0802024e0: b3 03 e9 00  	add	t2, s2, a4
ffffffc0802024e4: 81 47	li	a5, 0
ffffffc0802024e6: 11 ce	beqz	a2, 0xffffffc080202502 <.LBB21_76>
ffffffc0802024e8: 93 f6 88 ff  	andi	a3, a7, -8
ffffffc0802024ec: 9e 96	add	a3, a3, t2
ffffffc0802024ee: 03 87 06 00  	lb	a4, 0(a3)
ffffffc0802024f2: 85 06	addi	a3, a3, 1
ffffffc0802024f4: 13 27 07 fc  	slti	a4, a4, -64
ffffffc0802024f8: 13 47 17 00  	xori	a4, a4, 1
ffffffc0802024fc: 7d 16	addi	a2, a2, -1
ffffffc0802024fe: ba 97	add	a5, a5, a4
ffffffc080202500: 7d f6	bnez	a2, 0xffffffc0802024ee <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x29e>

ffffffc080202502 <.LBB21_76>:
ffffffc080202502: 17 46 00 00  	auipc	a2, 4
ffffffc080202506: 13 06 66 b9  	addi	a2, a2, -1130
ffffffc08020250a: 18 62	ld	a4, 0(a2)

ffffffc08020250c <.LBB21_77>:
ffffffc08020250c: 17 46 00 00  	auipc	a2, 4
ffffffc080202510: 13 06 46 b9  	addi	a2, a2, -1132
ffffffc080202514: 83 32 06 00  	ld	t0, 0(a2)
ffffffc080202518: 37 16 00 10  	lui	a2, 65537
ffffffc08020251c: 12 06	slli	a2, a2, 4
ffffffc08020251e: 05 06	addi	a2, a2, 1
ffffffc080202520: 42 06	slli	a2, a2, 16
ffffffc080202522: 93 08 16 00  	addi	a7, a2, 1
ffffffc080202526: b3 8f b7 00  	add	t6, a5, a1
ffffffc08020252a: 1d a0	j	0xffffffc080202550 <.LBB21_77+0x44>
ffffffc08020252c: 93 97 3e 00  	slli	a5, t4, 3
ffffffc080202530: be 93	add	t2, t2, a5
ffffffc080202532: 33 03 de 41  	sub	t1, t3, t4
ffffffc080202536: 93 f5 3e 00  	andi	a1, t4, 3
ffffffc08020253a: b3 f7 54 00  	and	a5, s1, t0
ffffffc08020253e: a1 80	srli	s1, s1, 8
ffffffc080202540: b3 f4 54 00  	and	s1, s1, t0
ffffffc080202544: a6 97	add	a5, a5, s1
ffffffc080202546: b3 87 17 03  	mul	a5, a5, a7
ffffffc08020254a: c1 93	srli	a5, a5, 48
ffffffc08020254c: be 9f	add	t6, t6, a5
ffffffc08020254e: a5 ed	bnez	a1, 0xffffffc0802025c6 <.LBB21_77+0xba>
ffffffc080202550: e3 00 03 ec  	beqz	t1, 0xffffffc080202410 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1c0>
ffffffc080202554: 1a 8e	mv	t3, t1
ffffffc080202556: 93 06 00 0c  	li	a3, 192
ffffffc08020255a: 9a 8e	mv	t4, t1
ffffffc08020255c: 63 64 d3 00  	bltu	t1, a3, 0xffffffc080202564 <.LBB21_77+0x58>
ffffffc080202560: 93 0e 00 0c  	li	t4, 192
ffffffc080202564: 93 f7 ce 0f  	andi	a5, t4, 252
ffffffc080202568: 93 96 37 00  	slli	a3, a5, 3
ffffffc08020256c: 33 8f d3 00  	add	t5, t2, a3
ffffffc080202570: 81 44	li	s1, 0
ffffffc080202572: cd df	beqz	a5, 0xffffffc08020252c <.LBB21_77+0x20>
ffffffc080202574: 9e 87	mv	a5, t2
ffffffc080202576: 8c 63	ld	a1, 0(a5)
ffffffc080202578: 93 c6 f5 ff  	not	a3, a1
ffffffc08020257c: 9d 82	srli	a3, a3, 7
ffffffc08020257e: 99 81	srli	a1, a1, 6
ffffffc080202580: 90 67	ld	a2, 8(a5)
ffffffc080202582: d5 8d	or	a1, a1, a3
ffffffc080202584: f9 8d	and	a1, a1, a4
ffffffc080202586: a6 95	add	a1, a1, s1
ffffffc080202588: 93 46 f6 ff  	not	a3, a2
ffffffc08020258c: 9d 82	srli	a3, a3, 7
ffffffc08020258e: 19 82	srli	a2, a2, 6
ffffffc080202590: 84 6b	ld	s1, 16(a5)
ffffffc080202592: 55 8e	or	a2, a2, a3
ffffffc080202594: 79 8e	and	a2, a2, a4
ffffffc080202596: b2 95	add	a1, a1, a2
ffffffc080202598: 13 c6 f4 ff  	not	a2, s1
ffffffc08020259c: 1d 82	srli	a2, a2, 7
ffffffc08020259e: 93 d6 64 00  	srli	a3, s1, 6
ffffffc0802025a2: 84 6f	ld	s1, 24(a5)
ffffffc0802025a4: 55 8e	or	a2, a2, a3
ffffffc0802025a6: 79 8e	and	a2, a2, a4
ffffffc0802025a8: b2 95	add	a1, a1, a2
ffffffc0802025aa: 13 c6 f4 ff  	not	a2, s1
ffffffc0802025ae: 1d 82	srli	a2, a2, 7
ffffffc0802025b0: 93 d6 64 00  	srli	a3, s1, 6
ffffffc0802025b4: 55 8e	or	a2, a2, a3
ffffffc0802025b6: 79 8e	and	a2, a2, a4
ffffffc0802025b8: 93 87 07 02  	addi	a5, a5, 32
ffffffc0802025bc: b3 04 b6 00  	add	s1, a2, a1
ffffffc0802025c0: e3 9b e7 fb  	bne	a5, t5, 0xffffffc080202576 <.LBB21_77+0x6a>
ffffffc0802025c4: a5 b7	j	0xffffffc08020252c <.LBB21_77+0x20>
ffffffc0802025c6: 93 05 00 0c  	li	a1, 192
ffffffc0802025ca: 63 64 be 00  	bltu	t3, a1, 0xffffffc0802025d2 <.LBB21_77+0xc6>
ffffffc0802025ce: 13 0e 00 0c  	li	t3, 192
ffffffc0802025d2: 81 45	li	a1, 0
ffffffc0802025d4: 13 76 3e 00  	andi	a2, t3, 3
ffffffc0802025d8: 93 17 36 00  	slli	a5, a2, 3
ffffffc0802025dc: 03 36 0f 00  	ld	a2, 0(t5)
ffffffc0802025e0: 21 0f	addi	t5, t5, 8
ffffffc0802025e2: 93 46 f6 ff  	not	a3, a2
ffffffc0802025e6: 9d 82	srli	a3, a3, 7
ffffffc0802025e8: 19 82	srli	a2, a2, 6
ffffffc0802025ea: 55 8e	or	a2, a2, a3
ffffffc0802025ec: 79 8e	and	a2, a2, a4
ffffffc0802025ee: e1 17	addi	a5, a5, -8
ffffffc0802025f0: b2 95	add	a1, a1, a2
ffffffc0802025f2: ed f7	bnez	a5, 0xffffffc0802025dc <.LBB21_77+0xd0>
ffffffc0802025f4: 33 f6 55 00  	and	a2, a1, t0
ffffffc0802025f8: a1 81	srli	a1, a1, 8
ffffffc0802025fa: b3 f5 55 00  	and	a1, a1, t0
ffffffc0802025fe: b2 95	add	a1, a1, a2
ffffffc080202600: b3 85 15 03  	mul	a1, a1, a7
ffffffc080202604: c1 91	srli	a1, a1, 48
ffffffc080202606: ae 9f	add	t6, t6, a1
ffffffc080202608: 21 b5	j	0xffffffc080202410 <core::fmt::Formatter::pad::h9cc4017d2a67ccb3+0x1c0>
ffffffc08020260a: 5a 85	mv	a0, s6
ffffffc08020260c: b3 3a 65 01  	sltu	s5, a0, s6
ffffffc080202610: 56 85	mv	a0, s5
ffffffc080202612: a6 60	ld	ra, 72(sp)
ffffffc080202614: 06 64	ld	s0, 64(sp)
ffffffc080202616: e2 74	ld	s1, 56(sp)
ffffffc080202618: 42 79	ld	s2, 48(sp)
ffffffc08020261a: a2 79	ld	s3, 40(sp)
ffffffc08020261c: 02 7a	ld	s4, 32(sp)
ffffffc08020261e: e2 6a	ld	s5, 24(sp)
ffffffc080202620: 42 6b	ld	s6, 16(sp)
ffffffc080202622: a2 6b	ld	s7, 8(sp)
ffffffc080202624: 02 6c	ld	s8, 0(sp)
ffffffc080202626: 61 61	addi	sp, sp, 80
ffffffc080202628: 82 80	ret

ffffffc08020262a <_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$::fmt::h26af117cb2cfde4a>:
ffffffc08020262a: 41 11	addi	sp, sp, -16
ffffffc08020262c: 06 e4	sd	ra, 8(sp)
ffffffc08020262e: 22 e0	sd	s0, 0(sp)
ffffffc080202630: 00 08	addi	s0, sp, 16
ffffffc080202632: 10 65	ld	a2, 8(a0)
ffffffc080202634: 08 61	ld	a0, 0(a0)
ffffffc080202636: 1c 6e	ld	a5, 24(a2)
ffffffc080202638: a2 60	ld	ra, 8(sp)
ffffffc08020263a: 02 64	ld	s0, 0(sp)
ffffffc08020263c: 41 01	addi	sp, sp, 16
ffffffc08020263e: 82 87	jr	a5
ffffffc080202640: 41 11	addi	sp, sp, -16
ffffffc080202642: 06 e4	sd	ra, 8(sp)
ffffffc080202644: 22 e0	sd	s0, 0(sp)
ffffffc080202646: 00 08	addi	s0, sp, 16
ffffffc080202648: 90 75	ld	a2, 40(a1)
ffffffc08020264a: 88 71	ld	a0, 32(a1)
ffffffc08020264c: 1c 6e	ld	a5, 24(a2)

ffffffc08020264e <.LBB23_1>:
ffffffc08020264e: 97 25 00 00  	auipc	a1, 2
ffffffc080202652: 93 85 a5 ea  	addi	a1, a1, -342
ffffffc080202656: 15 46	li	a2, 5
ffffffc080202658: a2 60	ld	ra, 8(sp)
ffffffc08020265a: 02 64	ld	s0, 0(sp)
ffffffc08020265c: 41 01	addi	sp, sp, 16
ffffffc08020265e: 82 87	jr	a5

ffffffc080202660 <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::h1d24ea26744595e7>:
ffffffc080202660: 41 11	addi	sp, sp, -16
ffffffc080202662: 06 e4	sd	ra, 8(sp)
ffffffc080202664: 22 e0	sd	s0, 0(sp)
ffffffc080202666: 00 08	addi	s0, sp, 16
ffffffc080202668: 14 61	ld	a3, 0(a0)
ffffffc08020266a: 10 65	ld	a2, 8(a0)
ffffffc08020266c: 2e 85	mv	a0, a1
ffffffc08020266e: b6 85	mv	a1, a3
ffffffc080202670: a2 60	ld	ra, 8(sp)
ffffffc080202672: 02 64	ld	s0, 0(sp)
ffffffc080202674: 41 01	addi	sp, sp, 16
ffffffc080202676: 17 03 00 00  	auipc	t1, 0
ffffffc08020267a: 67 00 a3 bd  	jr	-1062(t1)

ffffffc08020267e <core::panicking::panic::h2fcd3526658087dd>:
ffffffc08020267e: 5d 71	addi	sp, sp, -80
ffffffc080202680: 86 e4	sd	ra, 72(sp)
ffffffc080202682: a2 e0	sd	s0, 64(sp)
ffffffc080202684: 80 08	addi	s0, sp, 80
ffffffc080202686: 23 30 a4 fe  	sd	a0, -32(s0)
ffffffc08020268a: 23 34 b4 fe  	sd	a1, -24(s0)
ffffffc08020268e: 13 05 04 fe  	addi	a0, s0, -32
ffffffc080202692: 23 38 a4 fa  	sd	a0, -80(s0)
ffffffc080202696: 05 45	li	a0, 1
ffffffc080202698: 23 3c a4 fa  	sd	a0, -72(s0)
ffffffc08020269c: 23 30 04 fc  	sd	zero, -64(s0)

ffffffc0802026a0 <.LBB25_1>:
ffffffc0802026a0: 17 25 00 00  	auipc	a0, 2
ffffffc0802026a4: 13 05 05 55  	addi	a0, a0, 1360
ffffffc0802026a8: 23 38 a4 fc  	sd	a0, -48(s0)
ffffffc0802026ac: 23 3c 04 fc  	sd	zero, -40(s0)
ffffffc0802026b0: 13 05 04 fb  	addi	a0, s0, -80
ffffffc0802026b4: b2 85	mv	a1, a2
ffffffc0802026b6: 97 00 00 00  	auipc	ra, 0
ffffffc0802026ba: e7 80 60 07  	jalr	118(ra)
ffffffc0802026be: 00 00	unimp	

ffffffc0802026c0 <core::panicking::panic_bounds_check::hf306a84940ec22f2>:
ffffffc0802026c0: 59 71	addi	sp, sp, -112
ffffffc0802026c2: 86 f4	sd	ra, 104(sp)
ffffffc0802026c4: a2 f0	sd	s0, 96(sp)
ffffffc0802026c6: 80 18	addi	s0, sp, 112
ffffffc0802026c8: 23 38 a4 f8  	sd	a0, -112(s0)
ffffffc0802026cc: 13 05 00 02  	li	a0, 32
ffffffc0802026d0: 23 3c a4 f8  	sd	a0, -104(s0)
ffffffc0802026d4: 13 05 84 f9  	addi	a0, s0, -104
ffffffc0802026d8: 23 38 a4 fc  	sd	a0, -48(s0)

ffffffc0802026dc <.LBB26_1>:
ffffffc0802026dc: 17 f5 ff ff  	auipc	a0, 1048575
ffffffc0802026e0: 13 05 85 65  	addi	a0, a0, 1624
ffffffc0802026e4: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc0802026e8: 93 05 04 f9  	addi	a1, s0, -112
ffffffc0802026ec: 23 30 b4 fe  	sd	a1, -32(s0)
ffffffc0802026f0: 23 34 a4 fe  	sd	a0, -24(s0)

ffffffc0802026f4 <.LBB26_2>:
ffffffc0802026f4: 17 25 00 00  	auipc	a0, 2
ffffffc0802026f8: 13 05 45 ec  	addi	a0, a0, -316
ffffffc0802026fc: 23 30 a4 fa  	sd	a0, -96(s0)
ffffffc080202700: 09 45	li	a0, 2
ffffffc080202702: 23 34 a4 fa  	sd	a0, -88(s0)
ffffffc080202706: 23 38 04 fa  	sd	zero, -80(s0)
ffffffc08020270a: 93 05 04 fd  	addi	a1, s0, -48
ffffffc08020270e: 23 30 b4 fc  	sd	a1, -64(s0)
ffffffc080202712: 23 34 a4 fc  	sd	a0, -56(s0)

ffffffc080202716 <.LBB26_3>:
ffffffc080202716: 97 25 00 00  	auipc	a1, 2
ffffffc08020271a: 93 85 a5 f7  	addi	a1, a1, -134
ffffffc08020271e: 13 05 04 fa  	addi	a0, s0, -96
ffffffc080202722: 97 00 00 00  	auipc	ra, 0
ffffffc080202726: e7 80 a0 00  	jalr	10(ra)
ffffffc08020272a: 00 00	unimp	

ffffffc08020272c <core::panicking::panic_fmt::hb3aa97d7c990d54f>:
ffffffc08020272c: 39 71	addi	sp, sp, -64
ffffffc08020272e: 06 fc	sd	ra, 56(sp)
ffffffc080202730: 22 f8	sd	s0, 48(sp)
ffffffc080202732: 80 00	addi	s0, sp, 64

ffffffc080202734 <.LBB27_1>:
ffffffc080202734: 17 26 00 00  	auipc	a2, 2
ffffffc080202738: 13 06 c6 4b  	addi	a2, a2, 1212
ffffffc08020273c: 23 34 c4 fc  	sd	a2, -56(s0)

ffffffc080202740 <.LBB27_2>:
ffffffc080202740: 17 26 00 00  	auipc	a2, 2
ffffffc080202744: 13 06 06 dc  	addi	a2, a2, -576
ffffffc080202748: 23 38 c4 fc  	sd	a2, -48(s0)
ffffffc08020274c: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc080202750: 23 30 b4 fe  	sd	a1, -32(s0)
ffffffc080202754: 05 45	li	a0, 1
ffffffc080202756: 23 04 a4 fe  	sb	a0, -24(s0)
ffffffc08020275a: 13 05 84 fc  	addi	a0, s0, -56
ffffffc08020275e: 97 00 00 00  	auipc	ra, 0
ffffffc080202762: e7 80 e0 6b  	jalr	1726(ra)
ffffffc080202766: 00 00	unimp	

ffffffc080202768 <core::result::unwrap_failed::h88e925ce5db4cc37>:
ffffffc080202768: 19 71	addi	sp, sp, -128
ffffffc08020276a: 86 fc	sd	ra, 120(sp)
ffffffc08020276c: a2 f8	sd	s0, 112(sp)
ffffffc08020276e: 00 01	addi	s0, sp, 128
ffffffc080202770: 23 30 a4 f8  	sd	a0, -128(s0)
ffffffc080202774: 13 05 b0 02  	li	a0, 43
ffffffc080202778: 23 34 a4 f8  	sd	a0, -120(s0)
ffffffc08020277c: 23 38 b4 f8  	sd	a1, -112(s0)
ffffffc080202780: 23 3c c4 f8  	sd	a2, -104(s0)
ffffffc080202784: 13 05 04 f8  	addi	a0, s0, -128
ffffffc080202788: 23 38 a4 fc  	sd	a0, -48(s0)

ffffffc08020278c <.LBB28_1>:
ffffffc08020278c: 17 05 00 00  	auipc	a0, 0
ffffffc080202790: 13 05 45 ed  	addi	a0, a0, -300
ffffffc080202794: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc080202798: 13 05 04 f9  	addi	a0, s0, -112
ffffffc08020279c: 23 30 a4 fe  	sd	a0, -32(s0)

ffffffc0802027a0 <.LBB28_2>:
ffffffc0802027a0: 17 05 00 00  	auipc	a0, 0
ffffffc0802027a4: 13 05 a5 e8  	addi	a0, a0, -374
ffffffc0802027a8: 23 34 a4 fe  	sd	a0, -24(s0)

ffffffc0802027ac <.LBB28_3>:
ffffffc0802027ac: 17 25 00 00  	auipc	a0, 2
ffffffc0802027b0: 13 05 45 e3  	addi	a0, a0, -460
ffffffc0802027b4: 23 30 a4 fa  	sd	a0, -96(s0)
ffffffc0802027b8: 09 45	li	a0, 2
ffffffc0802027ba: 23 34 a4 fa  	sd	a0, -88(s0)
ffffffc0802027be: 23 38 04 fa  	sd	zero, -80(s0)
ffffffc0802027c2: 93 05 04 fd  	addi	a1, s0, -48
ffffffc0802027c6: 23 30 b4 fc  	sd	a1, -64(s0)
ffffffc0802027ca: 23 34 a4 fc  	sd	a0, -56(s0)
ffffffc0802027ce: 13 05 04 fa  	addi	a0, s0, -96
ffffffc0802027d2: b6 85	mv	a1, a3
ffffffc0802027d4: 97 00 00 00  	auipc	ra, 0
ffffffc0802027d8: e7 80 80 f5  	jalr	-168(ra)
ffffffc0802027dc: 00 00	unimp	
ffffffc0802027de: 41 11	addi	sp, sp, -16
ffffffc0802027e0: 06 e4	sd	ra, 8(sp)
ffffffc0802027e2: 22 e0	sd	s0, 0(sp)
ffffffc0802027e4: 00 08	addi	s0, sp, 16
ffffffc0802027e6: 41 c2	beqz	a2, 0xffffffc080202866 <.LBB28_3+0xba>
ffffffc0802027e8: ae 86	mv	a3, a1
ffffffc0802027ea: 33 87 c5 00  	add	a4, a1, a2
ffffffc0802027ee: 13 03 f0 0d  	li	t1, 223
ffffffc0802027f2: 13 08 00 0f  	li	a6, 240
ffffffc0802027f6: b7 02 11 00  	lui	t0, 272
ffffffc0802027fa: 85 48	li	a7, 1
ffffffc0802027fc: 01 a8	j	0xffffffc08020280c <.LBB28_3+0x60>
ffffffc0802027fe: 85 06	addi	a3, a3, 1
ffffffc080202800: 81 45	li	a1, 0
ffffffc080202802: 01 46	li	a2, 0
ffffffc080202804: 73 00 00 00  	ecall	
ffffffc080202808: 63 8f e6 04  	beq	a3, a4, 0xffffffc080202866 <.LBB28_3+0xba>
ffffffc08020280c: 83 85 06 00  	lb	a1, 0(a3)
ffffffc080202810: 13 f5 f5 0f  	andi	a0, a1, 255
ffffffc080202814: e3 d5 05 fe  	bgez	a1, 0xffffffc0802027fe <.LBB28_3+0x52>
ffffffc080202818: 03 c6 16 00  	lbu	a2, 1(a3)
ffffffc08020281c: 93 75 f5 01  	andi	a1, a0, 31
ffffffc080202820: 13 76 f6 03  	andi	a2, a2, 63
ffffffc080202824: 63 77 a3 02  	bgeu	t1, a0, 0xffffffc080202852 <.LBB28_3+0xa6>
ffffffc080202828: 83 c7 26 00  	lbu	a5, 2(a3)
ffffffc08020282c: 1a 06	slli	a2, a2, 6
ffffffc08020282e: 93 f7 f7 03  	andi	a5, a5, 63
ffffffc080202832: 5d 8e	or	a2, a2, a5
ffffffc080202834: 63 64 05 03  	bltu	a0, a6, 0xffffffc08020285c <.LBB28_3+0xb0>
ffffffc080202838: 03 c5 36 00  	lbu	a0, 3(a3)
ffffffc08020283c: f6 15	slli	a1, a1, 61
ffffffc08020283e: ad 91	srli	a1, a1, 43
ffffffc080202840: 1a 06	slli	a2, a2, 6
ffffffc080202842: 13 75 f5 03  	andi	a0, a0, 63
ffffffc080202846: 51 8d	or	a0, a0, a2
ffffffc080202848: 4d 8d	or	a0, a0, a1
ffffffc08020284a: 63 0e 55 00  	beq	a0, t0, 0xffffffc080202866 <.LBB28_3+0xba>
ffffffc08020284e: 91 06	addi	a3, a3, 4
ffffffc080202850: 45 bf	j	0xffffffc080202800 <.LBB28_3+0x54>
ffffffc080202852: 89 06	addi	a3, a3, 2
ffffffc080202854: 13 95 65 00  	slli	a0, a1, 6
ffffffc080202858: 51 8d	or	a0, a0, a2
ffffffc08020285a: 5d b7	j	0xffffffc080202800 <.LBB28_3+0x54>
ffffffc08020285c: 8d 06	addi	a3, a3, 3
ffffffc08020285e: 13 95 c5 00  	slli	a0, a1, 12
ffffffc080202862: 51 8d	or	a0, a0, a2
ffffffc080202864: 71 bf	j	0xffffffc080202800 <.LBB28_3+0x54>
ffffffc080202866: 01 45	li	a0, 0
ffffffc080202868: a2 60	ld	ra, 8(sp)
ffffffc08020286a: 02 64	ld	s0, 0(sp)
ffffffc08020286c: 41 01	addi	sp, sp, 16
ffffffc08020286e: 82 80	ret
ffffffc080202870: 01 11	addi	sp, sp, -32
ffffffc080202872: 06 ec	sd	ra, 24(sp)
ffffffc080202874: 22 e8	sd	s0, 16(sp)
ffffffc080202876: 00 10	addi	s0, sp, 32
ffffffc080202878: 1b 85 05 00  	sext.w	a0, a1
ffffffc08020287c: 13 06 00 08  	li	a2, 128
ffffffc080202880: 23 26 04 fe  	sw	zero, -20(s0)
ffffffc080202884: 63 76 c5 00  	bgeu	a0, a2, 0xffffffc080202890 <.LBB28_3+0xe4>
ffffffc080202888: 23 06 b4 fe  	sb	a1, -20(s0)
ffffffc08020288c: 05 45	li	a0, 1
ffffffc08020288e: 51 a8	j	0xffffffc080202922 <.LBB28_3+0x176>
ffffffc080202890: 1b d5 b5 00  	srliw	a0, a1, 11
ffffffc080202894: 19 ed	bnez	a0, 0xffffffc0802028b2 <.LBB28_3+0x106>
ffffffc080202896: 13 d5 65 00  	srli	a0, a1, 6
ffffffc08020289a: 13 65 05 0c  	ori	a0, a0, 192
ffffffc08020289e: 23 06 a4 fe  	sb	a0, -20(s0)
ffffffc0802028a2: 13 f5 f5 03  	andi	a0, a1, 63
ffffffc0802028a6: 13 65 05 08  	ori	a0, a0, 128
ffffffc0802028aa: a3 06 a4 fe  	sb	a0, -19(s0)
ffffffc0802028ae: 09 45	li	a0, 2
ffffffc0802028b0: 8d a8	j	0xffffffc080202922 <.LBB28_3+0x176>
ffffffc0802028b2: 1b d5 05 01  	srliw	a0, a1, 16
ffffffc0802028b6: 05 e9	bnez	a0, 0xffffffc0802028e6 <.LBB28_3+0x13a>
ffffffc0802028b8: 13 95 05 02  	slli	a0, a1, 32
ffffffc0802028bc: 01 91	srli	a0, a0, 32
ffffffc0802028be: 1b d6 c5 00  	srliw	a2, a1, 12
ffffffc0802028c2: 13 66 06 0e  	ori	a2, a2, 224
ffffffc0802028c6: 23 06 c4 fe  	sb	a2, -20(s0)
ffffffc0802028ca: 52 15	slli	a0, a0, 52
ffffffc0802028cc: 69 91	srli	a0, a0, 58
ffffffc0802028ce: 13 65 05 08  	ori	a0, a0, 128
ffffffc0802028d2: a3 06 a4 fe  	sb	a0, -19(s0)
ffffffc0802028d6: 13 f5 f5 03  	andi	a0, a1, 63
ffffffc0802028da: 13 65 05 08  	ori	a0, a0, 128
ffffffc0802028de: 23 07 a4 fe  	sb	a0, -18(s0)
ffffffc0802028e2: 0d 45	li	a0, 3
ffffffc0802028e4: 3d a8	j	0xffffffc080202922 <.LBB28_3+0x176>
ffffffc0802028e6: 13 95 05 02  	slli	a0, a1, 32
ffffffc0802028ea: 01 91	srli	a0, a0, 32
ffffffc0802028ec: 13 16 b5 02  	slli	a2, a0, 43
ffffffc0802028f0: 75 92	srli	a2, a2, 61
ffffffc0802028f2: 13 66 06 0f  	ori	a2, a2, 240
ffffffc0802028f6: 23 06 c4 fe  	sb	a2, -20(s0)
ffffffc0802028fa: 13 16 e5 02  	slli	a2, a0, 46
ffffffc0802028fe: 69 92	srli	a2, a2, 58
ffffffc080202900: 13 66 06 08  	ori	a2, a2, 128
ffffffc080202904: a3 06 c4 fe  	sb	a2, -19(s0)
ffffffc080202908: 52 15	slli	a0, a0, 52
ffffffc08020290a: 69 91	srli	a0, a0, 58
ffffffc08020290c: 13 65 05 08  	ori	a0, a0, 128
ffffffc080202910: 23 07 a4 fe  	sb	a0, -18(s0)
ffffffc080202914: 13 f5 f5 03  	andi	a0, a1, 63
ffffffc080202918: 13 65 05 08  	ori	a0, a0, 128
ffffffc08020291c: a3 07 a4 fe  	sb	a0, -17(s0)
ffffffc080202920: 11 45	li	a0, 4
ffffffc080202922: 93 06 c4 fe  	addi	a3, s0, -20
ffffffc080202926: 33 87 a6 00  	add	a4, a3, a0
ffffffc08020292a: 13 03 f0 0d  	li	t1, 223
ffffffc08020292e: 13 08 00 0f  	li	a6, 240
ffffffc080202932: b7 02 11 00  	lui	t0, 272
ffffffc080202936: 85 48	li	a7, 1
ffffffc080202938: 01 a8	j	0xffffffc080202948 <.LBB28_3+0x19c>
ffffffc08020293a: 85 06	addi	a3, a3, 1
ffffffc08020293c: 81 45	li	a1, 0
ffffffc08020293e: 01 46	li	a2, 0
ffffffc080202940: 73 00 00 00  	ecall	
ffffffc080202944: 63 8f e6 04  	beq	a3, a4, 0xffffffc0802029a2 <.LBB28_3+0x1f6>
ffffffc080202948: 83 85 06 00  	lb	a1, 0(a3)
ffffffc08020294c: 13 f5 f5 0f  	andi	a0, a1, 255
ffffffc080202950: e3 d5 05 fe  	bgez	a1, 0xffffffc08020293a <.LBB28_3+0x18e>
ffffffc080202954: 03 c6 16 00  	lbu	a2, 1(a3)
ffffffc080202958: 93 75 f5 01  	andi	a1, a0, 31
ffffffc08020295c: 13 76 f6 03  	andi	a2, a2, 63
ffffffc080202960: 63 77 a3 02  	bgeu	t1, a0, 0xffffffc08020298e <.LBB28_3+0x1e2>
ffffffc080202964: 83 c7 26 00  	lbu	a5, 2(a3)
ffffffc080202968: 1a 06	slli	a2, a2, 6
ffffffc08020296a: 93 f7 f7 03  	andi	a5, a5, 63
ffffffc08020296e: 5d 8e	or	a2, a2, a5
ffffffc080202970: 63 64 05 03  	bltu	a0, a6, 0xffffffc080202998 <.LBB28_3+0x1ec>
ffffffc080202974: 03 c5 36 00  	lbu	a0, 3(a3)
ffffffc080202978: f6 15	slli	a1, a1, 61
ffffffc08020297a: ad 91	srli	a1, a1, 43
ffffffc08020297c: 1a 06	slli	a2, a2, 6
ffffffc08020297e: 13 75 f5 03  	andi	a0, a0, 63
ffffffc080202982: 51 8d	or	a0, a0, a2
ffffffc080202984: 4d 8d	or	a0, a0, a1
ffffffc080202986: 63 0e 55 00  	beq	a0, t0, 0xffffffc0802029a2 <.LBB28_3+0x1f6>
ffffffc08020298a: 91 06	addi	a3, a3, 4
ffffffc08020298c: 45 bf	j	0xffffffc08020293c <.LBB28_3+0x190>
ffffffc08020298e: 89 06	addi	a3, a3, 2
ffffffc080202990: 13 95 65 00  	slli	a0, a1, 6
ffffffc080202994: 51 8d	or	a0, a0, a2
ffffffc080202996: 5d b7	j	0xffffffc08020293c <.LBB28_3+0x190>
ffffffc080202998: 8d 06	addi	a3, a3, 3
ffffffc08020299a: 13 95 c5 00  	slli	a0, a1, 12
ffffffc08020299e: 51 8d	or	a0, a0, a2
ffffffc0802029a0: 71 bf	j	0xffffffc08020293c <.LBB28_3+0x190>
ffffffc0802029a2: 01 45	li	a0, 0
ffffffc0802029a4: e2 60	ld	ra, 24(sp)
ffffffc0802029a6: 42 64	ld	s0, 16(sp)
ffffffc0802029a8: 05 61	addi	sp, sp, 32
ffffffc0802029aa: 82 80	ret
ffffffc0802029ac: 5d 71	addi	sp, sp, -80
ffffffc0802029ae: 86 e4	sd	ra, 72(sp)
ffffffc0802029b0: a2 e0	sd	s0, 64(sp)
ffffffc0802029b2: 80 08	addi	s0, sp, 80
ffffffc0802029b4: 08 61	ld	a0, 0(a0)
ffffffc0802029b6: 90 75	ld	a2, 40(a1)
ffffffc0802029b8: 94 71	ld	a3, 32(a1)
ffffffc0802029ba: 23 3c a4 fa  	sd	a0, -72(s0)
ffffffc0802029be: 23 34 c4 fe  	sd	a2, -24(s0)
ffffffc0802029c2: 23 30 d4 fe  	sd	a3, -32(s0)
ffffffc0802029c6: 88 6d	ld	a0, 24(a1)
ffffffc0802029c8: 90 69	ld	a2, 16(a1)
ffffffc0802029ca: 94 65	ld	a3, 8(a1)
ffffffc0802029cc: 8c 61	ld	a1, 0(a1)
ffffffc0802029ce: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc0802029d2: 23 38 c4 fc  	sd	a2, -48(s0)
ffffffc0802029d6: 23 34 d4 fc  	sd	a3, -56(s0)
ffffffc0802029da: 23 30 b4 fc  	sd	a1, -64(s0)

ffffffc0802029de <.LBB31_1>:
ffffffc0802029de: 97 25 00 00  	auipc	a1, 2
ffffffc0802029e2: 93 85 a5 cc  	addi	a1, a1, -822
ffffffc0802029e6: 13 05 84 fb  	addi	a0, s0, -72
ffffffc0802029ea: 13 06 04 fc  	addi	a2, s0, -64
ffffffc0802029ee: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc0802029f2: e7 80 20 3e  	jalr	994(ra)
ffffffc0802029f6: a6 60	ld	ra, 72(sp)
ffffffc0802029f8: 06 64	ld	s0, 64(sp)
ffffffc0802029fa: 61 61	addi	sp, sp, 80
ffffffc0802029fc: 82 80	ret

ffffffc0802029fe <klog::sbi::shutdown::h2b12263c9d107986>:
ffffffc0802029fe: 19 71	addi	sp, sp, -128
ffffffc080202a00: 86 fc	sd	ra, 120(sp)
ffffffc080202a02: a2 f8	sd	s0, 112(sp)
ffffffc080202a04: 00 01	addi	s0, sp, 128
ffffffc080202a06: a1 48	li	a7, 8
ffffffc080202a08: 81 45	li	a1, 0
ffffffc080202a0a: 01 46	li	a2, 0
ffffffc080202a0c: 01 45	li	a0, 0
ffffffc080202a0e: 73 00 00 00  	ecall	

ffffffc080202a12 <.LBB32_1>:
ffffffc080202a12: 17 25 00 00  	auipc	a0, 2
ffffffc080202a16: 13 05 e5 d5  	addi	a0, a0, -674
ffffffc080202a1a: 23 30 a4 fc  	sd	a0, -64(s0)
ffffffc080202a1e: 05 45	li	a0, 1
ffffffc080202a20: 23 34 a4 fc  	sd	a0, -56(s0)
ffffffc080202a24: 23 38 04 fc  	sd	zero, -48(s0)

ffffffc080202a28 <.LBB32_2>:
ffffffc080202a28: 97 25 00 00  	auipc	a1, 2
ffffffc080202a2c: 93 85 85 1c  	addi	a1, a1, 456
ffffffc080202a30: 23 30 b4 fe  	sd	a1, -32(s0)
ffffffc080202a34: 23 34 04 fe  	sd	zero, -24(s0)
ffffffc080202a38: 93 05 04 fc  	addi	a1, s0, -64
ffffffc080202a3c: 23 38 b4 fa  	sd	a1, -80(s0)

ffffffc080202a40 <.LBB32_3>:
ffffffc080202a40: 97 f5 ff ff  	auipc	a1, 1048575
ffffffc080202a44: 93 85 05 55  	addi	a1, a1, 1360
ffffffc080202a48: 23 3c b4 fa  	sd	a1, -72(s0)

ffffffc080202a4c <.LBB32_4>:
ffffffc080202a4c: 97 25 00 00  	auipc	a1, 2
ffffffc080202a50: 93 85 45 cf  	addi	a1, a1, -780
ffffffc080202a54: 23 30 b4 f8  	sd	a1, -128(s0)
ffffffc080202a58: 23 34 a4 f8  	sd	a0, -120(s0)
ffffffc080202a5c: 23 38 04 f8  	sd	zero, -112(s0)
ffffffc080202a60: 93 05 04 fb  	addi	a1, s0, -80
ffffffc080202a64: 23 30 b4 fa  	sd	a1, -96(s0)
ffffffc080202a68: 23 34 a4 fa  	sd	a0, -88(s0)

ffffffc080202a6c <.LBB32_5>:
ffffffc080202a6c: 97 25 00 00  	auipc	a1, 2
ffffffc080202a70: 93 85 45 d3  	addi	a1, a1, -716
ffffffc080202a74: 13 05 04 f8  	addi	a0, s0, -128
ffffffc080202a78: 97 00 00 00  	auipc	ra, 0
ffffffc080202a7c: e7 80 40 cb  	jalr	-844(ra)
ffffffc080202a80: 00 00	unimp	
ffffffc080202a82: 41 11	addi	sp, sp, -16
ffffffc080202a84: 06 e4	sd	ra, 8(sp)
ffffffc080202a86: 22 e0	sd	s0, 0(sp)
ffffffc080202a88: 00 08	addi	s0, sp, 16
ffffffc080202a8a: 88 61	ld	a0, 0(a1)
ffffffc080202a8c: 13 35 55 00  	sltiu	a0, a0, 5
ffffffc080202a90: a2 60	ld	ra, 8(sp)
ffffffc080202a92: 02 64	ld	s0, 0(sp)
ffffffc080202a94: 41 01	addi	sp, sp, 16
ffffffc080202a96: 82 80	ret
ffffffc080202a98: 55 71	addi	sp, sp, -208
ffffffc080202a9a: 86 e5	sd	ra, 200(sp)
ffffffc080202a9c: a2 e1	sd	s0, 192(sp)
ffffffc080202a9e: 80 09	addi	s0, sp, 208
ffffffc080202aa0: 88 61	ld	a0, 0(a1)
ffffffc080202aa2: 11 46	li	a2, 4
ffffffc080202aa4: 63 67 a6 10  	bltu	a2, a0, 0xffffffc080202bb2 <.LBB34_23+0x1a>
ffffffc080202aa8: 09 46	li	a2, 2
ffffffc080202aaa: 63 47 a6 00  	blt	a2, a0, 0xffffffc080202ab8 <.LBB32_5+0x4c>
ffffffc080202aae: 05 46	li	a2, 1
ffffffc080202ab0: 63 1a c5 00  	bne	a0, a2, 0xffffffc080202ac4 <.LBB32_5+0x58>
ffffffc080202ab4: 7d 46	li	a2, 31
ffffffc080202ab6: 21 a8	j	0xffffffc080202ace <.LBB32_5+0x62>
ffffffc080202ab8: 0d 46	li	a2, 3
ffffffc080202aba: 63 18 c5 00  	bne	a0, a2, 0xffffffc080202aca <.LBB32_5+0x5e>
ffffffc080202abe: 13 06 20 02  	li	a2, 34
ffffffc080202ac2: 31 a0	j	0xffffffc080202ace <.LBB32_5+0x62>
ffffffc080202ac4: 13 06 d0 05  	li	a2, 93
ffffffc080202ac8: 19 a0	j	0xffffffc080202ace <.LBB32_5+0x62>
ffffffc080202aca: 13 06 00 02  	li	a2, 32
ffffffc080202ace: 23 2a c4 f2  	sw	a2, -204(s0)
ffffffc080202ad2: b0 71	ld	a2, 96(a1)
ffffffc080202ad4: 89 46	li	a3, 2
ffffffc080202ad6: 23 34 a4 f8  	sd	a0, -120(s0)
ffffffc080202ada: 63 00 d6 0e  	beq	a2, a3, 0xffffffc080202bba <.LBB34_24>
ffffffc080202ade: a8 79	ld	a0, 112(a1)
ffffffc080202ae0: b0 75	ld	a2, 104(a1)
ffffffc080202ae2: b4 5d	lw	a3, 120(a1)
ffffffc080202ae4: 23 38 c4 f8  	sd	a2, -112(s0)
ffffffc080202ae8: 23 3c a4 f8  	sd	a0, -104(s0)
ffffffc080202aec: e5 c2	beqz	a3, 0xffffffc080202bcc <.LBB34_26>
ffffffc080202aee: e8 5d	lw	a0, 124(a1)
ffffffc080202af0: 23 22 a4 fa  	sw	a0, -92(s0)
ffffffc080202af4: 13 85 85 01  	addi	a0, a1, 24
ffffffc080202af8: 23 34 a4 fa  	sd	a0, -88(s0)
ffffffc080202afc: 13 05 44 f3  	addi	a0, s0, -204
ffffffc080202b00: 23 3c a4 f2  	sd	a0, -200(s0)

ffffffc080202b04 <.LBB34_16>:
ffffffc080202b04: 17 f5 ff ff  	auipc	a0, 1048575
ffffffc080202b08: 13 05 05 1e  	addi	a0, a0, 480
ffffffc080202b0c: 23 30 a4 f4  	sd	a0, -192(s0)
ffffffc080202b10: 13 05 84 f8  	addi	a0, s0, -120
ffffffc080202b14: 23 34 a4 f4  	sd	a0, -184(s0)

ffffffc080202b18 <.LBB34_17>:
ffffffc080202b18: 17 05 00 00  	auipc	a0, 0
ffffffc080202b1c: 13 05 05 17  	addi	a0, a0, 368
ffffffc080202b20: 23 38 a4 f4  	sd	a0, -176(s0)
ffffffc080202b24: 13 05 04 f9  	addi	a0, s0, -112
ffffffc080202b28: 23 3c a4 f4  	sd	a0, -168(s0)

ffffffc080202b2c <.LBB34_18>:
ffffffc080202b2c: 17 05 00 00  	auipc	a0, 0
ffffffc080202b30: 13 05 45 b3  	addi	a0, a0, -1228
ffffffc080202b34: 23 30 a4 f6  	sd	a0, -160(s0)
ffffffc080202b38: 13 05 44 fa  	addi	a0, s0, -92
ffffffc080202b3c: 23 34 a4 f6  	sd	a0, -152(s0)

ffffffc080202b40 <.LBB34_19>:
ffffffc080202b40: 17 f5 ff ff  	auipc	a0, 1048575
ffffffc080202b44: 13 05 65 1d  	addi	a0, a0, 470
ffffffc080202b48: 23 38 a4 f6  	sd	a0, -144(s0)
ffffffc080202b4c: 13 05 84 fa  	addi	a0, s0, -88
ffffffc080202b50: 23 3c a4 f6  	sd	a0, -136(s0)

ffffffc080202b54 <.LBB34_20>:
ffffffc080202b54: 17 05 00 00  	auipc	a0, 0
ffffffc080202b58: 13 05 65 3d  	addi	a0, a0, 982
ffffffc080202b5c: 23 30 a4 f8  	sd	a0, -128(s0)
ffffffc080202b60: 13 05 84 fe  	addi	a0, s0, -24
ffffffc080202b64: 23 38 a4 fa  	sd	a0, -80(s0)

ffffffc080202b68 <.LBB34_21>:
ffffffc080202b68: 17 25 00 00  	auipc	a0, 2
ffffffc080202b6c: 13 05 05 c6  	addi	a0, a0, -928
ffffffc080202b70: 23 3c a4 fa  	sd	a0, -72(s0)
ffffffc080202b74: 19 45	li	a0, 6
ffffffc080202b76: 23 30 a4 fc  	sd	a0, -64(s0)

ffffffc080202b7a <.LBB34_22>:
ffffffc080202b7a: 17 25 00 00  	auipc	a0, 2
ffffffc080202b7e: 13 05 e5 ca  	addi	a0, a0, -850
ffffffc080202b82: 23 34 a4 fc  	sd	a0, -56(s0)
ffffffc080202b86: 15 45	li	a0, 5
ffffffc080202b88: 23 38 a4 fc  	sd	a0, -48(s0)
ffffffc080202b8c: 93 05 84 f3  	addi	a1, s0, -200
ffffffc080202b90: 23 3c b4 fc  	sd	a1, -40(s0)
ffffffc080202b94: 23 30 a4 fe  	sd	a0, -32(s0)

ffffffc080202b98 <.LBB34_23>:
ffffffc080202b98: 97 25 00 00  	auipc	a1, 2
ffffffc080202b9c: 93 85 05 b1  	addi	a1, a1, -1264
ffffffc080202ba0: 13 05 04 fb  	addi	a0, s0, -80
ffffffc080202ba4: 13 06 84 fb  	addi	a2, s0, -72
ffffffc080202ba8: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080202bac: e7 80 80 22  	jalr	552(ra)
ffffffc080202bb0: 0d ed	bnez	a0, 0xffffffc080202bea <.LBB34_28>
ffffffc080202bb2: ae 60	ld	ra, 200(sp)
ffffffc080202bb4: 0e 64	ld	s0, 192(sp)
ffffffc080202bb6: 69 61	addi	sp, sp, 208
ffffffc080202bb8: 82 80	ret

ffffffc080202bba <.LBB34_24>:
ffffffc080202bba: 17 25 00 00  	auipc	a0, 2
ffffffc080202bbe: 13 05 d5 11  	addi	a0, a0, 285

ffffffc080202bc2 <.LBB34_25>:
ffffffc080202bc2: 17 26 00 00  	auipc	a2, 2
ffffffc080202bc6: 13 06 66 d9  	addi	a2, a2, -618
ffffffc080202bca: 09 a8	j	0xffffffc080202bdc <.LBB34_27+0x8>

ffffffc080202bcc <.LBB34_26>:
ffffffc080202bcc: 17 25 00 00  	auipc	a0, 2
ffffffc080202bd0: 13 05 b5 10  	addi	a0, a0, 267

ffffffc080202bd4 <.LBB34_27>:
ffffffc080202bd4: 17 26 00 00  	auipc	a2, 2
ffffffc080202bd8: 13 06 c6 d6  	addi	a2, a2, -660
ffffffc080202bdc: 93 05 b0 02  	li	a1, 43
ffffffc080202be0: 97 00 00 00  	auipc	ra, 0
ffffffc080202be4: e7 80 e0 a9  	jalr	-1378(ra)
ffffffc080202be8: 00 00	unimp	

ffffffc080202bea <.LBB34_28>:
ffffffc080202bea: 17 25 00 00  	auipc	a0, 2
ffffffc080202bee: 13 05 e5 e5  	addi	a0, a0, -418

ffffffc080202bf2 <.LBB34_29>:
ffffffc080202bf2: 17 26 00 00  	auipc	a2, 2
ffffffc080202bf6: 13 06 66 ae  	addi	a2, a2, -1306

ffffffc080202bfa <.LBB34_30>:
ffffffc080202bfa: 97 26 00 00  	auipc	a3, 2
ffffffc080202bfe: 93 86 e6 af  	addi	a3, a3, -1282
ffffffc080202c02: 93 05 84 fe  	addi	a1, s0, -24
ffffffc080202c06: 97 00 00 00  	auipc	ra, 0
ffffffc080202c0a: e7 80 20 b6  	jalr	-1182(ra)
ffffffc080202c0e: 00 00	unimp	
ffffffc080202c10: 19 71	addi	sp, sp, -128
ffffffc080202c12: 86 fc	sd	ra, 120(sp)
ffffffc080202c14: a2 f8	sd	s0, 112(sp)
ffffffc080202c16: 00 01	addi	s0, sp, 128

ffffffc080202c18 <.LBB35_1>:
ffffffc080202c18: 17 25 00 00  	auipc	a0, 2
ffffffc080202c1c: 13 05 85 db  	addi	a0, a0, -584
ffffffc080202c20: 23 30 a4 fc  	sd	a0, -64(s0)
ffffffc080202c24: 05 45	li	a0, 1
ffffffc080202c26: 23 34 a4 fc  	sd	a0, -56(s0)
ffffffc080202c2a: 23 38 04 fc  	sd	zero, -48(s0)

ffffffc080202c2e <.LBB35_2>:
ffffffc080202c2e: 97 25 00 00  	auipc	a1, 2
ffffffc080202c32: 93 85 25 fc  	addi	a1, a1, -62
ffffffc080202c36: 23 30 b4 fe  	sd	a1, -32(s0)
ffffffc080202c3a: 23 34 04 fe  	sd	zero, -24(s0)
ffffffc080202c3e: 93 05 04 fc  	addi	a1, s0, -64
ffffffc080202c42: 23 38 b4 fa  	sd	a1, -80(s0)

ffffffc080202c46 <.LBB35_3>:
ffffffc080202c46: 97 f5 ff ff  	auipc	a1, 1048575
ffffffc080202c4a: 93 85 a5 34  	addi	a1, a1, 842
ffffffc080202c4e: 23 3c b4 fa  	sd	a1, -72(s0)

ffffffc080202c52 <.LBB35_4>:
ffffffc080202c52: 97 25 00 00  	auipc	a1, 2
ffffffc080202c56: 93 85 65 d3  	addi	a1, a1, -714
ffffffc080202c5a: 23 30 b4 f8  	sd	a1, -128(s0)
ffffffc080202c5e: 23 34 a4 f8  	sd	a0, -120(s0)
ffffffc080202c62: 23 38 04 f8  	sd	zero, -112(s0)
ffffffc080202c66: 93 05 04 fb  	addi	a1, s0, -80
ffffffc080202c6a: 23 30 b4 fa  	sd	a1, -96(s0)
ffffffc080202c6e: 23 34 a4 fa  	sd	a0, -88(s0)

ffffffc080202c72 <.LBB35_5>:
ffffffc080202c72: 97 25 00 00  	auipc	a1, 2
ffffffc080202c76: 93 85 e5 d6  	addi	a1, a1, -658
ffffffc080202c7a: 13 05 04 f8  	addi	a0, s0, -128
ffffffc080202c7e: 97 00 00 00  	auipc	ra, 0
ffffffc080202c82: e7 80 e0 aa  	jalr	-1362(ra)
ffffffc080202c86: 00 00	unimp	

ffffffc080202c88 <_$LT$log..Level$u20$as$u20$core..fmt..Display$GT$::fmt::hdcd570d8b8ea9bad>:
ffffffc080202c88: 41 11	addi	sp, sp, -16
ffffffc080202c8a: 06 e4	sd	ra, 8(sp)
ffffffc080202c8c: 22 e0	sd	s0, 0(sp)
ffffffc080202c8e: 00 08	addi	s0, sp, 16
ffffffc080202c90: 08 61	ld	a0, 0(a0)
ffffffc080202c92: 12 05	slli	a0, a0, 4

ffffffc080202c94 <.LBB36_1>:
ffffffc080202c94: 17 26 00 00  	auipc	a2, 2
ffffffc080202c98: 13 06 46 fc  	addi	a2, a2, -60
ffffffc080202c9c: 32 95	add	a0, a0, a2
ffffffc080202c9e: 14 61	ld	a3, 0(a0)
ffffffc080202ca0: 10 65	ld	a2, 8(a0)
ffffffc080202ca2: 2e 85	mv	a0, a1
ffffffc080202ca4: b6 85	mv	a1, a3
ffffffc080202ca6: a2 60	ld	ra, 8(sp)
ffffffc080202ca8: 02 64	ld	s0, 0(sp)
ffffffc080202caa: 41 01	addi	sp, sp, 16
ffffffc080202cac: 17 f3 ff ff  	auipc	t1, 1048575
ffffffc080202cb0: 67 00 43 5a  	jr	1444(t1)
ffffffc080202cb4: 41 11	addi	sp, sp, -16
ffffffc080202cb6: 06 e4	sd	ra, 8(sp)
ffffffc080202cb8: 22 e0	sd	s0, 0(sp)
ffffffc080202cba: 00 08	addi	s0, sp, 16
ffffffc080202cbc: 01 45	li	a0, 0
ffffffc080202cbe: a2 60	ld	ra, 8(sp)
ffffffc080202cc0: 02 64	ld	s0, 0(sp)
ffffffc080202cc2: 41 01	addi	sp, sp, 16
ffffffc080202cc4: 82 80	ret
ffffffc080202cc6: 41 11	addi	sp, sp, -16
ffffffc080202cc8: 06 e4	sd	ra, 8(sp)
ffffffc080202cca: 22 e0	sd	s0, 0(sp)
ffffffc080202ccc: 00 08	addi	s0, sp, 16
ffffffc080202cce: a2 60	ld	ra, 8(sp)
ffffffc080202cd0: 02 64	ld	s0, 0(sp)
ffffffc080202cd2: 41 01	addi	sp, sp, 16
ffffffc080202cd4: 82 80	ret
ffffffc080202cd6: 41 11	addi	sp, sp, -16
ffffffc080202cd8: 06 e4	sd	ra, 8(sp)
ffffffc080202cda: 22 e0	sd	s0, 0(sp)
ffffffc080202cdc: 00 08	addi	s0, sp, 16
ffffffc080202cde: a2 60	ld	ra, 8(sp)
ffffffc080202ce0: 02 64	ld	s0, 0(sp)
ffffffc080202ce2: 41 01	addi	sp, sp, 16
ffffffc080202ce4: 82 80	ret
ffffffc080202ce6: 41 11	addi	sp, sp, -16
ffffffc080202ce8: 06 e4	sd	ra, 8(sp)
ffffffc080202cea: 22 e0	sd	s0, 0(sp)
ffffffc080202cec: 00 08	addi	s0, sp, 16
ffffffc080202cee: a2 60	ld	ra, 8(sp)
ffffffc080202cf0: 02 64	ld	s0, 0(sp)
ffffffc080202cf2: 41 01	addi	sp, sp, 16
ffffffc080202cf4: 82 80	ret
ffffffc080202cf6: 35 71	addi	sp, sp, -160
ffffffc080202cf8: 06 ed	sd	ra, 152(sp)
ffffffc080202cfa: 22 e9	sd	s0, 144(sp)
ffffffc080202cfc: 26 e5	sd	s1, 136(sp)
ffffffc080202cfe: 4a e1	sd	s2, 128(sp)
ffffffc080202d00: ce fc	sd	s3, 120(sp)
ffffffc080202d02: d2 f8	sd	s4, 112(sp)
ffffffc080202d04: d6 f4	sd	s5, 104(sp)
ffffffc080202d06: da f0	sd	s6, 96(sp)
ffffffc080202d08: 00 11	addi	s0, sp, 160
ffffffc080202d0a: ae 84	mv	s1, a1
ffffffc080202d0c: 83 ba 85 02  	ld	s5, 40(a1)
ffffffc080202d10: 03 b9 05 02  	ld	s2, 32(a1)
ffffffc080202d14: 03 ba 8a 01  	ld	s4, 24(s5)

ffffffc080202d18 <.LBB41_9>:
ffffffc080202d18: 97 25 00 00  	auipc	a1, 2
ffffffc080202d1c: 93 85 05 fa  	addi	a1, a1, -96
ffffffc080202d20: 39 46	li	a2, 14
ffffffc080202d22: 4a 85	mv	a0, s2
ffffffc080202d24: 02 9a	jalr	s4
ffffffc080202d26: 85 49	li	s3, 1
ffffffc080202d28: 79 ed	bnez	a0, 0xffffffc080202e06 <.LBB41_16+0x10>
ffffffc080202d2a: 03 eb 04 03  	lwu	s6, 48(s1)
ffffffc080202d2e: 13 75 4b 00  	andi	a0, s6, 4
ffffffc080202d32: 1d e5	bnez	a0, 0xffffffc080202d60 <.LBB41_12>

ffffffc080202d34 <.LBB41_10>:
ffffffc080202d34: 97 15 00 00  	auipc	a1, 1
ffffffc080202d38: 93 85 65 66  	addi	a1, a1, 1638
ffffffc080202d3c: 05 46	li	a2, 1
ffffffc080202d3e: 85 49	li	s3, 1
ffffffc080202d40: 4a 85	mv	a0, s2
ffffffc080202d42: 02 9a	jalr	s4
ffffffc080202d44: 69 e1	bnez	a0, 0xffffffc080202e06 <.LBB41_16+0x10>

ffffffc080202d46 <.LBB41_11>:
ffffffc080202d46: 97 25 00 00  	auipc	a1, 2
ffffffc080202d4a: 93 85 05 f8  	addi	a1, a1, -128
ffffffc080202d4e: 09 46	li	a2, 2
ffffffc080202d50: 26 85	mv	a0, s1
ffffffc080202d52: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080202d56: e7 80 e0 4f  	jalr	1278(ra)
ffffffc080202d5a: 85 49	li	s3, 1
ffffffc080202d5c: 49 cd	beqz	a0, 0xffffffc080202df6 <.LBB41_16>
ffffffc080202d5e: 65 a0	j	0xffffffc080202e06 <.LBB41_16+0x10>

ffffffc080202d60 <.LBB41_12>:
ffffffc080202d60: 97 15 00 00  	auipc	a1, 1
ffffffc080202d64: 93 85 85 63  	addi	a1, a1, 1592
ffffffc080202d68: 09 46	li	a2, 2
ffffffc080202d6a: 4a 85	mv	a0, s2
ffffffc080202d6c: 02 9a	jalr	s4
ffffffc080202d6e: 41 ed	bnez	a0, 0xffffffc080202e06 <.LBB41_16+0x10>
ffffffc080202d70: 85 49	li	s3, 1
ffffffc080202d72: a3 0f 34 f7  	sb	s3, -129(s0)
ffffffc080202d76: 23 30 24 f7  	sd	s2, -160(s0)
ffffffc080202d7a: 23 34 54 f7  	sd	s5, -152(s0)
ffffffc080202d7e: 13 05 f4 f7  	addi	a0, s0, -129
ffffffc080202d82: 23 38 a4 f6  	sd	a0, -144(s0)
ffffffc080202d86: c8 58	lw	a0, 52(s1)
ffffffc080202d88: 83 85 84 03  	lb	a1, 56(s1)
ffffffc080202d8c: 90 60	ld	a2, 0(s1)
ffffffc080202d8e: 94 64	ld	a3, 8(s1)
ffffffc080202d90: 98 68	ld	a4, 16(s1)
ffffffc080202d92: 9c 6c	ld	a5, 24(s1)
ffffffc080202d94: 23 28 64 fb  	sw	s6, -80(s0)
ffffffc080202d98: 23 2a a4 fa  	sw	a0, -76(s0)
ffffffc080202d9c: 23 0c b4 fa  	sb	a1, -72(s0)
ffffffc080202da0: 23 30 c4 f8  	sd	a2, -128(s0)
ffffffc080202da4: 23 34 d4 f8  	sd	a3, -120(s0)
ffffffc080202da8: 23 38 e4 f8  	sd	a4, -112(s0)
ffffffc080202dac: 23 3c f4 f8  	sd	a5, -104(s0)
ffffffc080202db0: 13 05 04 f6  	addi	a0, s0, -160
ffffffc080202db4: 23 30 a4 fa  	sd	a0, -96(s0)

ffffffc080202db8 <.LBB41_13>:
ffffffc080202db8: 17 15 00 00  	auipc	a0, 1
ffffffc080202dbc: 13 05 05 71  	addi	a0, a0, 1808
ffffffc080202dc0: 23 34 a4 fa  	sd	a0, -88(s0)

ffffffc080202dc4 <.LBB41_14>:
ffffffc080202dc4: 97 25 00 00  	auipc	a1, 2
ffffffc080202dc8: 93 85 25 f0  	addi	a1, a1, -254
ffffffc080202dcc: 13 05 04 f8  	addi	a0, s0, -128
ffffffc080202dd0: 09 46	li	a2, 2
ffffffc080202dd2: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080202dd6: e7 80 e0 47  	jalr	1150(ra)
ffffffc080202dda: 15 e5	bnez	a0, 0xffffffc080202e06 <.LBB41_16+0x10>

ffffffc080202ddc <.LBB41_15>:
ffffffc080202ddc: 97 15 00 00  	auipc	a1, 1
ffffffc080202de0: 93 85 a5 5b  	addi	a1, a1, 1466
ffffffc080202de4: 13 05 04 f6  	addi	a0, s0, -160
ffffffc080202de8: 09 46	li	a2, 2
ffffffc080202dea: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080202dee: e7 80 60 8f  	jalr	-1802(ra)
ffffffc080202df2: 85 49	li	s3, 1
ffffffc080202df4: 09 e9	bnez	a0, 0xffffffc080202e06 <.LBB41_16+0x10>

ffffffc080202df6 <.LBB41_16>:
ffffffc080202df6: 97 15 00 00  	auipc	a1, 1
ffffffc080202dfa: 93 85 55 5a  	addi	a1, a1, 1445
ffffffc080202dfe: 05 46	li	a2, 1
ffffffc080202e00: 4a 85	mv	a0, s2
ffffffc080202e02: 02 9a	jalr	s4
ffffffc080202e04: aa 89	mv	s3, a0
ffffffc080202e06: 4e 85	mv	a0, s3
ffffffc080202e08: ea 60	ld	ra, 152(sp)
ffffffc080202e0a: 4a 64	ld	s0, 144(sp)
ffffffc080202e0c: aa 64	ld	s1, 136(sp)
ffffffc080202e0e: 0a 69	ld	s2, 128(sp)
ffffffc080202e10: e6 79	ld	s3, 120(sp)
ffffffc080202e12: 46 7a	ld	s4, 112(sp)
ffffffc080202e14: a6 7a	ld	s5, 104(sp)
ffffffc080202e16: 06 7b	ld	s6, 96(sp)
ffffffc080202e18: 0d 61	addi	sp, sp, 160
ffffffc080202e1a: 82 80	ret

ffffffc080202e1c <rust_begin_unwind>:
ffffffc080202e1c: 31 71	addi	sp, sp, -192
ffffffc080202e1e: 06 fd	sd	ra, 184(sp)
ffffffc080202e20: 22 f9	sd	s0, 176(sp)
ffffffc080202e22: 80 01	addi	s0, sp, 192
ffffffc080202e24: 0c 6d	ld	a1, 24(a0)
ffffffc080202e26: 12 86	mv	a2, tp
ffffffc080202e28: 23 34 c4 f8  	sd	a2, -120(s0)
ffffffc080202e2c: 90 61	ld	a2, 0(a1)
ffffffc080202e2e: 94 65	ld	a3, 8(a1)
ffffffc080202e30: 23 38 c4 f8  	sd	a2, -112(s0)
ffffffc080202e34: 23 3c d4 f8  	sd	a3, -104(s0)
ffffffc080202e38: 8c 49	lw	a1, 16(a1)
ffffffc080202e3a: 08 69	ld	a0, 16(a0)
ffffffc080202e3c: 23 22 b4 fa  	sw	a1, -92(s0)
ffffffc080202e40: 05 e1	bnez	a0, 0xffffffc080202e60 <.LBB42_6+0x16>

ffffffc080202e42 <.LBB42_5>:
ffffffc080202e42: 17 25 00 00  	auipc	a0, 2
ffffffc080202e46: 13 05 55 e9  	addi	a0, a0, -363

ffffffc080202e4a <.LBB42_6>:
ffffffc080202e4a: 17 26 00 00  	auipc	a2, 2
ffffffc080202e4e: 13 06 66 f3  	addi	a2, a2, -202
ffffffc080202e52: 93 05 b0 02  	li	a1, 43
ffffffc080202e56: 97 00 00 00  	auipc	ra, 0
ffffffc080202e5a: e7 80 80 82  	jalr	-2008(ra)
ffffffc080202e5e: 00 00	unimp	
ffffffc080202e60: 23 34 a4 fa  	sd	a0, -88(s0)
ffffffc080202e64: 13 05 84 f8  	addi	a0, s0, -120
ffffffc080202e68: 23 34 a4 f4  	sd	a0, -184(s0)

ffffffc080202e6c <.LBB42_7>:
ffffffc080202e6c: 17 f5 ff ff  	auipc	a0, 1048575
ffffffc080202e70: 13 05 85 ec  	addi	a0, a0, -312
ffffffc080202e74: 23 38 a4 f4  	sd	a0, -176(s0)
ffffffc080202e78: 13 05 04 f9  	addi	a0, s0, -112
ffffffc080202e7c: 23 3c a4 f4  	sd	a0, -168(s0)

ffffffc080202e80 <.LBB42_8>:
ffffffc080202e80: 17 f5 ff ff  	auipc	a0, 1048575
ffffffc080202e84: 13 05 05 7e  	addi	a0, a0, 2016
ffffffc080202e88: 23 30 a4 f6  	sd	a0, -160(s0)
ffffffc080202e8c: 13 05 44 fa  	addi	a0, s0, -92
ffffffc080202e90: 23 34 a4 f6  	sd	a0, -152(s0)

ffffffc080202e94 <.LBB42_9>:
ffffffc080202e94: 17 f5 ff ff  	auipc	a0, 1048575
ffffffc080202e98: 13 05 25 e8  	addi	a0, a0, -382
ffffffc080202e9c: 23 38 a4 f6  	sd	a0, -144(s0)
ffffffc080202ea0: 13 05 84 fa  	addi	a0, s0, -88
ffffffc080202ea4: 23 3c a4 f6  	sd	a0, -136(s0)

ffffffc080202ea8 <.LBB42_10>:
ffffffc080202ea8: 17 05 00 00  	auipc	a0, 0
ffffffc080202eac: 13 05 25 08  	addi	a0, a0, 130
ffffffc080202eb0: 23 30 a4 f8  	sd	a0, -128(s0)
ffffffc080202eb4: 13 05 84 fe  	addi	a0, s0, -24
ffffffc080202eb8: 23 38 a4 fa  	sd	a0, -80(s0)

ffffffc080202ebc <.LBB42_11>:
ffffffc080202ebc: 17 25 00 00  	auipc	a0, 2
ffffffc080202ec0: 13 05 45 e7  	addi	a0, a0, -396
ffffffc080202ec4: 23 3c a4 fa  	sd	a0, -72(s0)
ffffffc080202ec8: 15 45	li	a0, 5
ffffffc080202eca: 23 30 a4 fc  	sd	a0, -64(s0)
ffffffc080202ece: 23 34 04 fc  	sd	zero, -56(s0)
ffffffc080202ed2: 13 05 84 f4  	addi	a0, s0, -184
ffffffc080202ed6: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc080202eda: 11 45	li	a0, 4
ffffffc080202edc: 23 30 a4 fe  	sd	a0, -32(s0)

ffffffc080202ee0 <.LBB42_12>:
ffffffc080202ee0: 97 15 00 00  	auipc	a1, 1
ffffffc080202ee4: 93 85 85 7c  	addi	a1, a1, 1992
ffffffc080202ee8: 13 05 04 fb  	addi	a0, s0, -80
ffffffc080202eec: 13 06 84 fb  	addi	a2, s0, -72
ffffffc080202ef0: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080202ef4: e7 80 00 ee  	jalr	-288(ra)
ffffffc080202ef8: 05 c5	beqz	a0, 0xffffffc080202f20 <.LBB42_15+0x16>

ffffffc080202efa <.LBB42_13>:
ffffffc080202efa: 17 25 00 00  	auipc	a0, 2
ffffffc080202efe: 13 05 e5 b4  	addi	a0, a0, -1202

ffffffc080202f02 <.LBB42_14>:
ffffffc080202f02: 17 16 00 00  	auipc	a2, 1
ffffffc080202f06: 13 06 66 7d  	addi	a2, a2, 2006

ffffffc080202f0a <.LBB42_15>:
ffffffc080202f0a: 97 16 00 00  	auipc	a3, 1
ffffffc080202f0e: 93 86 e6 7e  	addi	a3, a3, 2030
ffffffc080202f12: 93 05 84 fe  	addi	a1, s0, -24
ffffffc080202f16: 97 00 00 00  	auipc	ra, 0
ffffffc080202f1a: e7 80 20 85  	jalr	-1966(ra)
ffffffc080202f1e: 00 00	unimp	
ffffffc080202f20: 97 00 00 00  	auipc	ra, 0
ffffffc080202f24: e7 80 e0 ad  	jalr	-1314(ra)
ffffffc080202f28: 00 00	unimp	

ffffffc080202f2a <_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$::fmt::hfb41e1ebf71a3102>:
ffffffc080202f2a: 39 71	addi	sp, sp, -64
ffffffc080202f2c: 06 fc	sd	ra, 56(sp)
ffffffc080202f2e: 22 f8	sd	s0, 48(sp)
ffffffc080202f30: 80 00	addi	s0, sp, 64
ffffffc080202f32: 10 61	ld	a2, 0(a0)
ffffffc080202f34: 08 76	ld	a0, 40(a2)
ffffffc080202f36: 23 34 a4 fe  	sd	a0, -24(s0)
ffffffc080202f3a: 08 72	ld	a0, 32(a2)
ffffffc080202f3c: 23 30 a4 fe  	sd	a0, -32(s0)
ffffffc080202f40: 08 6e	ld	a0, 24(a2)
ffffffc080202f42: 23 3c a4 fc  	sd	a0, -40(s0)
ffffffc080202f46: 08 6a	ld	a0, 16(a2)
ffffffc080202f48: 23 38 a4 fc  	sd	a0, -48(s0)
ffffffc080202f4c: 14 66	ld	a3, 8(a2)
ffffffc080202f4e: 88 71	ld	a0, 32(a1)
ffffffc080202f50: 23 34 d4 fc  	sd	a3, -56(s0)
ffffffc080202f54: 10 62	ld	a2, 0(a2)
ffffffc080202f56: 8c 75	ld	a1, 40(a1)
ffffffc080202f58: 23 30 c4 fc  	sd	a2, -64(s0)
ffffffc080202f5c: 13 06 04 fc  	addi	a2, s0, -64
ffffffc080202f60: 97 f0 ff ff  	auipc	ra, 1048575
ffffffc080202f64: e7 80 00 e7  	jalr	-400(ra)
ffffffc080202f68: e2 70	ld	ra, 56(sp)
ffffffc080202f6a: 42 74	ld	s0, 48(sp)
ffffffc080202f6c: 21 61	addi	sp, sp, 64
ffffffc080202f6e: 82 80	ret

Disassembly of section .plt:

ffffffc080202f70 <.plt>:
ffffffc080202f70: 97 33 00 00  	auipc	t2, 3
ffffffc080202f74: 33 03 c3 41  	sub	t1, t1, t3
ffffffc080202f78: 03 be 83 14  	ld	t3, 328(t2)
ffffffc080202f7c: 13 03 43 fd  	addi	t1, t1, -44
ffffffc080202f80: 93 82 83 14  	addi	t0, t2, 328
ffffffc080202f84: 13 53 13 00  	srli	t1, t1, 1
ffffffc080202f88: 83 b2 82 00  	ld	t0, 8(t0)
ffffffc080202f8c: 67 00 0e 00  	jr	t3
ffffffc080202f90: 17 3e 00 00  	auipc	t3, 3
ffffffc080202f94: 03 3e 8e 13  	ld	t3, 312(t3)
ffffffc080202f98: 67 03 0e 00  	jalr	t1, t3
ffffffc080202f9c: 13 00 00 00  	nop
ffffffc080202fa0: 17 3e 00 00  	auipc	t3, 3
ffffffc080202fa4: 03 3e 0e 13  	ld	t3, 304(t3)
ffffffc080202fa8: 67 03 0e 00  	jalr	t1, t3
ffffffc080202fac: 13 00 00 00  	nop
ffffffc080202fb0: 17 3e 00 00  	auipc	t3, 3
ffffffc080202fb4: 03 3e 8e 12  	ld	t3, 296(t3)
ffffffc080202fb8: 67 03 0e 00  	jalr	t1, t3
ffffffc080202fbc: 13 00 00 00  	nop
ffffffc080202fc0: 17 3e 00 00  	auipc	t3, 3
ffffffc080202fc4: 03 3e 0e 12  	ld	t3, 288(t3)
ffffffc080202fc8: 67 03 0e 00  	jalr	t1, t3
ffffffc080202fcc: 13 00 00 00  	nop
ffffffc080202fd0: 17 3e 00 00  	auipc	t3, 3
ffffffc080202fd4: 03 3e 8e 11  	ld	t3, 280(t3)
ffffffc080202fd8: 67 03 0e 00  	jalr	t1, t3
ffffffc080202fdc: 13 00 00 00  	nop
ffffffc080202fe0: 17 3e 00 00  	auipc	t3, 3
ffffffc080202fe4: 03 3e 0e 11  	ld	t3, 272(t3)
ffffffc080202fe8: 67 03 0e 00  	jalr	t1, t3
ffffffc080202fec: 13 00 00 00  	nop
ffffffc080202ff0: 17 3e 00 00  	auipc	t3, 3
ffffffc080202ff4: 03 3e 8e 10  	ld	t3, 264(t3)
ffffffc080202ff8: 67 03 0e 00  	jalr	t1, t3
ffffffc080202ffc: 13 00 00 00  	nop
ffffffc080203000: 17 3e 00 00  	auipc	t3, 3
ffffffc080203004: 03 3e 0e 10  	ld	t3, 256(t3)
ffffffc080203008: 67 03 0e 00  	jalr	t1, t3
ffffffc08020300c: 13 00 00 00  	nop
ffffffc080203010: 17 3e 00 00  	auipc	t3, 3
ffffffc080203014: 03 3e 8e 0f  	ld	t3, 248(t3)
ffffffc080203018: 67 03 0e 00  	jalr	t1, t3
ffffffc08020301c: 13 00 00 00  	nop
ffffffc080203020: 17 3e 00 00  	auipc	t3, 3
ffffffc080203024: 03 3e 0e 0f  	ld	t3, 240(t3)
ffffffc080203028: 67 03 0e 00  	jalr	t1, t3
ffffffc08020302c: 13 00 00 00  	nop
ffffffc080203030: 17 3e 00 00  	auipc	t3, 3
ffffffc080203034: 03 3e 8e 0e  	ld	t3, 232(t3)
ffffffc080203038: 67 03 0e 00  	jalr	t1, t3
ffffffc08020303c: 13 00 00 00  	nop
ffffffc080203040: 17 3e 00 00  	auipc	t3, 3
ffffffc080203044: 03 3e 0e 0e  	ld	t3, 224(t3)
ffffffc080203048: 67 03 0e 00  	jalr	t1, t3
ffffffc08020304c: 13 00 00 00  	nop
ffffffc080203050: 17 3e 00 00  	auipc	t3, 3
ffffffc080203054: 03 3e 8e 0d  	ld	t3, 216(t3)
ffffffc080203058: 67 03 0e 00  	jalr	t1, t3
ffffffc08020305c: 13 00 00 00  	nop
ffffffc080203060: 17 3e 00 00  	auipc	t3, 3
ffffffc080203064: 03 3e 0e 0d  	ld	t3, 208(t3)
ffffffc080203068: 67 03 0e 00  	jalr	t1, t3
ffffffc08020306c: 13 00 00 00  	nop
ffffffc080203070: 17 3e 00 00  	auipc	t3, 3
ffffffc080203074: 03 3e 8e 0c  	ld	t3, 200(t3)
ffffffc080203078: 67 03 0e 00  	jalr	t1, t3
ffffffc08020307c: 13 00 00 00  	nop
ffffffc080203080: 17 3e 00 00  	auipc	t3, 3
ffffffc080203084: 03 3e 0e 0c  	ld	t3, 192(t3)
ffffffc080203088: 67 03 0e 00  	jalr	t1, t3
ffffffc08020308c: 13 00 00 00  	nop
ffffffc080203090: 17 3e 00 00  	auipc	t3, 3
ffffffc080203094: 03 3e 8e 0b  	ld	t3, 184(t3)
ffffffc080203098: 67 03 0e 00  	jalr	t1, t3
ffffffc08020309c: 13 00 00 00  	nop
ffffffc0802030a0: 17 3e 00 00  	auipc	t3, 3
ffffffc0802030a4: 03 3e 0e 0b  	ld	t3, 176(t3)
ffffffc0802030a8: 67 03 0e 00  	jalr	t1, t3
ffffffc0802030ac: 13 00 00 00  	nop
ffffffc0802030b0: 17 3e 00 00  	auipc	t3, 3
ffffffc0802030b4: 03 3e 8e 0a  	ld	t3, 168(t3)
ffffffc0802030b8: 67 03 0e 00  	jalr	t1, t3
ffffffc0802030bc: 13 00 00 00  	nop
