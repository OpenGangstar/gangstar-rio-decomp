/* _ZNK14Transformation8GetFrontEv
 * Transformation::GetFront() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10034
 * Address: 0x004c89b0  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Transformation
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10034
 * Status: analysis listing
 */

004c89b0 <_ZNK14Transformation8GetFrontEv>:
  4c89b0:	e92d4010 	push	{r4, lr}
  4c89b4:	eddf7a0b 	flds	s15, [pc, #44]
  4c89b8:	e24dd010 	sub	sp, sp, #16	; 0x10
  4c89bc:	edcd7a03 	fsts	s15, [sp, #12]
  4c89c0:	edcd7a01 	fsts	s15, [sp, #4]
  4c89c4:	eeff7a00 	fconsts	s15, #240
  4c89c8:	e1a04000 	mov	r4, r0
  4c89cc:	e2811078 	add	r1, r1, #120	; 0x78
  4c89d0:	e28d2004 	add	r2, sp, #4	; 0x4
  4c89d4:	edcd7a02 	fsts	s15, [sp, #8]
  4c89d8:	ebfb023a 	bl	3892c8 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  4c89dc:	e1a00004 	mov	r0, r4
  4c89e0:	e28dd010 	add	sp, sp, #16	; 0x10
  4c89e4:	e8bd8010 	pop	{r4, pc}
  4c89e8:	00000000 	.word	0x00000000
