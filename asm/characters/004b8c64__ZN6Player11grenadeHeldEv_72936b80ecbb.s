/* _ZN6Player11grenadeHeldEv
 * Player::grenadeHeld()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3714
 * Address: 0x004b8c64  Size: 0x1c4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 3714
 * Status: analysis listing
 */

004b8c64 <_ZN6Player11grenadeHeldEv>:
  4b8c64:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4b8c68:	e59f41a0 	ldr	r4, [pc, #416]	; 4b8e10 <_ZN6Player11grenadeHeldEv+0x1ac>
  4b8c6c:	e59f31a0 	ldr	r3, [pc, #416]	; 4b8e14 <_ZN6Player11grenadeHeldEv+0x1b0>
  4b8c70:	e1a05000 	mov	r5, r0
  4b8c74:	e08f4004 	add	r4, pc, r4
  4b8c78:	e7943003 	ldr	r3, [r4, r3]
  4b8c7c:	e5d33000 	ldrb	r3, [r3]
  4b8c80:	e3530000 	cmp	r3, #0	; 0x0
  4b8c84:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  4b8c88:	e5d03554 	ldrb	r3, [r0, #1364]
  4b8c8c:	e3530000 	cmp	r3, #0	; 0x0
  4b8c90:	1a000011 	bne	4b8cdc <_ZN6Player11grenadeHeldEv+0x78>
  4b8c94:	e5903884 	ldr	r3, [r0, #2180]
  4b8c98:	e3530000 	cmp	r3, #0	; 0x0
  4b8c9c:	0a000007 	beq	4b8cc0 <_ZN6Player11grenadeHeldEv+0x5c>
  4b8ca0:	e30038b8 	movw	r3, #2232	; 0x8b8
  4b8ca4:	e3a01000 	mov	r1, #0	; 0x0
  4b8ca8:	e18060d3 	ldrd	r6, [r0, r3]
  4b8cac:	e3a00c01 	mov	r0, #256	; 0x100
  4b8cb0:	e0062000 	and	r2, r6, r0
  4b8cb4:	e0073001 	and	r3, r7, r1
  4b8cb8:	e3520c01 	cmp	r2, #256	; 0x100
  4b8cbc:	0a000021 	beq	4b8d48 <_ZN6Player11grenadeHeldEv+0xe4>
  4b8cc0:	e1a00005 	mov	r0, r5
  4b8cc4:	e3a01000 	mov	r1, #0	; 0x0
  4b8cc8:	eb02c21b 	bl	56953c <_ZNK9Character14isInMeleeRangeEP11LevelObject>
  4b8ccc:	e3500000 	cmp	r0, #0	; 0x0
  4b8cd0:	13a03001 	movne	r3, #1	; 0x1
  4b8cd4:	15c53aac 	strbne	r3, [r5, #2732]
  4b8cd8:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  4b8cdc:	ebfb6050 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4b8ce0:	e59f3130 	ldr	r3, [pc, #304]	; 4b8e18 <_ZN6Player11grenadeHeldEv+0x1b4>
  4b8ce4:	e3a02004 	mov	r2, #4	; 0x4
  4b8ce8:	e7943003 	ldr	r3, [r4, r3]
  4b8cec:	e5931000 	ldr	r1, [r3]
  4b8cf0:	ebfe5287 	bl	44d714 <_ZNK13WeaponManager16getWeaponOfClassEP9Characteri>
  4b8cf4:	e2507000 	subs	r7, r0, #0	; 0x0
  4b8cf8:	0a000015 	beq	4b8d54 <_ZN6Player11grenadeHeldEv+0xf0>
  4b8cfc:	e5973100 	ldr	r3, [r7, #256]
  4b8d00:	e3530000 	cmp	r3, #0	; 0x0
  4b8d04:	0a000012 	beq	4b8d54 <_ZN6Player11grenadeHeldEv+0xf0>
  4b8d08:	e59f310c 	ldr	r3, [pc, #268]	; 4b8e1c <_ZN6Player11grenadeHeldEv+0x1b8>
  4b8d0c:	e7946003 	ldr	r6, [r4, r3]
  4b8d10:	e5d62000 	ldrb	r2, [r6]
  4b8d14:	e3520000 	cmp	r2, #0	; 0x0
  4b8d18:	0a00000e 	beq	4b8d58 <_ZN6Player11grenadeHeldEv+0xf4>
  4b8d1c:	ebfe43fe 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  4b8d20:	e350001c 	cmp	r0, #28	; 0x1c
  4b8d24:	0a000015 	beq	4b8d80 <_ZN6Player11grenadeHeldEv+0x11c>
  4b8d28:	ebfb4772 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b8d2c:	e3a01000 	mov	r1, #0	; 0x0
  4b8d30:	ebfdaee6 	bl	4248d0 <_ZN11CHudManager12pokeThrowBarEb>
  4b8d34:	e1a00005 	mov	r0, r5
  4b8d38:	eb036933 	bl	59320c <_ZN9Character14setAimingTimerEv>
  4b8d3c:	e3a03001 	mov	r3, #1	; 0x1
  4b8d40:	e5c53aad 	strb	r3, [r5, #2733]
  4b8d44:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4b8d48:	e3530000 	cmp	r3, #0	; 0x0
  4b8d4c:	1affffdb 	bne	4b8cc0 <_ZN6Player11grenadeHeldEv+0x5c>
  4b8d50:	eaffffe1 	b	4b8cdc <_ZN6Player11grenadeHeldEv+0x78>
  4b8d54:	e59f30c0 	ldr	r3, [pc, #192]	; 4b8e1c <_ZN6Player11grenadeHeldEv+0x1b8>
  4b8d58:	e7942003 	ldr	r2, [r4, r3]
  4b8d5c:	e3a01000 	mov	r1, #0	; 0x0
  4b8d60:	e59f30b8 	ldr	r3, [pc, #184]	; 4b8e20 <_ZN6Player11grenadeHeldEv+0x1bc>
  4b8d64:	e5c21000 	strb	r1, [r2]
  4b8d68:	e3a02001 	mov	r2, #1	; 0x1
  4b8d6c:	e7943003 	ldr	r3, [r4, r3]
  4b8d70:	e5c32000 	strb	r2, [r3]
  4b8d74:	e3a03001 	mov	r3, #1	; 0x1
  4b8d78:	e5c53aad 	strb	r3, [r5, #2733]
  4b8d7c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4b8d80:	ebfb477e 	bl	38ab80 <_ZN11Application7getTimeEv>
  4b8d84:	e59f3098 	ldr	r3, [pc, #152]	; 4b8e24 <_ZN6Player11grenadeHeldEv+0x1c0>
  4b8d88:	e7943003 	ldr	r3, [r4, r3]
  4b8d8c:	e5934000 	ldr	r4, [r3]
  4b8d90:	e0644000 	rsb	r4, r4, r0
  4b8d94:	e1a00007 	mov	r0, r7
  4b8d98:	ebfe3921 	bl	447224 <_ZNK6Weapon21getProjectileFuseTimeEv>
  4b8d9c:	e1540000 	cmp	r4, r0
  4b8da0:	9a000011 	bls	4b8dec <_ZN6Player11grenadeHeldEv+0x188>
  4b8da4:	e1a01005 	mov	r1, r5
  4b8da8:	eddf7a17 	flds	s15, [pc, #92]
  4b8dac:	e1a00007 	mov	r0, r7
  4b8db0:	ee173a90 	fmrs	r3, s15
  4b8db4:	e58538e8 	str	r3, [r5, #2280]
  4b8db8:	ebfe40b9 	bl	4490a4 <_ZN6Weapon5shootEP9Character>
  4b8dbc:	e3a03000 	mov	r3, #0	; 0x0
  4b8dc0:	e5c63000 	strb	r3, [r6]
  4b8dc4:	e1a00005 	mov	r0, r5
  4b8dc8:	e5953000 	ldr	r3, [r5]
  4b8dcc:	e5934120 	ldr	r4, [r3, #288]
  4b8dd0:	e1a0e00f 	mov	lr, pc
  4b8dd4:	e593f164 	ldr	pc, [r3, #356]
  4b8dd8:	ebfe43cf 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  4b8ddc:	e1a01000 	mov	r1, r0
  4b8de0:	e1a00005 	mov	r0, r5
  4b8de4:	e12fff34 	blx	r4
  4b8de8:	eaffffd1 	b	4b8d34 <_ZN6Player11grenadeHeldEv+0xd0>
  4b8dec:	e1a00007 	mov	r0, r7
  4b8df0:	ebfe390b 	bl	447224 <_ZNK6Weapon21getProjectileFuseTimeEv>
  4b8df4:	e15400a0 	cmp	r4, r0, lsr #1
  4b8df8:	9affffca 	bls	4b8d28 <_ZN6Player11grenadeHeldEv+0xc4>
  4b8dfc:	ebfb473d 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b8e00:	e3a01001 	mov	r1, #1	; 0x1
  4b8e04:	ebfdaeb1 	bl	4248d0 <_ZN11CHudManager12pokeThrowBarEb>
  4b8e08:	eaffffc9 	b	4b8d34 <_ZN6Player11grenadeHeldEv+0xd0>
  4b8e0c:	00000000 	.word	0x00000000
  4b8e10:	009cc830 	.word	0x009cc830
  4b8e14:	000029d4 	.word	0x000029d4
  4b8e18:	00003748 	.word	0x00003748
  4b8e1c:	00003768 	.word	0x00003768
  4b8e20:	00002344 	.word	0x00002344
  4b8e24:	00000be8 	.word	0x00000be8
