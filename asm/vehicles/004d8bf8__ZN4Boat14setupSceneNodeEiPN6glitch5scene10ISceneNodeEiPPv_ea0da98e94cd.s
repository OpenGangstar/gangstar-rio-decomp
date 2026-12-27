/* _ZN4Boat14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv
 * Boat::setupSceneNode(int, glitch::scene::ISceneNode*, int, void**)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27247
 * Address: 0x004d8bf8  Size: 0x284
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat; source candidate from embedded path
 * Source file candidate: Boat.cpp
 * Section: .text
 * Alias symbol indices: 27247
 * Status: analysis listing
 */

004d8bf8 <_ZN4Boat14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv>:
  4d8bf8:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4d8bfc:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  4d8c00:	e1a05002 	mov	r5, r2
  4d8c04:	e1a07000 	mov	r7, r0
  4d8c08:	e59d4040 	ldr	r4, [sp, #64]
  4d8c0c:	e58d4000 	str	r4, [sp]
  4d8c10:	eb05107a 	bl	61ce00 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv>
  4d8c14:	e59f2234 	ldr	r2, [pc, #564]	; 4d8e50 <_ZN4Boat14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x258>
  4d8c18:	e1a01005 	mov	r1, r5
  4d8c1c:	e08f2002 	add	r2, pc, r2
  4d8c20:	e1a06000 	mov	r6, r0
  4d8c24:	e28d0024 	add	r0, sp, #36	; 0x24
  4d8c28:	eb06ff64 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4d8c2c:	e59d3024 	ldr	r3, [sp, #36]
  4d8c30:	e3530000 	cmp	r3, #0	; 0x0
  4d8c34:	e5843060 	str	r3, [r4, #96]
  4d8c38:	0a000003 	beq	4d8c4c <_ZN4Boat14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x54>
  4d8c3c:	e5932000 	ldr	r2, [r3]
  4d8c40:	e512000c 	ldr	r0, [r2, #-12]
  4d8c44:	e0830000 	add	r0, r3, r0
  4d8c48:	ebfac263 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d8c4c:	e59f2200 	ldr	r2, [pc, #512]	; 4d8e54 <_ZN4Boat14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x25c>
  4d8c50:	e28d0020 	add	r0, sp, #32	; 0x20
  4d8c54:	e1a01005 	mov	r1, r5
  4d8c58:	e08f2002 	add	r2, pc, r2
  4d8c5c:	eb06ff57 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4d8c60:	e59d3020 	ldr	r3, [sp, #32]
  4d8c64:	e3530000 	cmp	r3, #0	; 0x0
  4d8c68:	e5843064 	str	r3, [r4, #100]
  4d8c6c:	0a000003 	beq	4d8c80 <_ZN4Boat14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x88>
  4d8c70:	e5932000 	ldr	r2, [r3]
  4d8c74:	e512000c 	ldr	r0, [r2, #-12]
  4d8c78:	e0830000 	add	r0, r3, r0
  4d8c7c:	ebfac256 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d8c80:	e59f21d0 	ldr	r2, [pc, #464]	; 4d8e58 <_ZN4Boat14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x260>
  4d8c84:	e28d001c 	add	r0, sp, #28	; 0x1c
  4d8c88:	e1a01005 	mov	r1, r5
  4d8c8c:	e08f2002 	add	r2, pc, r2
  4d8c90:	eb06ff4a 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4d8c94:	e59d301c 	ldr	r3, [sp, #28]
  4d8c98:	e3530000 	cmp	r3, #0	; 0x0
  4d8c9c:	e5843044 	str	r3, [r4, #68]
  4d8ca0:	0a000003 	beq	4d8cb4 <_ZN4Boat14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0xbc>
  4d8ca4:	e5932000 	ldr	r2, [r3]
  4d8ca8:	e512000c 	ldr	r0, [r2, #-12]
  4d8cac:	e0830000 	add	r0, r3, r0
  4d8cb0:	ebfac249 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d8cb4:	e59f21a0 	ldr	r2, [pc, #416]	; 4d8e5c <_ZN4Boat14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x264>
  4d8cb8:	e28d0018 	add	r0, sp, #24	; 0x18
  4d8cbc:	e1a01005 	mov	r1, r5
  4d8cc0:	e08f2002 	add	r2, pc, r2
  4d8cc4:	eb06ff3d 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4d8cc8:	e59d3018 	ldr	r3, [sp, #24]
  4d8ccc:	e3530000 	cmp	r3, #0	; 0x0
  4d8cd0:	e5843068 	str	r3, [r4, #104]
  4d8cd4:	0a000003 	beq	4d8ce8 <_ZN4Boat14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0xf0>
  4d8cd8:	e5932000 	ldr	r2, [r3]
  4d8cdc:	e512000c 	ldr	r0, [r2, #-12]
  4d8ce0:	e0830000 	add	r0, r3, r0
  4d8ce4:	ebfac23c 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d8ce8:	e59f2170 	ldr	r2, [pc, #368]	; 4d8e60 <_ZN4Boat14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x268>
  4d8cec:	e28d0014 	add	r0, sp, #20	; 0x14
  4d8cf0:	e1a01005 	mov	r1, r5
  4d8cf4:	e08f2002 	add	r2, pc, r2
  4d8cf8:	eb06ff30 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4d8cfc:	e59d3014 	ldr	r3, [sp, #20]
  4d8d00:	e3530000 	cmp	r3, #0	; 0x0
  4d8d04:	e5843070 	str	r3, [r4, #112]
  4d8d08:	0a000003 	beq	4d8d1c <_ZN4Boat14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x124>
  4d8d0c:	e5932000 	ldr	r2, [r3]
  4d8d10:	e512000c 	ldr	r0, [r2, #-12]
  4d8d14:	e0830000 	add	r0, r3, r0
  4d8d18:	ebfac22f 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d8d1c:	e59f2140 	ldr	r2, [pc, #320]	; 4d8e64 <_ZN4Boat14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x26c>
  4d8d20:	e28d0010 	add	r0, sp, #16	; 0x10
  4d8d24:	e1a01005 	mov	r1, r5
  4d8d28:	e08f2002 	add	r2, pc, r2
  4d8d2c:	eb06ff23 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4d8d30:	e59d3010 	ldr	r3, [sp, #16]
  4d8d34:	e3530000 	cmp	r3, #0	; 0x0
  4d8d38:	e584306c 	str	r3, [r4, #108]
  4d8d3c:	0a000003 	beq	4d8d50 <_ZN4Boat14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x158>
  4d8d40:	e5932000 	ldr	r2, [r3]
  4d8d44:	e512000c 	ldr	r0, [r2, #-12]
  4d8d48:	e0830000 	add	r0, r3, r0
  4d8d4c:	ebfac222 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d8d50:	e59f2110 	ldr	r2, [pc, #272]	; 4d8e68 <_ZN4Boat14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x270>
  4d8d54:	e28d000c 	add	r0, sp, #12	; 0xc
  4d8d58:	e1a01005 	mov	r1, r5
  4d8d5c:	e08f2002 	add	r2, pc, r2
  4d8d60:	eb06ff16 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4d8d64:	e59d300c 	ldr	r3, [sp, #12]
  4d8d68:	e3530000 	cmp	r3, #0	; 0x0
  4d8d6c:	e5843074 	str	r3, [r4, #116]
  4d8d70:	0a000003 	beq	4d8d84 <_ZN4Boat14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x18c>
  4d8d74:	e5932000 	ldr	r2, [r3]
  4d8d78:	e512000c 	ldr	r0, [r2, #-12]
  4d8d7c:	e0830000 	add	r0, r3, r0
  4d8d80:	ebfac215 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d8d84:	e59f20e0 	ldr	r2, [pc, #224]	; 4d8e6c <_ZN4Boat14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x274>
  4d8d88:	e1a01005 	mov	r1, r5
  4d8d8c:	e28d0008 	add	r0, sp, #8	; 0x8
  4d8d90:	e08f2002 	add	r2, pc, r2
  4d8d94:	eb06ff09 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4d8d98:	e59d3008 	ldr	r3, [sp, #8]
  4d8d9c:	e3530000 	cmp	r3, #0	; 0x0
  4d8da0:	e5843078 	str	r3, [r4, #120]
  4d8da4:	0a000003 	beq	4d8db8 <_ZN4Boat14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x1c0>
  4d8da8:	e5932000 	ldr	r2, [r3]
  4d8dac:	e512000c 	ldr	r0, [r2, #-12]
  4d8db0:	e0830000 	add	r0, r3, r0
  4d8db4:	ebfac208 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d8db8:	e5943074 	ldr	r3, [r4, #116]
  4d8dbc:	e3530000 	cmp	r3, #0	; 0x0
  4d8dc0:	0a00001e 	beq	4d8e40 <_ZN4Boat14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x248>
  4d8dc4:	ebfc3287 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  4d8dc8:	e59f10a0 	ldr	r1, [pc, #160]	; 4d8e70 <_ZN4Boat14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x278>
  4d8dcc:	e3a02000 	mov	r2, #0	; 0x0
  4d8dd0:	e08f1001 	add	r1, pc, r1
  4d8dd4:	e1a03002 	mov	r3, r2
  4d8dd8:	ebfc3377 	bl	3e5bbc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  4d8ddc:	e584007c 	str	r0, [r4, #124]
  4d8de0:	e5972050 	ldr	r2, [r7, #80]
  4d8de4:	e59f3088 	ldr	r3, [pc, #136]	; 4d8e74 <_ZN4Boat14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x27c>
  4d8de8:	e79f3003 	ldr	r3, [pc, r3]
  4d8dec:	e1a01302 	lsl	r1, r2, #6
  4d8df0:	e5933010 	ldr	r3, [r3, #16]
  4d8df4:	e0412182 	sub	r2, r1, r2, lsl #3
  4d8df8:	e0833002 	add	r3, r3, r2
  4d8dfc:	e5932028 	ldr	r2, [r3, #40]
  4d8e00:	e5933024 	ldr	r3, [r3, #36]
  4d8e04:	e1530002 	cmp	r3, r2
  4d8e08:	0a000009 	beq	4d8e34 <_ZN4Boat14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x23c>
  4d8e0c:	e5933000 	ldr	r3, [r3]
  4d8e10:	e3530000 	cmp	r3, #0	; 0x0
  4d8e14:	ba000006 	blt	4d8e34 <_ZN4Boat14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x23c>
  4d8e18:	ebfc3272 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  4d8e1c:	e59f1054 	ldr	r1, [pc, #84]	; 4d8e78 <_ZN4Boat14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x280>
  4d8e20:	e3a02000 	mov	r2, #0	; 0x0
  4d8e24:	e08f1001 	add	r1, pc, r1
  4d8e28:	e1a03002 	mov	r3, r2
  4d8e2c:	ebfc3362 	bl	3e5bbc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  4d8e30:	e5840080 	str	r0, [r4, #128]
  4d8e34:	e1a00006 	mov	r0, r6
  4d8e38:	e28dd02c 	add	sp, sp, #44	; 0x2c
  4d8e3c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4d8e40:	e5943078 	ldr	r3, [r4, #120]
  4d8e44:	e3530000 	cmp	r3, #0	; 0x0
  4d8e48:	1affffdd 	bne	4d8dc4 <_ZN4Boat14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x1cc>
  4d8e4c:	eaffffe3 	b	4d8de0 <_ZN4Boat14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x1e8>
  4d8e50:	0086aad0 	.word	0x0086aad0
  4d8e54:	0086aaa8 	.word	0x0086aaa8
  4d8e58:	0086aa84 	.word	0x0086aa84
  4d8e5c:	0086a7dc 	.word	0x0086a7dc
  4d8e60:	0086aa34 	.word	0x0086aa34
  4d8e64:	0086aa10 	.word	0x0086aa10
  4d8e68:	0086a9f0 	.word	0x0086a9f0
  4d8e6c:	0086a9d8 	.word	0x0086a9d8
  4d8e70:	0086a9b4 	.word	0x0086a9b4
  4d8e74:	009afcbc 	.word	0x009afcbc
  4d8e78:	0086a978 	.word	0x0086a978
