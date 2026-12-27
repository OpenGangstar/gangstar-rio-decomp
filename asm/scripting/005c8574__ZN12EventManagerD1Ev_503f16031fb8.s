/* _ZN12EventManagerD1Ev
 * EventManager::~EventManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26909
 * Address: 0x005c8574  Size: 0x39c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:EventManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26909
 * Status: analysis listing
 */

005c8574 <_ZN12EventManagerD1Ev>:
  5c8574:	e59f338c 	ldr	r3, [pc, #908]	; 5c8908 <_ZN12EventManagerD1Ev+0x394>
  5c8578:	e59f238c 	ldr	r2, [pc, #908]	; 5c890c <_ZN12EventManagerD1Ev+0x398>
  5c857c:	e08f3003 	add	r3, pc, r3
  5c8580:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5c8584:	e7932002 	ldr	r2, [r3, r2]
  5c8588:	e1a04000 	mov	r4, r0
  5c858c:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  5c8590:	e2822008 	add	r2, r2, #8	; 0x8
  5c8594:	e5802000 	str	r2, [r0]
  5c8598:	e5b4301c 	ldr	r3, [r4, #28]!
  5c859c:	e1a09000 	mov	r9, r0
  5c85a0:	e1540003 	cmp	r4, r3
  5c85a4:	e1a00003 	mov	r0, r3
  5c85a8:	e3a01000 	mov	r1, #0	; 0x0
  5c85ac:	0a000003 	beq	5c85c0 <_ZN12EventManagerD1Ev+0x4c>
  5c85b0:	e5935000 	ldr	r5, [r3]
  5c85b4:	ebf70f71 	bl	38c380 <_Z10CustomFreePvi>
  5c85b8:	e1a03005 	mov	r3, r5
  5c85bc:	eafffff7 	b	5c85a0 <_ZN12EventManagerD1Ev+0x2c>
  5c85c0:	e5993024 	ldr	r3, [r9, #36]
  5c85c4:	e2895024 	add	r5, r9, #36	; 0x24
  5c85c8:	e589401c 	str	r4, [r9, #28]
  5c85cc:	e5894020 	str	r4, [r9, #32]
  5c85d0:	e1550003 	cmp	r5, r3
  5c85d4:	e1a00003 	mov	r0, r3
  5c85d8:	e3a01000 	mov	r1, #0	; 0x0
  5c85dc:	0a000003 	beq	5c85f0 <_ZN12EventManagerD1Ev+0x7c>
  5c85e0:	e5936000 	ldr	r6, [r3]
  5c85e4:	ebf70f65 	bl	38c380 <_Z10CustomFreePvi>
  5c85e8:	e1a03006 	mov	r3, r6
  5c85ec:	eafffff7 	b	5c85d0 <_ZN12EventManagerD1Ev+0x5c>
  5c85f0:	e599301c 	ldr	r3, [r9, #28]
  5c85f4:	e1540003 	cmp	r4, r3
  5c85f8:	e1a00003 	mov	r0, r3
  5c85fc:	e3a01000 	mov	r1, #0	; 0x0
  5c8600:	0a000003 	beq	5c8614 <_ZN12EventManagerD1Ev+0xa0>
  5c8604:	e5935000 	ldr	r5, [r3]
  5c8608:	ebf70f5c 	bl	38c380 <_Z10CustomFreePvi>
  5c860c:	e1a03005 	mov	r3, r5
  5c8610:	eafffff7 	b	5c85f4 <_ZN12EventManagerD1Ev+0x80>
  5c8614:	e599300c 	ldr	r3, [r9, #12]
  5c8618:	e2898004 	add	r8, r9, #4	; 0x4
  5c861c:	e58d9014 	str	r9, [sp, #20]
  5c8620:	e58d3010 	str	r3, [sp, #16]
  5c8624:	e59d3010 	ldr	r3, [sp, #16]
  5c8628:	e3530000 	cmp	r3, #0	; 0x0
  5c862c:	0a0000ad 	beq	5c88e8 <_ZN12EventManagerD1Ev+0x374>
  5c8630:	e59d3010 	ldr	r3, [sp, #16]
  5c8634:	e593300c 	ldr	r3, [r3, #12]
  5c8638:	e58d300c 	str	r3, [sp, #12]
  5c863c:	e59d300c 	ldr	r3, [sp, #12]
  5c8640:	e3530000 	cmp	r3, #0	; 0x0
  5c8644:	0a00009c 	beq	5c88bc <_ZN12EventManagerD1Ev+0x348>
  5c8648:	e59d300c 	ldr	r3, [sp, #12]
  5c864c:	e593300c 	ldr	r3, [r3, #12]
  5c8650:	e58d3008 	str	r3, [sp, #8]
  5c8654:	e59d3008 	ldr	r3, [sp, #8]
  5c8658:	e3530000 	cmp	r3, #0	; 0x0
  5c865c:	0a000083 	beq	5c8870 <_ZN12EventManagerD1Ev+0x2fc>
  5c8660:	e59d3008 	ldr	r3, [sp, #8]
  5c8664:	e593300c 	ldr	r3, [r3, #12]
  5c8668:	e58d3004 	str	r3, [sp, #4]
  5c866c:	e59d3004 	ldr	r3, [sp, #4]
  5c8670:	e3530000 	cmp	r3, #0	; 0x0
  5c8674:	0a000072 	beq	5c8844 <_ZN12EventManagerD1Ev+0x2d0>
  5c8678:	e59d3004 	ldr	r3, [sp, #4]
  5c867c:	e593300c 	ldr	r3, [r3, #12]
  5c8680:	e58d3000 	str	r3, [sp]
  5c8684:	e59d3000 	ldr	r3, [sp]
  5c8688:	e3530000 	cmp	r3, #0	; 0x0
  5c868c:	0a00005d 	beq	5c8808 <_ZN12EventManagerD1Ev+0x294>
  5c8690:	e59d3000 	ldr	r3, [sp]
  5c8694:	e593900c 	ldr	r9, [r3, #12]
  5c8698:	e3590000 	cmp	r9, #0	; 0x0
  5c869c:	0a00004a 	beq	5c87cc <_ZN12EventManagerD1Ev+0x258>
  5c86a0:	e599b00c 	ldr	fp, [r9, #12]
  5c86a4:	e35b0000 	cmp	fp, #0	; 0x0
  5c86a8:	0a000038 	beq	5c8790 <_ZN12EventManagerD1Ev+0x21c>
  5c86ac:	e59ba00c 	ldr	sl, [fp, #12]
  5c86b0:	e35a0000 	cmp	sl, #0	; 0x0
  5c86b4:	0a000025 	beq	5c8750 <_ZN12EventManagerD1Ev+0x1dc>
  5c86b8:	e59a600c 	ldr	r6, [sl, #12]
  5c86bc:	e3560000 	cmp	r6, #0	; 0x0
  5c86c0:	0a000012 	beq	5c8710 <_ZN12EventManagerD1Ev+0x19c>
  5c86c4:	e1a00008 	mov	r0, r8
  5c86c8:	e596100c 	ldr	r1, [r6, #12]
  5c86cc:	eb0007ac 	bl	5ca584 <_ZNSt8_Rb_treeIiSt4pairIKiSt4listIP14IEventReceiver13GameAllocatorIS4_EEESt10_Select1stIS8_ESt4lessIiESaIS8_EE8_M_eraseEPSt13_Rb_tree_nodeIS8_E>
  5c86d0:	e5960014 	ldr	r0, [r6, #20]
  5c86d4:	e2865014 	add	r5, r6, #20	; 0x14
  5c86d8:	e5967008 	ldr	r7, [r6, #8]
  5c86dc:	e1500005 	cmp	r0, r5
  5c86e0:	0a000005 	beq	5c86fc <_ZN12EventManagerD1Ev+0x188>
  5c86e4:	e5904000 	ldr	r4, [r0]
  5c86e8:	e3a01000 	mov	r1, #0	; 0x0
  5c86ec:	ebf70f23 	bl	38c380 <_Z10CustomFreePvi>
  5c86f0:	e1540005 	cmp	r4, r5
  5c86f4:	e1a00004 	mov	r0, r4
  5c86f8:	1afffff9 	bne	5c86e4 <_ZN12EventManagerD1Ev+0x170>
  5c86fc:	e1a00006 	mov	r0, r6
  5c8700:	ebf70fd7 	bl	38c664 <_ZdlPv>
  5c8704:	e3570000 	cmp	r7, #0	; 0x0
  5c8708:	11a06007 	movne	r6, r7
  5c870c:	1affffec 	bne	5c86c4 <_ZN12EventManagerD1Ev+0x150>
  5c8710:	e59a0014 	ldr	r0, [sl, #20]
  5c8714:	e28a5014 	add	r5, sl, #20	; 0x14
  5c8718:	e59a6008 	ldr	r6, [sl, #8]
  5c871c:	e1500005 	cmp	r0, r5
  5c8720:	0a000005 	beq	5c873c <_ZN12EventManagerD1Ev+0x1c8>
  5c8724:	e5904000 	ldr	r4, [r0]
  5c8728:	e3a01000 	mov	r1, #0	; 0x0
  5c872c:	ebf70f13 	bl	38c380 <_Z10CustomFreePvi>
  5c8730:	e1540005 	cmp	r4, r5
  5c8734:	e1a00004 	mov	r0, r4
  5c8738:	1afffff9 	bne	5c8724 <_ZN12EventManagerD1Ev+0x1b0>
  5c873c:	e1a0000a 	mov	r0, sl
  5c8740:	ebf70fc7 	bl	38c664 <_ZdlPv>
  5c8744:	e3560000 	cmp	r6, #0	; 0x0
  5c8748:	11a0a006 	movne	sl, r6
  5c874c:	1affffd9 	bne	5c86b8 <_ZN12EventManagerD1Ev+0x144>
  5c8750:	e59b0014 	ldr	r0, [fp, #20]
  5c8754:	e28b5014 	add	r5, fp, #20	; 0x14
  5c8758:	e59b6008 	ldr	r6, [fp, #8]
  5c875c:	e1500005 	cmp	r0, r5
  5c8760:	0a000005 	beq	5c877c <_ZN12EventManagerD1Ev+0x208>
  5c8764:	e5904000 	ldr	r4, [r0]
  5c8768:	e3a01000 	mov	r1, #0	; 0x0
  5c876c:	ebf70f03 	bl	38c380 <_Z10CustomFreePvi>
  5c8770:	e1540005 	cmp	r4, r5
  5c8774:	e1a00004 	mov	r0, r4
  5c8778:	1afffff9 	bne	5c8764 <_ZN12EventManagerD1Ev+0x1f0>
  5c877c:	e1a0000b 	mov	r0, fp
  5c8780:	ebf70fb7 	bl	38c664 <_ZdlPv>
  5c8784:	e3560000 	cmp	r6, #0	; 0x0
  5c8788:	11a0b006 	movne	fp, r6
  5c878c:	1affffc6 	bne	5c86ac <_ZN12EventManagerD1Ev+0x138>
  5c8790:	e5990014 	ldr	r0, [r9, #20]
  5c8794:	e2894014 	add	r4, r9, #20	; 0x14
  5c8798:	e5996008 	ldr	r6, [r9, #8]
  5c879c:	e1500004 	cmp	r0, r4
  5c87a0:	0a000005 	beq	5c87bc <_ZN12EventManagerD1Ev+0x248>
  5c87a4:	e5905000 	ldr	r5, [r0]
  5c87a8:	e3a01000 	mov	r1, #0	; 0x0
  5c87ac:	ebf70ef3 	bl	38c380 <_Z10CustomFreePvi>
  5c87b0:	e1550004 	cmp	r5, r4
  5c87b4:	e1a00005 	mov	r0, r5
  5c87b8:	1afffff9 	bne	5c87a4 <_ZN12EventManagerD1Ev+0x230>
  5c87bc:	e1a00009 	mov	r0, r9
  5c87c0:	e1a09006 	mov	r9, r6
  5c87c4:	ebf70fa6 	bl	38c664 <_ZdlPv>
  5c87c8:	eaffffb2 	b	5c8698 <_ZN12EventManagerD1Ev+0x124>
  5c87cc:	e59d3000 	ldr	r3, [sp]
  5c87d0:	e2835014 	add	r5, r3, #20	; 0x14
  5c87d4:	e5934008 	ldr	r4, [r3, #8]
  5c87d8:	e5936014 	ldr	r6, [r3, #20]
  5c87dc:	ea000001 	b	5c87e8 <_ZN12EventManagerD1Ev+0x274>
  5c87e0:	e5966000 	ldr	r6, [r6]
  5c87e4:	ebf70ee5 	bl	38c380 <_Z10CustomFreePvi>
  5c87e8:	e1550006 	cmp	r5, r6
  5c87ec:	e1a00006 	mov	r0, r6
  5c87f0:	e3a01000 	mov	r1, #0	; 0x0
  5c87f4:	1afffff9 	bne	5c87e0 <_ZN12EventManagerD1Ev+0x26c>
  5c87f8:	e59d0000 	ldr	r0, [sp]
  5c87fc:	e58d4000 	str	r4, [sp]
  5c8800:	ebf70f97 	bl	38c664 <_ZdlPv>
  5c8804:	eaffff9e 	b	5c8684 <_ZN12EventManagerD1Ev+0x110>
  5c8808:	e59d3004 	ldr	r3, [sp, #4]
  5c880c:	e2835014 	add	r5, r3, #20	; 0x14
  5c8810:	e5934008 	ldr	r4, [r3, #8]
  5c8814:	e5936014 	ldr	r6, [r3, #20]
  5c8818:	e1550006 	cmp	r5, r6
  5c881c:	e1a00006 	mov	r0, r6
  5c8820:	e3a01000 	mov	r1, #0	; 0x0
  5c8824:	0a000002 	beq	5c8834 <_ZN12EventManagerD1Ev+0x2c0>
  5c8828:	e5966000 	ldr	r6, [r6]
  5c882c:	ebf70ed3 	bl	38c380 <_Z10CustomFreePvi>
  5c8830:	eafffff8 	b	5c8818 <_ZN12EventManagerD1Ev+0x2a4>
  5c8834:	e59d0004 	ldr	r0, [sp, #4]
  5c8838:	e58d4004 	str	r4, [sp, #4]
  5c883c:	ebf70f88 	bl	38c664 <_ZdlPv>
  5c8840:	eaffff89 	b	5c866c <_ZN12EventManagerD1Ev+0xf8>
  5c8844:	e59d3008 	ldr	r3, [sp, #8]
  5c8848:	e2835014 	add	r5, r3, #20	; 0x14
  5c884c:	e5934008 	ldr	r4, [r3, #8]
  5c8850:	e5936014 	ldr	r6, [r3, #20]
  5c8854:	e1550006 	cmp	r5, r6
  5c8858:	e1a00006 	mov	r0, r6
  5c885c:	e3a01000 	mov	r1, #0	; 0x0
  5c8860:	0a00000d 	beq	5c889c <_ZN12EventManagerD1Ev+0x328>
  5c8864:	e5966000 	ldr	r6, [r6]
  5c8868:	ebf70ec4 	bl	38c380 <_Z10CustomFreePvi>
  5c886c:	eafffff8 	b	5c8854 <_ZN12EventManagerD1Ev+0x2e0>
  5c8870:	e59d300c 	ldr	r3, [sp, #12]
  5c8874:	e2835014 	add	r5, r3, #20	; 0x14
  5c8878:	e5934008 	ldr	r4, [r3, #8]
  5c887c:	e5936014 	ldr	r6, [r3, #20]
  5c8880:	e1550006 	cmp	r5, r6
  5c8884:	e1a00006 	mov	r0, r6
  5c8888:	e3a01000 	mov	r1, #0	; 0x0
  5c888c:	0a000006 	beq	5c88ac <_ZN12EventManagerD1Ev+0x338>
  5c8890:	e5966000 	ldr	r6, [r6]
  5c8894:	ebf70eb9 	bl	38c380 <_Z10CustomFreePvi>
  5c8898:	eafffff8 	b	5c8880 <_ZN12EventManagerD1Ev+0x30c>
  5c889c:	e59d0008 	ldr	r0, [sp, #8]
  5c88a0:	e58d4008 	str	r4, [sp, #8]
  5c88a4:	ebf70f6e 	bl	38c664 <_ZdlPv>
  5c88a8:	eaffff69 	b	5c8654 <_ZN12EventManagerD1Ev+0xe0>
  5c88ac:	e59d000c 	ldr	r0, [sp, #12]
  5c88b0:	e58d400c 	str	r4, [sp, #12]
  5c88b4:	ebf70f6a 	bl	38c664 <_ZdlPv>
  5c88b8:	eaffff5f 	b	5c863c <_ZN12EventManagerD1Ev+0xc8>
  5c88bc:	e59d3010 	ldr	r3, [sp, #16]
  5c88c0:	e2835014 	add	r5, r3, #20	; 0x14
  5c88c4:	e5934008 	ldr	r4, [r3, #8]
  5c88c8:	e5936014 	ldr	r6, [r3, #20]
  5c88cc:	e1550006 	cmp	r5, r6
  5c88d0:	e1a00006 	mov	r0, r6
  5c88d4:	e3a01000 	mov	r1, #0	; 0x0
  5c88d8:	0a000006 	beq	5c88f8 <_ZN12EventManagerD1Ev+0x384>
  5c88dc:	e5966000 	ldr	r6, [r6]
  5c88e0:	ebf70ea6 	bl	38c380 <_Z10CustomFreePvi>
  5c88e4:	eafffff8 	b	5c88cc <_ZN12EventManagerD1Ev+0x358>
  5c88e8:	e59d9014 	ldr	r9, [sp, #20]
  5c88ec:	e1a00009 	mov	r0, r9
  5c88f0:	e28dd01c 	add	sp, sp, #28	; 0x1c
  5c88f4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5c88f8:	e59d0010 	ldr	r0, [sp, #16]
  5c88fc:	e58d4010 	str	r4, [sp, #16]
  5c8900:	ebf70f57 	bl	38c664 <_ZdlPv>
  5c8904:	eaffff46 	b	5c8624 <_ZN12EventManagerD1Ev+0xb0>
  5c8908:	008bcf28 	.word	0x008bcf28
  5c890c:	00004904 	.word	0x00004904
