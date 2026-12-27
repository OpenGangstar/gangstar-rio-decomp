/* _ZNK6Camera6LookAt8getRightEv
 * Camera::LookAt::getRight() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6028
 * Address: 0x004a6bc4  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Camera; source candidate from embedded path
 * Source file candidate: Camera.cpp
 * Section: .text
 * Alias symbol indices: 6028
 * Status: analysis listing
 */

004a6bc4 <_ZNK6Camera6LookAt8getRightEv>:
  4a6bc4:	e92d4010 	push	{r4, lr}
  4a6bc8:	e5913000 	ldr	r3, [r1]
  4a6bcc:	e24dd048 	sub	sp, sp, #72	; 0x48
  4a6bd0:	e1a04000 	mov	r4, r0
  4a6bd4:	e1a00003 	mov	r0, r3
  4a6bd8:	e5933000 	ldr	r3, [r3]
  4a6bdc:	e1a0e00f 	mov	lr, pc
  4a6be0:	e593f050 	ldr	pc, [r3, #80]
  4a6be4:	e1a01000 	mov	r1, r0
  4a6be8:	e28d0004 	add	r0, sp, #4	; 0x4
  4a6bec:	eb01d9cd 	bl	51d328 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x246c>
  4a6bf0:	eddd7a02 	flds	s15, [sp, #8]
  4a6bf4:	edc47a01 	fsts	s15, [r4, #4]
  4a6bf8:	e1a00004 	mov	r0, r4
  4a6bfc:	eddd7a03 	flds	s15, [sp, #12]
  4a6c00:	edc47a02 	fsts	s15, [r4, #8]
  4a6c04:	eddd7a01 	flds	s15, [sp, #4]
  4a6c08:	edc47a00 	fsts	s15, [r4]
  4a6c0c:	e28dd048 	add	sp, sp, #72	; 0x48
  4a6c10:	e8bd8010 	pop	{r4, pc}
