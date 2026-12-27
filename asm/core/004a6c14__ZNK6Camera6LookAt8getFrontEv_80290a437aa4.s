/* _ZNK6Camera6LookAt8getFrontEv
 * Camera::LookAt::getFront() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13319
 * Address: 0x004a6c14  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Camera; source candidate from embedded path
 * Source file candidate: Camera.cpp
 * Section: .text
 * Alias symbol indices: 13319
 * Status: analysis listing
 */

004a6c14 <_ZNK6Camera6LookAt8getFrontEv>:
  4a6c14:	e92d4010 	push	{r4, lr}
  4a6c18:	e5913000 	ldr	r3, [r1]
  4a6c1c:	e24dd048 	sub	sp, sp, #72	; 0x48
  4a6c20:	e1a04000 	mov	r4, r0
  4a6c24:	e1a00003 	mov	r0, r3
  4a6c28:	e5933000 	ldr	r3, [r3]
  4a6c2c:	e1a0e00f 	mov	lr, pc
  4a6c30:	e593f050 	ldr	pc, [r3, #80]
  4a6c34:	e1a01000 	mov	r1, r0
  4a6c38:	e28d0004 	add	r0, sp, #4	; 0x4
  4a6c3c:	eb01d9b9 	bl	51d328 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x246c>
  4a6c40:	eddd7a06 	flds	s15, [sp, #24]
  4a6c44:	edc47a01 	fsts	s15, [r4, #4]
  4a6c48:	e1a00004 	mov	r0, r4
  4a6c4c:	eddd7a07 	flds	s15, [sp, #28]
  4a6c50:	edc47a02 	fsts	s15, [r4, #8]
  4a6c54:	eddd7a05 	flds	s15, [sp, #20]
  4a6c58:	edc47a00 	fsts	s15, [r4]
  4a6c5c:	e28dd048 	add	sp, sp, #72	; 0x48
  4a6c60:	e8bd8010 	pop	{r4, pc}
