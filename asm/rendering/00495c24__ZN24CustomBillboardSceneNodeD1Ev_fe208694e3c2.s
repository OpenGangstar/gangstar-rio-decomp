/* _ZN24CustomBillboardSceneNodeD1Ev
 * CustomBillboardSceneNode::~CustomBillboardSceneNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6257
 * Address: 0x00495c24  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomBillboardSceneNode
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6257
 * Status: analysis listing
 */

00495c24 <_ZN24CustomBillboardSceneNodeD1Ev>:
  495c24:	e59f2038 	ldr	r2, [pc, #56]	; 495c64 <_ZN24CustomBillboardSceneNodeD1Ev+0x40>
  495c28:	e59f3038 	ldr	r3, [pc, #56]	; 495c68 <_ZN24CustomBillboardSceneNodeD1Ev+0x44>
  495c2c:	e59f1038 	ldr	r1, [pc, #56]	; 495c6c <_ZN24CustomBillboardSceneNodeD1Ev+0x48>
  495c30:	e08f2002 	add	r2, pc, r2
  495c34:	e92d4010 	push	{r4, lr}
  495c38:	e7923003 	ldr	r3, [r2, r3]
  495c3c:	e7921001 	ldr	r1, [r2, r1]
  495c40:	e1a04000 	mov	r4, r0
  495c44:	e2832f49 	add	r2, r3, #292	; 0x124
  495c48:	e283301c 	add	r3, r3, #28	; 0x1c
  495c4c:	e58021c4 	str	r2, [r0, #452]
  495c50:	e2811004 	add	r1, r1, #4	; 0x4
  495c54:	e5803000 	str	r3, [r0]
  495c58:	eb0cde93 	bl	7cd6ac <_ZN6glitch7collada14CRootSceneNodeD2Ev>
  495c5c:	e1a00004 	mov	r0, r4
  495c60:	e8bd8010 	pop	{r4, pc}
  495c64:	009ef874 	.word	0x009ef874
  495c68:	00004ab8 	.word	0x00004ab8
  495c6c:	000036bc 	.word	0x000036bc
