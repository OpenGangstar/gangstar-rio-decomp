/* _ZN16CustomShopLayout6UpdateEi
 * CustomShopLayout::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32088
 * Address: 0x005c136c  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomShopLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32088
 * Status: analysis listing
 */

005c136c <_ZN16CustomShopLayout6UpdateEi>:
  5c136c:	e92d4070 	push	{r4, r5, r6, lr}
  5c1370:	e1a05001 	mov	r5, r1
  5c1374:	e1a04000 	mov	r4, r0
  5c1378:	ebfd0089 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5c137c:	ee065a90 	fmsr	s13, r5
  5c1380:	eeb87ae6 	fsitos	s14, s13
  5c1384:	eddf7a0f 	flds	s15, [pc, #60]
  5c1388:	ee676a27 	fmuls	s13, s14, s15
  5c138c:	ee161a90 	fmrs	r1, s13
  5c1390:	ebfd067e 	bl	502d90 <_ZN13CameraManager6updateEf>
  5c1394:	e594300c 	ldr	r3, [r4, #12]
  5c1398:	e1a01005 	mov	r1, r5
  5c139c:	e1a00003 	mov	r0, r3
  5c13a0:	e5933000 	ldr	r3, [r3]
  5c13a4:	e1a0e00f 	mov	lr, pc
  5c13a8:	e593f0c0 	ldr	pc, [r3, #192]
  5c13ac:	ebf73d96 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5c13b0:	eb001176 	bl	5c5990 <_ZN7MenuMgr13GetShopsFlashEv>
  5c13b4:	e1a01005 	mov	r1, r5
  5c13b8:	e5840004 	str	r0, [r4, #4]
  5c13bc:	e1a00004 	mov	r0, r4
  5c13c0:	e8bd4070 	pop	{r4, r5, r6, lr}
  5c13c4:	eaffe93c 	b	5bb8bc <_ZN18SpecialFlashLayout6UpdateEi>
  5c13c8:	3a83126f 	.word	0x3a83126f
