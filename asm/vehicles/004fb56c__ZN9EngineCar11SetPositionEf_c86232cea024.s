/* _ZN9EngineCar11SetPositionEf
 * EngineCar::SetPosition(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9940
 * Address: 0x004fb56c  Size: 0x370
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:EngineCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9940
 * Status: analysis listing
 */

004fb56c <_ZN9EngineCar11SetPositionEf>:
  4fb56c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4fb570:	ed2d8b0a 	vstmdb	sp!, {d8-d12}
  4fb574:	e5903158 	ldr	r3, [r0, #344]
  4fb578:	ee0b1a10 	fmsr	s22, r1
  4fb57c:	e24dd05c 	sub	sp, sp, #92	; 0x5c
  4fb580:	e1a05000 	mov	r5, r0
  4fb584:	e28d7057 	add	r7, sp, #87	; 0x57
  4fb588:	e28d8040 	add	r8, sp, #64	; 0x40
  4fb58c:	e59320b4 	ldr	r2, [r3, #180]
  4fb590:	e59330b0 	ldr	r3, [r3, #176]
  4fb594:	e0632002 	rsb	r2, r3, r2
  4fb598:	e1a02142 	asr	r2, r2, #2
  4fb59c:	e2422001 	sub	r2, r2, #1	; 0x1
  4fb5a0:	e0832102 	add	r2, r3, r2, lsl #2
  4fb5a4:	ed928a00 	flds	s16, [r2]
  4fb5a8:	eb0005f9 	bl	4fcd94 <_ZN9EngineCar14getTrainLengthEv>
  4fb5ac:	eeb4ba48 	fcmps	s22, s16
  4fb5b0:	ed957a46 	flds	s14, [r5, #280]
  4fb5b4:	e5951158 	ldr	r1, [r5, #344]
  4fb5b8:	eddf7ac4 	flds	s15, [pc, #784]
  4fb5bc:	edcd7a0c 	fsts	s15, [sp, #48]
  4fb5c0:	edcd7a10 	fsts	s15, [sp, #64]
  4fb5c4:	edcd7a11 	fsts	s15, [sp, #68]
  4fb5c8:	eef1fa10 	fmstat
  4fb5cc:	ceb0ba48 	fcpysgt	s22, s16
  4fb5d0:	edcd7a12 	fsts	s15, [sp, #72]
  4fb5d4:	edcd7a0d 	fsts	s15, [sp, #52]
  4fb5d8:	edcd7a0e 	fsts	s15, [sp, #56]
  4fb5dc:	edcd7a0f 	fsts	s15, [sp, #60]
  4fb5e0:	edcd7a0a 	fsts	s15, [sp, #40]
  4fb5e4:	edcd7a0b 	fsts	s15, [sp, #44]
  4fb5e8:	eefe7a00 	fconsts	s15, #224
  4fb5ec:	e58d7000 	str	r7, [sp]
  4fb5f0:	e3a02000 	mov	r2, #0	; 0x0
  4fb5f4:	e5cd2057 	strb	r2, [sp, #87]
  4fb5f8:	e2853f53 	add	r3, r5, #332	; 0x14c
  4fb5fc:	ee060a90 	fmsr	s13, r0
  4fb600:	eeb4ba66 	fcmps	s22, s13
  4fb604:	e28d001c 	add	r0, sp, #28	; 0x1c
  4fb608:	eef1fa10 	fmstat
  4fb60c:	4eb0ba66 	fcpysmi	s22, s13
  4fb610:	eef06a4b 	fcpys	s13, s22
  4fb614:	ee476a27 	fmacs	s13, s14, s15
  4fb618:	eef07a66 	fcpys	s15, s13
  4fb61c:	eddf6aac 	flds	s13, [pc, #688]
  4fb620:	ee278a26 	fmuls	s16, s14, s13
  4fb624:	edc57a54 	fsts	s15, [r5, #336]
  4fb628:	ee777ac8 	fsubs	s15, s15, s16
  4fb62c:	ee172a90 	fmrs	r2, s15
  4fb630:	ebfece7b 	bl	4af024 <_ZN4Path16getPointAtLengthEfRjRb>
  4fb634:	ee787a08 	fadds	s15, s16, s16
  4fb638:	e595214c 	ldr	r2, [r5, #332]
  4fb63c:	e1a00005 	mov	r0, r5
  4fb640:	e3a01001 	mov	r1, #1	; 0x1
  4fb644:	e1a03008 	mov	r3, r8
  4fb648:	ed9d9a07 	flds	s18, [sp, #28]
  4fb64c:	eddd9a08 	flds	s19, [sp, #32]
  4fb650:	e58d2050 	str	r2, [sp, #80]
  4fb654:	eddd8a09 	flds	s17, [sp, #36]
  4fb658:	e28dc050 	add	ip, sp, #80	; 0x50
  4fb65c:	ed8d9a10 	fsts	s18, [sp, #64]
  4fb660:	e58dc000 	str	ip, [sp]
  4fb664:	edcd9a11 	fsts	s19, [sp, #68]
  4fb668:	edcd8a12 	fsts	s17, [sp, #72]
  4fb66c:	e58d7004 	str	r7, [sp, #4]
  4fb670:	ee172a90 	fmrs	r2, s15
  4fb674:	eb00016c 	bl	4fbc2c <_ZN9EngineCar15movePointOnPathEbfRN6glitch4core8vector3dIfEERjRb>
  4fb678:	ed9d7a11 	flds	s14, [sp, #68]
  4fb67c:	ee377a69 	fsubs	s14, s14, s19
  4fb680:	eddd6a10 	flds	s13, [sp, #64]
  4fb684:	ed9d6a12 	flds	s12, [sp, #72]
  4fb688:	ee677a07 	fmuls	s15, s14, s14
  4fb68c:	ed8d7a0e 	fsts	s14, [sp, #56]
  4fb690:	ee766ac9 	fsubs	s13, s13, s18
  4fb694:	ee467aa6 	fmacs	s15, s13, s13
  4fb698:	edcd6a0d 	fsts	s13, [sp, #52]
  4fb69c:	ee366a68 	fsubs	s12, s12, s17
  4fb6a0:	ee467a06 	fmacs	s15, s12, s12
  4fb6a4:	ed8d6a0f 	fsts	s12, [sp, #60]
  4fb6a8:	eef57a40 	fcmpzs	s15
  4fb6ac:	eef1fa10 	fmstat
  4fb6b0:	1a000072 	bne	4fb880 <_ZN9EngineCar11SetPositionEf+0x314>
  4fb6b4:	ee488a06 	fmacs	s17, s16, s12
  4fb6b8:	e28da028 	add	sl, sp, #40	; 0x28
  4fb6bc:	e1a00005 	mov	r0, r5
  4fb6c0:	e1a0100a 	mov	r1, sl
  4fb6c4:	e28db034 	add	fp, sp, #52	; 0x34
  4fb6c8:	e28d204c 	add	r2, sp, #76	; 0x4c
  4fb6cc:	e58d200c 	str	r2, [sp, #12]
  4fb6d0:	eddfba7f 	flds	s23, [pc, #508]
  4fb6d4:	ed9fca7f 	flds	s24, [pc, #508]
  4fb6d8:	e28d9010 	add	r9, sp, #16	; 0x10
  4fb6dc:	ee089a26 	fmacs	s18, s16, s13
  4fb6e0:	edcd8a0c 	fsts	s17, [sp, #48]
  4fb6e4:	ee489a07 	fmacs	s19, s16, s14
  4fb6e8:	ed8d9a0a 	fsts	s18, [sp, #40]
  4fb6ec:	edcd9a0b 	fsts	s19, [sp, #44]
  4fb6f0:	ebfffa13 	bl	4f9f44 <_ZN8TrainCar11SetPositionERKN6glitch4core8vector3dIfEE>
  4fb6f4:	e5953000 	ldr	r3, [r5]
  4fb6f8:	e1a00005 	mov	r0, r5
  4fb6fc:	e1a0100b 	mov	r1, fp
  4fb700:	eef6aa00 	fconsts	s21, #96
  4fb704:	e1a0e00f 	mov	lr, pc
  4fb708:	e593f080 	ldr	pc, [r3, #128]
  4fb70c:	ed95aa46 	flds	s20, [r5, #280]
  4fb710:	e5956170 	ldr	r6, [r5, #368]
  4fb714:	eef7ca00 	fconsts	s25, #112
  4fb718:	ea000011 	b	4fb764 <_ZN9EngineCar11SetPositionEf+0x1f8>
  4fb71c:	ee488a06 	fmacs	s17, s16, s12
  4fb720:	e1a00004 	mov	r0, r4
  4fb724:	e1a0100a 	mov	r1, sl
  4fb728:	ee089a26 	fmacs	s18, s16, s13
  4fb72c:	edcd8a0c 	fsts	s17, [sp, #48]
  4fb730:	ee489a07 	fmacs	s19, s16, s14
  4fb734:	ed8d9a0a 	fsts	s18, [sp, #40]
  4fb738:	edcd9a0b 	fsts	s19, [sp, #44]
  4fb73c:	e5943000 	ldr	r3, [r4]
  4fb740:	e1a0e00f 	mov	lr, pc
  4fb744:	e593f07c 	ldr	pc, [r3, #124]
  4fb748:	e5943000 	ldr	r3, [r4]
  4fb74c:	e1a00004 	mov	r0, r4
  4fb750:	e1a0100b 	mov	r1, fp
  4fb754:	e1a0e00f 	mov	lr, pc
  4fb758:	e593f080 	ldr	pc, [r3, #128]
  4fb75c:	edd47a46 	flds	s15, [r4, #280]
  4fb760:	ee07aaaa 	fmacs	s20, s15, s21
  4fb764:	e5953174 	ldr	r3, [r5, #372]
  4fb768:	e1a00009 	mov	r0, r9
  4fb76c:	e1530006 	cmp	r3, r6
  4fb770:	0a00003f 	beq	4fb874 <_ZN9EngineCar11SetPositionEf+0x308>
  4fb774:	eeb07a4c 	fcpys	s14, s24
  4fb778:	e4964004 	ldr	r4, [r6], #4
  4fb77c:	edd47a46 	flds	s15, [r4, #280]
  4fb780:	e2843f53 	add	r3, r4, #332	; 0x14c
  4fb784:	ee077aaa 	fmacs	s14, s15, s21
  4fb788:	ee37aa0a 	fadds	s20, s14, s20
  4fb78c:	ee278aab 	fmuls	s16, s15, s23
  4fb790:	ee7b7a4a 	fsubs	s15, s22, s20
  4fb794:	edc47a54 	fsts	s15, [r4, #336]
  4fb798:	ee777ac8 	fsubs	s15, s15, s16
  4fb79c:	e5951158 	ldr	r1, [r5, #344]
  4fb7a0:	e58d7000 	str	r7, [sp]
  4fb7a4:	ee172a90 	fmrs	r2, s15
  4fb7a8:	ebfece1d 	bl	4af024 <_ZN4Path16getPointAtLengthEfRjRb>
  4fb7ac:	ee786a08 	fadds	s13, s16, s16
  4fb7b0:	e59d200c 	ldr	r2, [sp, #12]
  4fb7b4:	ed9d9a04 	flds	s18, [sp, #16]
  4fb7b8:	eddd9a05 	flds	s19, [sp, #20]
  4fb7bc:	eddd8a06 	flds	s17, [sp, #24]
  4fb7c0:	ed8d9a10 	fsts	s18, [sp, #64]
  4fb7c4:	edcd9a11 	fsts	s19, [sp, #68]
  4fb7c8:	edcd8a12 	fsts	s17, [sp, #72]
  4fb7cc:	e594c14c 	ldr	ip, [r4, #332]
  4fb7d0:	e1a03008 	mov	r3, r8
  4fb7d4:	e58d2000 	str	r2, [sp]
  4fb7d8:	e1a00005 	mov	r0, r5
  4fb7dc:	e3a01001 	mov	r1, #1	; 0x1
  4fb7e0:	e58d7004 	str	r7, [sp, #4]
  4fb7e4:	e58dc04c 	str	ip, [sp, #76]
  4fb7e8:	ee162a90 	fmrs	r2, s13
  4fb7ec:	eb00010e 	bl	4fbc2c <_ZN9EngineCar15movePointOnPathEbfRN6glitch4core8vector3dIfEERjRb>
  4fb7f0:	ed9d7a11 	flds	s14, [sp, #68]
  4fb7f4:	ee377a69 	fsubs	s14, s14, s19
  4fb7f8:	eddd6a10 	flds	s13, [sp, #64]
  4fb7fc:	ed9d6a12 	flds	s12, [sp, #72]
  4fb800:	ee677a07 	fmuls	s15, s14, s14
  4fb804:	ed8d7a0e 	fsts	s14, [sp, #56]
  4fb808:	ee766ac9 	fsubs	s13, s13, s18
  4fb80c:	ee467aa6 	fmacs	s15, s13, s13
  4fb810:	edcd6a0d 	fsts	s13, [sp, #52]
  4fb814:	ee366a68 	fsubs	s12, s12, s17
  4fb818:	ee467a06 	fmacs	s15, s12, s12
  4fb81c:	ed8d6a0f 	fsts	s12, [sp, #60]
  4fb820:	eef57a40 	fcmpzs	s15
  4fb824:	eef1fa10 	fmstat
  4fb828:	0affffbb 	beq	4fb71c <_ZN9EngineCar11SetPositionEf+0x1b0>
  4fb82c:	eeb17ae7 	fsqrts	s14, s15
  4fb830:	ee170a90 	fmrs	r0, s15
  4fb834:	eeb47a47 	fcmps	s14, s14
  4fb838:	eef1fa10 	fmstat
  4fb83c:	0a000001 	beq	4fb848 <_ZN9EngineCar11SetPositionEf+0x2dc>
  4fb840:	ebf9d3f8 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4fb844:	ee070a10 	fmsr	s14, r0
  4fb848:	eecc7a87 	fdivs	s15, s25, s14
  4fb84c:	ed9d7a0f 	flds	s14, [sp, #60]
  4fb850:	ee276a87 	fmuls	s12, s15, s14
  4fb854:	ed9d7a0d 	flds	s14, [sp, #52]
  4fb858:	ee676a87 	fmuls	s13, s15, s14
  4fb85c:	ed9d7a0e 	flds	s14, [sp, #56]
  4fb860:	ed8d6a0f 	fsts	s12, [sp, #60]
  4fb864:	ee277a87 	fmuls	s14, s15, s14
  4fb868:	edcd6a0d 	fsts	s13, [sp, #52]
  4fb86c:	ed8d7a0e 	fsts	s14, [sp, #56]
  4fb870:	eaffffa9 	b	4fb71c <_ZN9EngineCar11SetPositionEf+0x1b0>
  4fb874:	e28dd05c 	add	sp, sp, #92	; 0x5c
  4fb878:	ecbd8b0a 	vldmia	sp!, {d8-d12}
  4fb87c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4fb880:	eeb17ae7 	fsqrts	s14, s15
  4fb884:	eeb47a47 	fcmps	s14, s14
  4fb888:	eef1fa10 	fmstat
  4fb88c:	1a00000b 	bne	4fb8c0 <_ZN9EngineCar11SetPositionEf+0x354>
  4fb890:	eef77a00 	fconsts	s15, #112
  4fb894:	eec77a87 	fdivs	s15, s15, s14
  4fb898:	ed9d7a0f 	flds	s14, [sp, #60]
  4fb89c:	ee276a87 	fmuls	s12, s15, s14
  4fb8a0:	ed9d7a0d 	flds	s14, [sp, #52]
  4fb8a4:	ee676a87 	fmuls	s13, s15, s14
  4fb8a8:	ed9d7a0e 	flds	s14, [sp, #56]
  4fb8ac:	ed8d6a0f 	fsts	s12, [sp, #60]
  4fb8b0:	ee277a87 	fmuls	s14, s15, s14
  4fb8b4:	edcd6a0d 	fsts	s13, [sp, #52]
  4fb8b8:	ed8d7a0e 	fsts	s14, [sp, #56]
  4fb8bc:	eaffff7c 	b	4fb6b4 <_ZN9EngineCar11SetPositionEf+0x148>
  4fb8c0:	ee170a90 	fmrs	r0, s15
  4fb8c4:	ebf9d3d7 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4fb8c8:	ee070a10 	fmsr	s14, r0
  4fb8cc:	eaffffef 	b	4fb890 <_ZN9EngineCar11SetPositionEf+0x324>
  4fb8d0:	00000000 	.word	0x00000000
  4fb8d4:	3ecccccd 	.word	0x3ecccccd
  4fb8d8:	42700000 	.word	0x42700000
