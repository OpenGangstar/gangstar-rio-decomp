/* _ZN6Weapon15drawMuzzleFlashEPN6glitch5scene19ITimelineControllerEN5boost13intrusive_ptrINS1_10ISceneNodeEEE
 * Weapon::drawMuzzleFlash(glitch::scene::ITimelineController*, boost::intrusive_ptr<glitch::scene::ISceneNode>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17817
 * Address: 0x00446c04  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17817
 * Status: analysis listing
 */

00446c04 <_ZN6Weapon15drawMuzzleFlashEPN6glitch5scene19ITimelineControllerEN5boost13intrusive_ptrINS1_10ISceneNodeEEE>:
  446c04:	e92d4070 	push	{r4, r5, r6, lr}
  446c08:	e2514000 	subs	r4, r1, #0	; 0x0
  446c0c:	e1a05002 	mov	r5, r2
  446c10:	08bd8070 	popeq	{r4, r5, r6, pc}
  446c14:	e5d0114c 	ldrb	r1, [r0, #332]
  446c18:	e1a00004 	mov	r0, r4
  446c1c:	e5943000 	ldr	r3, [r4]
  446c20:	e3510000 	cmp	r1, #0	; 0x0
  446c24:	13a01001 	movne	r1, #1	; 0x1
  446c28:	e1a0e00f 	mov	lr, pc
  446c2c:	e593f044 	ldr	pc, [r3, #68]
  446c30:	e1a00004 	mov	r0, r4
  446c34:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  446c38:	e5943000 	ldr	r3, [r4]
  446c3c:	e1a0e00f 	mov	lr, pc
  446c40:	e593f04c 	ldr	pc, [r3, #76]
  446c44:	e59f1028 	ldr	r1, [pc, #40]	; 446c74 <_ZN6Weapon15drawMuzzleFlashEPN6glitch5scene19ITimelineControllerEN5boost13intrusive_ptrINS1_10ISceneNodeEEE+0x70>
  446c48:	e5943000 	ldr	r3, [r4]
  446c4c:	e1a00004 	mov	r0, r4
  446c50:	e08f1001 	add	r1, pc, r1
  446c54:	e1a0e00f 	mov	lr, pc
  446c58:	e593f018 	ldr	pc, [r3, #24]
  446c5c:	e5953000 	ldr	r3, [r5]
  446c60:	e584300c 	str	r3, [r4, #12]
  446c64:	e59f300c 	ldr	r3, [pc, #12]	; 446c78 <_ZN6Weapon15drawMuzzleFlashEPN6glitch5scene19ITimelineControllerEN5boost13intrusive_ptrINS1_10ISceneNodeEEE+0x74>
  446c68:	e79f3003 	ldr	r3, [pc, r3]
  446c6c:	e5843008 	str	r3, [r4, #8]
  446c70:	e8bd8070 	pop	{r4, r5, r6, pc}
  446c74:	008f91b0 	.word	0x008f91b0
  446c78:	00a40a6c 	.word	0x00a40a6c
