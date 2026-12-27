/* _ZNK7Vehicle17getLinearVelocityEv
 * Vehicle::getLinearVelocity() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34768
 * Address: 0x004a4e4c  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 34768
 * Status: analysis listing
 */

004a4e4c <_ZNK7Vehicle17getLinearVelocityEv>:
  4a4e4c:	e92d4070 	push	{r4, r5, r6, lr}
  4a4e50:	ed2d8b02 	vstmdb	sp!, {d8}
  4a4e54:	e1a04000 	mov	r4, r0
  4a4e58:	e5913000 	ldr	r3, [r1]
  4a4e5c:	e1a00001 	mov	r0, r1
  4a4e60:	e1a05001 	mov	r5, r1
  4a4e64:	e1a0e00f 	mov	lr, pc
  4a4e68:	e593f08c 	ldr	pc, [r3, #140]
  4a4e6c:	e5953000 	ldr	r3, [r5]
  4a4e70:	ed908a15 	flds	s16, [r0, #84]
  4a4e74:	e1a00005 	mov	r0, r5
  4a4e78:	e1a0e00f 	mov	lr, pc
  4a4e7c:	e593f08c 	ldr	pc, [r3, #140]
  4a4e80:	edd07a16 	flds	s15, [r0, #88]
  4a4e84:	ed848a00 	fsts	s16, [r4]
  4a4e88:	edc47a01 	fsts	s15, [r4, #4]
  4a4e8c:	e1a00004 	mov	r0, r4
  4a4e90:	eddf7a02 	flds	s15, [pc, #8]
  4a4e94:	edc47a02 	fsts	s15, [r4, #8]
  4a4e98:	ecbd8b02 	vldmia	sp!, {d8}
  4a4e9c:	e8bd8070 	pop	{r4, r5, r6, pc}
  4a4ea0:	00000000 	.word	0x00000000
