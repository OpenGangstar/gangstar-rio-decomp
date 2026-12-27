/* _ZN15WorldDescriptorD2Ev
 * WorldDescriptor::~WorldDescriptor()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22847
 * Address: 0x003f1524  Size: 0xec
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:WorldDescriptor
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22847
 * Status: analysis listing
 */

003f1524 <_ZN15WorldDescriptorD2Ev>:
  3f1524:	e92d4070 	push	{r4, r5, r6, lr}
  3f1528:	e59f30dc 	ldr	r3, [pc, #220]	; 3f160c <_ZN15WorldDescriptorD2Ev+0xe8>
  3f152c:	e5906014 	ldr	r6, [r0, #20]
  3f1530:	e1a04000 	mov	r4, r0
  3f1534:	e79f5003 	ldr	r5, [pc, r3]
  3f1538:	e246600c 	sub	r6, r6, #12	; 0xc
  3f153c:	e1560005 	cmp	r6, r5
  3f1540:	1a00000d 	bne	3f157c <_ZN15WorldDescriptorD2Ev+0x58>
  3f1544:	e594600c 	ldr	r6, [r4, #12]
  3f1548:	e246600c 	sub	r6, r6, #12	; 0xc
  3f154c:	e1550006 	cmp	r5, r6
  3f1550:	1a000024 	bne	3f15e8 <_ZN15WorldDescriptorD2Ev+0xc4>
  3f1554:	e5946008 	ldr	r6, [r4, #8]
  3f1558:	e246600c 	sub	r6, r6, #12	; 0xc
  3f155c:	e1550006 	cmp	r5, r6
  3f1560:	1a000017 	bne	3f15c4 <_ZN15WorldDescriptorD2Ev+0xa0>
  3f1564:	e5946004 	ldr	r6, [r4, #4]
  3f1568:	e246600c 	sub	r6, r6, #12	; 0xc
  3f156c:	e1550006 	cmp	r5, r6
  3f1570:	1a00000a 	bne	3f15a0 <_ZN15WorldDescriptorD2Ev+0x7c>
  3f1574:	e1a00004 	mov	r0, r4
  3f1578:	e8bd8070 	pop	{r4, r5, r6, pc}
  3f157c:	e2860008 	add	r0, r6, #8	; 0x8
  3f1580:	e3e01000 	mvn	r1, #0	; 0x0
  3f1584:	eb224a55 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3f1588:	e3500000 	cmp	r0, #0	; 0x0
  3f158c:	caffffec 	bgt	3f1544 <_ZN15WorldDescriptorD2Ev+0x20>
  3f1590:	e1a00006 	mov	r0, r6
  3f1594:	e3a01000 	mov	r1, #0	; 0x0
  3f1598:	ebfe6b78 	bl	38c380 <_Z10CustomFreePvi>
  3f159c:	eaffffe8 	b	3f1544 <_ZN15WorldDescriptorD2Ev+0x20>
  3f15a0:	e2860008 	add	r0, r6, #8	; 0x8
  3f15a4:	e3e01000 	mvn	r1, #0	; 0x0
  3f15a8:	eb224a4c 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3f15ac:	e3500000 	cmp	r0, #0	; 0x0
  3f15b0:	caffffef 	bgt	3f1574 <_ZN15WorldDescriptorD2Ev+0x50>
  3f15b4:	e1a00006 	mov	r0, r6
  3f15b8:	e3a01000 	mov	r1, #0	; 0x0
  3f15bc:	ebfe6b6f 	bl	38c380 <_Z10CustomFreePvi>
  3f15c0:	eaffffeb 	b	3f1574 <_ZN15WorldDescriptorD2Ev+0x50>
  3f15c4:	e2860008 	add	r0, r6, #8	; 0x8
  3f15c8:	e3e01000 	mvn	r1, #0	; 0x0
  3f15cc:	eb224a43 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3f15d0:	e3500000 	cmp	r0, #0	; 0x0
  3f15d4:	caffffe2 	bgt	3f1564 <_ZN15WorldDescriptorD2Ev+0x40>
  3f15d8:	e1a00006 	mov	r0, r6
  3f15dc:	e3a01000 	mov	r1, #0	; 0x0
  3f15e0:	ebfe6b66 	bl	38c380 <_Z10CustomFreePvi>
  3f15e4:	eaffffde 	b	3f1564 <_ZN15WorldDescriptorD2Ev+0x40>
  3f15e8:	e2860008 	add	r0, r6, #8	; 0x8
  3f15ec:	e3e01000 	mvn	r1, #0	; 0x0
  3f15f0:	eb224a3a 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3f15f4:	e3500000 	cmp	r0, #0	; 0x0
  3f15f8:	caffffd5 	bgt	3f1554 <_ZN15WorldDescriptorD2Ev+0x30>
  3f15fc:	e1a00006 	mov	r0, r6
  3f1600:	e3a01000 	mov	r1, #0	; 0x0
  3f1604:	ebfe6b5d 	bl	38c380 <_Z10CustomFreePvi>
  3f1608:	eaffffd1 	b	3f1554 <_ZN15WorldDescriptorD2Ev+0x30>
  3f160c:	00a98128 	.word	0x00a98128
