/* _ZN10AnimObject11UpdateFrameEf
 * AnimObject::UpdateFrame(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26814
 * Address: 0x005e7448  Size: 0xc0
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimObject
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26814
 * Status: analysis listing
 */

005e7448 <_ZN10AnimObject11UpdateFrameEf>:
  5e7448:	e92d4010 	push	{r4, lr}
  5e744c:	ed2d8b02 	vstmdb	sp!, {d8}
  5e7450:	e1a04000 	mov	r4, r0
  5e7454:	ee081a10 	fmsr	s16, r1
  5e7458:	e5900028 	ldr	r0, [r0, #40]
  5e745c:	e3500000 	cmp	r0, #0	; 0x0
  5e7460:	0a00001d 	beq	5e74dc <_ZN10AnimObject11UpdateFrameEf+0x94>
  5e7464:	e5941010 	ldr	r1, [r4, #16]
  5e7468:	e3510000 	cmp	r1, #0	; 0x0
  5e746c:	ba00001a 	blt	5e74dc <_ZN10AnimObject11UpdateFrameEf+0x94>
  5e7470:	eb001045 	bl	5eb58c <_ZN7ASprite15GetAnimDurationEi>
  5e7474:	eddf7a21 	flds	s15, [pc, #132]
  5e7478:	eec86a27 	fdivs	s13, s16, s15
  5e747c:	e5943018 	ldr	r3, [r4, #24]
  5e7480:	ed947a07 	flds	s14, [r4, #28]
  5e7484:	edd47a05 	flds	s15, [r4, #20]
  5e7488:	e3530000 	cmp	r3, #0	; 0x0
  5e748c:	ee467a87 	fmacs	s15, s13, s14
  5e7490:	ee070a10 	fmsr	s14, r0
  5e7494:	eeb88ac7 	fsitos	s16, s14
  5e7498:	1a000011 	bne	5e74e4 <_ZN10AnimObject11UpdateFrameEf+0x9c>
  5e749c:	ee172a90 	fmrs	r2, s15
  5e74a0:	e3a00000 	mov	r0, #0	; 0x0
  5e74a4:	ee181a10 	fmrs	r1, s16
  5e74a8:	ebffff5c 	bl	5e7220 <_Z18PlayPolicy_Onetimefff>
  5e74ac:	ee070a90 	fmsr	s15, r0
  5e74b0:	e5840014 	str	r0, [r4, #20]
  5e74b4:	eef47ac8 	fcmpes	s15, s16
  5e74b8:	eef1fa10 	fmstat
  5e74bc:	aef77a00 	fconstsge	s15, #112
  5e74c0:	ae388a67 	fsubsge	s16, s16, s15
  5e74c4:	ad848a05 	fstsge	s16, [r4, #20]
  5e74c8:	aa000003 	bge	5e74dc <_ZN10AnimObject11UpdateFrameEf+0x94>
  5e74cc:	eef57ac0 	fcmpezs	s15
  5e74d0:	eef1fa10 	fmstat
  5e74d4:	4ddf7a0a 	fldsmi	s15, [pc, #40]
  5e74d8:	4dc47a05 	fstsmi	s15, [r4, #20]
  5e74dc:	ecbd8b02 	vldmia	sp!, {d8}
  5e74e0:	e8bd8010 	pop	{r4, pc}
  5e74e4:	ee172a90 	fmrs	r2, s15
  5e74e8:	e3a00000 	mov	r0, #0	; 0x0
  5e74ec:	ee181a10 	fmrs	r1, s16
  5e74f0:	ebffff4c 	bl	5e7228 <_Z15PlayPolicy_Loopfff>
  5e74f4:	ee070a90 	fmsr	s15, r0
  5e74f8:	e5840014 	str	r0, [r4, #20]
  5e74fc:	eaffffec 	b	5e74b4 <_ZN10AnimObject11UpdateFrameEf+0x6c>
  5e7500:	42480000 	.word	0x42480000
  5e7504:	00000000 	.word	0x00000000
