/* _ZN9EngineCar10spinWheelsEP8TrainCarf
 * EngineCar::spinWheels(TrainCar*, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11839
 * Address: 0x004fc848  Size: 0x2ec
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:EngineCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11839
 * Status: analysis listing
 */

004fc848 <_ZN9EngineCar10spinWheelsEP8TrainCarf>:
  4fc848:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4fc84c:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  4fc850:	e59130b0 	ldr	r3, [r1, #176]
  4fc854:	ed937a16 	flds	s14, [r3, #88]
  4fc858:	ee678a07 	fmuls	s17, s14, s14
  4fc85c:	ed937a15 	flds	s14, [r3, #84]
  4fc860:	e24dd05c 	sub	sp, sp, #92	; 0x5c
  4fc864:	ed906a4f 	flds	s12, [r0, #316]
  4fc868:	edd05a50 	flds	s11, [r0, #320]
  4fc86c:	edd06a4e 	flds	s13, [r0, #312]
  4fc870:	eddf7aac 	flds	s15, [pc, #688]
  4fc874:	edcd7a12 	fsts	s15, [sp, #72]
  4fc878:	edcd7a13 	fsts	s15, [sp, #76]
  4fc87c:	edcd7a14 	fsts	s15, [sp, #80]
  4fc880:	edcd7a15 	fsts	s15, [sp, #84]
  4fc884:	edcd7a10 	fsts	s15, [sp, #64]
  4fc888:	edcd7a11 	fsts	s15, [sp, #68]
  4fc88c:	e5d0315c 	ldrb	r3, [r0, #348]
  4fc890:	e1a04001 	mov	r4, r1
  4fc894:	eddf9aa4 	flds	s19, [pc, #656]
  4fc898:	e3530000 	cmp	r3, #0	; 0x0
  4fc89c:	ee478a07 	fmacs	s17, s14, s14
  4fc8a0:	ee787aa7 	fadds	s15, s17, s15
  4fc8a4:	ee357aa7 	fadds	s14, s11, s15
  4fc8a8:	ee767a27 	fadds	s15, s12, s15
  4fc8ac:	ed807a50 	fsts	s14, [r0, #320]
  4fc8b0:	ed9f7a9e 	flds	s14, [pc, #632]
  4fc8b4:	eef86a66 	fuitos	s13, s13
  4fc8b8:	edc07a4f 	fsts	s15, [r0, #316]
  4fc8bc:	e5913134 	ldr	r3, [r1, #308]
  4fc8c0:	e5933008 	ldr	r3, [r3, #8]
  4fc8c4:	e1a00003 	mov	r0, r3
  4fc8c8:	ee267a87 	fmuls	s14, s13, s14
  4fc8cc:	e5933000 	ldr	r3, [r3]
  4fc8d0:	eeff7a00 	fconsts	s15, #240
  4fc8d4:	eeb7aa00 	fconsts	s20, #112
  4fc8d8:	0eb0aa67 	fcpyseq	s20, s15
  4fc8dc:	ee072a90 	fmsr	s15, r2
  4fc8e0:	ee879a87 	fdivs	s18, s15, s14
  4fc8e4:	e1a0e00f 	mov	lr, pc
  4fc8e8:	e593f09c 	ldr	pc, [r3, #156]
  4fc8ec:	e28d104c 	add	r1, sp, #76	; 0x4c
  4fc8f0:	ebfe9af8 	bl	4a34d8 <_ZNK6glitch4core10quaternion13toEulerDegreeERNS0_8vector3dIfEE>
  4fc8f4:	eddd7a13 	flds	s15, [sp, #76]
  4fc8f8:	e5943134 	ldr	r3, [r4, #308]
  4fc8fc:	ed9d7a14 	flds	s14, [sp, #80]
  4fc900:	ee677aa9 	fmuls	s15, s15, s19
  4fc904:	ee277a29 	fmuls	s14, s14, s19
  4fc908:	edcd7a13 	fsts	s15, [sp, #76]
  4fc90c:	eddd7a15 	flds	s15, [sp, #84]
  4fc910:	ee677aa9 	fmuls	s15, s15, s19
  4fc914:	ed8d7a14 	fsts	s14, [sp, #80]
  4fc918:	eeb18ae8 	fsqrts	s16, s17
  4fc91c:	edcd7a15 	fsts	s15, [sp, #84]
  4fc920:	e593300c 	ldr	r3, [r3, #12]
  4fc924:	e1a00003 	mov	r0, r3
  4fc928:	e5933000 	ldr	r3, [r3]
  4fc92c:	e1a0e00f 	mov	lr, pc
  4fc930:	e593f09c 	ldr	pc, [r3, #156]
  4fc934:	e28d1040 	add	r1, sp, #64	; 0x40
  4fc938:	ebfe9ae6 	bl	4a34d8 <_ZNK6glitch4core10quaternion13toEulerDegreeERNS0_8vector3dIfEE>
  4fc93c:	ed9d7a12 	flds	s14, [sp, #72]
  4fc940:	e5943134 	ldr	r3, [r4, #308]
  4fc944:	eddd6a10 	flds	s13, [sp, #64]
  4fc948:	ee277a29 	fmuls	s14, s14, s19
  4fc94c:	ee666aa9 	fmuls	s13, s13, s19
  4fc950:	ed8d7a12 	fsts	s14, [sp, #72]
  4fc954:	ed9d7a11 	flds	s14, [sp, #68]
  4fc958:	ee277a29 	fmuls	s14, s14, s19
  4fc95c:	edcd6a10 	fsts	s13, [sp, #64]
  4fc960:	ed8d7a11 	fsts	s14, [sp, #68]
  4fc964:	e5936008 	ldr	r6, [r3, #8]
  4fc968:	eeb48a48 	fcmps	s16, s16
  4fc96c:	e5963000 	ldr	r3, [r6]
  4fc970:	eef07a48 	fcpys	s15, s16
  4fc974:	eef1fa10 	fmstat
  4fc978:	e59370a0 	ldr	r7, [r3, #160]
  4fc97c:	0a000002 	beq	4fc98c <_ZN9EngineCar10spinWheelsEP8TrainCarf+0x144>
  4fc980:	ee180a90 	fmrs	r0, s17
  4fc984:	ebf9cfa7 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4fc988:	ee070a90 	fmsr	s15, r0
  4fc98c:	ee676a8a 	fmuls	s13, s15, s20
  4fc990:	ed9d7a15 	flds	s14, [sp, #84]
  4fc994:	eddf7a63 	flds	s15, [pc, #396]
  4fc998:	e28d5030 	add	r5, sp, #48	; 0x30
  4fc99c:	e1a00005 	mov	r0, r5
  4fc9a0:	ee377a27 	fadds	s14, s14, s15
  4fc9a4:	ee173a10 	fmrs	r3, s14
  4fc9a8:	ed9d7a13 	flds	s14, [sp, #76]
  4fc9ac:	ee067a89 	fmacs	s14, s13, s18
  4fc9b0:	ee171a10 	fmrs	r1, s14
  4fc9b4:	ed9d7a14 	flds	s14, [sp, #80]
  4fc9b8:	ee777a27 	fadds	s15, s14, s15
  4fc9bc:	ee172a90 	fmrs	r2, s15
  4fc9c0:	ebfe98c2 	bl	4a2cd0 <_ZN6glitch4core10quaternion3setEfff>
  4fc9c4:	e1a00006 	mov	r0, r6
  4fc9c8:	e1a01005 	mov	r1, r5
  4fc9cc:	e12fff37 	blx	r7
  4fc9d0:	e5943134 	ldr	r3, [r4, #308]
  4fc9d4:	eeb48a48 	fcmps	s16, s16
  4fc9d8:	e593600c 	ldr	r6, [r3, #12]
  4fc9dc:	eef07a48 	fcpys	s15, s16
  4fc9e0:	eef1fa10 	fmstat
  4fc9e4:	e5963000 	ldr	r3, [r6]
  4fc9e8:	e59370a0 	ldr	r7, [r3, #160]
  4fc9ec:	0a000002 	beq	4fc9fc <_ZN9EngineCar10spinWheelsEP8TrainCarf+0x1b4>
  4fc9f0:	ee180a90 	fmrs	r0, s17
  4fc9f4:	ebf9cf8b 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4fc9f8:	ee070a90 	fmsr	s15, r0
  4fc9fc:	ee676a8a 	fmuls	s13, s15, s20
  4fca00:	ed9d7a12 	flds	s14, [sp, #72]
  4fca04:	eddf7a47 	flds	s15, [pc, #284]
  4fca08:	e28d5020 	add	r5, sp, #32	; 0x20
  4fca0c:	e1a00005 	mov	r0, r5
  4fca10:	ee377a27 	fadds	s14, s14, s15
  4fca14:	ee173a10 	fmrs	r3, s14
  4fca18:	ed9d7a10 	flds	s14, [sp, #64]
  4fca1c:	ee067a89 	fmacs	s14, s13, s18
  4fca20:	ee171a10 	fmrs	r1, s14
  4fca24:	ed9d7a11 	flds	s14, [sp, #68]
  4fca28:	ee777a27 	fadds	s15, s14, s15
  4fca2c:	ee172a90 	fmrs	r2, s15
  4fca30:	ebfe98a6 	bl	4a2cd0 <_ZN6glitch4core10quaternion3setEfff>
  4fca34:	e1a00006 	mov	r0, r6
  4fca38:	e1a01005 	mov	r1, r5
  4fca3c:	e12fff37 	blx	r7
  4fca40:	e5943134 	ldr	r3, [r4, #308]
  4fca44:	eeb48a48 	fcmps	s16, s16
  4fca48:	e5936000 	ldr	r6, [r3]
  4fca4c:	eef07a48 	fcpys	s15, s16
  4fca50:	eef1fa10 	fmstat
  4fca54:	e5963000 	ldr	r3, [r6]
  4fca58:	e59370a0 	ldr	r7, [r3, #160]
  4fca5c:	0a000002 	beq	4fca6c <_ZN9EngineCar10spinWheelsEP8TrainCarf+0x224>
  4fca60:	ee180a90 	fmrs	r0, s17
  4fca64:	ebf9cf6f 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4fca68:	ee070a90 	fmsr	s15, r0
  4fca6c:	ee676a8a 	fmuls	s13, s15, s20
  4fca70:	ed9d7a15 	flds	s14, [sp, #84]
  4fca74:	eddf7a2b 	flds	s15, [pc, #172]
  4fca78:	e28d5010 	add	r5, sp, #16	; 0x10
  4fca7c:	e1a00005 	mov	r0, r5
  4fca80:	ee377a27 	fadds	s14, s14, s15
  4fca84:	ee173a10 	fmrs	r3, s14
  4fca88:	ed9d7a13 	flds	s14, [sp, #76]
  4fca8c:	ee067a89 	fmacs	s14, s13, s18
  4fca90:	ee171a10 	fmrs	r1, s14
  4fca94:	ed9d7a14 	flds	s14, [sp, #80]
  4fca98:	ee777a27 	fadds	s15, s14, s15
  4fca9c:	ee172a90 	fmrs	r2, s15
  4fcaa0:	ebfe988a 	bl	4a2cd0 <_ZN6glitch4core10quaternion3setEfff>
  4fcaa4:	e1a00006 	mov	r0, r6
  4fcaa8:	e1a01005 	mov	r1, r5
  4fcaac:	e12fff37 	blx	r7
  4fcab0:	e5943134 	ldr	r3, [r4, #308]
  4fcab4:	eeb48a48 	fcmps	s16, s16
  4fcab8:	e5935004 	ldr	r5, [r3, #4]
  4fcabc:	eef1fa10 	fmstat
  4fcac0:	e5953000 	ldr	r3, [r5]
  4fcac4:	e59360a0 	ldr	r6, [r3, #160]
  4fcac8:	0a000002 	beq	4fcad8 <_ZN9EngineCar10spinWheelsEP8TrainCarf+0x290>
  4fcacc:	ee180a90 	fmrs	r0, s17
  4fcad0:	ebf9cf54 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4fcad4:	ee080a10 	fmsr	s16, r0
  4fcad8:	ee686a0a 	fmuls	s13, s16, s20
  4fcadc:	ed9d7a10 	flds	s14, [sp, #64]
  4fcae0:	eddf7a10 	flds	s15, [pc, #64]
  4fcae4:	e1a0000d 	mov	r0, sp
  4fcae8:	e1a0400d 	mov	r4, sp
  4fcaec:	ee067a89 	fmacs	s14, s13, s18
  4fcaf0:	ee171a10 	fmrs	r1, s14
  4fcaf4:	ed9d7a12 	flds	s14, [sp, #72]
  4fcaf8:	ee377a27 	fadds	s14, s14, s15
  4fcafc:	ee173a10 	fmrs	r3, s14
  4fcb00:	ed9d7a11 	flds	s14, [sp, #68]
  4fcb04:	ee777a27 	fadds	s15, s14, s15
  4fcb08:	ee172a90 	fmrs	r2, s15
  4fcb0c:	ebfe986f 	bl	4a2cd0 <_ZN6glitch4core10quaternion3setEfff>
  4fcb10:	e1a00005 	mov	r0, r5
  4fcb14:	e1a0100d 	mov	r1, sp
  4fcb18:	e12fff36 	blx	r6
  4fcb1c:	e28dd05c 	add	sp, sp, #92	; 0x5c
  4fcb20:	ecbd8b06 	vldmia	sp!, {d8-d10}
  4fcb24:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4fcb28:	00000000 	.word	0x00000000
  4fcb2c:	3c8efa35 	.word	0x3c8efa35
  4fcb30:	3c23d70a 	.word	0x3c23d70a
