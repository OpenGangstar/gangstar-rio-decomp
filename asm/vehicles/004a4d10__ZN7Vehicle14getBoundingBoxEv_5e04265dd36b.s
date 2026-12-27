/* _ZN7Vehicle14getBoundingBoxEv
 * Vehicle::getBoundingBox()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25283
 * Address: 0x004a4d10  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 25283
 * Status: analysis listing
 */

004a4d10 <_ZN7Vehicle14getBoundingBoxEv>:
  4a4d10:	e92d4010 	push	{r4, lr}
  4a4d14:	e590309c 	ldr	r3, [r0, #156]
  4a4d18:	e3530000 	cmp	r3, #0	; 0x0
  4a4d1c:	0a000002 	beq	4a4d2c <_ZN7Vehicle14getBoundingBoxEv+0x1c>
  4a4d20:	e28000a0 	add	r0, r0, #160	; 0xa0
  4a4d24:	e8bd4010 	pop	{r4, lr}
  4a4d28:	eafcfe75 	b	3e4704 <_ZNK13CollisionMesh7getAABBEv>
  4a4d2c:	e5903150 	ldr	r3, [r0, #336]
  4a4d30:	e3530000 	cmp	r3, #0	; 0x0
  4a4d34:	0a000004 	beq	4a4d4c <_ZN7Vehicle14getBoundingBoxEv+0x3c>
  4a4d38:	e1a00003 	mov	r0, r3
  4a4d3c:	e5933000 	ldr	r3, [r3]
  4a4d40:	e1a0e00f 	mov	lr, pc
  4a4d44:	e593f048 	ldr	pc, [r3, #72]
  4a4d48:	e8bd8010 	pop	{r4, pc}
  4a4d4c:	e2800024 	add	r0, r0, #36	; 0x24
  4a4d50:	ebfd3fc8 	bl	3f4c78 <_ZNK5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEptEv>
  4a4d54:	e5903000 	ldr	r3, [r0]
  4a4d58:	e1a0e00f 	mov	lr, pc
  4a4d5c:	e593f048 	ldr	pc, [r3, #72]
  4a4d60:	e8bd8010 	pop	{r4, pc}
