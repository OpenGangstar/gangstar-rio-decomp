/* _ZN24CustomBillboardSceneNodeD0Ev
 * CustomBillboardSceneNode::~CustomBillboardSceneNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18156
 * Address: 0x00495c90  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomBillboardSceneNode
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18156
 * Status: analysis listing
 */

00495c90 <_ZN24CustomBillboardSceneNodeD0Ev>:
  495c90:	e59f2040 	ldr	r2, [pc, #64]	; 495cd8 <_ZN24CustomBillboardSceneNodeD0Ev+0x48>
  495c94:	e59f3040 	ldr	r3, [pc, #64]	; 495cdc <_ZN24CustomBillboardSceneNodeD0Ev+0x4c>
  495c98:	e59f1040 	ldr	r1, [pc, #64]	; 495ce0 <_ZN24CustomBillboardSceneNodeD0Ev+0x50>
  495c9c:	e08f2002 	add	r2, pc, r2
  495ca0:	e92d4010 	push	{r4, lr}
  495ca4:	e7923003 	ldr	r3, [r2, r3]
  495ca8:	e7921001 	ldr	r1, [r2, r1]
  495cac:	e1a04000 	mov	r4, r0
  495cb0:	e2832f49 	add	r2, r3, #292	; 0x124
  495cb4:	e283301c 	add	r3, r3, #28	; 0x1c
  495cb8:	e58021c4 	str	r2, [r0, #452]
  495cbc:	e2811004 	add	r1, r1, #4	; 0x4
  495cc0:	e5803000 	str	r3, [r0]
  495cc4:	eb0cde78 	bl	7cd6ac <_ZN6glitch7collada14CRootSceneNodeD2Ev>
  495cc8:	e1a00004 	mov	r0, r4
  495ccc:	ebfbda64 	bl	38c664 <_ZdlPv>
  495cd0:	e1a00004 	mov	r0, r4
  495cd4:	e8bd8010 	pop	{r4, pc}
  495cd8:	009ef808 	.word	0x009ef808
  495cdc:	00004ab8 	.word	0x00004ab8
  495ce0:	000036bc 	.word	0x000036bc
