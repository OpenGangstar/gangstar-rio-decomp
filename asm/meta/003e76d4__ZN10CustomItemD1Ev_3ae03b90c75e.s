/* _ZN10CustomItemD1Ev
 * CustomItem::~CustomItem()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24903
 * Address: 0x003e76d4  Size: 0xb8
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24903
 * Status: analysis listing
 */

003e76d4 <_ZN10CustomItemD1Ev>:
  3e76d4:	e92d4070 	push	{r4, r5, r6, lr}
  3e76d8:	e59f50a0 	ldr	r5, [pc, #160]	; 3e7780 <_ZN10CustomItemD1Ev+0xac>
  3e76dc:	e59f30a0 	ldr	r3, [pc, #160]	; 3e7784 <_ZN10CustomItemD1Ev+0xb0>
  3e76e0:	e1a04000 	mov	r4, r0
  3e76e4:	e08f5005 	add	r5, pc, r5
  3e76e8:	e5900040 	ldr	r0, [r0, #64]
  3e76ec:	e7953003 	ldr	r3, [r5, r3]
  3e76f0:	e3500000 	cmp	r0, #0	; 0x0
  3e76f4:	e2833008 	add	r3, r3, #8	; 0x8
  3e76f8:	e5843000 	str	r3, [r4]
  3e76fc:	0a000001 	beq	3e7708 <_ZN10CustomItemD1Ev+0x34>
  3e7700:	e3a01000 	mov	r1, #0	; 0x0
  3e7704:	ebfe931d 	bl	38c380 <_Z10CustomFreePvi>
  3e7708:	e59f3078 	ldr	r3, [pc, #120]	; 3e7788 <_ZN10CustomItemD1Ev+0xb4>
  3e770c:	e594603c 	ldr	r6, [r4, #60]
  3e7710:	e7955003 	ldr	r5, [r5, r3]
  3e7714:	e246600c 	sub	r6, r6, #12	; 0xc
  3e7718:	e1560005 	cmp	r6, r5
  3e771c:	1a000005 	bne	3e7738 <_ZN10CustomItemD1Ev+0x64>
  3e7720:	e5946038 	ldr	r6, [r4, #56]
  3e7724:	e246600c 	sub	r6, r6, #12	; 0xc
  3e7728:	e1550006 	cmp	r5, r6
  3e772c:	1a00000a 	bne	3e775c <_ZN10CustomItemD1Ev+0x88>
  3e7730:	e1a00004 	mov	r0, r4
  3e7734:	e8bd8070 	pop	{r4, r5, r6, pc}
  3e7738:	e2860008 	add	r0, r6, #8	; 0x8
  3e773c:	e3e01000 	mvn	r1, #0	; 0x0
  3e7740:	eb2271e6 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3e7744:	e3500000 	cmp	r0, #0	; 0x0
  3e7748:	cafffff4 	bgt	3e7720 <_ZN10CustomItemD1Ev+0x4c>
  3e774c:	e1a00006 	mov	r0, r6
  3e7750:	e3a01000 	mov	r1, #0	; 0x0
  3e7754:	ebfe9309 	bl	38c380 <_Z10CustomFreePvi>
  3e7758:	eafffff0 	b	3e7720 <_ZN10CustomItemD1Ev+0x4c>
  3e775c:	e2860008 	add	r0, r6, #8	; 0x8
  3e7760:	e3e01000 	mvn	r1, #0	; 0x0
  3e7764:	eb2271dd 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3e7768:	e3500000 	cmp	r0, #0	; 0x0
  3e776c:	caffffef 	bgt	3e7730 <_ZN10CustomItemD1Ev+0x5c>
  3e7770:	e1a00006 	mov	r0, r6
  3e7774:	e3a01000 	mov	r1, #0	; 0x0
  3e7778:	ebfe9300 	bl	38c380 <_Z10CustomFreePvi>
  3e777c:	eaffffeb 	b	3e7730 <_ZN10CustomItemD1Ev+0x5c>
  3e7780:	00a9ddc0 	.word	0x00a9ddc0
  3e7784:	00002184 	.word	0x00002184
  3e7788:	000041b8 	.word	0x000041b8
