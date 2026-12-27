/* _ZNK7Jetpack14getImpactSoundEfiP7Vehicle
 * Jetpack::getImpactSound(float, int, Vehicle*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34260
 * Address: 0x004f0580  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 34260
 * Status: analysis listing
 */

004f0580 <_ZNK7Jetpack14getImpactSoundEfiP7Vehicle>:
  4f0580:	e352000a 	cmp	r2, #10	; 0xa
  4f0584:	1352000d 	cmpne	r2, #13	; 0xd
  4f0588:	ee071a90 	fmsr	s15, r1
  4f058c:	05900844 	ldreq	r0, [r0, #2116]
  4f0590:	012fff1e 	bxeq	lr
  4f0594:	e59f3040 	ldr	r3, [pc, #64]	; 4f05dc <_ZNK7Jetpack14getImpactSoundEfiP7Vehicle+0x5c>
  4f0598:	ed907a3d 	flds	s14, [r0, #244]
  4f059c:	e79f3003 	ldr	r3, [pc, r3]
  4f05a0:	edd36a00 	flds	s13, [r3]
  4f05a4:	ee676a26 	fmuls	s13, s14, s13
  4f05a8:	eef46ae7 	fcmpes	s13, s15
  4f05ac:	eef1fa10 	fmstat
  4f05b0:	4590046c 	ldrmi	r0, [r0, #1132]
  4f05b4:	412fff1e 	bxmi	lr
  4f05b8:	e59f3020 	ldr	r3, [pc, #32]	; 4f05e0 <_ZNK7Jetpack14getImpactSoundEfiP7Vehicle+0x60>
  4f05bc:	e79f3003 	ldr	r3, [pc, r3]
  4f05c0:	edd36a00 	flds	s13, [r3]
  4f05c4:	ee277a26 	fmuls	s14, s14, s13
  4f05c8:	eeb47ae7 	fcmpes	s14, s15
  4f05cc:	eef1fa10 	fmstat
  4f05d0:	45900468 	ldrmi	r0, [r0, #1128]
  4f05d4:	55900464 	ldrpl	r0, [r0, #1124]
  4f05d8:	e12fff1e 	bx	lr
  4f05dc:	00998600 	.word	0x00998600
  4f05e0:	00997bf0 	.word	0x00997bf0
