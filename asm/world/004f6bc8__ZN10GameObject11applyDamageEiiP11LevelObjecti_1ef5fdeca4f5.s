/* _ZN10GameObject11applyDamageEiiP11LevelObjecti
 * GameObject::applyDamage(int, int, LevelObject*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4623
 * Address: 0x004f6bc8  Size: 0xe8
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObject; source candidate from embedded path
 * Source file candidate: GameObject.cpp
 * Section: .text
 * Alias symbol indices: 4623
 * Status: analysis listing
 */

004f6bc8 <_ZN10GameObject11applyDamageEiiP11LevelObjecti>:
  4f6bc8:	e3510000 	cmp	r1, #0	; 0x0
  4f6bcc:	e92d4070 	push	{r4, r5, r6, lr}
  4f6bd0:	e1a04000 	mov	r4, r0
  4f6bd4:	e1a05003 	mov	r5, r3
  4f6bd8:	ba000028 	blt	4f6c80 <_ZN10GameObject11applyDamageEiiP11LevelObjecti+0xb8>
  4f6bdc:	e352000e 	cmp	r2, #14	; 0xe
  4f6be0:	03a03000 	moveq	r3, #0	; 0x0
  4f6be4:	059010bc 	ldreq	r1, [r0, #188]
  4f6be8:	058030bc 	streq	r3, [r0, #188]
  4f6bec:	e5943008 	ldr	r3, [r4, #8]
  4f6bf0:	e1a00004 	mov	r0, r4
  4f6bf4:	e1a02005 	mov	r2, r5
  4f6bf8:	e3130902 	tst	r3, #32768	; 0x8000
  4f6bfc:	059430b8 	ldreq	r3, [r4, #184]
  4f6c00:	00611003 	rsbeq	r1, r1, r3
  4f6c04:	e5943000 	ldr	r3, [r4]
  4f6c08:	01c11fc1 	biceq	r1, r1, r1, asr #31
  4f6c0c:	058410b8 	streq	r1, [r4, #184]
  4f6c10:	e3a01002 	mov	r1, #2	; 0x2
  4f6c14:	e1a0e00f 	mov	lr, pc
  4f6c18:	e593f128 	ldr	pc, [r3, #296]
  4f6c1c:	e5845104 	str	r5, [r4, #260]
  4f6c20:	e5943000 	ldr	r3, [r4]
  4f6c24:	e1a00004 	mov	r0, r4
  4f6c28:	e1a0e00f 	mov	lr, pc
  4f6c2c:	e593f098 	ldr	pc, [r3, #152]
  4f6c30:	e3500000 	cmp	r0, #0	; 0x0
  4f6c34:	0a00000f 	beq	4f6c78 <_ZN10GameObject11applyDamageEiiP11LevelObjecti+0xb0>
  4f6c38:	e5d430ec 	ldrb	r3, [r4, #236]
  4f6c3c:	e3530000 	cmp	r3, #0	; 0x0
  4f6c40:	1a00000c 	bne	4f6c78 <_ZN10GameObject11applyDamageEiiP11LevelObjecti+0xb0>
  4f6c44:	e3a03001 	mov	r3, #1	; 0x1
  4f6c48:	e1a00004 	mov	r0, r4
  4f6c4c:	e5c430ec 	strb	r3, [r4, #236]
  4f6c50:	e3a01004 	mov	r1, #4	; 0x4
  4f6c54:	e5943000 	ldr	r3, [r4]
  4f6c58:	e1a02005 	mov	r2, r5
  4f6c5c:	e1a0e00f 	mov	lr, pc
  4f6c60:	e593f128 	ldr	pc, [r3, #296]
  4f6c64:	e59f303c 	ldr	r3, [pc, #60]	; 4f6ca8 <_ZN10GameObject11applyDamageEiiP11LevelObjecti+0xe0>
  4f6c68:	e79f3003 	ldr	r3, [pc, r3]
  4f6c6c:	e5933000 	ldr	r3, [r3]
  4f6c70:	e1550003 	cmp	r5, r3
  4f6c74:	0a000006 	beq	4f6c94 <_ZN10GameObject11applyDamageEiiP11LevelObjecti+0xcc>
  4f6c78:	e3a00001 	mov	r0, #1	; 0x1
  4f6c7c:	e8bd8070 	pop	{r4, r5, r6, pc}
  4f6c80:	e59030bc 	ldr	r3, [r0, #188]
  4f6c84:	e2611000 	rsb	r1, r1, #0	; 0x0
  4f6c88:	e0833001 	add	r3, r3, r1
  4f6c8c:	e58030bc 	str	r3, [r0, #188]
  4f6c90:	eaffffd5 	b	4f6bec <_ZN10GameObject11applyDamageEiiP11LevelObjecti+0x24>
  4f6c94:	e59f3010 	ldr	r3, [pc, #16]	; 4f6cac <_ZN10GameObject11applyDamageEiiP11LevelObjecti+0xe4>
  4f6c98:	e1a01004 	mov	r1, r4
  4f6c9c:	e79f0003 	ldr	r0, [pc, r3]
  4f6ca0:	ebfda569 	bl	46024c <_ZN18AchievementManager25recordDestroyedGameObjectERK10GameObject>
  4f6ca4:	eafffff3 	b	4f6c78 <_ZN10GameObject11applyDamageEiiP11LevelObjecti+0xb0>
  4f6ca8:	00991f84 	.word	0x00991f84
  4f6cac:	0098fe78 	.word	0x0098fe78
