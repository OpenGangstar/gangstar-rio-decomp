/* _ZN11PostEffects8PostDrawEv
 * PostEffects::PostDraw()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11841
 * Address: 0x0050c404  Size: 0x33c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:PostEffects; source candidate from embedded path
 * Source file candidate: PostEffects.cpp
 * Section: .text
 * Alias symbol indices: 11841
 * Status: analysis listing
 */

0050c404 <_ZN11PostEffects8PostDrawEv>:
  50c404:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  50c408:	e24dd014 	sub	sp, sp, #20	; 0x14
  50c40c:	e1a06000 	mov	r6, r0
  50c410:	ebfa1464 	bl	3915a8 <_Z9GetDevicev>
  50c414:	e59f52d4 	ldr	r5, [pc, #724]	; 50c6f0 <_ZN11PostEffects8PostDrawEv+0x2ec>
  50c418:	e08f5005 	add	r5, pc, r5
  50c41c:	e5904008 	ldr	r4, [r0, #8]
  50c420:	e28d000c 	add	r0, sp, #12	; 0xc
  50c424:	e1a01004 	mov	r1, r4
  50c428:	e5943000 	ldr	r3, [r4]
  50c42c:	e1a0e00f 	mov	lr, pc
  50c430:	e593f074 	ldr	pc, [r3, #116]
  50c434:	e59d000c 	ldr	r0, [sp, #12]
  50c438:	e3500000 	cmp	r0, #0	; 0x0
  50c43c:	0a000000 	beq	50c444 <_ZN11PostEffects8PostDrawEv+0x40>
  50c440:	ebf9f465 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  50c444:	e59f32a8 	ldr	r3, [pc, #680]	; 50c6f4 <_ZN11PostEffects8PostDrawEv+0x2f0>
  50c448:	e7953003 	ldr	r3, [r5, r3]
  50c44c:	e5933000 	ldr	r3, [r3]
  50c450:	e5d3310d 	ldrb	r3, [r3, #269]
  50c454:	e3530000 	cmp	r3, #0	; 0x0
  50c458:	0a000036 	beq	50c538 <_ZN11PostEffects8PostDrawEv+0x134>
  50c45c:	e596300c 	ldr	r3, [r6, #12]
  50c460:	e3730001 	cmn	r3, #1	; 0x1
  50c464:	0a000033 	beq	50c538 <_ZN11PostEffects8PostDrawEv+0x134>
  50c468:	e1a00006 	mov	r0, r6
  50c46c:	eb0000b3 	bl	50c740 <_ZN11PostEffects20GetActiveEffectParamEv>
  50c470:	e1a06000 	mov	r6, r0
  50c474:	e1a07000 	mov	r7, r0
  50c478:	e4963004 	ldr	r3, [r6], #4
  50c47c:	e1a0e00f 	mov	lr, pc
  50c480:	e593f004 	ldr	pc, [r3, #4]
  50c484:	e5970004 	ldr	r0, [r7, #4]
  50c488:	e3500000 	cmp	r0, #0	; 0x0
  50c48c:	03a020ff 	moveq	r2, #255	; 0xff
  50c490:	0a000001 	beq	50c49c <_ZN11PostEffects8PostDrawEv+0x98>
  50c494:	eb08fd66 	bl	74ba34 <_ZNK6glitch5video9CMaterial12getTechniqueEv>
  50c498:	e1a02000 	mov	r2, r0
  50c49c:	e1a01006 	mov	r1, r6
  50c4a0:	e59f6250 	ldr	r6, [pc, #592]	; 50c6f8 <_ZN11PostEffects8PostDrawEv+0x2f4>
  50c4a4:	e1a00004 	mov	r0, r4
  50c4a8:	e3a03000 	mov	r3, #0	; 0x0
  50c4ac:	eb09aecf 	bl	777ff0 <_ZN6glitch5video12IVideoDriver11setMaterialERKN5boost13intrusive_ptrINS0_9CMaterialEEEhPKNS3_INS0_19CVertexAttributeMapEEE>
  50c4b0:	e59f7244 	ldr	r7, [pc, #580]	; 50c6fc <_ZN11PostEffects8PostDrawEv+0x2f8>
  50c4b4:	e7953006 	ldr	r3, [r5, r6]
  50c4b8:	e795a007 	ldr	sl, [r5, r7]
  50c4bc:	e5d38000 	ldrb	r8, [r3]
  50c4c0:	e79a0108 	ldr	r0, [sl, r8, lsl #2]
  50c4c4:	e3500000 	cmp	r0, #0	; 0x0
  50c4c8:	1a000031 	bne	50c594 <_ZN11PostEffects8PostDrawEv+0x190>
  50c4cc:	e59f022c 	ldr	r0, [pc, #556]	; 50c700 <_ZN11PostEffects8PostDrawEv+0x2fc>
  50c4d0:	e3a010a6 	mov	r1, #166	; 0xa6
  50c4d4:	e59f2228 	ldr	r2, [pc, #552]	; 50c704 <_ZN11PostEffects8PostDrawEv+0x300>
  50c4d8:	e59f3228 	ldr	r3, [pc, #552]	; 50c708 <_ZN11PostEffects8PostDrawEv+0x304>
  50c4dc:	e08f0000 	add	r0, pc, r0
  50c4e0:	e08f2002 	add	r2, pc, r2
  50c4e4:	e08f3003 	add	r3, pc, r3
  50c4e8:	ebf993a4 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50c4ec:	e79a0108 	ldr	r0, [sl, r8, lsl #2]
  50c4f0:	e3a01001 	mov	r1, #1	; 0x1
  50c4f4:	eb09495d 	bl	75ea70 <_ZN6glitch5video8ITexture12setMinFilterENS0_21E_TEXTURE_FILTER_TYPEE>
  50c4f8:	e7953006 	ldr	r3, [r5, r6]
  50c4fc:	e795a007 	ldr	sl, [r5, r7]
  50c500:	e5d38000 	ldrb	r8, [r3]
  50c504:	e79a0108 	ldr	r0, [sl, r8, lsl #2]
  50c508:	e3500000 	cmp	r0, #0	; 0x0
  50c50c:	1a000028 	bne	50c5b4 <_ZN11PostEffects8PostDrawEv+0x1b0>
  50c510:	e59f01f4 	ldr	r0, [pc, #500]	; 50c70c <_ZN11PostEffects8PostDrawEv+0x308>
  50c514:	e3a010a6 	mov	r1, #166	; 0xa6
  50c518:	e59f21f0 	ldr	r2, [pc, #496]	; 50c710 <_ZN11PostEffects8PostDrawEv+0x30c>
  50c51c:	e59f31f0 	ldr	r3, [pc, #496]	; 50c714 <_ZN11PostEffects8PostDrawEv+0x310>
  50c520:	e08f0000 	add	r0, pc, r0
  50c524:	e08f2002 	add	r2, pc, r2
  50c528:	e08f3003 	add	r3, pc, r3
  50c52c:	ebf99393 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50c530:	e79a0108 	ldr	r0, [sl, r8, lsl #2]
  50c534:	ea00001e 	b	50c5b4 <_ZN11PostEffects8PostDrawEv+0x1b0>
  50c538:	e59f61b8 	ldr	r6, [pc, #440]	; 50c6f8 <_ZN11PostEffects8PostDrawEv+0x2f4>
  50c53c:	e59f31d4 	ldr	r3, [pc, #468]	; 50c718 <_ZN11PostEffects8PostDrawEv+0x314>
  50c540:	e7952006 	ldr	r2, [r5, r6]
  50c544:	e7953003 	ldr	r3, [r5, r3]
  50c548:	e5d27000 	ldrb	r7, [r2]
  50c54c:	e7930107 	ldr	r0, [r3, r7, lsl #2]
  50c550:	e0837107 	add	r7, r3, r7, lsl #2
  50c554:	e3500000 	cmp	r0, #0	; 0x0
  50c558:	03a020ff 	moveq	r2, #255	; 0xff
  50c55c:	0a000001 	beq	50c568 <_ZN11PostEffects8PostDrawEv+0x164>
  50c560:	eb08fd33 	bl	74ba34 <_ZNK6glitch5video9CMaterial12getTechniqueEv>
  50c564:	e1a02000 	mov	r2, r0
  50c568:	e1a01007 	mov	r1, r7
  50c56c:	e1a00004 	mov	r0, r4
  50c570:	e3a03000 	mov	r3, #0	; 0x0
  50c574:	e59f7180 	ldr	r7, [pc, #384]	; 50c6fc <_ZN11PostEffects8PostDrawEv+0x2f8>
  50c578:	eb09ae9c 	bl	777ff0 <_ZN6glitch5video12IVideoDriver11setMaterialERKN5boost13intrusive_ptrINS0_9CMaterialEEEhPKNS3_INS0_19CVertexAttributeMapEEE>
  50c57c:	e7953006 	ldr	r3, [r5, r6]
  50c580:	e795a007 	ldr	sl, [r5, r7]
  50c584:	e5d38000 	ldrb	r8, [r3]
  50c588:	e79a0108 	ldr	r0, [sl, r8, lsl #2]
  50c58c:	e3500000 	cmp	r0, #0	; 0x0
  50c590:	0affffcd 	beq	50c4cc <_ZN11PostEffects8PostDrawEv+0xc8>
  50c594:	e3a01001 	mov	r1, #1	; 0x1
  50c598:	eb094934 	bl	75ea70 <_ZN6glitch5video8ITexture12setMinFilterENS0_21E_TEXTURE_FILTER_TYPEE>
  50c59c:	e7953006 	ldr	r3, [r5, r6]
  50c5a0:	e795a007 	ldr	sl, [r5, r7]
  50c5a4:	e5d38000 	ldrb	r8, [r3]
  50c5a8:	e79a0108 	ldr	r0, [sl, r8, lsl #2]
  50c5ac:	e3500000 	cmp	r0, #0	; 0x0
  50c5b0:	0affffd6 	beq	50c510 <_ZN11PostEffects8PostDrawEv+0x10c>
  50c5b4:	e3a01001 	mov	r1, #1	; 0x1
  50c5b8:	eb09493e 	bl	75eab8 <_ZN6glitch5video8ITexture12setMagFilterENS0_21E_TEXTURE_FILTER_TYPEE>
  50c5bc:	e3e01000 	mvn	r1, #0	; 0x0
  50c5c0:	e1a00004 	mov	r0, r4
  50c5c4:	e5943000 	ldr	r3, [r4]
  50c5c8:	e1a0e00f 	mov	lr, pc
  50c5cc:	e593f08c 	ldr	pc, [r3, #140]
  50c5d0:	e5943000 	ldr	r3, [r4]
  50c5d4:	e1a00004 	mov	r0, r4
  50c5d8:	e1a0e00f 	mov	lr, pc
  50c5dc:	e593f014 	ldr	pc, [r3, #20]
  50c5e0:	e1a00004 	mov	r0, r4
  50c5e4:	e5943000 	ldr	r3, [r4]
  50c5e8:	e3a01002 	mov	r1, #2	; 0x2
  50c5ec:	e3a02000 	mov	r2, #0	; 0x0
  50c5f0:	e5948078 	ldr	r8, [r4, #120]
  50c5f4:	e1a0e00f 	mov	lr, pc
  50c5f8:	e593f084 	ldr	pc, [r3, #132]
  50c5fc:	e59f3118 	ldr	r3, [pc, #280]	; 50c71c <_ZN11PostEffects8PostDrawEv+0x318>
  50c600:	e594c000 	ldr	ip, [r4]
  50c604:	e3a0e000 	mov	lr, #0	; 0x0
  50c608:	e1a00004 	mov	r0, r4
  50c60c:	e58de000 	str	lr, [sp]
  50c610:	e7951003 	ldr	r1, [r5, r3]
  50c614:	e7e080d8 	ubfx	r8, r8, #1, #1
  50c618:	e59f3100 	ldr	r3, [pc, #256]	; 50c720 <_ZN11PostEffects8PostDrawEv+0x31c>
  50c61c:	e7952003 	ldr	r2, [r5, r3]
  50c620:	e59f30fc 	ldr	r3, [pc, #252]	; 50c724 <_ZN11PostEffects8PostDrawEv+0x320>
  50c624:	e08f3003 	add	r3, pc, r3
  50c628:	e1a0e00f 	mov	lr, pc
  50c62c:	e59cf034 	ldr	pc, [ip, #52]
  50c630:	e1a02008 	mov	r2, r8
  50c634:	e1a00004 	mov	r0, r4
  50c638:	e5943000 	ldr	r3, [r4]
  50c63c:	e3a01002 	mov	r1, #2	; 0x2
  50c640:	e1a0e00f 	mov	lr, pc
  50c644:	e593f084 	ldr	pc, [r3, #132]
  50c648:	e5943000 	ldr	r3, [r4]
  50c64c:	e1a00004 	mov	r0, r4
  50c650:	e1a0e00f 	mov	lr, pc
  50c654:	e593f018 	ldr	pc, [r3, #24]
  50c658:	e7953006 	ldr	r3, [r5, r6]
  50c65c:	e7958007 	ldr	r8, [r5, r7]
  50c660:	e5d34000 	ldrb	r4, [r3]
  50c664:	e7980104 	ldr	r0, [r8, r4, lsl #2]
  50c668:	e3500000 	cmp	r0, #0	; 0x0
  50c66c:	0a000015 	beq	50c6c8 <_ZN11PostEffects8PostDrawEv+0x2c4>
  50c670:	e3a01000 	mov	r1, #0	; 0x0
  50c674:	eb0948fd 	bl	75ea70 <_ZN6glitch5video8ITexture12setMinFilterENS0_21E_TEXTURE_FILTER_TYPEE>
  50c678:	e7953006 	ldr	r3, [r5, r6]
  50c67c:	e7954007 	ldr	r4, [r5, r7]
  50c680:	e5d35000 	ldrb	r5, [r3]
  50c684:	e7940105 	ldr	r0, [r4, r5, lsl #2]
  50c688:	e3500000 	cmp	r0, #0	; 0x0
  50c68c:	0a000003 	beq	50c6a0 <_ZN11PostEffects8PostDrawEv+0x29c>
  50c690:	e3a01000 	mov	r1, #0	; 0x0
  50c694:	eb094907 	bl	75eab8 <_ZN6glitch5video8ITexture12setMagFilterENS0_21E_TEXTURE_FILTER_TYPEE>
  50c698:	e28dd014 	add	sp, sp, #20	; 0x14
  50c69c:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  50c6a0:	e59f0080 	ldr	r0, [pc, #128]	; 50c728 <_ZN11PostEffects8PostDrawEv+0x324>
  50c6a4:	e3a010a6 	mov	r1, #166	; 0xa6
  50c6a8:	e59f207c 	ldr	r2, [pc, #124]	; 50c72c <_ZN11PostEffects8PostDrawEv+0x328>
  50c6ac:	e59f307c 	ldr	r3, [pc, #124]	; 50c730 <_ZN11PostEffects8PostDrawEv+0x32c>
  50c6b0:	e08f0000 	add	r0, pc, r0
  50c6b4:	e08f2002 	add	r2, pc, r2
  50c6b8:	e08f3003 	add	r3, pc, r3
  50c6bc:	ebf9932f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50c6c0:	e7940105 	ldr	r0, [r4, r5, lsl #2]
  50c6c4:	eafffff1 	b	50c690 <_ZN11PostEffects8PostDrawEv+0x28c>
  50c6c8:	e59f0064 	ldr	r0, [pc, #100]	; 50c734 <_ZN11PostEffects8PostDrawEv+0x330>
  50c6cc:	e3a010a6 	mov	r1, #166	; 0xa6
  50c6d0:	e59f2060 	ldr	r2, [pc, #96]	; 50c738 <_ZN11PostEffects8PostDrawEv+0x334>
  50c6d4:	e59f3060 	ldr	r3, [pc, #96]	; 50c73c <_ZN11PostEffects8PostDrawEv+0x338>
  50c6d8:	e08f0000 	add	r0, pc, r0
  50c6dc:	e08f2002 	add	r2, pc, r2
  50c6e0:	e08f3003 	add	r3, pc, r3
  50c6e4:	ebf99325 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50c6e8:	e7980104 	ldr	r0, [r8, r4, lsl #2]
  50c6ec:	eaffffdf 	b	50c670 <_ZN11PostEffects8PostDrawEv+0x26c>
  50c6f0:	0097908c 	.word	0x0097908c
  50c6f4:	000019f8 	.word	0x000019f8
  50c6f8:	000021e4 	.word	0x000021e4
  50c6fc:	00000848 	.word	0x00000848
  50c700:	0081d8b8 	.word	0x0081d8b8
  50c704:	008386f0 	.word	0x008386f0
  50c708:	0081d8ec 	.word	0x0081d8ec
  50c70c:	0081d874 	.word	0x0081d874
  50c710:	008386ac 	.word	0x008386ac
  50c714:	0081d8a8 	.word	0x0081d8a8
  50c718:	00002c5c 	.word	0x00002c5c
  50c71c:	00003af4 	.word	0x00003af4
  50c720:	000043fc 	.word	0x000043fc
  50c724:	00b21e9c 	.word	0x00b21e9c
  50c728:	0081d6e4 	.word	0x0081d6e4
  50c72c:	0083851c 	.word	0x0083851c
  50c730:	0081d718 	.word	0x0081d718
  50c734:	0081d6bc 	.word	0x0081d6bc
  50c738:	008384f4 	.word	0x008384f4
  50c73c:	0081d6f0 	.word	0x0081d6f0
