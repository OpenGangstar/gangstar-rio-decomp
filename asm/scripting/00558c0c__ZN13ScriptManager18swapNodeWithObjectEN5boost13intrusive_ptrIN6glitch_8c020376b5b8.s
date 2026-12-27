/* _ZN13ScriptManager18swapNodeWithObjectEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEP11LevelObject
 * ScriptManager::swapNodeWithObject(boost::intrusive_ptr<glitch::scene::ISceneNode>, LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17744
 * Address: 0x00558c0c  Size: 0x264
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 17744
 * Status: analysis listing
 */

00558c0c <_ZN13ScriptManager18swapNodeWithObjectEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEP11LevelObject>:
  558c0c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  558c10:	e24dd028 	sub	sp, sp, #40	; 0x28
  558c14:	e1a05000 	mov	r5, r0
  558c18:	e1a04001 	mov	r4, r1
  558c1c:	e58d2004 	str	r2, [sp, #4]
  558c20:	e5910000 	ldr	r0, [r1]
  558c24:	e3500000 	cmp	r0, #0	; 0x0
  558c28:	0a00003f 	beq	558d2c <_ZN13ScriptManager18swapNodeWithObjectEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEP11LevelObject+0x120>
  558c2c:	e59030f8 	ldr	r3, [r0, #248]
  558c30:	e2033018 	and	r3, r3, #24	; 0x18
  558c34:	e3530018 	cmp	r3, #24	; 0x18
  558c38:	0a00003d 	beq	558d34 <_ZN13ScriptManager18swapNodeWithObjectEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEP11LevelObject+0x128>
  558c3c:	e1a04005 	mov	r4, r5
  558c40:	e5b465a0 	ldr	r6, [r4, #1440]!
  558c44:	e1560004 	cmp	r6, r4
  558c48:	0a00006a 	beq	558df8 <_ZN13ScriptManager18swapNodeWithObjectEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEP11LevelObject+0x1ec>
  558c4c:	e5963008 	ldr	r3, [r6, #8]
  558c50:	e59d1004 	ldr	r1, [sp, #4]
  558c54:	e1530001 	cmp	r3, r1
  558c58:	11a03006 	movne	r3, r6
  558c5c:	0a000065 	beq	558df8 <_ZN13ScriptManager18swapNodeWithObjectEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEP11LevelObject+0x1ec>
  558c60:	e5933000 	ldr	r3, [r3]
  558c64:	e1540003 	cmp	r4, r3
  558c68:	0a000005 	beq	558c84 <_ZN13ScriptManager18swapNodeWithObjectEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEP11LevelObject+0x78>
  558c6c:	e5932008 	ldr	r2, [r3, #8]
  558c70:	e1520001 	cmp	r2, r1
  558c74:	0a000003 	beq	558c88 <_ZN13ScriptManager18swapNodeWithObjectEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEP11LevelObject+0x7c>
  558c78:	e5933000 	ldr	r3, [r3]
  558c7c:	e1540003 	cmp	r4, r3
  558c80:	1afffff9 	bne	558c6c <_ZN13ScriptManager18swapNodeWithObjectEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEP11LevelObject+0x60>
  558c84:	e1a03004 	mov	r3, r4
  558c88:	e1540003 	cmp	r4, r3
  558c8c:	0a000005 	beq	558ca8 <_ZN13ScriptManager18swapNodeWithObjectEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEP11LevelObject+0x9c>
  558c90:	e59f31b8 	ldr	r3, [pc, #440]	; 558e50 <_ZN13ScriptManager18swapNodeWithObjectEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEP11LevelObject+0x244>
  558c94:	e3a02000 	mov	r2, #0	; 0x0
  558c98:	e59d1004 	ldr	r1, [sp, #4]
  558c9c:	e79f0003 	ldr	r0, [pc, r3]
  558ca0:	eb0218e3 	bl	5df034 <_ZN17GameObjectManager7disableEP11LevelObjectb>
  558ca4:	e59565a0 	ldr	r6, [r5, #1440]
  558ca8:	e1540006 	cmp	r4, r6
  558cac:	0a00001e 	beq	558d2c <_ZN13ScriptManager18swapNodeWithObjectEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEP11LevelObject+0x120>
  558cb0:	e5962008 	ldr	r2, [r6, #8]
  558cb4:	e1a07004 	mov	r7, r4
  558cb8:	e59d3004 	ldr	r3, [sp, #4]
  558cbc:	e28d8004 	add	r8, sp, #4	; 0x4
  558cc0:	e5965000 	ldr	r5, [r6]
  558cc4:	e1520003 	cmp	r2, r3
  558cc8:	0a000009 	beq	558cf4 <_ZN13ScriptManager18swapNodeWithObjectEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEP11LevelObject+0xe8>
  558ccc:	e1a06007 	mov	r6, r7
  558cd0:	e1540005 	cmp	r4, r5
  558cd4:	e1a07006 	mov	r7, r6
  558cd8:	0a00000d 	beq	558d14 <_ZN13ScriptManager18swapNodeWithObjectEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEP11LevelObject+0x108>
  558cdc:	e1a06005 	mov	r6, r5
  558ce0:	e59d3004 	ldr	r3, [sp, #4]
  558ce4:	e5962008 	ldr	r2, [r6, #8]
  558ce8:	e5965000 	ldr	r5, [r6]
  558cec:	e1520003 	cmp	r2, r3
  558cf0:	1afffff5 	bne	558ccc <_ZN13ScriptManager18swapNodeWithObjectEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEP11LevelObject+0xc0>
  558cf4:	e2863008 	add	r3, r6, #8	; 0x8
  558cf8:	e1a00006 	mov	r0, r6
  558cfc:	e1580003 	cmp	r8, r3
  558d00:	0afffff2 	beq	558cd0 <_ZN13ScriptManager18swapNodeWithObjectEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEP11LevelObject+0xc4>
  558d04:	eb1b89cb 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  558d08:	e1a00006 	mov	r0, r6
  558d0c:	ebf8ce54 	bl	38c664 <_ZdlPv>
  558d10:	eaffffed 	b	558ccc <_ZN13ScriptManager18swapNodeWithObjectEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEP11LevelObject+0xc0>
  558d14:	e1560004 	cmp	r6, r4
  558d18:	0a000003 	beq	558d2c <_ZN13ScriptManager18swapNodeWithObjectEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEP11LevelObject+0x120>
  558d1c:	e1a00006 	mov	r0, r6
  558d20:	eb1b89c4 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  558d24:	e1a00006 	mov	r0, r6
  558d28:	ebf8ce4d 	bl	38c664 <_ZdlPv>
  558d2c:	e28dd028 	add	sp, sp, #40	; 0x28
  558d30:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  558d34:	e59030d8 	ldr	r3, [r0, #216]
  558d38:	e59330f8 	ldr	r3, [r3, #248]
  558d3c:	e2033018 	and	r3, r3, #24	; 0x18
  558d40:	e3530018 	cmp	r3, #24	; 0x18
  558d44:	1affffbc 	bne	558c3c <_ZN13ScriptManager18swapNodeWithObjectEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEP11LevelObject+0x30>
  558d48:	e3a01000 	mov	r1, #0	; 0x0
  558d4c:	eb04ffeb 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  558d50:	e59f30fc 	ldr	r3, [pc, #252]	; 558e54 <_ZN13ScriptManager18swapNodeWithObjectEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEP11LevelObject+0x248>
  558d54:	e59d1004 	ldr	r1, [sp, #4]
  558d58:	e79f0003 	ldr	r0, [pc, r3]
  558d5c:	eb02188b 	bl	5def90 <_ZN17GameObjectManager6enableEP11LevelObject>
  558d60:	e59d3004 	ldr	r3, [sp, #4]
  558d64:	e595154c 	ldr	r1, [r5, #1356]
  558d68:	e1a00003 	mov	r0, r3
  558d6c:	e5933000 	ldr	r3, [r3]
  558d70:	e1a0e00f 	mov	lr, pc
  558d74:	e593f088 	ldr	pc, [r3, #136]
  558d78:	e59d6004 	ldr	r6, [sp, #4]
  558d7c:	e5941000 	ldr	r1, [r4]
  558d80:	e5963000 	ldr	r3, [r6]
  558d84:	e3510000 	cmp	r1, #0	; 0x0
  558d88:	e593707c 	ldr	r7, [r3, #124]
  558d8c:	0a000025 	beq	558e28 <_ZN13ScriptManager18swapNodeWithObjectEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEP11LevelObject+0x21c>
  558d90:	e28d801c 	add	r8, sp, #28	; 0x1c
  558d94:	e1a00008 	mov	r0, r8
  558d98:	eb04fed0 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  558d9c:	e1a00006 	mov	r0, r6
  558da0:	e1a01008 	mov	r1, r8
  558da4:	e12fff37 	blx	r7
  558da8:	e59d6004 	ldr	r6, [sp, #4]
  558dac:	e5943000 	ldr	r3, [r4]
  558db0:	e5962000 	ldr	r2, [r6]
  558db4:	e3530000 	cmp	r3, #0	; 0x0
  558db8:	e5927084 	ldr	r7, [r2, #132]
  558dbc:	0a00000f 	beq	558e00 <_ZN13ScriptManager18swapNodeWithObjectEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEP11LevelObject+0x1f4>
  558dc0:	e1a00003 	mov	r0, r3
  558dc4:	e5933000 	ldr	r3, [r3]
  558dc8:	e1a0e00f 	mov	lr, pc
  558dcc:	e593f050 	ldr	pc, [r3, #80]
  558dd0:	e28d800c 	add	r8, sp, #12	; 0xc
  558dd4:	e1a04005 	mov	r4, r5
  558dd8:	e1a01000 	mov	r1, r0
  558ddc:	e1a00008 	mov	r0, r8
  558de0:	ebffd820 	bl	54ee68 <_ZN6glitch4core10quaternionaSERKNS0_8CMatrix4IfEE>
  558de4:	e1a00006 	mov	r0, r6
  558de8:	e1a01008 	mov	r1, r8
  558dec:	e12fff37 	blx	r7
  558df0:	e5b465a0 	ldr	r6, [r4, #1440]!
  558df4:	eaffffab 	b	558ca8 <_ZN13ScriptManager18swapNodeWithObjectEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEP11LevelObject+0x9c>
  558df8:	e1a03006 	mov	r3, r6
  558dfc:	eaffffa1 	b	558c88 <_ZN13ScriptManager18swapNodeWithObjectEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEP11LevelObject+0x7c>
  558e00:	e59f0050 	ldr	r0, [pc, #80]	; 558e58 <_ZN13ScriptManager18swapNodeWithObjectEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEP11LevelObject+0x24c>
  558e04:	e3a010a6 	mov	r1, #166	; 0xa6
  558e08:	e59f204c 	ldr	r2, [pc, #76]	; 558e5c <_ZN13ScriptManager18swapNodeWithObjectEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEP11LevelObject+0x250>
  558e0c:	e59f304c 	ldr	r3, [pc, #76]	; 558e60 <_ZN13ScriptManager18swapNodeWithObjectEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEP11LevelObject+0x254>
  558e10:	e08f0000 	add	r0, pc, r0
  558e14:	e08f2002 	add	r2, pc, r2
  558e18:	e08f3003 	add	r3, pc, r3
  558e1c:	ebf86157 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  558e20:	e5943000 	ldr	r3, [r4]
  558e24:	eaffffe5 	b	558dc0 <_ZN13ScriptManager18swapNodeWithObjectEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEP11LevelObject+0x1b4>
  558e28:	e59f0034 	ldr	r0, [pc, #52]	; 558e64 <_ZN13ScriptManager18swapNodeWithObjectEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEP11LevelObject+0x258>
  558e2c:	e3a010a6 	mov	r1, #166	; 0xa6
  558e30:	e59f2030 	ldr	r2, [pc, #48]	; 558e68 <_ZN13ScriptManager18swapNodeWithObjectEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEP11LevelObject+0x25c>
  558e34:	e59f3030 	ldr	r3, [pc, #48]	; 558e6c <_ZN13ScriptManager18swapNodeWithObjectEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEP11LevelObject+0x260>
  558e38:	e08f0000 	add	r0, pc, r0
  558e3c:	e08f2002 	add	r2, pc, r2
  558e40:	e08f3003 	add	r3, pc, r3
  558e44:	ebf8614d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  558e48:	e5941000 	ldr	r1, [r4]
  558e4c:	eaffffcf 	b	558d90 <_ZN13ScriptManager18swapNodeWithObjectEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEP11LevelObject+0x184>
  558e50:	0092fe08 	.word	0x0092fe08
  558e54:	0092fd4c 	.word	0x0092fd4c
  558e58:	007d0f84 	.word	0x007d0f84
  558e5c:	007f32a0 	.word	0x007f32a0
  558e60:	007d0fb8 	.word	0x007d0fb8
  558e64:	007d0f5c 	.word	0x007d0f5c
  558e68:	007f3278 	.word	0x007f3278
  558e6c:	007d0f90 	.word	0x007d0f90
