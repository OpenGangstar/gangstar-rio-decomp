/* _ZN10GameObject14getBoundingBoxEv
 * GameObject::getBoundingBox()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28084
 * Address: 0x004f6a14  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObject; source candidate from embedded path
 * Source file candidate: GameObject.cpp
 * Section: .text
 * Alias symbol indices: 28084
 * Status: analysis listing
 */

004f6a14 <_ZN10GameObject14getBoundingBoxEv>:
  4f6a14:	e92d4010 	push	{r4, lr}
  4f6a18:	e590306c 	ldr	r3, [r0, #108]
  4f6a1c:	e3530000 	cmp	r3, #0	; 0x0
  4f6a20:	0a000004 	beq	4f6a38 <_ZN10GameObject14getBoundingBoxEv+0x24>
  4f6a24:	e1a00003 	mov	r0, r3
  4f6a28:	e5933000 	ldr	r3, [r3]
  4f6a2c:	e1a0e00f 	mov	lr, pc
  4f6a30:	e593f048 	ldr	pc, [r3, #72]
  4f6a34:	e8bd8010 	pop	{r4, pc}
  4f6a38:	e5903070 	ldr	r3, [r0, #112]
  4f6a3c:	e3530000 	cmp	r3, #0	; 0x0
  4f6a40:	0a000002 	beq	4f6a50 <_ZN10GameObject14getBoundingBoxEv+0x3c>
  4f6a44:	e2800074 	add	r0, r0, #116	; 0x74
  4f6a48:	e8bd4010 	pop	{r4, lr}
  4f6a4c:	eafbb72c 	b	3e4704 <_ZNK13CollisionMesh7getAABBEv>
  4f6a50:	e2800024 	add	r0, r0, #36	; 0x24
  4f6a54:	ebfbf887 	bl	3f4c78 <_ZNK5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEptEv>
  4f6a58:	e5903000 	ldr	r3, [r0]
  4f6a5c:	e1a0e00f 	mov	lr, pc
  4f6a60:	e593f048 	ldr	pc, [r3, #72]
  4f6a64:	e8bd8010 	pop	{r4, pc}
