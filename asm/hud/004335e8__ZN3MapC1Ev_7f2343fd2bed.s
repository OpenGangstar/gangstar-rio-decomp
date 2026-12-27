/* _ZN3MapC1Ev
 * Map::Map()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25874
 * Address: 0x004335e8  Size: 0x298
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:Map
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25874
 * Status: analysis listing
 */

004335e8 <_ZN3MapC1Ev>:
  4335e8:	e92d4070 	push	{r4, r5, r6, lr}
  4335ec:	eddf7a96 	flds	s15, [pc, #600]
  4335f0:	e3a05000 	mov	r5, #0	; 0x0
  4335f4:	edc07a11 	fsts	s15, [r0, #68]
  4335f8:	e24dd008 	sub	sp, sp, #8	; 0x8
  4335fc:	edc07a04 	fsts	s15, [r0, #16]
  433600:	edc07a05 	fsts	s15, [r0, #20]
  433604:	edc07a0c 	fsts	s15, [r0, #48]
  433608:	edc07a0d 	fsts	s15, [r0, #52]
  43360c:	edc07a0e 	fsts	s15, [r0, #56]
  433610:	edc07a0f 	fsts	s15, [r0, #60]
  433614:	edc07a10 	fsts	s15, [r0, #64]
  433618:	e5805000 	str	r5, [r0]
  43361c:	e1a04000 	mov	r4, r0
  433620:	e5c0500c 	strb	r5, [r0, #12]
  433624:	e5805018 	str	r5, [r0, #24]
  433628:	e580501c 	str	r5, [r0, #28]
  43362c:	e5805020 	str	r5, [r0, #32]
  433630:	e5805024 	str	r5, [r0, #36]
  433634:	e5805028 	str	r5, [r0, #40]
  433638:	e580502c 	str	r5, [r0, #44]
  43363c:	e5805050 	str	r5, [r0, #80]
  433640:	e1c055b4 	strh	r5, [r0, #84]
  433644:	e1c055b6 	strh	r5, [r0, #86]
  433648:	ebfd77de 	bl	3915c8 <_Z14GetVideoDriverv>
  43364c:	e1a03005 	mov	r3, r5
  433650:	e3a02008 	mov	r2, #8	; 0x8
  433654:	e59010c4 	ldr	r1, [r0, #196]
  433658:	e28d0004 	add	r0, sp, #4	; 0x4
  43365c:	eb0c8217 	bl	753ec0 <_ZN6glitch5video24CMaterialRendererManager22createMaterialInstanceENS0_15E_MATERIAL_TYPEEPNS_7collada15CColladaFactoryE>
  433660:	e59d6004 	ldr	r6, [sp, #4]
  433664:	e1560005 	cmp	r6, r5
  433668:	0a000002 	beq	433678 <_ZN3MapC1Ev+0x90>
  43366c:	e1a00006 	mov	r0, r6
  433670:	e3a01001 	mov	r1, #1	; 0x1
  433674:	ebfd4d71 	bl	386c40 <__aeabi_uwrite8+0x610>
  433678:	e5945050 	ldr	r5, [r4, #80]
  43367c:	e5846050 	str	r6, [r4, #80]
  433680:	e3550000 	cmp	r5, #0	; 0x0
  433684:	0a000007 	beq	4336a8 <_ZN3MapC1Ev+0xc0>
  433688:	e5953000 	ldr	r3, [r5]
  43368c:	e3530002 	cmp	r3, #2	; 0x2
  433690:	0a000067 	beq	433834 <_ZN3MapC1Ev+0x24c>
  433694:	e1a00005 	mov	r0, r5
  433698:	e3a01001 	mov	r1, #1	; 0x1
  43369c:	ebfd4d75 	bl	386c78 <__aeabi_uwrite8+0x648>
  4336a0:	e3500000 	cmp	r0, #0	; 0x0
  4336a4:	0a000023 	beq	433738 <_ZN3MapC1Ev+0x150>
  4336a8:	e59d5004 	ldr	r5, [sp, #4]
  4336ac:	e3550000 	cmp	r5, #0	; 0x0
  4336b0:	0a000007 	beq	4336d4 <_ZN3MapC1Ev+0xec>
  4336b4:	e5953000 	ldr	r3, [r5]
  4336b8:	e3530002 	cmp	r3, #2	; 0x2
  4336bc:	0a00005f 	beq	433840 <_ZN3MapC1Ev+0x258>
  4336c0:	e1a00005 	mov	r0, r5
  4336c4:	e3a01001 	mov	r1, #1	; 0x1
  4336c8:	ebfd4d6a 	bl	386c78 <__aeabi_uwrite8+0x648>
  4336cc:	e3500000 	cmp	r0, #0	; 0x0
  4336d0:	0a00001d 	beq	43374c <_ZN3MapC1Ev+0x164>
  4336d4:	e5945050 	ldr	r5, [r4, #80]
  4336d8:	e3550000 	cmp	r5, #0	; 0x0
  4336dc:	0a000021 	beq	433768 <_ZN3MapC1Ev+0x180>
  4336e0:	e5950004 	ldr	r0, [r5, #4]
  4336e4:	e3500000 	cmp	r0, #0	; 0x0
  4336e8:	0a00002a 	beq	433798 <_ZN3MapC1Ev+0x1b0>
  4336ec:	e3a02000 	mov	r2, #0	; 0x0
  4336f0:	e3a01003 	mov	r1, #3	; 0x3
  4336f4:	e1a03002 	mov	r3, r2
  4336f8:	eb0c6aa8 	bl	74e1a0 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEtb>
  4336fc:	e5945050 	ldr	r5, [r4, #80]
  433700:	e3550000 	cmp	r5, #0	; 0x0
  433704:	e1c405b4 	strh	r0, [r4, #84]
  433708:	0a000033 	beq	4337dc <_ZN3MapC1Ev+0x1f4>
  43370c:	e5950004 	ldr	r0, [r5, #4]
  433710:	e3500000 	cmp	r0, #0	; 0x0
  433714:	0a00003c 	beq	43380c <_ZN3MapC1Ev+0x224>
  433718:	e3a02000 	mov	r2, #0	; 0x0
  43371c:	e3a01002 	mov	r1, #2	; 0x2
  433720:	e1a03002 	mov	r3, r2
  433724:	eb0c6a9d 	bl	74e1a0 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEtb>
  433728:	e1c405b6 	strh	r0, [r4, #86]
  43372c:	e1a00004 	mov	r0, r4
  433730:	e28dd008 	add	sp, sp, #8	; 0x8
  433734:	e8bd8070 	pop	{r4, r5, r6, pc}
  433738:	e1a00005 	mov	r0, r5
  43373c:	eb0c5f20 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  433740:	e1a00005 	mov	r0, r5
  433744:	ebfd63c6 	bl	38c664 <_ZdlPv>
  433748:	eaffffd6 	b	4336a8 <_ZN3MapC1Ev+0xc0>
  43374c:	e1a00005 	mov	r0, r5
  433750:	eb0c5f1b 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  433754:	e1a00005 	mov	r0, r5
  433758:	ebfd63c1 	bl	38c664 <_ZdlPv>
  43375c:	e5945050 	ldr	r5, [r4, #80]
  433760:	e3550000 	cmp	r5, #0	; 0x0
  433764:	1affffdd 	bne	4336e0 <_ZN3MapC1Ev+0xf8>
  433768:	e59f00e0 	ldr	r0, [pc, #224]	; 433850 <_ZN3MapC1Ev+0x268>
  43376c:	e3a010a6 	mov	r1, #166	; 0xa6
  433770:	e59f20dc 	ldr	r2, [pc, #220]	; 433854 <_ZN3MapC1Ev+0x26c>
  433774:	e59f30dc 	ldr	r3, [pc, #220]	; 433858 <_ZN3MapC1Ev+0x270>
  433778:	e08f0000 	add	r0, pc, r0
  43377c:	e08f2002 	add	r2, pc, r2
  433780:	e08f3003 	add	r3, pc, r3
  433784:	ebfcf6fd 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  433788:	e5945050 	ldr	r5, [r4, #80]
  43378c:	e5950004 	ldr	r0, [r5, #4]
  433790:	e3500000 	cmp	r0, #0	; 0x0
  433794:	1affffd4 	bne	4336ec <_ZN3MapC1Ev+0x104>
  433798:	e59f00bc 	ldr	r0, [pc, #188]	; 43385c <_ZN3MapC1Ev+0x274>
  43379c:	e3a010a6 	mov	r1, #166	; 0xa6
  4337a0:	e59f20b8 	ldr	r2, [pc, #184]	; 433860 <_ZN3MapC1Ev+0x278>
  4337a4:	e59f30b8 	ldr	r3, [pc, #184]	; 433864 <_ZN3MapC1Ev+0x27c>
  4337a8:	e08f0000 	add	r0, pc, r0
  4337ac:	e08f2002 	add	r2, pc, r2
  4337b0:	e08f3003 	add	r3, pc, r3
  4337b4:	ebfcf6f1 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4337b8:	e3a02000 	mov	r2, #0	; 0x0
  4337bc:	e5950004 	ldr	r0, [r5, #4]
  4337c0:	e3a01003 	mov	r1, #3	; 0x3
  4337c4:	e1a03002 	mov	r3, r2
  4337c8:	eb0c6a74 	bl	74e1a0 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEtb>
  4337cc:	e5945050 	ldr	r5, [r4, #80]
  4337d0:	e3550000 	cmp	r5, #0	; 0x0
  4337d4:	e1c405b4 	strh	r0, [r4, #84]
  4337d8:	1affffcb 	bne	43370c <_ZN3MapC1Ev+0x124>
  4337dc:	e59f0084 	ldr	r0, [pc, #132]	; 433868 <_ZN3MapC1Ev+0x280>
  4337e0:	e3a010a6 	mov	r1, #166	; 0xa6
  4337e4:	e59f2080 	ldr	r2, [pc, #128]	; 43386c <_ZN3MapC1Ev+0x284>
  4337e8:	e59f3080 	ldr	r3, [pc, #128]	; 433870 <_ZN3MapC1Ev+0x288>
  4337ec:	e08f0000 	add	r0, pc, r0
  4337f0:	e08f2002 	add	r2, pc, r2
  4337f4:	e08f3003 	add	r3, pc, r3
  4337f8:	ebfcf6e0 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4337fc:	e5945050 	ldr	r5, [r4, #80]
  433800:	e5950004 	ldr	r0, [r5, #4]
  433804:	e3500000 	cmp	r0, #0	; 0x0
  433808:	1affffc2 	bne	433718 <_ZN3MapC1Ev+0x130>
  43380c:	e59f0060 	ldr	r0, [pc, #96]	; 433874 <_ZN3MapC1Ev+0x28c>
  433810:	e3a010a6 	mov	r1, #166	; 0xa6
  433814:	e59f205c 	ldr	r2, [pc, #92]	; 433878 <_ZN3MapC1Ev+0x290>
  433818:	e59f305c 	ldr	r3, [pc, #92]	; 43387c <_ZN3MapC1Ev+0x294>
  43381c:	e08f0000 	add	r0, pc, r0
  433820:	e08f2002 	add	r2, pc, r2
  433824:	e08f3003 	add	r3, pc, r3
  433828:	ebfcf6d4 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  43382c:	e5950004 	ldr	r0, [r5, #4]
  433830:	eaffffb8 	b	433718 <_ZN3MapC1Ev+0x130>
  433834:	e1a00005 	mov	r0, r5
  433838:	eb0c656c 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  43383c:	eaffff94 	b	433694 <_ZN3MapC1Ev+0xac>
  433840:	e1a00005 	mov	r0, r5
  433844:	eb0c6569 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  433848:	eaffff9c 	b	4336c0 <_ZN3MapC1Ev+0xd8>
  43384c:	00000000 	.word	0x00000000
  433850:	008f661c 	.word	0x008f661c
  433854:	009039d4 	.word	0x009039d4
  433858:	008f6650 	.word	0x008f6650
  43385c:	008f65ec 	.word	0x008f65ec
  433860:	00903890 	.word	0x00903890
  433864:	008f6620 	.word	0x008f6620
  433868:	008f65a8 	.word	0x008f65a8
  43386c:	00903960 	.word	0x00903960
  433870:	008f65dc 	.word	0x008f65dc
  433874:	008f6578 	.word	0x008f6578
  433878:	0090381c 	.word	0x0090381c
  43387c:	008f65ac 	.word	0x008f65ac
