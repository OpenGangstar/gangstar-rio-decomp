/* _ZN10Helicopter14setTransparentEbf
 * Helicopter::setTransparent(bool, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32652
 * Address: 0x004eb448  Size: 0x20c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter; source candidate from embedded path
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Alias symbol indices: 32652
 * Status: analysis listing
 */

004eb448 <_ZN10Helicopter14setTransparentEbf>:
  4eb448:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4eb44c:	ed2d8b02 	vstmdb	sp!, {d8}
  4eb450:	e2515000 	subs	r5, r1, #0	; 0x0
  4eb454:	ee082a10 	fmsr	s16, r2
  4eb458:	e24dd010 	sub	sp, sp, #16	; 0x10
  4eb45c:	e1a04000 	mov	r4, r0
  4eb460:	1a00003e 	bne	4eb560 <_ZN10Helicopter14setTransparentEbf+0x118>
  4eb464:	eeb78a00 	fconsts	s16, #112
  4eb468:	e59f81ac 	ldr	r8, [pc, #428]	; 4eb61c <_ZN10Helicopter14setTransparentEbf+0x1d4>
  4eb46c:	e08f8008 	add	r8, pc, r8
  4eb470:	e5d436c2 	ldrb	r3, [r4, #1730]
  4eb474:	e1530005 	cmp	r3, r5
  4eb478:	0a000020 	beq	4eb500 <_ZN10Helicopter14setTransparentEbf+0xb8>
  4eb47c:	e5947024 	ldr	r7, [r4, #36]
  4eb480:	ebfa9850 	bl	3915c8 <_Z14GetVideoDriverv>
  4eb484:	e59f2194 	ldr	r2, [pc, #404]	; 4eb620 <_ZN10Helicopter14setTransparentEbf+0x1d8>
  4eb488:	e28d6008 	add	r6, sp, #8	; 0x8
  4eb48c:	e1a01007 	mov	r1, r7
  4eb490:	e08f2002 	add	r2, pc, r2
  4eb494:	e1a03000 	mov	r3, r0
  4eb498:	e1a00006 	mov	r0, r6
  4eb49c:	eb0b8b2a 	bl	7ce14c <_ZN6glitch7collada14CRootSceneNode11getMaterialEPKcPNS_5video12IVideoDriverE>
  4eb4a0:	e59d7008 	ldr	r7, [sp, #8]
  4eb4a4:	e3570000 	cmp	r7, #0	; 0x0
  4eb4a8:	0a000012 	beq	4eb4f8 <_ZN10Helicopter14setTransparentEbf+0xb0>
  4eb4ac:	e5970004 	ldr	r0, [r7, #4]
  4eb4b0:	e3500000 	cmp	r0, #0	; 0x0
  4eb4b4:	0a000044 	beq	4eb5cc <_ZN10Helicopter14setTransparentEbf+0x184>
  4eb4b8:	e1a01008 	mov	r1, r8
  4eb4bc:	eb098b02 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  4eb4c0:	e35000ff 	cmp	r0, #255	; 0xff
  4eb4c4:	e1a07000 	mov	r7, r0
  4eb4c8:	0a00000a 	beq	4eb4f8 <_ZN10Helicopter14setTransparentEbf+0xb0>
  4eb4cc:	e59f3150 	ldr	r3, [pc, #336]	; 4eb624 <_ZN10Helicopter14setTransparentEbf+0x1dc>
  4eb4d0:	e79f3003 	ldr	r3, [pc, r3]
  4eb4d4:	e5933000 	ldr	r3, [r3]
  4eb4d8:	e5d33109 	ldrb	r3, [r3, #265]
  4eb4dc:	e3530000 	cmp	r3, #0	; 0x0
  4eb4e0:	e59d3008 	ldr	r3, [sp, #8]
  4eb4e4:	02807006 	addeq	r7, r0, #6	; 0x6
  4eb4e8:	06ef7077 	uxtbeq	r7, r7
  4eb4ec:	e3530000 	cmp	r3, #0	; 0x0
  4eb4f0:	0a00002a 	beq	4eb5a0 <_ZN10Helicopter14setTransparentEbf+0x158>
  4eb4f4:	e5c37008 	strb	r7, [r3, #8]
  4eb4f8:	e1a00006 	mov	r0, r6
  4eb4fc:	ebfc2548 	bl	3f4a24 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  4eb500:	e59f1120 	ldr	r1, [pc, #288]	; 4eb628 <_ZN10Helicopter14setTransparentEbf+0x1e0>
  4eb504:	e28d6004 	add	r6, sp, #4	; 0x4
  4eb508:	e5947024 	ldr	r7, [r4, #36]
  4eb50c:	e1a00006 	mov	r0, r6
  4eb510:	e08f1001 	add	r1, pc, r1
  4eb514:	e28d200c 	add	r2, sp, #12	; 0xc
  4eb518:	ebfc26ca 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  4eb51c:	e1a01006 	mov	r1, r6
  4eb520:	e1a00007 	mov	r0, r7
  4eb524:	ee182a10 	fmrs	r2, s16
  4eb528:	ebfaf863 	bl	3a96bc <_ZN9GS3DStuff8SetAlphaEPN6glitch5scene10ISceneNodeESbIcSt11char_traitsIcE13GameAllocatorIcEEf>
  4eb52c:	e59d6004 	ldr	r6, [sp, #4]
  4eb530:	e59f30f4 	ldr	r3, [pc, #244]	; 4eb62c <_ZN10Helicopter14setTransparentEbf+0x1e4>
  4eb534:	e246600c 	sub	r6, r6, #12	; 0xc
  4eb538:	e79f3003 	ldr	r3, [pc, r3]
  4eb53c:	e1560003 	cmp	r6, r3
  4eb540:	1a00002b 	bne	4eb5f4 <_ZN10Helicopter14setTransparentEbf+0x1ac>
  4eb544:	e1a00004 	mov	r0, r4
  4eb548:	e1a01005 	mov	r1, r5
  4eb54c:	ee182a10 	fmrs	r2, s16
  4eb550:	eb04eadf 	bl	6260d4 <_ZN7Vehicle14setTransparentEbf>
  4eb554:	e28dd010 	add	sp, sp, #16	; 0x10
  4eb558:	ecbd8b02 	vldmia	sp!, {d8}
  4eb55c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4eb560:	eef77a00 	fconsts	s15, #112
  4eb564:	eeb48ae7 	fcmpes	s16, s15
  4eb568:	eef1fa10 	fmstat
  4eb56c:	c59f80bc 	ldrgt	r8, [pc, #188]	; 4eb630 <_ZN10Helicopter14setTransparentEbf+0x1e8>
  4eb570:	ceb08a67 	fcpysgt	s16, s15
  4eb574:	c08f8008 	addgt	r8, pc, r8
  4eb578:	caffffbc 	bgt	4eb470 <_ZN10Helicopter14setTransparentEbf+0x28>
  4eb57c:	eeb58ac0 	fcmpezs	s16
  4eb580:	eef1fa10 	fmstat
  4eb584:	459f80a8 	ldrmi	r8, [pc, #168]	; 4eb634 <_ZN10Helicopter14setTransparentEbf+0x1ec>
  4eb588:	4d9f8a22 	fldsmi	s16, [pc, #136]
  4eb58c:	408f8008 	addmi	r8, pc, r8
  4eb590:	4affffb6 	bmi	4eb470 <_ZN10Helicopter14setTransparentEbf+0x28>
  4eb594:	e59f809c 	ldr	r8, [pc, #156]	; 4eb638 <_ZN10Helicopter14setTransparentEbf+0x1f0>
  4eb598:	e08f8008 	add	r8, pc, r8
  4eb59c:	eaffffb3 	b	4eb470 <_ZN10Helicopter14setTransparentEbf+0x28>
  4eb5a0:	e59f0094 	ldr	r0, [pc, #148]	; 4eb63c <_ZN10Helicopter14setTransparentEbf+0x1f4>
  4eb5a4:	e3a010a6 	mov	r1, #166	; 0xa6
  4eb5a8:	e59f2090 	ldr	r2, [pc, #144]	; 4eb640 <_ZN10Helicopter14setTransparentEbf+0x1f8>
  4eb5ac:	e59f3090 	ldr	r3, [pc, #144]	; 4eb644 <_ZN10Helicopter14setTransparentEbf+0x1fc>
  4eb5b0:	e08f0000 	add	r0, pc, r0
  4eb5b4:	e08f2002 	add	r2, pc, r2
  4eb5b8:	e08f3003 	add	r3, pc, r3
  4eb5bc:	ebfa176f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4eb5c0:	e59d3008 	ldr	r3, [sp, #8]
  4eb5c4:	e5c37008 	strb	r7, [r3, #8]
  4eb5c8:	eaffffca 	b	4eb4f8 <_ZN10Helicopter14setTransparentEbf+0xb0>
  4eb5cc:	e59f0074 	ldr	r0, [pc, #116]	; 4eb648 <_ZN10Helicopter14setTransparentEbf+0x200>
  4eb5d0:	e3a010a6 	mov	r1, #166	; 0xa6
  4eb5d4:	e59f2070 	ldr	r2, [pc, #112]	; 4eb64c <_ZN10Helicopter14setTransparentEbf+0x204>
  4eb5d8:	e59f3070 	ldr	r3, [pc, #112]	; 4eb650 <_ZN10Helicopter14setTransparentEbf+0x208>
  4eb5dc:	e08f0000 	add	r0, pc, r0
  4eb5e0:	e08f2002 	add	r2, pc, r2
  4eb5e4:	e08f3003 	add	r3, pc, r3
  4eb5e8:	ebfa1764 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4eb5ec:	e5970004 	ldr	r0, [r7, #4]
  4eb5f0:	eaffffb0 	b	4eb4b8 <_ZN10Helicopter14setTransparentEbf+0x70>
  4eb5f4:	e2860008 	add	r0, r6, #8	; 0x8
  4eb5f8:	e3e01000 	mvn	r1, #0	; 0x0
  4eb5fc:	eb1e6237 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4eb600:	e3500000 	cmp	r0, #0	; 0x0
  4eb604:	caffffce 	bgt	4eb544 <_ZN10Helicopter14setTransparentEbf+0xfc>
  4eb608:	e1a00006 	mov	r0, r6
  4eb60c:	e3a01000 	mov	r1, #0	; 0x0
  4eb610:	ebfa835a 	bl	38c380 <_Z10CustomFreePvi>
  4eb614:	eaffffca 	b	4eb544 <_ZN10Helicopter14setTransparentEbf+0xfc>
  4eb618:	00000000 	.word	0x00000000
  4eb61c:	008580f4 	.word	0x008580f4
  4eb620:	008580b0 	.word	0x008580b0
  4eb624:	0099b9cc 	.word	0x0099b9cc
  4eb628:	00858030 	.word	0x00858030
  4eb62c:	0099e124 	.word	0x0099e124
  4eb630:	00857fe0 	.word	0x00857fe0
  4eb634:	00857fc8 	.word	0x00857fc8
  4eb638:	00857fbc 	.word	0x00857fbc
  4eb63c:	0083e7e4 	.word	0x0083e7e4
  4eb640:	008595c8 	.word	0x008595c8
  4eb644:	0083e818 	.word	0x0083e818
  4eb648:	0083e7b8 	.word	0x0083e7b8
  4eb64c:	00859644 	.word	0x00859644
  4eb650:	0083e7ec 	.word	0x0083e7ec
