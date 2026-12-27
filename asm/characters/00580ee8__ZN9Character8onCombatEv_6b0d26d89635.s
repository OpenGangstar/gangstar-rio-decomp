/* _ZN9Character8onCombatEv
 * Character::onCombat()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4776
 * Address: 0x00580ee8  Size: 0x10c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 4776
 * Status: analysis listing
 */

00580ee8 <_ZN9Character8onCombatEv>:
  580ee8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  580eec:	e1a04000 	mov	r4, r0
  580ef0:	e5903000 	ldr	r3, [r0]
  580ef4:	e1a0e00f 	mov	lr, pc
  580ef8:	e593f164 	ldr	pc, [r3, #356]
  580efc:	e5943960 	ldr	r3, [r4, #2400]
  580f00:	e3530000 	cmp	r3, #0	; 0x0
  580f04:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  580f08:	e59f20dc 	ldr	r2, [pc, #220]	; 580fec <_ZN9Character8onCombatEv+0x104>
  580f0c:	e3073abc 	movw	r3, #31420	; 0x7abc
  580f10:	e3403001 	movt	r3, #1	; 0x1
  580f14:	e79f2002 	ldr	r2, [pc, r2]
  580f18:	e5922000 	ldr	r2, [r2]
  580f1c:	e7923003 	ldr	r3, [r2, r3]
  580f20:	e593301c 	ldr	r3, [r3, #28]
  580f24:	e1a00003 	mov	r0, r3
  580f28:	e5933000 	ldr	r3, [r3]
  580f2c:	e1a0e00f 	mov	lr, pc
  580f30:	e593f010 	ldr	pc, [r3, #16]
  580f34:	e59439f0 	ldr	r3, [r4, #2544]
  580f38:	e2833c27 	add	r3, r3, #9984	; 0x2700
  580f3c:	e2833010 	add	r3, r3, #16	; 0x10
  580f40:	e1500003 	cmp	r0, r3
  580f44:	e1a05000 	mov	r5, r0
  580f48:	38bd81f0 	popcc	{r4, r5, r6, r7, r8, pc}
  580f4c:	e5940960 	ldr	r0, [r4, #2400]
  580f50:	e59f3098 	ldr	r3, [pc, #152]	; 580ff0 <_ZN9Character8onCombatEv+0x108>
  580f54:	e5902050 	ldr	r2, [r0, #80]
  580f58:	e79f3003 	ldr	r3, [pc, r3]
  580f5c:	e5933010 	ldr	r3, [r3, #16]
  580f60:	e1a01302 	lsl	r1, r2, #6
  580f64:	e0412182 	sub	r2, r1, r2, lsl #3
  580f68:	e0833002 	add	r3, r3, r2
  580f6c:	e5932028 	ldr	r2, [r3, #40]
  580f70:	e5933024 	ldr	r3, [r3, #36]
  580f74:	e1530002 	cmp	r3, r2
  580f78:	0a000007 	beq	580f9c <_ZN9Character8onCombatEv+0xb4>
  580f7c:	e5933000 	ldr	r3, [r3]
  580f80:	e3530000 	cmp	r3, #0	; 0x0
  580f84:	ba000004 	blt	580f9c <_ZN9Character8onCombatEv+0xb4>
  580f88:	e1a00004 	mov	r0, r4
  580f8c:	e3a01026 	mov	r1, #38	; 0x26
  580f90:	ebfffef9 	bl	580b7c <_ZN9Character5shoutEi>
  580f94:	e58459f0 	str	r5, [r4, #2544]
  580f98:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  580f9c:	eb016686 	bl	5da9bc <_ZN17GameObjectManager9isCritterEP11LevelObject>
  580fa0:	e3500000 	cmp	r0, #0	; 0x0
  580fa4:	1a00000c 	bne	580fdc <_ZN9Character8onCombatEv+0xf4>
  580fa8:	e5943960 	ldr	r3, [r4, #2400]
  580fac:	e3a01000 	mov	r1, #0	; 0x0
  580fb0:	e3a00002 	mov	r0, #2	; 0x2
  580fb4:	e593304c 	ldr	r3, [r3, #76]
  580fb8:	e1c361d8 	ldrd	r6, [r3, #24]
  580fbc:	e0062000 	and	r2, r6, r0
  580fc0:	e0073001 	and	r3, r7, r1
  580fc4:	e1921003 	orrs	r1, r2, r3
  580fc8:	0afffff1 	beq	580f94 <_ZN9Character8onCombatEv+0xac>
  580fcc:	e1a00004 	mov	r0, r4
  580fd0:	e3a0100c 	mov	r1, #12	; 0xc
  580fd4:	ebfffee8 	bl	580b7c <_ZN9Character5shoutEi>
  580fd8:	eaffffed 	b	580f94 <_ZN9Character8onCombatEv+0xac>
  580fdc:	e1a00004 	mov	r0, r4
  580fe0:	e3a01027 	mov	r1, #39	; 0x27
  580fe4:	ebfffee4 	bl	580b7c <_ZN9Character5shoutEi>
  580fe8:	eaffffe9 	b	580f94 <_ZN9Character8onCombatEv+0xac>
  580fec:	00908d70 	.word	0x00908d70
  580ff0:	00907b4c 	.word	0x00907b4c
