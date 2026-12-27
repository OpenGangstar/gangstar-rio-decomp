/* _ZN16PhysicAttributes4InitERKN6glitch4core8vector3dIfEEf
 * PhysicAttributes::Init(glitch::core::vector3d<float> const&, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18590
 * Address: 0x003d6f90  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 18590
 * Status: analysis listing
 */

003d6f90 <_ZN16PhysicAttributes4InitERKN6glitch4core8vector3dIfEEf>:
  3d6f90:	e92d4030 	push	{r4, r5, lr}
  3d6f94:	edd17a00 	flds	s15, [r1]
  3d6f98:	e1a05000 	mov	r5, r0
  3d6f9c:	e590c094 	ldr	ip, [r0, #148]
  3d6fa0:	e24dd00c 	sub	sp, sp, #12	; 0xc
  3d6fa4:	edcc7a0e 	fsts	s15, [ip, #56]
  3d6fa8:	e3a03000 	mov	r3, #0	; 0x0
  3d6fac:	edd17a01 	flds	s15, [r1, #4]
  3d6fb0:	edcc7a0f 	fsts	s15, [ip, #60]
  3d6fb4:	edd17a02 	flds	s15, [r1, #8]
  3d6fb8:	edcc7a10 	fsts	s15, [ip, #64]
  3d6fbc:	e1a04001 	mov	r4, r1
  3d6fc0:	eddf7a15 	flds	s15, [pc, #84]
  3d6fc4:	edcd7a00 	fsts	s15, [sp]
  3d6fc8:	eb000014 	bl	3d7020 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif>
  3d6fcc:	e5953094 	ldr	r3, [r5, #148]
  3d6fd0:	edd47a00 	flds	s15, [r4]
  3d6fd4:	e1a00005 	mov	r0, r5
  3d6fd8:	edc37a0e 	fsts	s15, [r3, #56]
  3d6fdc:	edd47a01 	flds	s15, [r4, #4]
  3d6fe0:	edc37a0f 	fsts	s15, [r3, #60]
  3d6fe4:	edd47a02 	flds	s15, [r4, #8]
  3d6fe8:	edc37a10 	fsts	s15, [r3, #64]
  3d6fec:	e5953094 	ldr	r3, [r5, #148]
  3d6ff0:	edd47a00 	flds	s15, [r4]
  3d6ff4:	edc37a11 	fsts	s15, [r3, #68]
  3d6ff8:	edd47a01 	flds	s15, [r4, #4]
  3d6ffc:	edc37a12 	fsts	s15, [r3, #72]
  3d7000:	edd47a02 	flds	s15, [r4, #8]
  3d7004:	edc37a13 	fsts	s15, [r3, #76]
  3d7008:	eb0001a7 	bl	3d76ac <_ZN16PhysicAttributes17ResetPlaneGroundsEv>
  3d700c:	e3e03000 	mvn	r3, #0	; 0x0
  3d7010:	e585309c 	str	r3, [r5, #156]
  3d7014:	e28dd00c 	add	sp, sp, #12	; 0xc
  3d7018:	e8bd8030 	pop	{r4, r5, pc}
  3d701c:	00000000 	.word	0x00000000
