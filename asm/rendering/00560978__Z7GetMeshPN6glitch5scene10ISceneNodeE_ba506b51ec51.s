/* _Z7GetMeshPN6glitch5scene10ISceneNodeE
 * GetMesh(glitch::scene::ISceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24168
 * Address: 0x00560978  Size: 0xc0
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GetMesh
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24168
 * Status: analysis listing
 */

00560978 <_Z7GetMeshPN6glitch5scene10ISceneNodeE>:
  560978:	e92d4070 	push	{r4, r5, r6, lr}
  56097c:	e24dd008 	sub	sp, sp, #8	; 0x8
  560980:	e1a04000 	mov	r4, r0
  560984:	e28d5004 	add	r5, sp, #4	; 0x4
  560988:	e3062164 	movw	r2, #24932	; 0x6164
  56098c:	e1a00005 	mov	r0, r5
  560990:	e3462d65 	movt	r2, #28005	; 0x6d65
  560994:	e1a01004 	mov	r1, r4
  560998:	eb04e016 	bl	6989f8 <_ZN6glitch5scene10ISceneNode20getSceneNodeFromTypeENS0_17E_SCENE_NODE_TYPEE>
  56099c:	e59d6004 	ldr	r6, [sp, #4]
  5609a0:	e3560000 	cmp	r6, #0	; 0x0
  5609a4:	0a000012 	beq	5609f4 <_Z7GetMeshPN6glitch5scene10ISceneNodeE+0x7c>
  5609a8:	e5963000 	ldr	r3, [r6]
  5609ac:	e3a01001 	mov	r1, #1	; 0x1
  5609b0:	e513500c 	ldr	r5, [r3, #-12]
  5609b4:	e0864005 	add	r4, r6, r5
  5609b8:	e2840004 	add	r0, r4, #4	; 0x4
  5609bc:	ebf898ad 	bl	386c78 <__aeabi_uwrite8+0x648>
  5609c0:	e3500000 	cmp	r0, #0	; 0x0
  5609c4:	1a000007 	bne	5609e8 <_Z7GetMeshPN6glitch5scene10ISceneNodeE+0x70>
  5609c8:	e1a00004 	mov	r0, r4
  5609cc:	e7963005 	ldr	r3, [r6, r5]
  5609d0:	e1a0e00f 	mov	lr, pc
  5609d4:	e593f008 	ldr	pc, [r3, #8]
  5609d8:	e7963005 	ldr	r3, [r6, r5]
  5609dc:	e1a00004 	mov	r0, r4
  5609e0:	e1a0e00f 	mov	lr, pc
  5609e4:	e593f004 	ldr	pc, [r3, #4]
  5609e8:	e1a00006 	mov	r0, r6
  5609ec:	e28dd008 	add	sp, sp, #8	; 0x8
  5609f0:	e8bd8070 	pop	{r4, r5, r6, pc}
  5609f4:	e3062164 	movw	r2, #24932	; 0x6164
  5609f8:	e1a00005 	mov	r0, r5
  5609fc:	e3462d65 	movt	r2, #28005	; 0x6d65
  560a00:	e1a01004 	mov	r1, r4
  560a04:	eb04dffb 	bl	6989f8 <_ZN6glitch5scene10ISceneNode20getSceneNodeFromTypeENS0_17E_SCENE_NODE_TYPEE>
  560a08:	e59d6004 	ldr	r6, [sp, #4]
  560a0c:	e3560000 	cmp	r6, #0	; 0x0
  560a10:	1affffe4 	bne	5609a8 <_Z7GetMeshPN6glitch5scene10ISceneNodeE+0x30>
  560a14:	e3062164 	movw	r2, #24932	; 0x6164
  560a18:	e1a00005 	mov	r0, r5
  560a1c:	e1a01004 	mov	r1, r4
  560a20:	e3462d65 	movt	r2, #28005	; 0x6d65
  560a24:	eb04dff3 	bl	6989f8 <_ZN6glitch5scene10ISceneNode20getSceneNodeFromTypeENS0_17E_SCENE_NODE_TYPEE>
  560a28:	e59d6004 	ldr	r6, [sp, #4]
  560a2c:	e3560000 	cmp	r6, #0	; 0x0
  560a30:	1affffdc 	bne	5609a8 <_Z7GetMeshPN6glitch5scene10ISceneNodeE+0x30>
  560a34:	eaffffeb 	b	5609e8 <_Z7GetMeshPN6glitch5scene10ISceneNodeE+0x70>
