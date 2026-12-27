/* _ZN12FollowCamera8goBehindEP11LevelObject
 * FollowCamera::goBehind(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15498
 * Address: 0x00506258  Size: 0x114
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FollowCamera; source candidate from embedded path
 * Source file candidate: FollowCamera.cpp
 * Section: .text
 * Alias symbol indices: 15498
 * Status: analysis listing
 */

00506258 <_ZN12FollowCamera8goBehindEP11LevelObject>:
  506258:	e2513000 	subs	r3, r1, #0	; 0x0
  50625c:	e92d4010 	push	{r4, lr}
  506260:	ed2d8b02 	vstmdb	sp!, {d8}
  506264:	e1a04000 	mov	r4, r0
  506268:	e24dd040 	sub	sp, sp, #64	; 0x40
  50626c:	0a000034 	beq	506344 <_ZN12FollowCamera8goBehindEP11LevelObject+0xec>
  506270:	e5933000 	ldr	r3, [r3]
  506274:	e28d0028 	add	r0, sp, #40	; 0x28
  506278:	e1a0e00f 	mov	lr, pc
  50627c:	e593f06c 	ldr	pc, [r3, #108]
  506280:	e28d001c 	add	r0, sp, #28	; 0x1c
  506284:	e5941040 	ldr	r1, [r4, #64]
  506288:	ebfa28c9 	bl	3905b4 <_ZNK6Camera6LookAt11getPositionEv>
  50628c:	eddd6a0b 	flds	s13, [sp, #44]
  506290:	eddf7a32 	flds	s15, [pc, #200]
  506294:	ed9d7a0a 	flds	s14, [sp, #40]
  506298:	edcd7a0f 	fsts	s15, [sp, #60]
  50629c:	eddd7a07 	flds	s15, [sp, #28]
  5062a0:	ee377a67 	fsubs	s14, s14, s15
  5062a4:	eddd7a08 	flds	s15, [sp, #32]
  5062a8:	e28d0034 	add	r0, sp, #52	; 0x34
  5062ac:	ee767ae7 	fsubs	s15, s13, s15
  5062b0:	ed8d7a0d 	fsts	s14, [sp, #52]
  5062b4:	edcd7a0e 	fsts	s15, [sp, #56]
  5062b8:	ebfbb946 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  5062bc:	e59f30a0 	ldr	r3, [pc, #160]	; 506364 <_ZN12FollowCamera8goBehindEP11LevelObject+0x10c>
  5062c0:	e79f3003 	ldr	r3, [pc, r3]
  5062c4:	edd38a00 	flds	s17, [r3]
  5062c8:	eeb76ae8 	fcvtds	d6, s17
  5062cc:	e59f3094 	ldr	r3, [pc, #148]	; 506368 <_ZN12FollowCamera8goBehindEP11LevelObject+0x110>
  5062d0:	e79f3003 	ldr	r3, [pc, r3]
  5062d4:	ed937a00 	flds	s14, [r3]
  5062d8:	ee266b06 	fmuld	d6, d6, d6
  5062dc:	eeb77ac7 	fcvtds	d7, s14
  5062e0:	ee176b07 	fmscd	d6, d7, d7
  5062e4:	eeb17bc6 	fsqrtd	d7, d6
  5062e8:	eeb47b47 	fcmpd	d7, d7
  5062ec:	eef1fa10 	fmstat
  5062f0:	1a000016 	bne	506350 <_ZN12FollowCamera8goBehindEP11LevelObject+0xf8>
  5062f4:	eeb78bc7 	fcvtsd	s16, d7
  5062f8:	e28d0004 	add	r0, sp, #4	; 0x4
  5062fc:	e5941040 	ldr	r1, [r4, #64]
  506300:	ebfa28ab 	bl	3905b4 <_ZNK6Camera6LookAt11getPositionEv>
  506304:	eddd7a0f 	flds	s15, [sp, #60]
  506308:	ed9d7a03 	flds	s14, [sp, #12]
  50630c:	ed9d6a0d 	flds	s12, [sp, #52]
  506310:	eddd6a01 	flds	s13, [sp, #4]
  506314:	e1a00004 	mov	r0, r4
  506318:	e28d1010 	add	r1, sp, #16	; 0x10
  50631c:	ee087a67 	fnmacs	s14, s16, s15
  506320:	eddd7a02 	flds	s15, [sp, #8]
  506324:	ee486a46 	fnmacs	s13, s16, s12
  506328:	ed9d6a0e 	flds	s12, [sp, #56]
  50632c:	ee487a46 	fnmacs	s15, s16, s12
  506330:	edcd6a04 	fsts	s13, [sp, #16]
  506334:	ee788a87 	fadds	s17, s17, s14
  506338:	edcd7a05 	fsts	s15, [sp, #20]
  50633c:	edcd8a06 	fsts	s17, [sp, #24]
  506340:	ebffeb59 	bl	5010ac <_ZN6Camera11setPositionERKN6glitch4core8vector3dIfEE>
  506344:	e28dd040 	add	sp, sp, #64	; 0x40
  506348:	ecbd8b02 	vldmia	sp!, {d8}
  50634c:	e8bd8010 	pop	{r4, pc}
  506350:	ec510b16 	vmov	r0, r1, d6
  506354:	ebf9a963 	bl	3708e8 <_ZN3glf11GlobalsBaseD1Ev-0xc60>
  506358:	ec410b17 	vmov	d7, r0, r1
  50635c:	eaffffe4 	b	5062f4 <_ZN12FollowCamera8goBehindEP11LevelObject+0x9c>
  506360:	00000000 	.word	0x00000000
  506364:	00981d30 	.word	0x00981d30
  506368:	0097fd84 	.word	0x0097fd84
