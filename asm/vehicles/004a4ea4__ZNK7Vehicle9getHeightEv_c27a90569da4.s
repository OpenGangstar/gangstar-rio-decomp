/* _ZNK7Vehicle9getHeightEv
 * Vehicle::getHeight() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27458
 * Address: 0x004a4ea4  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 27458
 * Status: analysis listing
 */

004a4ea4 <_ZNK7Vehicle9getHeightEv>:
  4a4ea4:	e92d4010 	push	{r4, lr}
  4a4ea8:	e1a04000 	mov	r4, r0
  4a4eac:	e24dd010 	sub	sp, sp, #16	; 0x10
  4a4eb0:	e1a01004 	mov	r1, r4
  4a4eb4:	e28d0004 	add	r0, sp, #4	; 0x4
  4a4eb8:	e5943000 	ldr	r3, [r4]
  4a4ebc:	e1a0e00f 	mov	lr, pc
  4a4ec0:	e593f06c 	ldr	pc, [r3, #108]
  4a4ec4:	edd47a67 	flds	s15, [r4, #412]
  4a4ec8:	ed9d7a03 	flds	s14, [sp, #12]
  4a4ecc:	ee777a67 	fsubs	s15, s14, s15
  4a4ed0:	ee170a90 	fmrs	r0, s15
  4a4ed4:	e28dd010 	add	sp, sp, #16	; 0x10
  4a4ed8:	e8bd8010 	pop	{r4, pc}
