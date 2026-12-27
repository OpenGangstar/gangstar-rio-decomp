/* _ZNK7Vehicle18GetMeshBoundingBoxEPKN6glitch5scene10ISceneNodeE
 * Vehicle::GetMeshBoundingBox(glitch::scene::ISceneNode const*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34109
 * Address: 0x0061aee4  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 34109
 * Status: analysis listing
 */

0061aee4 <_ZNK7Vehicle18GetMeshBoundingBoxEPKN6glitch5scene10ISceneNodeE>:
  61aee4:	e92d4070 	push	{r4, r5, r6, lr}
  61aee8:	e3064164 	movw	r4, #24932	; 0x6164
  61aeec:	e3065164 	movw	r5, #24932	; 0x6164
  61aef0:	e1a06001 	mov	r6, r1
  61aef4:	e3464d65 	movt	r4, #28005	; 0x6d65
  61aef8:	e3475365 	movt	r5, #29541	; 0x7365
  61aefc:	e5963000 	ldr	r3, [r6]
  61af00:	e1a00006 	mov	r0, r6
  61af04:	e1a0e00f 	mov	lr, pc
  61af08:	e593f0c4 	ldr	pc, [r3, #196]
  61af0c:	e1500004 	cmp	r0, r4
  61af10:	e1a00006 	mov	r0, r6
  61af14:	1a000004 	bne	61af2c <_ZNK7Vehicle18GetMeshBoundingBoxEPKN6glitch5scene10ISceneNodeE+0x48>
  61af18:	e1a00006 	mov	r0, r6
  61af1c:	e5963000 	ldr	r3, [r6]
  61af20:	e1a0e00f 	mov	lr, pc
  61af24:	e593f048 	ldr	pc, [r3, #72]
  61af28:	e8bd8070 	pop	{r4, r5, r6, pc}
  61af2c:	e5963000 	ldr	r3, [r6]
  61af30:	e1a0e00f 	mov	lr, pc
  61af34:	e593f0c4 	ldr	pc, [r3, #196]
  61af38:	e1500005 	cmp	r0, r5
  61af3c:	0afffff5 	beq	61af18 <_ZNK7Vehicle18GetMeshBoundingBoxEPKN6glitch5scene10ISceneNodeE+0x34>
  61af40:	e59630dc 	ldr	r3, [r6, #220]
  61af44:	e3530000 	cmp	r3, #0	; 0x0
  61af48:	e2436004 	sub	r6, r3, #4	; 0x4
  61af4c:	01a06003 	moveq	r6, r3
  61af50:	eaffffe9 	b	61aefc <_ZNK7Vehicle18GetMeshBoundingBoxEPKN6glitch5scene10ISceneNodeE+0x18>
