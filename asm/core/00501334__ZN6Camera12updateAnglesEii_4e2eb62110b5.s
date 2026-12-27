/* _ZN6Camera12updateAnglesEii
 * Camera::updateAngles(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5179
 * Address: 0x00501334  Size: 0x178
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Camera; source candidate from embedded path
 * Source file candidate: Camera.cpp
 * Section: .text
 * Alias symbol indices: 5179
 * Status: analysis listing
 */

00501334 <_ZN6Camera12updateAnglesEii>:
  501334:	e92d4070 	push	{r4, r5, r6, lr}
  501338:	ed2d8b02 	vstmdb	sp!, {d8}
  50133c:	ee071a90 	fmsr	s15, r1
  501340:	e1a05000 	mov	r5, r0
  501344:	ee082a90 	fmsr	s17, r2
  501348:	eeb88ae7 	fsitos	s16, s15
  50134c:	ebfa409d 	bl	3915c8 <_Z14GetVideoDriverv>
  501350:	e59f4128 	ldr	r4, [pc, #296]	; 501480 <_ZN6Camera12updateAnglesEii+0x14c>
  501354:	e08f4004 	add	r4, pc, r4
  501358:	e59060b4 	ldr	r6, [r0, #180]
  50135c:	e5163004 	ldr	r3, [r6, #-4]
  501360:	e3530000 	cmp	r3, #0	; 0x0
  501364:	0a000030 	beq	50142c <_ZN6Camera12updateAnglesEii+0xf8>
  501368:	e5932018 	ldr	r2, [r3, #24]
  50136c:	eef88ae8 	fsitos	s17, s17
  501370:	e5933020 	ldr	r3, [r3, #32]
  501374:	e0622003 	rsb	r2, r2, r3
  501378:	ee072a90 	fmsr	s15, r2
  50137c:	eef87ae7 	fsitos	s15, s15
  501380:	ee887a27 	fdivs	s14, s16, s15
  501384:	eddf7a3c 	flds	s15, [pc, #240]
  501388:	ee278a27 	fmuls	s16, s14, s15
  50138c:	ebfa408d 	bl	3915c8 <_Z14GetVideoDriverv>
  501390:	e59060b4 	ldr	r6, [r0, #180]
  501394:	e5163004 	ldr	r3, [r6, #-4]
  501398:	e3530000 	cmp	r3, #0	; 0x0
  50139c:	0a00002c 	beq	501454 <_ZN6Camera12updateAnglesEii+0x120>
  5013a0:	e5932014 	ldr	r2, [r3, #20]
  5013a4:	eebf7a00 	fconsts	s14, #240
  5013a8:	e593301c 	ldr	r3, [r3, #28]
  5013ac:	e0622003 	rsb	r2, r2, r3
  5013b0:	ee072a90 	fmsr	s15, r2
  5013b4:	e59f30c8 	ldr	r3, [pc, #200]	; 501484 <_ZN6Camera12updateAnglesEii+0x150>
  5013b8:	e7942003 	ldr	r2, [r4, r3]
  5013bc:	e59f30c4 	ldr	r3, [pc, #196]	; 501488 <_ZN6Camera12updateAnglesEii+0x154>
  5013c0:	eef87ae7 	fsitos	s15, s15
  5013c4:	e5d22000 	ldrb	r2, [r2]
  5013c8:	e7943003 	ldr	r3, [r4, r3]
  5013cc:	edd36a00 	flds	s13, [r3]
  5013d0:	e3520000 	cmp	r2, #0	; 0x0
  5013d4:	e59f30b0 	ldr	r3, [pc, #176]	; 50148c <_ZN6Camera12updateAnglesEii+0x158>
  5013d8:	e59f20b0 	ldr	r2, [pc, #176]	; 501490 <_ZN6Camera12updateAnglesEii+0x15c>
  5013dc:	e7943003 	ldr	r3, [r4, r3]
  5013e0:	e7942002 	ldr	r2, [r4, r2]
  5013e4:	eec85aa7 	fdivs	s11, s17, s15
  5013e8:	eef77a00 	fconsts	s15, #112
  5013ec:	0eb06a67 	fcpyseq	s12, s15
  5013f0:	1eb06a47 	fcpysne	s12, s14
  5013f4:	ee266a08 	fmuls	s12, s12, s16
  5013f8:	ee666a26 	fmuls	s13, s12, s13
  5013fc:	ed9f6a1e 	flds	s12, [pc, #120]
  501400:	ee256a86 	fmuls	s12, s11, s12
  501404:	edc56a0b 	fsts	s13, [r5, #44]
  501408:	e5d33000 	ldrb	r3, [r3]
  50140c:	edd26a00 	flds	s13, [r2]
  501410:	e3530000 	cmp	r3, #0	; 0x0
  501414:	1ef07a47 	fcpysne	s15, s14
  501418:	ee677a86 	fmuls	s15, s15, s12
  50141c:	ee677aa6 	fmuls	s15, s15, s13
  501420:	edc57a0c 	fsts	s15, [r5, #48]
  501424:	ecbd8b02 	vldmia	sp!, {d8}
  501428:	e8bd8070 	pop	{r4, r5, r6, pc}
  50142c:	e59f0060 	ldr	r0, [pc, #96]	; 501494 <_ZN6Camera12updateAnglesEii+0x160>
  501430:	e3a010a6 	mov	r1, #166	; 0xa6
  501434:	e59f205c 	ldr	r2, [pc, #92]	; 501498 <_ZN6Camera12updateAnglesEii+0x164>
  501438:	e59f305c 	ldr	r3, [pc, #92]	; 50149c <_ZN6Camera12updateAnglesEii+0x168>
  50143c:	e08f0000 	add	r0, pc, r0
  501440:	e08f2002 	add	r2, pc, r2
  501444:	e08f3003 	add	r3, pc, r3
  501448:	ebf9bfcc 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50144c:	e5163004 	ldr	r3, [r6, #-4]
  501450:	eaffffc4 	b	501368 <_ZN6Camera12updateAnglesEii+0x34>
  501454:	e59f0044 	ldr	r0, [pc, #68]	; 5014a0 <_ZN6Camera12updateAnglesEii+0x16c>
  501458:	e3a010a6 	mov	r1, #166	; 0xa6
  50145c:	e59f2040 	ldr	r2, [pc, #64]	; 5014a4 <_ZN6Camera12updateAnglesEii+0x170>
  501460:	e59f3040 	ldr	r3, [pc, #64]	; 5014a8 <_ZN6Camera12updateAnglesEii+0x174>
  501464:	e08f0000 	add	r0, pc, r0
  501468:	e08f2002 	add	r2, pc, r2
  50146c:	e08f3003 	add	r3, pc, r3
  501470:	ebf9bfc2 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  501474:	e5163004 	ldr	r3, [r6, #-4]
  501478:	eaffffc8 	b	5013a0 <_ZN6Camera12updateAnglesEii+0x6c>
  50147c:	42c80000 	.word	0x42c80000
  501480:	00984150 	.word	0x00984150
  501484:	000044d8 	.word	0x000044d8
  501488:	00002fe4 	.word	0x00002fe4
  50148c:	000022c4 	.word	0x000022c4
  501490:	00003ee0 	.word	0x00003ee0
  501494:	00828958 	.word	0x00828958
  501498:	008436e4 	.word	0x008436e4
  50149c:	0082898c 	.word	0x0082898c
  5014a0:	00828930 	.word	0x00828930
  5014a4:	008436bc 	.word	0x008436bc
  5014a8:	00828964 	.word	0x00828964
