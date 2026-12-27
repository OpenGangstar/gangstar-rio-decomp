/* _ZN6Weapon7isReadyEf
 * Weapon::isReady(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21661
 * Address: 0x0044a354  Size: 0xb4
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21661
 * Status: analysis listing
 */

0044a354 <_ZN6Weapon7isReadyEf>:
  44a354:	e92d4010 	push	{r4, lr}
  44a358:	ed2d8b02 	vstmdb	sp!, {d8}
  44a35c:	ee081a90 	fmsr	s17, r1
  44a360:	eef58ac0 	fcmpezs	s17
  44a364:	e1a04000 	mov	r4, r0
  44a368:	eef1fa10 	fmstat
  44a36c:	8a000002 	bhi	44a37c <_ZN6Weapon7isReadyEf+0x28>
  44a370:	e3a00000 	mov	r0, #0	; 0x0
  44a374:	ecbd8b02 	vldmia	sp!, {d8}
  44a378:	e8bd8010 	pop	{r4, pc}
  44a37c:	ebfffec4 	bl	449e94 <_ZNK6Weapon12isProjectileEv>
  44a380:	e3500000 	cmp	r0, #0	; 0x0
  44a384:	0a000002 	beq	44a394 <_ZN6Weapon7isReadyEf+0x40>
  44a388:	e5943100 	ldr	r3, [r4, #256]
  44a38c:	e3530000 	cmp	r3, #0	; 0x0
  44a390:	0afffff6 	beq	44a370 <_ZN6Weapon7isReadyEf+0x1c>
  44a394:	e1a00004 	mov	r0, r4
  44a398:	ebfffe82 	bl	449da8 <_ZNK6Weapon17getShootfrequencyEv>
  44a39c:	e59f2060 	ldr	r2, [pc, #96]	; 44a404 <_ZN6Weapon7isReadyEf+0xb0>
  44a3a0:	e3073abc 	movw	r3, #31420	; 0x7abc
  44a3a4:	e79f2002 	ldr	r2, [pc, r2]
  44a3a8:	e3403001 	movt	r3, #1	; 0x1
  44a3ac:	e5922000 	ldr	r2, [r2]
  44a3b0:	e7923003 	ldr	r3, [r2, r3]
  44a3b4:	e593301c 	ldr	r3, [r3, #28]
  44a3b8:	ee080a10 	fmsr	s16, r0
  44a3bc:	eeb88ac8 	fsitos	s16, s16
  44a3c0:	e1a00003 	mov	r0, r3
  44a3c4:	e5933000 	ldr	r3, [r3]
  44a3c8:	e1a0e00f 	mov	lr, pc
  44a3cc:	e593f010 	ldr	pc, [r3, #16]
  44a3d0:	ed9f7a0a 	flds	s14, [pc, #40]
  44a3d4:	e59430f4 	ldr	r3, [r4, #244]
  44a3d8:	ee687a28 	fmuls	s15, s16, s17
  44a3dc:	eec77a27 	fdivs	s15, s14, s15
  44a3e0:	e0633000 	rsb	r3, r3, r0
  44a3e4:	ee073a10 	fmsr	s14, r3
  44a3e8:	eeb87a47 	fuitos	s14, s14
  44a3ec:	eeb47ae7 	fcmpes	s14, s15
  44a3f0:	eef1fa10 	fmstat
  44a3f4:	b3a00000 	movlt	r0, #0	; 0x0
  44a3f8:	a3a00001 	movge	r0, #1	; 0x1
  44a3fc:	eaffffdc 	b	44a374 <_ZN6Weapon7isReadyEf+0x20>
  44a400:	447a0000 	.word	0x447a0000
  44a404:	00a3f8e0 	.word	0x00a3f8e0
