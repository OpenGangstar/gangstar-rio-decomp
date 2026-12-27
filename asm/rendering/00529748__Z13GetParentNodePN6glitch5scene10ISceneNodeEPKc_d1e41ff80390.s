/* _Z13GetParentNodePN6glitch5scene10ISceneNodeEPKc
 * GetParentNode(glitch::scene::ISceneNode*, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18759
 * Address: 0x00529748  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GetParentNode
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18759
 * Status: analysis listing
 */

00529748 <_Z13GetParentNodePN6glitch5scene10ISceneNodeEPKc>:
  529748:	e92d4070 	push	{r4, r5, r6, lr}
  52974c:	e59040d8 	ldr	r4, [r0, #216]
  529750:	e1a05001 	mov	r5, r1
  529754:	e1a00004 	mov	r0, r4
  529758:	e5943000 	ldr	r3, [r4]
  52975c:	e1a0e00f 	mov	lr, pc
  529760:	e593f068 	ldr	pc, [r3, #104]
  529764:	e59f104c 	ldr	r1, [pc, #76]	; 5297b8 <_Z13GetParentNodePN6glitch5scene10ISceneNodeEPKc+0x70>
  529768:	e08f1001 	add	r1, pc, r1
  52976c:	ebf91ee2 	bl	3712fc <strstr@plt>
  529770:	e3500000 	cmp	r0, #0	; 0x0
  529774:	0a000008 	beq	52979c <_Z13GetParentNodePN6glitch5scene10ISceneNodeEPKc+0x54>
  529778:	e59400d8 	ldr	r0, [r4, #216]
  52977c:	e3500000 	cmp	r0, #0	; 0x0
  529780:	08bd8070 	popeq	{r4, r5, r6, pc}
  529784:	e1a01005 	mov	r1, r5
  529788:	ebffffd2 	bl	5296d8 <_Z14FindNodeByNamePN6glitch5scene10ISceneNodeEPKc>
  52978c:	e59f1028 	ldr	r1, [pc, #40]	; 5297bc <_Z13GetParentNodePN6glitch5scene10ISceneNodeEPKc+0x74>
  529790:	e08f1001 	add	r1, pc, r1
  529794:	e8bd4070 	pop	{r4, r5, r6, lr}
  529798:	eaffffce 	b	5296d8 <_Z14FindNodeByNamePN6glitch5scene10ISceneNodeEPKc>
  52979c:	e1a01005 	mov	r1, r5
  5297a0:	e1a00004 	mov	r0, r4
  5297a4:	ebffffcb 	bl	5296d8 <_Z14FindNodeByNamePN6glitch5scene10ISceneNodeEPKc>
  5297a8:	e59f1010 	ldr	r1, [pc, #16]	; 5297c0 <_Z13GetParentNodePN6glitch5scene10ISceneNodeEPKc+0x78>
  5297ac:	e08f1001 	add	r1, pc, r1
  5297b0:	e8bd4070 	pop	{r4, r5, r6, lr}
  5297b4:	eaffffc7 	b	5296d8 <_Z14FindNodeByNamePN6glitch5scene10ISceneNodeEPKc>
  5297b8:	008032d0 	.word	0x008032d0
  5297bc:	0081a260 	.word	0x0081a260
  5297c0:	0081a244 	.word	0x0081a244
