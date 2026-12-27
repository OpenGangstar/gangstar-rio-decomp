/* _ZN13StringManager5SheetD1Ev
 * StringManager::Sheet::~Sheet()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16313
 * Address: 0x005225a0  Size: 0x108
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16313
 * Status: analysis listing
 */

005225a0 <_ZN13StringManager5SheetD1Ev>:
  5225a0:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5225a4:	e5904008 	ldr	r4, [r0, #8]
  5225a8:	e590600c 	ldr	r6, [r0, #12]
  5225ac:	e1a0a000 	mov	sl, r0
  5225b0:	e59f30e4 	ldr	r3, [pc, #228]	; 52269c <_ZN13StringManager5SheetD1Ev+0xfc>
  5225b4:	e1540006 	cmp	r4, r6
  5225b8:	e08f3003 	add	r3, pc, r3
  5225bc:	0a000019 	beq	522628 <_ZN13StringManager5SheetD1Ev+0x88>
  5225c0:	e59f20d8 	ldr	r2, [pc, #216]	; 5226a0 <_ZN13StringManager5SheetD1Ev+0x100>
  5225c4:	e7938002 	ldr	r8, [r3, r2]
  5225c8:	e59f20d4 	ldr	r2, [pc, #212]	; 5226a4 <_ZN13StringManager5SheetD1Ev+0x104>
  5225cc:	e7937002 	ldr	r7, [r3, r2]
  5225d0:	e5945004 	ldr	r5, [r4, #4]
  5225d4:	e245500c 	sub	r5, r5, #12	; 0xc
  5225d8:	e1550008 	cmp	r5, r8
  5225dc:	1a000014 	bne	522634 <_ZN13StringManager5SheetD1Ev+0x94>
  5225e0:	e5945000 	ldr	r5, [r4]
  5225e4:	e2844008 	add	r4, r4, #8	; 0x8
  5225e8:	e245500c 	sub	r5, r5, #12	; 0xc
  5225ec:	e1550007 	cmp	r5, r7
  5225f0:	1a000017 	bne	522654 <_ZN13StringManager5SheetD1Ev+0xb4>
  5225f4:	e1560004 	cmp	r6, r4
  5225f8:	1afffff4 	bne	5225d0 <_ZN13StringManager5SheetD1Ev+0x30>
  5225fc:	e59a0008 	ldr	r0, [sl, #8]
  522600:	e3500000 	cmp	r0, #0	; 0x0
  522604:	0a000001 	beq	522610 <_ZN13StringManager5SheetD1Ev+0x70>
  522608:	e3a01000 	mov	r1, #0	; 0x0
  52260c:	ebf9a75b 	bl	38c380 <_Z10CustomFreePvi>
  522610:	e59a4004 	ldr	r4, [sl, #4]
  522614:	e244400c 	sub	r4, r4, #12	; 0xc
  522618:	e1540007 	cmp	r4, r7
  52261c:	1a000015 	bne	522678 <_ZN13StringManager5SheetD1Ev+0xd8>
  522620:	e1a0000a 	mov	r0, sl
  522624:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  522628:	e59f2074 	ldr	r2, [pc, #116]	; 5226a4 <_ZN13StringManager5SheetD1Ev+0x104>
  52262c:	e7937002 	ldr	r7, [r3, r2]
  522630:	eafffff1 	b	5225fc <_ZN13StringManager5SheetD1Ev+0x5c>
  522634:	e3e01000 	mvn	r1, #0	; 0x0
  522638:	e2850008 	add	r0, r5, #8	; 0x8
  52263c:	eb1d8627 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  522640:	e3500000 	cmp	r0, #0	; 0x0
  522644:	caffffe5 	bgt	5225e0 <_ZN13StringManager5SheetD1Ev+0x40>
  522648:	e1a00005 	mov	r0, r5
  52264c:	ebf9a804 	bl	38c664 <_ZdlPv>
  522650:	eaffffe2 	b	5225e0 <_ZN13StringManager5SheetD1Ev+0x40>
  522654:	e3e01000 	mvn	r1, #0	; 0x0
  522658:	e2850008 	add	r0, r5, #8	; 0x8
  52265c:	eb1d861f 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  522660:	e3500000 	cmp	r0, #0	; 0x0
  522664:	caffffe2 	bgt	5225f4 <_ZN13StringManager5SheetD1Ev+0x54>
  522668:	e1a00005 	mov	r0, r5
  52266c:	e3a01000 	mov	r1, #0	; 0x0
  522670:	ebf9a742 	bl	38c380 <_Z10CustomFreePvi>
  522674:	eaffffde 	b	5225f4 <_ZN13StringManager5SheetD1Ev+0x54>
  522678:	e2840008 	add	r0, r4, #8	; 0x8
  52267c:	e3e01000 	mvn	r1, #0	; 0x0
  522680:	eb1d8616 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  522684:	e3500000 	cmp	r0, #0	; 0x0
  522688:	caffffe4 	bgt	522620 <_ZN13StringManager5SheetD1Ev+0x80>
  52268c:	e1a00004 	mov	r0, r4
  522690:	e3a01000 	mov	r1, #0	; 0x0
  522694:	ebf9a739 	bl	38c380 <_Z10CustomFreePvi>
  522698:	eaffffe0 	b	522620 <_ZN13StringManager5SheetD1Ev+0x80>
  52269c:	00962eec 	.word	0x00962eec
  5226a0:	00000918 	.word	0x00000918
  5226a4:	000041b8 	.word	0x000041b8
