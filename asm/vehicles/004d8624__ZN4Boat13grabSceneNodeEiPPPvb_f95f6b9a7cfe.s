/* _ZN4Boat13grabSceneNodeEiPPPvb
 * Boat::grabSceneNode(int, void***, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21933
 * Address: 0x004d8624  Size: 0x228
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat; source candidate from embedded path
 * Source file candidate: Boat.cpp
 * Section: .text
 * Alias symbol indices: 21933
 * Status: analysis listing
 */

004d8624 <_ZN4Boat13grabSceneNodeEiPPPvb>:
  4d8624:	e92d4070 	push	{r4, r5, r6, lr}
  4d8628:	e3510000 	cmp	r1, #0	; 0x0
  4d862c:	e24dd010 	sub	sp, sp, #16	; 0x10
  4d8630:	03a01021 	moveq	r1, #33	; 0x21
  4d8634:	e28d200c 	add	r2, sp, #12	; 0xc
  4d8638:	e1a04000 	mov	r4, r0
  4d863c:	eb050dbc 	bl	61bd34 <_ZN7Vehicle13grabSceneNodeEiPPPvb>
  4d8640:	e59d200c 	ldr	r2, [sp, #12]
  4d8644:	e59432e0 	ldr	r3, [r4, #736]
  4d8648:	e5922060 	ldr	r2, [r2, #96]
  4d864c:	e5832000 	str	r2, [r3]
  4d8650:	e59d200c 	ldr	r2, [sp, #12]
  4d8654:	e59432e0 	ldr	r3, [r4, #736]
  4d8658:	e5922064 	ldr	r2, [r2, #100]
  4d865c:	e58320a0 	str	r2, [r3, #160]
  4d8660:	e59d300c 	ldr	r3, [sp, #12]
  4d8664:	e5932068 	ldr	r2, [r3, #104]
  4d8668:	e584281c 	str	r2, [r4, #2076]
  4d866c:	e5932070 	ldr	r2, [r3, #112]
  4d8670:	e5842824 	str	r2, [r4, #2084]
  4d8674:	e5932074 	ldr	r2, [r3, #116]
  4d8678:	e5842828 	str	r2, [r4, #2088]
  4d867c:	e3a02014 	mov	r2, #20	; 0x14
  4d8680:	e5933078 	ldr	r3, [r3, #120]
  4d8684:	e5842488 	str	r2, [r4, #1160]
  4d8688:	e584382c 	str	r3, [r4, #2092]
  4d868c:	e1a05000 	mov	r5, r0
  4d8690:	ebfc3454 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  4d8694:	e5942050 	ldr	r2, [r4, #80]
  4d8698:	e59f3198 	ldr	r3, [pc, #408]	; 4d8838 <_ZN4Boat13grabSceneNodeEiPPPvb+0x214>
  4d869c:	e79f3003 	ldr	r3, [pc, r3]
  4d86a0:	e1a01302 	lsl	r1, r2, #6
  4d86a4:	e5933010 	ldr	r3, [r3, #16]
  4d86a8:	e0412182 	sub	r2, r1, r2, lsl #3
  4d86ac:	e0833002 	add	r3, r3, r2
  4d86b0:	e5932028 	ldr	r2, [r3, #40]
  4d86b4:	e5933024 	ldr	r3, [r3, #36]
  4d86b8:	e1530002 	cmp	r3, r2
  4d86bc:	0a000004 	beq	4d86d4 <_ZN4Boat13grabSceneNodeEiPPPvb+0xb0>
  4d86c0:	e5933000 	ldr	r3, [r3]
  4d86c4:	e3530000 	cmp	r3, #0	; 0x0
  4d86c8:	a59d300c 	ldrge	r3, [sp, #12]
  4d86cc:	a5933080 	ldrge	r3, [r3, #128]
  4d86d0:	a5843878 	strge	r3, [r4, #2168]
  4d86d4:	e5943828 	ldr	r3, [r4, #2088]
  4d86d8:	e3530000 	cmp	r3, #0	; 0x0
  4d86dc:	0a000047 	beq	4d8800 <_ZN4Boat13grabSceneNodeEiPPPvb+0x1dc>
  4d86e0:	e59d300c 	ldr	r3, [sp, #12]
  4d86e4:	e593307c 	ldr	r3, [r3, #124]
  4d86e8:	e5843838 	str	r3, [r4, #2104]
  4d86ec:	eb1089e1 	bl	8fae78 <_ZN3glf6Thread7sIsMainEv>
  4d86f0:	e3500000 	cmp	r0, #0	; 0x0
  4d86f4:	1a00003d 	bne	4d87f0 <_ZN4Boat13grabSceneNodeEiPPPvb+0x1cc>
  4d86f8:	e59d300c 	ldr	r3, [sp, #12]
  4d86fc:	e28d0008 	add	r0, sp, #8	; 0x8
  4d8700:	e593306c 	ldr	r3, [r3, #108]
  4d8704:	e1a01003 	mov	r1, r3
  4d8708:	e5843820 	str	r3, [r4, #2080]
  4d870c:	e5933000 	ldr	r3, [r3]
  4d8710:	e1a0e00f 	mov	lr, pc
  4d8714:	e593f0f8 	ldr	pc, [r3, #248]
  4d8718:	e59d0008 	ldr	r0, [sp, #8]
  4d871c:	e3500000 	cmp	r0, #0	; 0x0
  4d8720:	0a00003a 	beq	4d8810 <_ZN4Boat13grabSceneNodeEiPPPvb+0x1ec>
  4d8724:	e5902000 	ldr	r2, [r0]
  4d8728:	e28d3010 	add	r3, sp, #16	; 0x10
  4d872c:	e3a0e000 	mov	lr, #0	; 0x0
  4d8730:	e1a0100e 	mov	r1, lr
  4d8734:	e592c020 	ldr	ip, [r2, #32]
  4d8738:	e59f20fc 	ldr	r2, [pc, #252]	; 4d883c <_ZN4Boat13grabSceneNodeEiPPPvb+0x218>
  4d873c:	e523e00c 	str	lr, [r3, #-12]!
  4d8740:	e79f2002 	ldr	r2, [pc, r2]
  4d8744:	e12fff3c 	blx	ip
  4d8748:	e59d6004 	ldr	r6, [sp, #4]
  4d874c:	e3560000 	cmp	r6, #0	; 0x0
  4d8750:	0a000004 	beq	4d8768 <_ZN4Boat13grabSceneNodeEiPPPvb+0x144>
  4d8754:	e1a00006 	mov	r0, r6
  4d8758:	e3a01001 	mov	r1, #1	; 0x1
  4d875c:	ebfab945 	bl	386c78 <__aeabi_uwrite8+0x648>
  4d8760:	e3500000 	cmp	r0, #0	; 0x0
  4d8764:	0a00001c 	beq	4d87dc <_ZN4Boat13grabSceneNodeEiPPPvb+0x1b8>
  4d8768:	e59d0008 	ldr	r0, [sp, #8]
  4d876c:	e3500000 	cmp	r0, #0	; 0x0
  4d8770:	0a000000 	beq	4d8778 <_ZN4Boat13grabSceneNodeEiPPPvb+0x154>
  4d8774:	ebfac398 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d8778:	e5943820 	ldr	r3, [r4, #2080]
  4d877c:	e3a01091 	mov	r1, #145	; 0x91
  4d8780:	e1a00003 	mov	r0, r3
  4d8784:	e5933000 	ldr	r3, [r3]
  4d8788:	e1a0e00f 	mov	lr, pc
  4d878c:	e593f0d4 	ldr	pc, [r3, #212]
  4d8790:	e59430dc 	ldr	r3, [r4, #220]
  4d8794:	e3a010c8 	mov	r1, #200	; 0xc8
  4d8798:	e1a00003 	mov	r0, r3
  4d879c:	e5933000 	ldr	r3, [r3]
  4d87a0:	e1a0e00f 	mov	lr, pc
  4d87a4:	e593f0d4 	ldr	pc, [r3, #212]
  4d87a8:	e1a00004 	mov	r0, r4
  4d87ac:	e3a01001 	mov	r1, #1	; 0x1
  4d87b0:	eb053288 	bl	6251d8 <_ZN7Vehicle21enableBackfaceCullingEb>
  4d87b4:	e5943008 	ldr	r3, [r4, #8]
  4d87b8:	e3130001 	tst	r3, #1	; 0x1
  4d87bc:	0a000003 	beq	4d87d0 <_ZN4Boat13grabSceneNodeEiPPPvb+0x1ac>
  4d87c0:	e1a00004 	mov	r0, r4
  4d87c4:	e5943000 	ldr	r3, [r4]
  4d87c8:	e1a0e00f 	mov	lr, pc
  4d87cc:	e593f138 	ldr	pc, [r3, #312]
  4d87d0:	e1a00005 	mov	r0, r5
  4d87d4:	e28dd010 	add	sp, sp, #16	; 0x10
  4d87d8:	e8bd8070 	pop	{r4, r5, r6, pc}
  4d87dc:	e1a00006 	mov	r0, r6
  4d87e0:	eb09f2bb 	bl	7552d4 <_ZN6glitch5video27CMaterialVertexAttributeMapD1Ev>
  4d87e4:	e1a00006 	mov	r0, r6
  4d87e8:	ebfacf9d 	bl	38c664 <_ZdlPv>
  4d87ec:	eaffffdd 	b	4d8768 <_ZN4Boat13grabSceneNodeEiPPPvb+0x144>
  4d87f0:	e1a00004 	mov	r0, r4
  4d87f4:	e3a01000 	mov	r1, #0	; 0x0
  4d87f8:	eb000013 	bl	4d884c <_ZN4Boat8PostLoadEb>
  4d87fc:	eaffffbd 	b	4d86f8 <_ZN4Boat13grabSceneNodeEiPPPvb+0xd4>
  4d8800:	e594382c 	ldr	r3, [r4, #2092]
  4d8804:	e3530000 	cmp	r3, #0	; 0x0
  4d8808:	1affffb4 	bne	4d86e0 <_ZN4Boat13grabSceneNodeEiPPPvb+0xbc>
  4d880c:	eaffffb6 	b	4d86ec <_ZN4Boat13grabSceneNodeEiPPPvb+0xc8>
  4d8810:	e59f0028 	ldr	r0, [pc, #40]	; 4d8840 <_ZN4Boat13grabSceneNodeEiPPPvb+0x21c>
  4d8814:	e3a010a6 	mov	r1, #166	; 0xa6
  4d8818:	e59f2024 	ldr	r2, [pc, #36]	; 4d8844 <_ZN4Boat13grabSceneNodeEiPPPvb+0x220>
  4d881c:	e59f3024 	ldr	r3, [pc, #36]	; 4d8848 <_ZN4Boat13grabSceneNodeEiPPPvb+0x224>
  4d8820:	e08f0000 	add	r0, pc, r0
  4d8824:	e08f2002 	add	r2, pc, r2
  4d8828:	e08f3003 	add	r3, pc, r3
  4d882c:	ebfa62d3 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d8830:	e59d0008 	ldr	r0, [sp, #8]
  4d8834:	eaffffba 	b	4d8724 <_ZN4Boat13grabSceneNodeEiPPPvb+0x100>
  4d8838:	009b0408 	.word	0x009b0408
  4d883c:	009af3a4 	.word	0x009af3a4
  4d8840:	00851574 	.word	0x00851574
  4d8844:	0086c518 	.word	0x0086c518
  4d8848:	008515a8 	.word	0x008515a8
