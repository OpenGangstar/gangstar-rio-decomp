/* _ZN4Moto13grabSceneNodeEiPPPvb
 * Moto::grabSceneNode(int, void***, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36140
 * Address: 0x004f1860  Size: 0xb8
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto; source candidate from embedded path
 * Source file candidate: Moto.cpp
 * Section: .text
 * Alias symbol indices: 36140
 * Status: analysis listing
 */

004f1860 <_ZN4Moto13grabSceneNodeEiPPPvb>:
  4f1860:	e92d4030 	push	{r4, r5, lr}
  4f1864:	e3510000 	cmp	r1, #0	; 0x0
  4f1868:	e24dd00c 	sub	sp, sp, #12	; 0xc
  4f186c:	03a0101c 	moveq	r1, #28	; 0x1c
  4f1870:	e28d2004 	add	r2, sp, #4	; 0x4
  4f1874:	e1a04000 	mov	r4, r0
  4f1878:	eb04a92d 	bl	61bd34 <_ZN7Vehicle13grabSceneNodeEiPPPvb>
  4f187c:	e59d2004 	ldr	r2, [sp, #4]
  4f1880:	e59432e0 	ldr	r3, [r4, #736]
  4f1884:	e5922060 	ldr	r2, [r2, #96]
  4f1888:	e5832000 	str	r2, [r3]
  4f188c:	e59d2004 	ldr	r2, [sp, #4]
  4f1890:	e59432e0 	ldr	r3, [r4, #736]
  4f1894:	e5922064 	ldr	r2, [r2, #100]
  4f1898:	e5832050 	str	r2, [r3, #80]
  4f189c:	e59432e0 	ldr	r3, [r4, #736]
  4f18a0:	e5933000 	ldr	r3, [r3]
  4f18a4:	e1a05000 	mov	r5, r0
  4f18a8:	e1a00003 	mov	r0, r3
  4f18ac:	e5933000 	ldr	r3, [r3]
  4f18b0:	e1a0e00f 	mov	lr, pc
  4f18b4:	e593f044 	ldr	pc, [r3, #68]
  4f18b8:	e59d3004 	ldr	r3, [sp, #4]
  4f18bc:	e3a01001 	mov	r1, #1	; 0x1
  4f18c0:	edd07a01 	flds	s15, [r0, #4]
  4f18c4:	ed907a04 	flds	s14, [r0, #16]
  4f18c8:	ee377a67 	fsubs	s14, s14, s15
  4f18cc:	e1a00004 	mov	r0, r4
  4f18d0:	eef67a00 	fconsts	s15, #96
  4f18d4:	ee677a27 	fmuls	s15, s14, s15
  4f18d8:	eefc7ae7 	ftouizs	s15, s15
  4f18dc:	ee172a90 	fmrs	r2, s15
  4f18e0:	e5842488 	str	r2, [r4, #1160]
  4f18e4:	e5933068 	ldr	r3, [r3, #104]
  4f18e8:	e5843824 	str	r3, [r4, #2084]
  4f18ec:	eb04ce39 	bl	6251d8 <_ZN7Vehicle21enableBackfaceCullingEb>
  4f18f0:	e5943008 	ldr	r3, [r4, #8]
  4f18f4:	e3130001 	tst	r3, #1	; 0x1
  4f18f8:	0a000003 	beq	4f190c <_ZN4Moto13grabSceneNodeEiPPPvb+0xac>
  4f18fc:	e1a00004 	mov	r0, r4
  4f1900:	e5943000 	ldr	r3, [r4]
  4f1904:	e1a0e00f 	mov	lr, pc
  4f1908:	e593f138 	ldr	pc, [r3, #312]
  4f190c:	e1a00005 	mov	r0, r5
  4f1910:	e28dd00c 	add	sp, sp, #12	; 0xc
  4f1914:	e8bd8030 	pop	{r4, r5, pc}
