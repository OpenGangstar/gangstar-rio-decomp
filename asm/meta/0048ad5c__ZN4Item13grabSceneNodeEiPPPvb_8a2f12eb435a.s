/* _ZN4Item13grabSceneNodeEiPPPvb
 * Item::grabSceneNode(int, void***, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18614
 * Address: 0x0048ad5c  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18614
 * Status: analysis listing
 */

0048ad5c <_ZN4Item13grabSceneNodeEiPPPvb>:
  48ad5c:	e92d4010 	push	{r4, lr}
  48ad60:	e24dd008 	sub	sp, sp, #8	; 0x8
  48ad64:	e28d2008 	add	r2, sp, #8	; 0x8
  48ad68:	e3a0c000 	mov	ip, #0	; 0x0
  48ad6c:	e1a04000 	mov	r4, r0
  48ad70:	e1a0100c 	mov	r1, ip
  48ad74:	e522c004 	str	ip, [r2, #-4]!
  48ad78:	eb00f6b5 	bl	4c8854 <_ZN14Transformation13grabSceneNodeEiPPPvb>
  48ad7c:	e5942050 	ldr	r2, [r4, #80]
  48ad80:	e1a00004 	mov	r0, r4
  48ad84:	e5944024 	ldr	r4, [r4, #36]
  48ad88:	e352004f 	cmp	r2, #79	; 0x4f
  48ad8c:	13a02000 	movne	r2, #0	; 0x0
  48ad90:	03a02001 	moveq	r2, #1	; 0x1
  48ad94:	e3a01001 	mov	r1, #1	; 0x1
  48ad98:	eb00049d 	bl	48c014 <_ZN4Item7animateEbb>
  48ad9c:	e1a00004 	mov	r0, r4
  48ada0:	e28dd008 	add	sp, sp, #8	; 0x8
  48ada4:	e8bd8010 	pop	{r4, pc}
