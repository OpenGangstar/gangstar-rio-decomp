/* _ZN9GS3DStuff14AddRenderablesEPN6glitch5scene10ISceneNodeERSt6vectorIS3_13GameAllocatorIS3_EENS1_17E_SCENE_NODE_TYPEE
 * GS3DStuff::AddRenderables(glitch::scene::ISceneNode*, std::vector<glitch::scene::ISceneNode*, GameAllocator<glitch::scene::ISceneNode*> >&, glitch::scene::E_SCENE_NODE_TYPE)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20634
 * Address: 0x003a9a44  Size: 0xc8
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 20634
 * Status: analysis listing
 */

003a9a44 <_ZN9GS3DStuff14AddRenderablesEPN6glitch5scene10ISceneNodeERSt6vectorIS3_13GameAllocatorIS3_EENS1_17E_SCENE_NODE_TYPEE>:
  3a9a44:	e92d4070 	push	{r4, r5, r6, lr}
  3a9a48:	e2503000 	subs	r3, r0, #0	; 0x0
  3a9a4c:	e24dd008 	sub	sp, sp, #8	; 0x8
  3a9a50:	e1a06001 	mov	r6, r1
  3a9a54:	e1a05002 	mov	r5, r2
  3a9a58:	e58d0004 	str	r0, [sp, #4]
  3a9a5c:	0a000016 	beq	3a9abc <_ZN9GS3DStuff14AddRenderablesEPN6glitch5scene10ISceneNodeERSt6vectorIS3_13GameAllocatorIS3_EENS1_17E_SCENE_NODE_TYPEE+0x78>
  3a9a60:	e5933000 	ldr	r3, [r3]
  3a9a64:	e1a0e00f 	mov	lr, pc
  3a9a68:	e593f0c4 	ldr	pc, [r3, #196]
  3a9a6c:	e1500005 	cmp	r0, r5
  3a9a70:	0a000013 	beq	3a9ac4 <_ZN9GS3DStuff14AddRenderablesEPN6glitch5scene10ISceneNodeERSt6vectorIS3_13GameAllocatorIS3_EENS1_17E_SCENE_NODE_TYPEE+0x80>
  3a9a74:	e3063e61 	movw	r3, #28257	; 0x6e61
  3a9a78:	e3453f79 	movt	r3, #24441	; 0x5f79
  3a9a7c:	e1550003 	cmp	r5, r3
  3a9a80:	0a000016 	beq	3a9ae0 <_ZN9GS3DStuff14AddRenderablesEPN6glitch5scene10ISceneNodeERSt6vectorIS3_13GameAllocatorIS3_EENS1_17E_SCENE_NODE_TYPEE+0x9c>
  3a9a84:	e59d3004 	ldr	r3, [sp, #4]
  3a9a88:	e59340dc 	ldr	r4, [r3, #220]
  3a9a8c:	ea000006 	b	3a9aac <_ZN9GS3DStuff14AddRenderablesEPN6glitch5scene10ISceneNodeERSt6vectorIS3_13GameAllocatorIS3_EENS1_17E_SCENE_NODE_TYPEE+0x68>
  3a9a90:	e3540000 	cmp	r4, #0	; 0x0
  3a9a94:	e1a01006 	mov	r1, r6
  3a9a98:	01a00004 	moveq	r0, r4
  3a9a9c:	e1a02005 	mov	r2, r5
  3a9aa0:	ebffffe7 	bl	3a9a44 <_ZN9GS3DStuff14AddRenderablesEPN6glitch5scene10ISceneNodeERSt6vectorIS3_13GameAllocatorIS3_EENS1_17E_SCENE_NODE_TYPEE>
  3a9aa4:	e5944000 	ldr	r4, [r4]
  3a9aa8:	e59d3004 	ldr	r3, [sp, #4]
  3a9aac:	e28330dc 	add	r3, r3, #220	; 0xdc
  3a9ab0:	e2440004 	sub	r0, r4, #4	; 0x4
  3a9ab4:	e1530004 	cmp	r3, r4
  3a9ab8:	1afffff4 	bne	3a9a90 <_ZN9GS3DStuff14AddRenderablesEPN6glitch5scene10ISceneNodeERSt6vectorIS3_13GameAllocatorIS3_EENS1_17E_SCENE_NODE_TYPEE+0x4c>
  3a9abc:	e28dd008 	add	sp, sp, #8	; 0x8
  3a9ac0:	e8bd8070 	pop	{r4, r5, r6, pc}
  3a9ac4:	e1a00006 	mov	r0, r6
  3a9ac8:	e28d1004 	add	r1, sp, #4	; 0x4
  3a9acc:	eb013258 	bl	3f6434 <_ZNSt6vectorIPN6glitch5scene10ISceneNodeE13GameAllocatorIS3_EE9push_backERKS3_>
  3a9ad0:	e3063e61 	movw	r3, #28257	; 0x6e61
  3a9ad4:	e3453f79 	movt	r3, #24441	; 0x5f79
  3a9ad8:	e1550003 	cmp	r5, r3
  3a9adc:	1affffe8 	bne	3a9a84 <_ZN9GS3DStuff14AddRenderablesEPN6glitch5scene10ISceneNodeERSt6vectorIS3_13GameAllocatorIS3_EENS1_17E_SCENE_NODE_TYPEE+0x40>
  3a9ae0:	e28d4008 	add	r4, sp, #8	; 0x8
  3a9ae4:	e3a01001 	mov	r1, #1	; 0x1
  3a9ae8:	e5343004 	ldr	r3, [r4, #-4]!
  3a9aec:	e1a00003 	mov	r0, r3
  3a9af0:	e5933000 	ldr	r3, [r3]
  3a9af4:	e1a0e00f 	mov	lr, pc
  3a9af8:	e593f054 	ldr	pc, [r3, #84]
  3a9afc:	e1a00006 	mov	r0, r6
  3a9b00:	e1a01004 	mov	r1, r4
  3a9b04:	eb01324a 	bl	3f6434 <_ZNSt6vectorIPN6glitch5scene10ISceneNodeE13GameAllocatorIS3_EE9push_backERKS3_>
  3a9b08:	eaffffdd 	b	3a9a84 <_ZN9GS3DStuff14AddRenderablesEPN6glitch5scene10ISceneNodeERSt6vectorIS3_13GameAllocatorIS3_EENS1_17E_SCENE_NODE_TYPEE+0x40>
