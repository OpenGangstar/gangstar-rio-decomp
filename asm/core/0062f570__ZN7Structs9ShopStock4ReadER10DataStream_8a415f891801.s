/* _ZN7Structs9ShopStock4ReadER10DataStream
 * Structs::ShopStock::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26810
 * Address: 0x0062f570  Size: 0x2e4
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26810
 * Status: analysis listing
 */

0062f570 <_ZN7Structs9ShopStock4ReadER10DataStream>:
  62f570:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  62f574:	e1a04000 	mov	r4, r0
  62f578:	e24dd008 	sub	sp, sp, #8	; 0x8
  62f57c:	e1a00001 	mov	r0, r1
  62f580:	e1a05001 	mov	r5, r1
  62f584:	ebfc1772 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  62f588:	e5c40000 	strb	r0, [r4]
  62f58c:	e1a00005 	mov	r0, r5
  62f590:	ebfc1794 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  62f594:	e5941008 	ldr	r1, [r4, #8]
  62f598:	e5947004 	ldr	r7, [r4, #4]
  62f59c:	e3a03000 	mov	r3, #0	; 0x0
  62f5a0:	e58d3004 	str	r3, [sp, #4]
  62f5a4:	e0672001 	rsb	r2, r7, r1
  62f5a8:	e1a02142 	asr	r2, r2, #2
  62f5ac:	e1500002 	cmp	r0, r2
  62f5b0:	2a0000a0 	bcs	62f838 <_ZN7Structs9ShopStock4ReadER10DataStream+0x2c8>
  62f5b4:	e0870100 	add	r0, r7, r0, lsl #2
  62f5b8:	e5840008 	str	r0, [r4, #8]
  62f5bc:	e0670000 	rsb	r0, r7, r0
  62f5c0:	e1b00120 	lsrs	r0, r0, #2
  62f5c4:	13a08000 	movne	r8, #0	; 0x0
  62f5c8:	11a06008 	movne	r6, r8
  62f5cc:	0a000009 	beq	62f5f8 <_ZN7Structs9ShopStock4ReadER10DataStream+0x88>
  62f5d0:	e1a00005 	mov	r0, r5
  62f5d4:	e2866001 	add	r6, r6, #1	; 0x1
  62f5d8:	ebfc1782 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  62f5dc:	e7870108 	str	r0, [r7, r8, lsl #2]
  62f5e0:	e1a08006 	mov	r8, r6
  62f5e4:	e5947004 	ldr	r7, [r4, #4]
  62f5e8:	e5943008 	ldr	r3, [r4, #8]
  62f5ec:	e0673003 	rsb	r3, r7, r3
  62f5f0:	e1560143 	cmp	r6, r3, asr #2
  62f5f4:	3afffff5 	bcc	62f5d0 <_ZN7Structs9ShopStock4ReadER10DataStream+0x60>
  62f5f8:	e1a00005 	mov	r0, r5
  62f5fc:	ebfc1779 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  62f600:	e5941014 	ldr	r1, [r4, #20]
  62f604:	e5947010 	ldr	r7, [r4, #16]
  62f608:	e3a03000 	mov	r3, #0	; 0x0
  62f60c:	e58d3004 	str	r3, [sp, #4]
  62f610:	e0672001 	rsb	r2, r7, r1
  62f614:	e1a02142 	asr	r2, r2, #2
  62f618:	e1500002 	cmp	r0, r2
  62f61c:	2a00007e 	bcs	62f81c <_ZN7Structs9ShopStock4ReadER10DataStream+0x2ac>
  62f620:	e0870100 	add	r0, r7, r0, lsl #2
  62f624:	e5840014 	str	r0, [r4, #20]
  62f628:	e0670000 	rsb	r0, r7, r0
  62f62c:	e1b00120 	lsrs	r0, r0, #2
  62f630:	13a08000 	movne	r8, #0	; 0x0
  62f634:	11a06008 	movne	r6, r8
  62f638:	0a000009 	beq	62f664 <_ZN7Structs9ShopStock4ReadER10DataStream+0xf4>
  62f63c:	e1a00005 	mov	r0, r5
  62f640:	e2866001 	add	r6, r6, #1	; 0x1
  62f644:	ebfc1767 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  62f648:	e7870108 	str	r0, [r7, r8, lsl #2]
  62f64c:	e1a08006 	mov	r8, r6
  62f650:	e5947010 	ldr	r7, [r4, #16]
  62f654:	e5943014 	ldr	r3, [r4, #20]
  62f658:	e0673003 	rsb	r3, r7, r3
  62f65c:	e1560143 	cmp	r6, r3, asr #2
  62f660:	3afffff5 	bcc	62f63c <_ZN7Structs9ShopStock4ReadER10DataStream+0xcc>
  62f664:	e1a00005 	mov	r0, r5
  62f668:	ebfc175e 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  62f66c:	e5941020 	ldr	r1, [r4, #32]
  62f670:	e594701c 	ldr	r7, [r4, #28]
  62f674:	e3a03000 	mov	r3, #0	; 0x0
  62f678:	e58d3004 	str	r3, [sp, #4]
  62f67c:	e0672001 	rsb	r2, r7, r1
  62f680:	e1a02142 	asr	r2, r2, #2
  62f684:	e1500002 	cmp	r0, r2
  62f688:	2a00005c 	bcs	62f800 <_ZN7Structs9ShopStock4ReadER10DataStream+0x290>
  62f68c:	e0870100 	add	r0, r7, r0, lsl #2
  62f690:	e5840020 	str	r0, [r4, #32]
  62f694:	e0670000 	rsb	r0, r7, r0
  62f698:	e1b00120 	lsrs	r0, r0, #2
  62f69c:	13a08000 	movne	r8, #0	; 0x0
  62f6a0:	11a06008 	movne	r6, r8
  62f6a4:	0a000009 	beq	62f6d0 <_ZN7Structs9ShopStock4ReadER10DataStream+0x160>
  62f6a8:	e1a00005 	mov	r0, r5
  62f6ac:	e2866001 	add	r6, r6, #1	; 0x1
  62f6b0:	ebfc174c 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  62f6b4:	e7870108 	str	r0, [r7, r8, lsl #2]
  62f6b8:	e1a08006 	mov	r8, r6
  62f6bc:	e594701c 	ldr	r7, [r4, #28]
  62f6c0:	e5943020 	ldr	r3, [r4, #32]
  62f6c4:	e0673003 	rsb	r3, r7, r3
  62f6c8:	e1560143 	cmp	r6, r3, asr #2
  62f6cc:	3afffff5 	bcc	62f6a8 <_ZN7Structs9ShopStock4ReadER10DataStream+0x138>
  62f6d0:	e2841028 	add	r1, r4, #40	; 0x28
  62f6d4:	e1a00005 	mov	r0, r5
  62f6d8:	ebfc17dd 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  62f6dc:	e1a00005 	mov	r0, r5
  62f6e0:	ebfc171b 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  62f6e4:	e5c4002c 	strb	r0, [r4, #44]
  62f6e8:	e1a00005 	mov	r0, r5
  62f6ec:	ebfc173d 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  62f6f0:	e5941034 	ldr	r1, [r4, #52]
  62f6f4:	e5947030 	ldr	r7, [r4, #48]
  62f6f8:	e3a03000 	mov	r3, #0	; 0x0
  62f6fc:	e58d3004 	str	r3, [sp, #4]
  62f700:	e0672001 	rsb	r2, r7, r1
  62f704:	e1a02142 	asr	r2, r2, #2
  62f708:	e1500002 	cmp	r0, r2
  62f70c:	2a000034 	bcs	62f7e4 <_ZN7Structs9ShopStock4ReadER10DataStream+0x274>
  62f710:	e0870100 	add	r0, r7, r0, lsl #2
  62f714:	e5840034 	str	r0, [r4, #52]
  62f718:	e0670000 	rsb	r0, r7, r0
  62f71c:	e1b00120 	lsrs	r0, r0, #2
  62f720:	13a08000 	movne	r8, #0	; 0x0
  62f724:	11a06008 	movne	r6, r8
  62f728:	0a000009 	beq	62f754 <_ZN7Structs9ShopStock4ReadER10DataStream+0x1e4>
  62f72c:	e1a00005 	mov	r0, r5
  62f730:	e2866001 	add	r6, r6, #1	; 0x1
  62f734:	ebfc172b 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  62f738:	e7870108 	str	r0, [r7, r8, lsl #2]
  62f73c:	e1a08006 	mov	r8, r6
  62f740:	e5947030 	ldr	r7, [r4, #48]
  62f744:	e5943034 	ldr	r3, [r4, #52]
  62f748:	e0673003 	rsb	r3, r7, r3
  62f74c:	e1560143 	cmp	r6, r3, asr #2
  62f750:	3afffff5 	bcc	62f72c <_ZN7Structs9ShopStock4ReadER10DataStream+0x1bc>
  62f754:	e1a00005 	mov	r0, r5
  62f758:	ebfc1722 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  62f75c:	e5941040 	ldr	r1, [r4, #64]
  62f760:	e594703c 	ldr	r7, [r4, #60]
  62f764:	e3a03000 	mov	r3, #0	; 0x0
  62f768:	e58d3004 	str	r3, [sp, #4]
  62f76c:	e0672001 	rsb	r2, r7, r1
  62f770:	e1a02142 	asr	r2, r2, #2
  62f774:	e1500002 	cmp	r0, r2
  62f778:	2a000012 	bcs	62f7c8 <_ZN7Structs9ShopStock4ReadER10DataStream+0x258>
  62f77c:	e0870100 	add	r0, r7, r0, lsl #2
  62f780:	e5840040 	str	r0, [r4, #64]
  62f784:	e0670000 	rsb	r0, r7, r0
  62f788:	e1b00120 	lsrs	r0, r0, #2
  62f78c:	13a08000 	movne	r8, #0	; 0x0
  62f790:	11a06008 	movne	r6, r8
  62f794:	0a000009 	beq	62f7c0 <_ZN7Structs9ShopStock4ReadER10DataStream+0x250>
  62f798:	e1a00005 	mov	r0, r5
  62f79c:	e2866001 	add	r6, r6, #1	; 0x1
  62f7a0:	ebfc1710 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  62f7a4:	e7870108 	str	r0, [r7, r8, lsl #2]
  62f7a8:	e1a08006 	mov	r8, r6
  62f7ac:	e594703c 	ldr	r7, [r4, #60]
  62f7b0:	e5943040 	ldr	r3, [r4, #64]
  62f7b4:	e0673003 	rsb	r3, r7, r3
  62f7b8:	e1560143 	cmp	r6, r3, asr #2
  62f7bc:	3afffff5 	bcc	62f798 <_ZN7Structs9ShopStock4ReadER10DataStream+0x228>
  62f7c0:	e28dd008 	add	sp, sp, #8	; 0x8
  62f7c4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  62f7c8:	e0622000 	rsb	r2, r2, r0
  62f7cc:	e28d3004 	add	r3, sp, #4	; 0x4
  62f7d0:	e284003c 	add	r0, r4, #60	; 0x3c
  62f7d4:	ebf89113 	bl	453c28 <_ZNSt6vectorIi13GameAllocatorIiEE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPiS2_EEjRKi>
  62f7d8:	e5940040 	ldr	r0, [r4, #64]
  62f7dc:	e594703c 	ldr	r7, [r4, #60]
  62f7e0:	eaffffe7 	b	62f784 <_ZN7Structs9ShopStock4ReadER10DataStream+0x214>
  62f7e4:	e0622000 	rsb	r2, r2, r0
  62f7e8:	e28d3004 	add	r3, sp, #4	; 0x4
  62f7ec:	e2840030 	add	r0, r4, #48	; 0x30
  62f7f0:	ebf8910c 	bl	453c28 <_ZNSt6vectorIi13GameAllocatorIiEE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPiS2_EEjRKi>
  62f7f4:	e5940034 	ldr	r0, [r4, #52]
  62f7f8:	e5947030 	ldr	r7, [r4, #48]
  62f7fc:	eaffffc5 	b	62f718 <_ZN7Structs9ShopStock4ReadER10DataStream+0x1a8>
  62f800:	e0622000 	rsb	r2, r2, r0
  62f804:	e28d3004 	add	r3, sp, #4	; 0x4
  62f808:	e284001c 	add	r0, r4, #28	; 0x1c
  62f80c:	ebf89105 	bl	453c28 <_ZNSt6vectorIi13GameAllocatorIiEE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPiS2_EEjRKi>
  62f810:	e5940020 	ldr	r0, [r4, #32]
  62f814:	e594701c 	ldr	r7, [r4, #28]
  62f818:	eaffff9d 	b	62f694 <_ZN7Structs9ShopStock4ReadER10DataStream+0x124>
  62f81c:	e0622000 	rsb	r2, r2, r0
  62f820:	e28d3004 	add	r3, sp, #4	; 0x4
  62f824:	e2840010 	add	r0, r4, #16	; 0x10
  62f828:	ebf890fe 	bl	453c28 <_ZNSt6vectorIi13GameAllocatorIiEE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPiS2_EEjRKi>
  62f82c:	e5940014 	ldr	r0, [r4, #20]
  62f830:	e5947010 	ldr	r7, [r4, #16]
  62f834:	eaffff7b 	b	62f628 <_ZN7Structs9ShopStock4ReadER10DataStream+0xb8>
  62f838:	e0622000 	rsb	r2, r2, r0
  62f83c:	e28d3004 	add	r3, sp, #4	; 0x4
  62f840:	e2840004 	add	r0, r4, #4	; 0x4
  62f844:	ebf890f7 	bl	453c28 <_ZNSt6vectorIi13GameAllocatorIiEE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPiS2_EEjRKi>
  62f848:	e5940008 	ldr	r0, [r4, #8]
  62f84c:	e5947004 	ldr	r7, [r4, #4]
  62f850:	eaffff59 	b	62f5bc <_ZN7Structs9ShopStock4ReadER10DataStream+0x4c>
