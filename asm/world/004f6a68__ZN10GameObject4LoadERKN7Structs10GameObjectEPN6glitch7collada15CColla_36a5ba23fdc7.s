/* _ZN10GameObject4LoadERKN7Structs10GameObjectEPN6glitch7collada15CColladaFactoryE
 * GameObject::Load(Structs::GameObject const&, glitch::collada::CColladaFactory*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26242
 * Address: 0x004f6a68  Size: 0x160
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObject; source candidate from embedded path
 * Source file candidate: GameObject.cpp
 * Section: .text
 * Alias symbol indices: 26242
 * Status: analysis listing
 */

004f6a68 <_ZN10GameObject4LoadERKN7Structs10GameObjectEPN6glitch7collada15CColladaFactoryE>:
  4f6a68:	e92d4070 	push	{r4, r5, r6, lr}
  4f6a6c:	e5903008 	ldr	r3, [r0, #8]
  4f6a70:	e1a04000 	mov	r4, r0
  4f6a74:	e1a05001 	mov	r5, r1
  4f6a78:	e7e03253 	ubfx	r3, r3, #4, #1
  4f6a7c:	e5c030ec 	strb	r3, [r0, #236]
  4f6a80:	ebfb50a4 	bl	3cad18 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE>
  4f6a84:	e1a01004 	mov	r1, r4
  4f6a88:	e594000c 	ldr	r0, [r4, #12]
  4f6a8c:	eb038b78 	bl	5d9874 <_ZN17GameObjectManager9addToGridEP11LevelObject>
  4f6a90:	e1a00004 	mov	r0, r4
  4f6a94:	e3a01003 	mov	r1, #3	; 0x3
  4f6a98:	ebfb5ceb 	bl	3cde4c <_ZN11LevelObject11setTypeFlagEi>
  4f6a9c:	e5953080 	ldr	r3, [r5, #128]
  4f6aa0:	e1a00004 	mov	r0, r4
  4f6aa4:	e58430c4 	str	r3, [r4, #196]
  4f6aa8:	e58430b8 	str	r3, [r4, #184]
  4f6aac:	e58430c0 	str	r3, [r4, #192]
  4f6ab0:	edd57a24 	flds	s15, [r5, #144]
  4f6ab4:	edc47a3a 	fsts	s15, [r4, #232]
  4f6ab8:	edd57a23 	flds	s15, [r5, #140]
  4f6abc:	edc47a39 	fsts	s15, [r4, #228]
  4f6ac0:	e5d53088 	ldrb	r3, [r5, #136]
  4f6ac4:	e5c430ed 	strb	r3, [r4, #237]
  4f6ac8:	e5d5307c 	ldrb	r3, [r5, #124]
  4f6acc:	e5c430ee 	strb	r3, [r4, #238]
  4f6ad0:	e59530c0 	ldr	r3, [r5, #192]
  4f6ad4:	e58430f4 	str	r3, [r4, #244]
  4f6ad8:	e5953084 	ldr	r3, [r5, #132]
  4f6adc:	e58430e0 	str	r3, [r4, #224]
  4f6ae0:	ebfb53b3 	bl	3cb9b4 <_ZNK11LevelObject11hasNodePoolEv>
  4f6ae4:	e3500000 	cmp	r0, #0	; 0x0
  4f6ae8:	1a000002 	bne	4f6af8 <_ZN10GameObject4LoadERKN7Structs10GameObjectEPN6glitch7collada15CColladaFactoryE+0x90>
  4f6aec:	e5943008 	ldr	r3, [r4, #8]
  4f6af0:	e3130001 	tst	r3, #1	; 0x1
  4f6af4:	1a000027 	bne	4f6b98 <_ZN10GameObject4LoadERKN7Structs10GameObjectEPN6glitch7collada15CColladaFactoryE+0x130>
  4f6af8:	e5940024 	ldr	r0, [r4, #36]
  4f6afc:	e3a03000 	mov	r3, #0	; 0x0
  4f6b00:	e5843100 	str	r3, [r4, #256]
  4f6b04:	e1500003 	cmp	r0, r3
  4f6b08:	08bd8070 	popeq	{r4, r5, r6, pc}
  4f6b0c:	eb0686de 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  4f6b10:	e5903000 	ldr	r3, [r0]
  4f6b14:	e1530000 	cmp	r3, r0
  4f6b18:	08bd8070 	popeq	{r4, r5, r6, pc}
  4f6b1c:	e5933008 	ldr	r3, [r3, #8]
  4f6b20:	e1a00003 	mov	r0, r3
  4f6b24:	e5933000 	ldr	r3, [r3]
  4f6b28:	e1a0e00f 	mov	lr, pc
  4f6b2c:	e593f044 	ldr	pc, [r3, #68]
  4f6b30:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  4f6b34:	e5903000 	ldr	r3, [r0]
  4f6b38:	e1a00003 	mov	r0, r3
  4f6b3c:	e5843100 	str	r3, [r4, #256]
  4f6b40:	e5933000 	ldr	r3, [r3]
  4f6b44:	e1a0e00f 	mov	lr, pc
  4f6b48:	e593f04c 	ldr	pc, [r3, #76]
  4f6b4c:	e5d430ec 	ldrb	r3, [r4, #236]
  4f6b50:	e3530000 	cmp	r3, #0	; 0x0
  4f6b54:	0a000007 	beq	4f6b78 <_ZN10GameObject4LoadERKN7Structs10GameObjectEPN6glitch7collada15CColladaFactoryE+0x110>
  4f6b58:	e5943100 	ldr	r3, [r4, #256]
  4f6b5c:	e59f105c 	ldr	r1, [pc, #92]	; 4f6bc0 <_ZN10GameObject4LoadERKN7Structs10GameObjectEPN6glitch7collada15CColladaFactoryE+0x158>
  4f6b60:	e1a00003 	mov	r0, r3
  4f6b64:	e08f1001 	add	r1, pc, r1
  4f6b68:	e5933000 	ldr	r3, [r3]
  4f6b6c:	e1a0e00f 	mov	lr, pc
  4f6b70:	e593f018 	ldr	pc, [r3, #24]
  4f6b74:	e8bd8070 	pop	{r4, r5, r6, pc}
  4f6b78:	e5943100 	ldr	r3, [r4, #256]
  4f6b7c:	e59f1040 	ldr	r1, [pc, #64]	; 4f6bc4 <_ZN10GameObject4LoadERKN7Structs10GameObjectEPN6glitch7collada15CColladaFactoryE+0x15c>
  4f6b80:	e1a00003 	mov	r0, r3
  4f6b84:	e08f1001 	add	r1, pc, r1
  4f6b88:	e5933000 	ldr	r3, [r3]
  4f6b8c:	e1a0e00f 	mov	lr, pc
  4f6b90:	e593f018 	ldr	pc, [r3, #24]
  4f6b94:	e8bd8070 	pop	{r4, r5, r6, pc}
  4f6b98:	e5943000 	ldr	r3, [r4]
  4f6b9c:	e1a00004 	mov	r0, r4
  4f6ba0:	e1a0e00f 	mov	lr, pc
  4f6ba4:	e593f0c8 	ldr	pc, [r3, #200]
  4f6ba8:	e5940024 	ldr	r0, [r4, #36]
  4f6bac:	e3a03000 	mov	r3, #0	; 0x0
  4f6bb0:	e5843100 	str	r3, [r4, #256]
  4f6bb4:	e1500003 	cmp	r0, r3
  4f6bb8:	1affffd3 	bne	4f6b0c <_ZN10GameObject4LoadERKN7Structs10GameObjectEPN6glitch7collada15CColladaFactoryE+0xa4>
  4f6bbc:	e8bd8070 	pop	{r4, r5, r6, pc}
  4f6bc0:	0084d364 	.word	0x0084d364
  4f6bc4:	0084bd98 	.word	0x0084bd98
