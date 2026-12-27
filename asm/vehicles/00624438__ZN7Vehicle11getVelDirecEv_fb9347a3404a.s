/* _ZN7Vehicle11getVelDirecEv
 * Vehicle::getVelDirec()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24597
 * Address: 0x00624438  Size: 0xb4
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 24597
 * Status: analysis listing
 */

00624438 <_ZN7Vehicle11getVelDirecEv>:
  624438:	e92d4010 	push	{r4, lr}
  62443c:	ed2d8b02 	vstmdb	sp!, {d8}
  624440:	e24dd010 	sub	sp, sp, #16	; 0x10
  624444:	e1a04000 	mov	r4, r0
  624448:	ebf69f69 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  62444c:	e3500000 	cmp	r0, #0	; 0x0
  624450:	0a00001f 	beq	6244d4 <_ZN7Vehicle11getVelDirecEv+0x9c>
  624454:	e1a01004 	mov	r1, r4
  624458:	e5943000 	ldr	r3, [r4]
  62445c:	e28d0004 	add	r0, sp, #4	; 0x4
  624460:	e5942184 	ldr	r2, [r4, #388]
  624464:	edd28a15 	flds	s17, [r2, #84]
  624468:	ed928a16 	flds	s16, [r2, #88]
  62446c:	e1a0e00f 	mov	lr, pc
  624470:	e593f078 	ldr	pc, [r3, #120]
  624474:	ee687a08 	fmuls	s15, s16, s16
  624478:	ed9f7a19 	flds	s14, [pc, #100]
  62447c:	eddf6a19 	flds	s13, [pc, #100]
  624480:	eddd5a01 	flds	s11, [sp, #4]
  624484:	ed9d5a02 	flds	s10, [sp, #8]
  624488:	ed9d6a03 	flds	s12, [sp, #12]
  62448c:	ee487aa8 	fmacs	s15, s17, s17
  624490:	ee777a87 	fadds	s15, s15, s14
  624494:	eef17ae7 	fsqrts	s15, s15
  624498:	eef47ae6 	fcmpes	s15, s13
  62449c:	eef1fa10 	fmstat
  6244a0:	da00000b 	ble	6244d4 <_ZN7Vehicle11getVelDirecEv+0x9c>
  6244a4:	ee687a05 	fmuls	s15, s16, s10
  6244a8:	ee457aa8 	fmacs	s15, s11, s17
  6244ac:	ee467a07 	fmacs	s15, s12, s14
  6244b0:	eef47a47 	fcmps	s15, s14
  6244b4:	eef1fa10 	fmstat
  6244b8:	03a00002 	moveq	r0, #2	; 0x2
  6244bc:	0a000005 	beq	6244d8 <_ZN7Vehicle11getVelDirecEv+0xa0>
  6244c0:	eef57ac0 	fcmpezs	s15
  6244c4:	eef1fa10 	fmstat
  6244c8:	c3a00001 	movgt	r0, #1	; 0x1
  6244cc:	d3a00003 	movle	r0, #3	; 0x3
  6244d0:	ea000000 	b	6244d8 <_ZN7Vehicle11getVelDirecEv+0xa0>
  6244d4:	e3a00000 	mov	r0, #0	; 0x0
  6244d8:	e28dd010 	add	sp, sp, #16	; 0x10
  6244dc:	ecbd8b02 	vldmia	sp!, {d8}
  6244e0:	e8bd8010 	pop	{r4, pc}
  6244e4:	00000000 	.word	0x00000000
  6244e8:	3727c5ac 	.word	0x3727c5ac
