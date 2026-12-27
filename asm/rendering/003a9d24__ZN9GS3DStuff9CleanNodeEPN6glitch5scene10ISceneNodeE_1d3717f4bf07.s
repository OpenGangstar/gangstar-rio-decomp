/* _ZN9GS3DStuff9CleanNodeEPN6glitch5scene10ISceneNodeE
 * GS3DStuff::CleanNode(glitch::scene::ISceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18133
 * Address: 0x003a9d24  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 18133
 * Status: analysis listing
 */

003a9d24 <_ZN9GS3DStuff9CleanNodeEPN6glitch5scene10ISceneNodeE>:
  3a9d24:	e92d4070 	push	{r4, r5, r6, lr}
  3a9d28:	e2504000 	subs	r4, r0, #0	; 0x0
  3a9d2c:	08bd8070 	popeq	{r4, r5, r6, pc}
  3a9d30:	e1a06004 	mov	r6, r4
  3a9d34:	e5b650dc 	ldr	r5, [r6, #220]!
  3a9d38:	ea000003 	b	3a9d4c <_ZN9GS3DStuff9CleanNodeEPN6glitch5scene10ISceneNodeE+0x28>
  3a9d3c:	e3550000 	cmp	r5, #0	; 0x0
  3a9d40:	01a00005 	moveq	r0, r5
  3a9d44:	e5955000 	ldr	r5, [r5]
  3a9d48:	ebfffff5 	bl	3a9d24 <_ZN9GS3DStuff9CleanNodeEPN6glitch5scene10ISceneNodeE>
  3a9d4c:	e1560005 	cmp	r6, r5
  3a9d50:	e2450004 	sub	r0, r5, #4	; 0x4
  3a9d54:	1afffff8 	bne	3a9d3c <_ZN9GS3DStuff9CleanNodeEPN6glitch5scene10ISceneNodeE+0x18>
  3a9d58:	e5943000 	ldr	r3, [r4]
  3a9d5c:	e1a00004 	mov	r0, r4
  3a9d60:	e1a0e00f 	mov	lr, pc
  3a9d64:	e593f038 	ldr	pc, [r3, #56]
  3a9d68:	e59f103c 	ldr	r1, [pc, #60]	; 3a9dac <_ZN9GS3DStuff9CleanNodeEPN6glitch5scene10ISceneNodeE+0x88>
  3a9d6c:	e08f1001 	add	r1, pc, r1
  3a9d70:	ebff1d61 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  3a9d74:	e3500000 	cmp	r0, #0	; 0x0
  3a9d78:	08bd8070 	popeq	{r4, r5, r6, pc}
  3a9d7c:	e1a00004 	mov	r0, r4
  3a9d80:	eb0bbaf0 	bl	698948 <_ZNK6glitch5scene10ISceneNode11getChildrenEv>
  3a9d84:	e5905000 	ldr	r5, [r0]
  3a9d88:	e1a00004 	mov	r0, r4
  3a9d8c:	eb0bbaed 	bl	698948 <_ZNK6glitch5scene10ISceneNode11getChildrenEv>
  3a9d90:	e1550000 	cmp	r5, r0
  3a9d94:	18bd8070 	popne	{r4, r5, r6, pc}
  3a9d98:	e1a00004 	mov	r0, r4
  3a9d9c:	e5943000 	ldr	r3, [r4]
  3a9da0:	e1a0e00f 	mov	lr, pc
  3a9da4:	e593f07c 	ldr	pc, [r3, #124]
  3a9da8:	e8bd8070 	pop	{r4, r5, r6, pc}
  3a9dac:	00982ccc 	.word	0x00982ccc
