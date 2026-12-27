/* _ZNK14Transformation8GetRightEv
 * Transformation::GetRight() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21364
 * Address: 0x004c89ec  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Transformation
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21364
 * Status: analysis listing
 */

004c89ec <_ZNK14Transformation8GetRightEv>:
  4c89ec:	e92d4010 	push	{r4, lr}
  4c89f0:	eddf7a0b 	flds	s15, [pc, #44]
  4c89f4:	e24dd010 	sub	sp, sp, #16	; 0x10
  4c89f8:	edcd7a03 	fsts	s15, [sp, #12]
  4c89fc:	edcd7a02 	fsts	s15, [sp, #8]
  4c8a00:	eeff7a00 	fconsts	s15, #240
  4c8a04:	e1a04000 	mov	r4, r0
  4c8a08:	e2811078 	add	r1, r1, #120	; 0x78
  4c8a0c:	e28d2004 	add	r2, sp, #4	; 0x4
  4c8a10:	edcd7a01 	fsts	s15, [sp, #4]
  4c8a14:	ebfb022b 	bl	3892c8 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  4c8a18:	e1a00004 	mov	r0, r4
  4c8a1c:	e28dd010 	add	sp, sp, #16	; 0x10
  4c8a20:	e8bd8010 	pop	{r4, pc}
  4c8a24:	00000000 	.word	0x00000000
