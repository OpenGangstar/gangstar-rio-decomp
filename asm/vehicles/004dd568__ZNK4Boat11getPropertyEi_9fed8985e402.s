/* _ZNK4Boat11getPropertyEi
 * Boat::getProperty(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7445
 * Address: 0x004dd568  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat; source candidate from embedded path
 * Source file candidate: Boat.cpp
 * Section: .text
 * Alias symbol indices: 7445
 * Status: analysis listing
 */

004dd568 <_ZNK4Boat11getPropertyEi>:
  4dd568:	e35100a8 	cmp	r1, #168	; 0xa8
  4dd56c:	e92d4010 	push	{r4, lr}
  4dd570:	e1a04000 	mov	r4, r0
  4dd574:	0a000001 	beq	4dd580 <_ZNK4Boat11getPropertyEi+0x18>
  4dd578:	e8bd4010 	pop	{r4, lr}
  4dd57c:	ea05351c 	b	62a9f4 <_ZNK7Vehicle11getPropertyEi>
  4dd580:	e590302c 	ldr	r3, [r0, #44]
  4dd584:	e3a01006 	mov	r1, #6	; 0x6
  4dd588:	e5930094 	ldr	r0, [r3, #148]
  4dd58c:	ebfbc9c1 	bl	3cfc98 <_ZN10PhysicInfo19IsCurrentMaterialIDEi>
  4dd590:	e3500000 	cmp	r0, #0	; 0x0
  4dd594:	13a00000 	movne	r0, #0	; 0x0
  4dd598:	18bd8010 	popne	{r4, pc}
  4dd59c:	e1a00004 	mov	r0, r4
  4dd5a0:	e5943000 	ldr	r3, [r4]
  4dd5a4:	e1a0e00f 	mov	lr, pc
  4dd5a8:	e593f0a0 	ldr	pc, [r3, #160]
  4dd5ac:	eef77a00 	fconsts	s15, #112
  4dd5b0:	ee070a10 	fmsr	s14, r0
  4dd5b4:	eeb47ae7 	fcmpes	s14, s15
  4dd5b8:	eef1fa10 	fmstat
  4dd5bc:	83a00000 	movhi	r0, #0	; 0x0
  4dd5c0:	93a00001 	movls	r0, #1	; 0x1
  4dd5c4:	e8bd8010 	pop	{r4, pc}
