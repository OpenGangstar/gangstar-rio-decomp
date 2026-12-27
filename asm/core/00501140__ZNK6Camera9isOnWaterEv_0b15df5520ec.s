/* _ZNK6Camera9isOnWaterEv
 * Camera::isOnWater() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17648
 * Address: 0x00501140  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Camera; source candidate from embedded path
 * Source file candidate: Camera.cpp
 * Section: .text
 * Alias symbol indices: 17648
 * Status: analysis listing
 */

00501140 <_ZNK6Camera9isOnWaterEv>:
  501140:	e92d4010 	push	{r4, lr}
  501144:	e24dd008 	sub	sp, sp, #8	; 0x8
  501148:	e1a04000 	mov	r4, r0
  50114c:	ebffffae 	bl	50100c <_ZNK6Camera13getPhysicAttrEv>
  501150:	e3002000 	movw	r2, #0	; 0x0
  501154:	e2841008 	add	r1, r4, #8	; 0x8
  501158:	e3442120 	movt	r2, #16672	; 0x4120
  50115c:	e3a03000 	mov	r3, #0	; 0x0
  501160:	eddf7a08 	flds	s15, [pc, #32]
  501164:	edcd7a00 	fsts	s15, [sp]
  501168:	ebfb57ac 	bl	3d7020 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif>
  50116c:	e1a00004 	mov	r0, r4
  501170:	ebffffa5 	bl	50100c <_ZNK6Camera13getPhysicAttrEv>
  501174:	e3a01006 	mov	r1, #6	; 0x6
  501178:	e5900094 	ldr	r0, [r0, #148]
  50117c:	e28dd008 	add	sp, sp, #8	; 0x8
  501180:	e8bd4010 	pop	{r4, lr}
  501184:	eafb3ac3 	b	3cfc98 <_ZN10PhysicInfo19IsCurrentMaterialIDEi>
  501188:	00000000 	.word	0x00000000
