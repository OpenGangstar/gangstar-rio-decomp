/* _ZN13StringManager5SheetC1ERKS0_
 * StringManager::Sheet::Sheet(StringManager::Sheet const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25940
 * Address: 0x005226a8  Size: 0x1c4
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25940
 * Status: analysis listing
 */

005226a8 <_ZN13StringManager5SheetC1ERKS0_>:
  5226a8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5226ac:	e1a05001 	mov	r5, r1
  5226b0:	e1a09000 	mov	r9, r0
  5226b4:	e24dd024 	sub	sp, sp, #36	; 0x24
  5226b8:	e5d53000 	ldrb	r3, [r5]
  5226bc:	e28d201c 	add	r2, sp, #28	; 0x1c
  5226c0:	e28d1018 	add	r1, sp, #24	; 0x18
  5226c4:	e59f7194 	ldr	r7, [pc, #404]	; 522860 <_ZN13StringManager5SheetC1ERKS0_+0x1b8>
  5226c8:	e5c03000 	strb	r3, [r0]
  5226cc:	e08f7007 	add	r7, pc, r7
  5226d0:	e5950004 	ldr	r0, [r5, #4]
  5226d4:	e240000c 	sub	r0, r0, #12	; 0xc
  5226d8:	ebfb8a70 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  5226dc:	e3a03000 	mov	r3, #0	; 0x0
  5226e0:	e5890004 	str	r0, [r9, #4]
  5226e4:	e595600c 	ldr	r6, [r5, #12]
  5226e8:	e5952008 	ldr	r2, [r5, #8]
  5226ec:	e5893010 	str	r3, [r9, #16]
  5226f0:	e0626006 	rsb	r6, r2, r6
  5226f4:	e5893008 	str	r3, [r9, #8]
  5226f8:	e589300c 	str	r3, [r9, #12]
  5226fc:	e1b061c6 	asrs	r6, r6, #3
  522700:	01a04006 	moveq	r4, r6
  522704:	1a000047 	bne	522828 <_ZN13StringManager5SheetC1ERKS0_+0x180>
  522708:	e5894008 	str	r4, [r9, #8]
  52270c:	e0846006 	add	r6, r4, r6
  522710:	e589400c 	str	r4, [r9, #12]
  522714:	e5896010 	str	r6, [r9, #16]
  522718:	e595a00c 	ldr	sl, [r5, #12]
  52271c:	e5955008 	ldr	r5, [r5, #8]
  522720:	e155000a 	cmp	r5, sl
  522724:	0a000021 	beq	5227b0 <_ZN13StringManager5SheetC1ERKS0_+0x108>
  522728:	e59f3134 	ldr	r3, [pc, #308]	; 522864 <_ZN13StringManager5SheetC1ERKS0_+0x1bc>
  52272c:	e28d1014 	add	r1, sp, #20	; 0x14
  522730:	e59fb130 	ldr	fp, [pc, #304]	; 522868 <_ZN13StringManager5SheetC1ERKS0_+0x1c0>
  522734:	e28d2010 	add	r2, sp, #16	; 0x10
  522738:	e58d900c 	str	r9, [sp, #12]
  52273c:	e1a09003 	mov	r9, r3
  522740:	e98d0006 	stmib	sp, {r1, r2}
  522744:	e3540000 	cmp	r4, #0	; 0x0
  522748:	0a000013 	beq	52279c <_ZN13StringManager5SheetC1ERKS0_+0xf4>
  52274c:	e5956000 	ldr	r6, [r5]
  522750:	e246600c 	sub	r6, r6, #12	; 0xc
  522754:	e5963008 	ldr	r3, [r6, #8]
  522758:	e3530000 	cmp	r3, #0	; 0x0
  52275c:	ba00002c 	blt	522814 <_ZN13StringManager5SheetC1ERKS0_+0x16c>
  522760:	e7973009 	ldr	r3, [r7, r9]
  522764:	e1560003 	cmp	r6, r3
  522768:	1a000038 	bne	522850 <_ZN13StringManager5SheetC1ERKS0_+0x1a8>
  52276c:	e286000c 	add	r0, r6, #12	; 0xc
  522770:	e5840000 	str	r0, [r4]
  522774:	e5956004 	ldr	r6, [r5, #4]
  522778:	e246800c 	sub	r8, r6, #12	; 0xc
  52277c:	e5983008 	ldr	r3, [r8, #8]
  522780:	e3530000 	cmp	r3, #0	; 0x0
  522784:	ba00000d 	blt	5227c0 <_ZN13StringManager5SheetC1ERKS0_+0x118>
  522788:	e797300b 	ldr	r3, [r7, fp]
  52278c:	e1580003 	cmp	r8, r3
  522790:	1a000029 	bne	52283c <_ZN13StringManager5SheetC1ERKS0_+0x194>
  522794:	e288800c 	add	r8, r8, #12	; 0xc
  522798:	e5848004 	str	r8, [r4, #4]
  52279c:	e2855008 	add	r5, r5, #8	; 0x8
  5227a0:	e2844008 	add	r4, r4, #8	; 0x8
  5227a4:	e15a0005 	cmp	sl, r5
  5227a8:	1affffe5 	bne	522744 <_ZN13StringManager5SheetC1ERKS0_+0x9c>
  5227ac:	e59d900c 	ldr	r9, [sp, #12]
  5227b0:	e589400c 	str	r4, [r9, #12]
  5227b4:	e1a00009 	mov	r0, r9
  5227b8:	e28dd024 	add	sp, sp, #36	; 0x24
  5227bc:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5227c0:	e5981004 	ldr	r1, [r8, #4]
  5227c4:	e59d2004 	ldr	r2, [sp, #4]
  5227c8:	e516000c 	ldr	r0, [r6, #-12]
  5227cc:	eb00a7a4 	bl	54c664 <_ZNSbIc9ci_traitsIcESaIcEE4_Rep9_S_createEjjRKS1_>
  5227d0:	e516200c 	ldr	r2, [r6, #-12]
  5227d4:	e3520000 	cmp	r2, #0	; 0x0
  5227d8:	e1a03000 	mov	r3, r0
  5227dc:	0280800c 	addeq	r8, r0, #12	; 0xc
  5227e0:	0a000006 	beq	522800 <_ZN13StringManager5SheetC1ERKS0_+0x158>
  5227e4:	e280800c 	add	r8, r0, #12	; 0xc
  5227e8:	e1a01006 	mov	r1, r6
  5227ec:	e1a00008 	mov	r0, r8
  5227f0:	e58d3000 	str	r3, [sp]
  5227f4:	eb00a7bd 	bl	54c6f0 <_ZNSbIc9ci_traitsIcESaIcEE7_M_copyEPcPKcj>
  5227f8:	e516200c 	ldr	r2, [r6, #-12]
  5227fc:	e59d3000 	ldr	r3, [sp]
  522800:	e3a01000 	mov	r1, #0	; 0x0
  522804:	e5832000 	str	r2, [r3]
  522808:	e5831008 	str	r1, [r3, #8]
  52280c:	e7c81002 	strb	r1, [r8, r2]
  522810:	eaffffe0 	b	522798 <_ZN13StringManager5SheetC1ERKS0_+0xf0>
  522814:	e1a00006 	mov	r0, r6
  522818:	e59d1008 	ldr	r1, [sp, #8]
  52281c:	e3a02000 	mov	r2, #0	; 0x0
  522820:	ebfb9f66 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  522824:	eaffffd1 	b	522770 <_ZN13StringManager5SheetC1ERKS0_+0xc8>
  522828:	e1a06186 	lsl	r6, r6, #3
  52282c:	e1a00006 	mov	r0, r6
  522830:	ebf9a6cc 	bl	38c368 <_Z11CustomAllocj>
  522834:	e1a04000 	mov	r4, r0
  522838:	eaffffb2 	b	522708 <_ZN13StringManager5SheetC1ERKS0_+0x60>
  52283c:	e2880008 	add	r0, r8, #8	; 0x8
  522840:	e3a01001 	mov	r1, #1	; 0x1
  522844:	eb1d85ee 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  522848:	e288800c 	add	r8, r8, #12	; 0xc
  52284c:	eaffffd1 	b	522798 <_ZN13StringManager5SheetC1ERKS0_+0xf0>
  522850:	e2860008 	add	r0, r6, #8	; 0x8
  522854:	e3a01001 	mov	r1, #1	; 0x1
  522858:	eb1d85e9 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  52285c:	eaffffc2 	b	52276c <_ZN13StringManager5SheetC1ERKS0_+0xc4>
  522860:	00962dd8 	.word	0x00962dd8
  522864:	000041b8 	.word	0x000041b8
  522868:	00000918 	.word	0x00000918
