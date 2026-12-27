/* _ZN9Character18attachWeaponToHandEPN6glitch5scene10ISceneNodeES3_
 * Character::attachWeaponToHand(glitch::scene::ISceneNode*, glitch::scene::ISceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8029
 * Address: 0x00578a28  Size: 0x180
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 8029
 * Status: analysis listing
 */

00578a28 <_ZN9Character18attachWeaponToHandEPN6glitch5scene10ISceneNodeES3_>:
  578a28:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  578a2c:	e2514000 	subs	r4, r1, #0	; 0x0
  578a30:	e24dd090 	sub	sp, sp, #144	; 0x90
  578a34:	e1a05002 	mov	r5, r2
  578a38:	0a00003e 	beq	578b38 <_ZN9Character18attachWeaponToHandEPN6glitch5scene10ISceneNodeES3_+0x110>
  578a3c:	e5943000 	ldr	r3, [r4]
  578a40:	e1a00004 	mov	r0, r4
  578a44:	e1a0e00f 	mov	lr, pc
  578a48:	e593f078 	ldr	pc, [r3, #120]
  578a4c:	e3550000 	cmp	r5, #0	; 0x0
  578a50:	0a000038 	beq	578b38 <_ZN9Character18attachWeaponToHandEPN6glitch5scene10ISceneNodeES3_+0x110>
  578a54:	e1a00005 	mov	r0, r5
  578a58:	e3a06001 	mov	r6, #1	; 0x1
  578a5c:	eb047c99 	bl	697cc8 <_ZNK6glitch5scene10ISceneNode25getRelativeTransformationEv>
  578a60:	e1a01000 	mov	r1, r0
  578a64:	e28d0044 	add	r0, sp, #68	; 0x44
  578a68:	eb00813e 	bl	598f68 <_ZSt22__uninitialized_move_aIPN12CharacterTab10ModuleInfoES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_+0xcf4>
  578a6c:	e3a01000 	mov	r1, #0	; 0x0
  578a70:	e3a02040 	mov	r2, #64	; 0x40
  578a74:	e1a0000d 	mov	r0, sp
  578a78:	ebf7e03c 	bl	370b70 <_ZN3glf11GlobalsBaseD1Ev-0x9d8>
  578a7c:	eef77a00 	fconsts	s15, #112
  578a80:	e1a0100d 	mov	r1, sp
  578a84:	e1a00005 	mov	r0, r5
  578a88:	e5cd6040 	strb	r6, [sp, #64]
  578a8c:	edcd7a0f 	fsts	s15, [sp, #60]
  578a90:	edcd7a00 	fsts	s15, [sp]
  578a94:	edcd7a05 	fsts	s15, [sp, #20]
  578a98:	edcd7a0a 	fsts	s15, [sp, #40]
  578a9c:	eb047ce8 	bl	697e44 <_ZN6glitch5scene10ISceneNode25setRelativeTransformationERKNS_4core8CMatrix4IfEE>
  578aa0:	e59530d8 	ldr	r3, [r5, #216]
  578aa4:	e3530000 	cmp	r3, #0	; 0x0
  578aa8:	0a00002d 	beq	578b64 <_ZN9Character18attachWeaponToHandEPN6glitch5scene10ISceneNodeES3_+0x13c>
  578aac:	e5942000 	ldr	r2, [r4]
  578ab0:	e28d7090 	add	r7, sp, #144	; 0x90
  578ab4:	e1a01006 	mov	r1, r6
  578ab8:	e5928070 	ldr	r8, [r2, #112]
  578abc:	e5273004 	str	r3, [r7, #-4]!
  578ac0:	e5932000 	ldr	r2, [r3]
  578ac4:	e512000c 	ldr	r0, [r2, #-12]
  578ac8:	e2800004 	add	r0, r0, #4	; 0x4
  578acc:	e0830000 	add	r0, r3, r0
  578ad0:	ebf8385a 	bl	386c40 <__aeabi_uwrite8+0x610>
  578ad4:	e1a01007 	mov	r1, r7
  578ad8:	e1a00004 	mov	r0, r4
  578adc:	e12fff38 	blx	r8
  578ae0:	e59d708c 	ldr	r7, [sp, #140]
  578ae4:	e3570000 	cmp	r7, #0	; 0x0
  578ae8:	0a000007 	beq	578b0c <_ZN9Character18attachWeaponToHandEPN6glitch5scene10ISceneNodeES3_+0xe4>
  578aec:	e5973000 	ldr	r3, [r7]
  578af0:	e1a01006 	mov	r1, r6
  578af4:	e513800c 	ldr	r8, [r3, #-12]
  578af8:	e0876008 	add	r6, r7, r8
  578afc:	e2860004 	add	r0, r6, #4	; 0x4
  578b00:	ebf8385c 	bl	386c78 <__aeabi_uwrite8+0x648>
  578b04:	e3500000 	cmp	r0, #0	; 0x0
  578b08:	0a00000c 	beq	578b40 <_ZN9Character18attachWeaponToHandEPN6glitch5scene10ISceneNodeES3_+0x118>
  578b0c:	e59530d8 	ldr	r3, [r5, #216]
  578b10:	e3a01001 	mov	r1, #1	; 0x1
  578b14:	e1a00003 	mov	r0, r3
  578b18:	e5933000 	ldr	r3, [r3]
  578b1c:	e1a0e00f 	mov	lr, pc
  578b20:	e593f054 	ldr	pc, [r3, #84]
  578b24:	e1a00004 	mov	r0, r4
  578b28:	e5943000 	ldr	r3, [r4]
  578b2c:	e3a01001 	mov	r1, #1	; 0x1
  578b30:	e1a0e00f 	mov	lr, pc
  578b34:	e593f054 	ldr	pc, [r3, #84]
  578b38:	e28dd090 	add	sp, sp, #144	; 0x90
  578b3c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  578b40:	e1a00006 	mov	r0, r6
  578b44:	e7973008 	ldr	r3, [r7, r8]
  578b48:	e1a0e00f 	mov	lr, pc
  578b4c:	e593f008 	ldr	pc, [r3, #8]
  578b50:	e7973008 	ldr	r3, [r7, r8]
  578b54:	e1a00006 	mov	r0, r6
  578b58:	e1a0e00f 	mov	lr, pc
  578b5c:	e593f004 	ldr	pc, [r3, #4]
  578b60:	eaffffe9 	b	578b0c <_ZN9Character18attachWeaponToHandEPN6glitch5scene10ISceneNodeES3_+0xe4>
  578b64:	e5943000 	ldr	r3, [r4]
  578b68:	e28d7088 	add	r7, sp, #136	; 0x88
  578b6c:	e1a01005 	mov	r1, r5
  578b70:	e1a00007 	mov	r0, r7
  578b74:	e5938070 	ldr	r8, [r3, #112]
  578b78:	eb008102 	bl	598f88 <_ZSt22__uninitialized_move_aIPN12CharacterTab10ModuleInfoES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_+0xd14>
  578b7c:	e1a01007 	mov	r1, r7
  578b80:	e1a00004 	mov	r0, r4
  578b84:	e12fff38 	blx	r8
  578b88:	e1a00007 	mov	r0, r7
  578b8c:	ebf9f04b 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  578b90:	e1a00005 	mov	r0, r5
  578b94:	e1a01006 	mov	r1, r6
  578b98:	e5953000 	ldr	r3, [r5]
  578b9c:	e1a0e00f 	mov	lr, pc
  578ba0:	e593f054 	ldr	pc, [r3, #84]
  578ba4:	eaffffde 	b	578b24 <_ZN9Character18attachWeaponToHandEPN6glitch5scene10ISceneNodeES3_+0xfc>
