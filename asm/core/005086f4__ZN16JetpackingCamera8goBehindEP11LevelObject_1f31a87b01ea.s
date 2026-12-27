/* _ZN16JetpackingCamera8goBehindEP11LevelObject
 * JetpackingCamera::goBehind(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2849
 * Address: 0x005086f4  Size: 0x124
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:JetpackingCamera; source candidate from embedded path
 * Source file candidate: JetpackingCamera.cpp
 * Section: .text
 * Alias symbol indices: 2849
 * Status: analysis listing
 */

005086f4 <_ZN16JetpackingCamera8goBehindEP11LevelObject>:
  5086f4:	e2513000 	subs	r3, r1, #0	; 0x0
  5086f8:	e92d4010 	push	{r4, lr}
  5086fc:	ed2d8b02 	vstmdb	sp!, {d8}
  508700:	e1a04000 	mov	r4, r0
  508704:	e24dd040 	sub	sp, sp, #64	; 0x40
  508708:	0a000038 	beq	5087f0 <_ZN16JetpackingCamera8goBehindEP11LevelObject+0xfc>
  50870c:	e5933000 	ldr	r3, [r3]
  508710:	e28d0028 	add	r0, sp, #40	; 0x28
  508714:	e1a0e00f 	mov	lr, pc
  508718:	e593f06c 	ldr	pc, [r3, #108]
  50871c:	e5943000 	ldr	r3, [r4]
  508720:	e28d001c 	add	r0, sp, #28	; 0x1c
  508724:	e1a01004 	mov	r1, r4
  508728:	e1a0e00f 	mov	lr, pc
  50872c:	e593f00c 	ldr	pc, [r3, #12]
  508730:	eddd6a0b 	flds	s13, [sp, #44]
  508734:	eddf7a34 	flds	s15, [pc, #208]
  508738:	ed9d7a0a 	flds	s14, [sp, #40]
  50873c:	edcd7a0f 	fsts	s15, [sp, #60]
  508740:	eddd7a07 	flds	s15, [sp, #28]
  508744:	ee377a67 	fsubs	s14, s14, s15
  508748:	eddd7a08 	flds	s15, [sp, #32]
  50874c:	e28d0034 	add	r0, sp, #52	; 0x34
  508750:	ee767ae7 	fsubs	s15, s13, s15
  508754:	ed8d7a0d 	fsts	s14, [sp, #52]
  508758:	edcd7a0e 	fsts	s15, [sp, #56]
  50875c:	ebfbb01d 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  508760:	e59f30a8 	ldr	r3, [pc, #168]	; 508810 <_ZN16JetpackingCamera8goBehindEP11LevelObject+0x11c>
  508764:	e79f3003 	ldr	r3, [pc, r3]
  508768:	edd38a00 	flds	s17, [r3]
  50876c:	eeb76ae8 	fcvtds	d6, s17
  508770:	e59f309c 	ldr	r3, [pc, #156]	; 508814 <_ZN16JetpackingCamera8goBehindEP11LevelObject+0x120>
  508774:	e79f3003 	ldr	r3, [pc, r3]
  508778:	ed937a00 	flds	s14, [r3]
  50877c:	ee266b06 	fmuld	d6, d6, d6
  508780:	eeb77ac7 	fcvtds	d7, s14
  508784:	ee176b07 	fmscd	d6, d7, d7
  508788:	eeb17bc6 	fsqrtd	d7, d6
  50878c:	eeb47b47 	fcmpd	d7, d7
  508790:	eef1fa10 	fmstat
  508794:	1a000018 	bne	5087fc <_ZN16JetpackingCamera8goBehindEP11LevelObject+0x108>
  508798:	eeb78bc7 	fcvtsd	s16, d7
  50879c:	e28d0004 	add	r0, sp, #4	; 0x4
  5087a0:	e1a01004 	mov	r1, r4
  5087a4:	e5943000 	ldr	r3, [r4]
  5087a8:	e1a0e00f 	mov	lr, pc
  5087ac:	e593f00c 	ldr	pc, [r3, #12]
  5087b0:	eddd7a0f 	flds	s15, [sp, #60]
  5087b4:	ed9d7a03 	flds	s14, [sp, #12]
  5087b8:	ed9d6a0d 	flds	s12, [sp, #52]
  5087bc:	eddd6a01 	flds	s13, [sp, #4]
  5087c0:	e1a00004 	mov	r0, r4
  5087c4:	e28d1010 	add	r1, sp, #16	; 0x10
  5087c8:	ee087a67 	fnmacs	s14, s16, s15
  5087cc:	eddd7a02 	flds	s15, [sp, #8]
  5087d0:	ee486a46 	fnmacs	s13, s16, s12
  5087d4:	ed9d6a0e 	flds	s12, [sp, #56]
  5087d8:	ee487a46 	fnmacs	s15, s16, s12
  5087dc:	edcd6a04 	fsts	s13, [sp, #16]
  5087e0:	ee788a87 	fadds	s17, s17, s14
  5087e4:	edcd7a05 	fsts	s15, [sp, #20]
  5087e8:	edcd8a06 	fsts	s17, [sp, #24]
  5087ec:	ebffe22e 	bl	5010ac <_ZN6Camera11setPositionERKN6glitch4core8vector3dIfEE>
  5087f0:	e28dd040 	add	sp, sp, #64	; 0x40
  5087f4:	ecbd8b02 	vldmia	sp!, {d8}
  5087f8:	e8bd8010 	pop	{r4, pc}
  5087fc:	ec510b16 	vmov	r0, r1, d6
  508800:	ebf9a038 	bl	3708e8 <_ZN3glf11GlobalsBaseD1Ev-0xc60>
  508804:	ec410b17 	vmov	d7, r0, r1
  508808:	eaffffe2 	b	508798 <_ZN16JetpackingCamera8goBehindEP11LevelObject+0xa4>
  50880c:	00000000 	.word	0x00000000
  508810:	0097f88c 	.word	0x0097f88c
  508814:	0097d8e0 	.word	0x0097d8e0
