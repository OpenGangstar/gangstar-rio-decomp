/* _ZN19AnimatorTreeNodeSetC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti
 * AnimatorTreeNodeSet::AnimatorTreeNodeSet(glitch::scene::ISceneNode*, SceneAnimationSet*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15622
 * Address: 0x004a3bf0  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTreeNodeSet
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15622
 * Status: analysis listing
 */

004a3bf0 <_ZN19AnimatorTreeNodeSetC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti>:
  4a3bf0:	e59f30bc 	ldr	r3, [pc, #188]	; 4a3cb4 <_ZN19AnimatorTreeNodeSetC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0xc4>
  4a3bf4:	e59fc0bc 	ldr	ip, [pc, #188]	; 4a3cb8 <_ZN19AnimatorTreeNodeSetC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0xc8>
  4a3bf8:	e08f3003 	add	r3, pc, r3
  4a3bfc:	e92d4070 	push	{r4, r5, r6, lr}
  4a3c00:	e793c00c 	ldr	ip, [r3, ip]
  4a3c04:	e1a04000 	mov	r4, r0
  4a3c08:	e1a00002 	mov	r0, r2
  4a3c0c:	e28cc008 	add	ip, ip, #8	; 0x8
  4a3c10:	e3a02000 	mov	r2, #0	; 0x0
  4a3c14:	e584c000 	str	ip, [r4]
  4a3c18:	e1a05001 	mov	r5, r1
  4a3c1c:	e5842004 	str	r2, [r4, #4]
  4a3c20:	eb00adee 	bl	4cf3e0 <_ZN17SceneAnimationSet26createSceneNodeAnimatorSetEv>
  4a3c24:	e2506000 	subs	r6, r0, #0	; 0x0
  4a3c28:	0a000005 	beq	4a3c44 <_ZN19AnimatorTreeNodeSetC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x54>
  4a3c2c:	e5963000 	ldr	r3, [r6]
  4a3c30:	e3a01001 	mov	r1, #1	; 0x1
  4a3c34:	e513000c 	ldr	r0, [r3, #-12]
  4a3c38:	e2800004 	add	r0, r0, #4	; 0x4
  4a3c3c:	e0860000 	add	r0, r6, r0
  4a3c40:	ebfb8bfe 	bl	386c40 <__aeabi_uwrite8+0x610>
  4a3c44:	e5943004 	ldr	r3, [r4, #4]
  4a3c48:	e5846004 	str	r6, [r4, #4]
  4a3c4c:	e3530000 	cmp	r3, #0	; 0x0
  4a3c50:	0a000004 	beq	4a3c68 <_ZN19AnimatorTreeNodeSetC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x78>
  4a3c54:	e5932000 	ldr	r2, [r3]
  4a3c58:	e512000c 	ldr	r0, [r2, #-12]
  4a3c5c:	e0830000 	add	r0, r3, r0
  4a3c60:	ebfb965d 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4a3c64:	e5946004 	ldr	r6, [r4, #4]
  4a3c68:	e3560000 	cmp	r6, #0	; 0x0
  4a3c6c:	0a000006 	beq	4a3c8c <_ZN19AnimatorTreeNodeSetC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x9c>
  4a3c70:	e1a00006 	mov	r0, r6
  4a3c74:	e1a01005 	mov	r1, r5
  4a3c78:	e5963000 	ldr	r3, [r6]
  4a3c7c:	e1a0e00f 	mov	lr, pc
  4a3c80:	e593f02c 	ldr	pc, [r3, #44]
  4a3c84:	e1a00004 	mov	r0, r4
  4a3c88:	e8bd8070 	pop	{r4, r5, r6, pc}
  4a3c8c:	e59f0028 	ldr	r0, [pc, #40]	; 4a3cbc <_ZN19AnimatorTreeNodeSetC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0xcc>
  4a3c90:	e3a010a6 	mov	r1, #166	; 0xa6
  4a3c94:	e59f2024 	ldr	r2, [pc, #36]	; 4a3cc0 <_ZN19AnimatorTreeNodeSetC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0xd0>
  4a3c98:	e59f3024 	ldr	r3, [pc, #36]	; 4a3cc4 <_ZN19AnimatorTreeNodeSetC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0xd4>
  4a3c9c:	e08f0000 	add	r0, pc, r0
  4a3ca0:	e08f2002 	add	r2, pc, r2
  4a3ca4:	e08f3003 	add	r3, pc, r3
  4a3ca8:	ebfb35b4 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a3cac:	e5946004 	ldr	r6, [r4, #4]
  4a3cb0:	eaffffee 	b	4a3c70 <_ZN19AnimatorTreeNodeSetC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x80>
  4a3cb4:	009e18ac 	.word	0x009e18ac
  4a3cb8:	00003630 	.word	0x00003630
  4a3cbc:	008860f8 	.word	0x008860f8
  4a3cc0:	008a11a8 	.word	0x008a11a8
  4a3cc4:	0088612c 	.word	0x0088612c
