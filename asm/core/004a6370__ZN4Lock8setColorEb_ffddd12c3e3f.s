/* _ZN4Lock8setColorEb
 * Lock::setColor(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31693
 * Address: 0x004a6370  Size: 0x2f0
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Lock; source candidate from embedded path
 * Source file candidate: Lock.cpp
 * Section: .text
 * Alias symbol indices: 31693
 * Status: analysis listing
 */

004a6370 <_ZN4Lock8setColorEb>:
  4a6370:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4a6374:	ed2d8b02 	vstmdb	sp!, {d8}
  4a6378:	e2518000 	subs	r8, r1, #0	; 0x0
  4a637c:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  4a6380:	e1a04000 	mov	r4, r0
  4a6384:	0a00001e 	beq	4a6404 <_ZN4Lock8setColorEb+0x94>
  4a6388:	e59f3298 	ldr	r3, [pc, #664]	; 4a6628 <_ZN4Lock8setColorEb+0x2b8>
  4a638c:	e5905018 	ldr	r5, [r0, #24]
  4a6390:	e79f3003 	ldr	r3, [pc, r3]
  4a6394:	e5933000 	ldr	r3, [r3]
  4a6398:	e5d369b4 	ldrb	r6, [r3, #2484]
  4a639c:	e3560000 	cmp	r6, #0	; 0x0
  4a63a0:	13a060ff 	movne	r6, #255	; 0xff
  4a63a4:	03a06050 	moveq	r6, #80	; 0x50
  4a63a8:	e3550000 	cmp	r5, #0	; 0x0
  4a63ac:	11a07005 	movne	r7, r5
  4a63b0:	0a000059 	beq	4a651c <_ZN4Lock8setColorEb+0x1ac>
  4a63b4:	e5950004 	ldr	r0, [r5, #4]
  4a63b8:	e3500000 	cmp	r0, #0	; 0x0
  4a63bc:	0a00006c 	beq	4a6574 <_ZN4Lock8setColorEb+0x204>
  4a63c0:	e3a02000 	mov	r2, #0	; 0x0
  4a63c4:	e3a01006 	mov	r1, #6	; 0x6
  4a63c8:	e1a03002 	mov	r3, r2
  4a63cc:	eb0a9f73 	bl	74e1a0 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEtb>
  4a63d0:	e3a02000 	mov	r2, #0	; 0x0
  4a63d4:	e28d3014 	add	r3, sp, #20	; 0x14
  4a63d8:	e3e0c000 	mvn	ip, #0	; 0x0
  4a63dc:	e5cd6017 	strb	r6, [sp, #23]
  4a63e0:	e5cdc016 	strb	ip, [sp, #22]
  4a63e4:	e5cdc014 	strb	ip, [sp, #20]
  4a63e8:	e5cdc015 	strb	ip, [sp, #21]
  4a63ec:	e1a01000 	mov	r1, r0
  4a63f0:	e1a00007 	mov	r0, r7
  4a63f4:	eb0b756b 	bl	7839a8 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE15setParameterCvtINS0_6SColorEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSC_>
  4a63f8:	e28dd01c 	add	sp, sp, #28	; 0x1c
  4a63fc:	ecbd8b02 	vldmia	sp!, {d8}
  4a6400:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4a6404:	e5903004 	ldr	r3, [r0, #4]
  4a6408:	e3a0a002 	mov	sl, #2	; 0x2
  4a640c:	e59f2218 	ldr	r2, [pc, #536]	; 4a662c <_ZN4Lock8setColorEb+0x2bc>
  4a6410:	e3a0b000 	mov	fp, #0	; 0x0
  4a6414:	e593104c 	ldr	r1, [r3, #76]
  4a6418:	e79f2002 	ldr	r2, [pc, r2]
  4a641c:	e5922000 	ldr	r2, [r2]
  4a6420:	e1c161d8 	ldrd	r6, [r1, #24]
  4a6424:	e1cd60f8 	strd	r6, [sp, #8]
  4a6428:	e1cd00d8 	ldrd	r0, [sp, #8]
  4a642c:	e5d279b4 	ldrb	r7, [r2, #2484]
  4a6430:	e000000a 	and	r0, r0, sl
  4a6434:	e001100b 	and	r1, r1, fp
  4a6438:	e3570000 	cmp	r7, #0	; 0x0
  4a643c:	13a070ff 	movne	r7, #255	; 0xff
  4a6440:	03a07050 	moveq	r7, #80	; 0x50
  4a6444:	e1902001 	orrs	r2, r0, r1
  4a6448:	1a00002c 	bne	4a6500 <_ZN4Lock8setColorEb+0x190>
  4a644c:	e1a00003 	mov	r0, r3
  4a6450:	e5933000 	ldr	r3, [r3]
  4a6454:	e1a0e00f 	mov	lr, pc
  4a6458:	e593f094 	ldr	pc, [r3, #148]
  4a645c:	e5943004 	ldr	r3, [r4, #4]
  4a6460:	ee080a10 	fmsr	s16, r0
  4a6464:	e1a00003 	mov	r0, r3
  4a6468:	e5933000 	ldr	r3, [r3]
  4a646c:	eeb88ac8 	fsitos	s16, s16
  4a6470:	e1a0e00f 	mov	lr, pc
  4a6474:	e593f090 	ldr	pc, [r3, #144]
  4a6478:	ee070a10 	fmsr	s14, r0
  4a647c:	eef87ac7 	fsitos	s15, s14
  4a6480:	eec87a27 	fdivs	s15, s16, s15
  4a6484:	eeb77a00 	fconsts	s14, #112
  4a6488:	ee377a67 	fsubs	s14, s14, s15
  4a648c:	eddf7a64 	flds	s15, [pc, #400]
  4a6490:	ee677a27 	fmuls	s15, s14, s15
  4a6494:	eefd7ae7 	ftosizs	s15, s15
  4a6498:	ee176a90 	fmrs	r6, s15
  4a649c:	e6ef6076 	uxtb	r6, r6
  4a64a0:	e1e08006 	mvn	r8, r6
  4a64a4:	e6ef8078 	uxtb	r8, r8
  4a64a8:	e5945018 	ldr	r5, [r4, #24]
  4a64ac:	e3550000 	cmp	r5, #0	; 0x0
  4a64b0:	11a0a005 	movne	sl, r5
  4a64b4:	0a000042 	beq	4a65c4 <_ZN4Lock8setColorEb+0x254>
  4a64b8:	e5950004 	ldr	r0, [r5, #4]
  4a64bc:	e3500000 	cmp	r0, #0	; 0x0
  4a64c0:	0a000035 	beq	4a659c <_ZN4Lock8setColorEb+0x22c>
  4a64c4:	e3a02000 	mov	r2, #0	; 0x0
  4a64c8:	e3a01006 	mov	r1, #6	; 0x6
  4a64cc:	e1a03002 	mov	r3, r2
  4a64d0:	eb0a9f32 	bl	74e1a0 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEtb>
  4a64d4:	e3a0c000 	mov	ip, #0	; 0x0
  4a64d8:	e1a0200c 	mov	r2, ip
  4a64dc:	e28d3010 	add	r3, sp, #16	; 0x10
  4a64e0:	e5cd6010 	strb	r6, [sp, #16]
  4a64e4:	e5cd8011 	strb	r8, [sp, #17]
  4a64e8:	e5cd7013 	strb	r7, [sp, #19]
  4a64ec:	e5cdc012 	strb	ip, [sp, #18]
  4a64f0:	e1a01000 	mov	r1, r0
  4a64f4:	e1a0000a 	mov	r0, sl
  4a64f8:	eb0b752a 	bl	7839a8 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE15setParameterCvtINS0_6SColorEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSC_>
  4a64fc:	eaffffbd 	b	4a63f8 <_ZN4Lock8setColorEb+0x88>
  4a6500:	e1a00003 	mov	r0, r3
  4a6504:	eb03356a 	bl	573ab4 <_ZNK9Character12isKnockedOutEv>
  4a6508:	e3500000 	cmp	r0, #0	; 0x0
  4a650c:	05943004 	ldreq	r3, [r4, #4]
  4a6510:	0affffcd 	beq	4a644c <_ZN4Lock8setColorEb+0xdc>
  4a6514:	e3a060ff 	mov	r6, #255	; 0xff
  4a6518:	eaffffe2 	b	4a64a8 <_ZN4Lock8setColorEb+0x138>
  4a651c:	e59f810c 	ldr	r8, [pc, #268]	; 4a6630 <_ZN4Lock8setColorEb+0x2c0>
  4a6520:	e3a010a6 	mov	r1, #166	; 0xa6
  4a6524:	e59fa108 	ldr	sl, [pc, #264]	; 4a6634 <_ZN4Lock8setColorEb+0x2c4>
  4a6528:	e59f9108 	ldr	r9, [pc, #264]	; 4a6638 <_ZN4Lock8setColorEb+0x2c8>
  4a652c:	e08f8008 	add	r8, pc, r8
  4a6530:	e08fa00a 	add	sl, pc, sl
  4a6534:	e1a00008 	mov	r0, r8
  4a6538:	e08f9009 	add	r9, pc, r9
  4a653c:	e1a0200a 	mov	r2, sl
  4a6540:	e1a03009 	mov	r3, r9
  4a6544:	ebfb2b8d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a6548:	e5945018 	ldr	r5, [r4, #24]
  4a654c:	e3550000 	cmp	r5, #0	; 0x0
  4a6550:	e1a07005 	mov	r7, r5
  4a6554:	1affff96 	bne	4a63b4 <_ZN4Lock8setColorEb+0x44>
  4a6558:	e1a00008 	mov	r0, r8
  4a655c:	e1a0200a 	mov	r2, sl
  4a6560:	e1a03009 	mov	r3, r9
  4a6564:	e3a010a6 	mov	r1, #166	; 0xa6
  4a6568:	ebfb2b84 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a656c:	e5945018 	ldr	r5, [r4, #24]
  4a6570:	eaffff8f 	b	4a63b4 <_ZN4Lock8setColorEb+0x44>
  4a6574:	e59f00c0 	ldr	r0, [pc, #192]	; 4a663c <_ZN4Lock8setColorEb+0x2cc>
  4a6578:	e3a010a6 	mov	r1, #166	; 0xa6
  4a657c:	e59f20bc 	ldr	r2, [pc, #188]	; 4a6640 <_ZN4Lock8setColorEb+0x2d0>
  4a6580:	e59f30bc 	ldr	r3, [pc, #188]	; 4a6644 <_ZN4Lock8setColorEb+0x2d4>
  4a6584:	e08f0000 	add	r0, pc, r0
  4a6588:	e08f2002 	add	r2, pc, r2
  4a658c:	e08f3003 	add	r3, pc, r3
  4a6590:	ebfb2b7a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a6594:	e5950004 	ldr	r0, [r5, #4]
  4a6598:	eaffff88 	b	4a63c0 <_ZN4Lock8setColorEb+0x50>
  4a659c:	e59f00a4 	ldr	r0, [pc, #164]	; 4a6648 <_ZN4Lock8setColorEb+0x2d8>
  4a65a0:	e3a010a6 	mov	r1, #166	; 0xa6
  4a65a4:	e59f20a0 	ldr	r2, [pc, #160]	; 4a664c <_ZN4Lock8setColorEb+0x2dc>
  4a65a8:	e59f30a0 	ldr	r3, [pc, #160]	; 4a6650 <_ZN4Lock8setColorEb+0x2e0>
  4a65ac:	e08f0000 	add	r0, pc, r0
  4a65b0:	e08f2002 	add	r2, pc, r2
  4a65b4:	e08f3003 	add	r3, pc, r3
  4a65b8:	ebfb2b70 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a65bc:	e5950004 	ldr	r0, [r5, #4]
  4a65c0:	eaffffbf 	b	4a64c4 <_ZN4Lock8setColorEb+0x154>
  4a65c4:	e59f9088 	ldr	r9, [pc, #136]	; 4a6654 <_ZN4Lock8setColorEb+0x2e4>
  4a65c8:	e3a010a6 	mov	r1, #166	; 0xa6
  4a65cc:	e59fb084 	ldr	fp, [pc, #132]	; 4a6658 <_ZN4Lock8setColorEb+0x2e8>
  4a65d0:	e59fc084 	ldr	ip, [pc, #132]	; 4a665c <_ZN4Lock8setColorEb+0x2ec>
  4a65d4:	e08f9009 	add	r9, pc, r9
  4a65d8:	e08fb00b 	add	fp, pc, fp
  4a65dc:	e1a00009 	mov	r0, r9
  4a65e0:	e08fc00c 	add	ip, pc, ip
  4a65e4:	e1a0200b 	mov	r2, fp
  4a65e8:	e1a0300c 	mov	r3, ip
  4a65ec:	e58dc004 	str	ip, [sp, #4]
  4a65f0:	ebfb2b62 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a65f4:	e5945018 	ldr	r5, [r4, #24]
  4a65f8:	e59dc004 	ldr	ip, [sp, #4]
  4a65fc:	e3550000 	cmp	r5, #0	; 0x0
  4a6600:	e1a0a005 	mov	sl, r5
  4a6604:	1affffab 	bne	4a64b8 <_ZN4Lock8setColorEb+0x148>
  4a6608:	e1a00009 	mov	r0, r9
  4a660c:	e1a0200b 	mov	r2, fp
  4a6610:	e1a0300c 	mov	r3, ip
  4a6614:	e3a010a6 	mov	r1, #166	; 0xa6
  4a6618:	ebfb2b58 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a661c:	e5945018 	ldr	r5, [r4, #24]
  4a6620:	eaffffa4 	b	4a64b8 <_ZN4Lock8setColorEb+0x148>
  4a6624:	437f0000 	.word	0x437f0000
  4a6628:	009e285c 	.word	0x009e285c
  4a662c:	009e27d4 	.word	0x009e27d4
  4a6630:	00883868 	.word	0x00883868
  4a6634:	0089e64c 	.word	0x0089e64c
  4a6638:	00883898 	.word	0x00883898
  4a663c:	00883810 	.word	0x00883810
  4a6640:	0089e69c 	.word	0x0089e69c
  4a6644:	00883844 	.word	0x00883844
  4a6648:	008837e8 	.word	0x008837e8
  4a664c:	0089e674 	.word	0x0089e674
  4a6650:	0088381c 	.word	0x0088381c
  4a6654:	008837c0 	.word	0x008837c0
  4a6658:	0089e5a4 	.word	0x0089e5a4
  4a665c:	008837f0 	.word	0x008837f0
