/* _ZNK6Camera9getHeightEN6glitch4core8vector3dIfEE
 * Camera::getHeight(glitch::core::vector3d<float>) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15171
 * Address: 0x00501108  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Camera; source candidate from embedded path
 * Source file candidate: Camera.cpp
 * Section: .text
 * Alias symbol indices: 15171
 * Status: analysis listing
 */

00501108 <_ZNK6Camera9getHeightEN6glitch4core8vector3dIfEE>:
  501108:	e92d4010 	push	{r4, lr}
  50110c:	e24dd008 	sub	sp, sp, #8	; 0x8
  501110:	e1a04001 	mov	r4, r1
  501114:	ebffffbc 	bl	50100c <_ZNK6Camera13getPhysicAttrEv>
  501118:	e3002000 	movw	r2, #0	; 0x0
  50111c:	e1a01004 	mov	r1, r4
  501120:	e3442120 	movt	r2, #16672	; 0x4120
  501124:	e3a03000 	mov	r3, #0	; 0x0
  501128:	eddf7a03 	flds	s15, [pc, #12]
  50112c:	edcd7a00 	fsts	s15, [sp]
  501130:	ebfb57ba 	bl	3d7020 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif>
  501134:	e28dd008 	add	sp, sp, #8	; 0x8
  501138:	e8bd8010 	pop	{r4, pc}
  50113c:	00000000 	.word	0x00000000
