/* _ZN15WorldDescriptorD1Ev
 * WorldDescriptor::~WorldDescriptor()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29804
 * Address: 0x003f1610  Size: 0xec
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:WorldDescriptor
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29804
 * Status: analysis listing
 */

003f1610 <_ZN15WorldDescriptorD1Ev>:
  3f1610:	e92d4070 	push	{r4, r5, r6, lr}
  3f1614:	e59f30dc 	ldr	r3, [pc, #220]	; 3f16f8 <_ZN15WorldDescriptorD1Ev+0xe8>
  3f1618:	e5906014 	ldr	r6, [r0, #20]
  3f161c:	e1a04000 	mov	r4, r0
  3f1620:	e79f5003 	ldr	r5, [pc, r3]
  3f1624:	e246600c 	sub	r6, r6, #12	; 0xc
  3f1628:	e1560005 	cmp	r6, r5
  3f162c:	1a00000d 	bne	3f1668 <_ZN15WorldDescriptorD1Ev+0x58>
  3f1630:	e594600c 	ldr	r6, [r4, #12]
  3f1634:	e246600c 	sub	r6, r6, #12	; 0xc
  3f1638:	e1550006 	cmp	r5, r6
  3f163c:	1a000024 	bne	3f16d4 <_ZN15WorldDescriptorD1Ev+0xc4>
  3f1640:	e5946008 	ldr	r6, [r4, #8]
  3f1644:	e246600c 	sub	r6, r6, #12	; 0xc
  3f1648:	e1550006 	cmp	r5, r6
  3f164c:	1a000017 	bne	3f16b0 <_ZN15WorldDescriptorD1Ev+0xa0>
  3f1650:	e5946004 	ldr	r6, [r4, #4]
  3f1654:	e246600c 	sub	r6, r6, #12	; 0xc
  3f1658:	e1550006 	cmp	r5, r6
  3f165c:	1a00000a 	bne	3f168c <_ZN15WorldDescriptorD1Ev+0x7c>
  3f1660:	e1a00004 	mov	r0, r4
  3f1664:	e8bd8070 	pop	{r4, r5, r6, pc}
  3f1668:	e2860008 	add	r0, r6, #8	; 0x8
  3f166c:	e3e01000 	mvn	r1, #0	; 0x0
  3f1670:	eb224a1a 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3f1674:	e3500000 	cmp	r0, #0	; 0x0
  3f1678:	caffffec 	bgt	3f1630 <_ZN15WorldDescriptorD1Ev+0x20>
  3f167c:	e1a00006 	mov	r0, r6
  3f1680:	e3a01000 	mov	r1, #0	; 0x0
  3f1684:	ebfe6b3d 	bl	38c380 <_Z10CustomFreePvi>
  3f1688:	eaffffe8 	b	3f1630 <_ZN15WorldDescriptorD1Ev+0x20>
  3f168c:	e2860008 	add	r0, r6, #8	; 0x8
  3f1690:	e3e01000 	mvn	r1, #0	; 0x0
  3f1694:	eb224a11 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3f1698:	e3500000 	cmp	r0, #0	; 0x0
  3f169c:	caffffef 	bgt	3f1660 <_ZN15WorldDescriptorD1Ev+0x50>
  3f16a0:	e1a00006 	mov	r0, r6
  3f16a4:	e3a01000 	mov	r1, #0	; 0x0
  3f16a8:	ebfe6b34 	bl	38c380 <_Z10CustomFreePvi>
  3f16ac:	eaffffeb 	b	3f1660 <_ZN15WorldDescriptorD1Ev+0x50>
  3f16b0:	e2860008 	add	r0, r6, #8	; 0x8
  3f16b4:	e3e01000 	mvn	r1, #0	; 0x0
  3f16b8:	eb224a08 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3f16bc:	e3500000 	cmp	r0, #0	; 0x0
  3f16c0:	caffffe2 	bgt	3f1650 <_ZN15WorldDescriptorD1Ev+0x40>
  3f16c4:	e1a00006 	mov	r0, r6
  3f16c8:	e3a01000 	mov	r1, #0	; 0x0
  3f16cc:	ebfe6b2b 	bl	38c380 <_Z10CustomFreePvi>
  3f16d0:	eaffffde 	b	3f1650 <_ZN15WorldDescriptorD1Ev+0x40>
  3f16d4:	e2860008 	add	r0, r6, #8	; 0x8
  3f16d8:	e3e01000 	mvn	r1, #0	; 0x0
  3f16dc:	eb2249ff 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3f16e0:	e3500000 	cmp	r0, #0	; 0x0
  3f16e4:	caffffd5 	bgt	3f1640 <_ZN15WorldDescriptorD1Ev+0x30>
  3f16e8:	e1a00006 	mov	r0, r6
  3f16ec:	e3a01000 	mov	r1, #0	; 0x0
  3f16f0:	ebfe6b22 	bl	38c380 <_Z10CustomFreePvi>
  3f16f4:	eaffffd1 	b	3f1640 <_ZN15WorldDescriptorD1Ev+0x30>
  3f16f8:	00a9803c 	.word	0x00a9803c
