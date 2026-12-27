/* _ZN6Player15grenadeReleasedEv
 * Player::grenadeReleased()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35526
 * Address: 0x004b8e28  Size: 0x168
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 35526
 * Status: analysis listing
 */

004b8e28 <_ZN6Player15grenadeReleasedEv>:
  4b8e28:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4b8e2c:	ed2d8b02 	vstmdb	sp!, {d8}
  4b8e30:	e5d03554 	ldrb	r3, [r0, #1364]
  4b8e34:	e59f4140 	ldr	r4, [pc, #320]	; 4b8f7c <_ZN6Player15grenadeReleasedEv+0x154>
  4b8e38:	e1a05000 	mov	r5, r0
  4b8e3c:	e3530000 	cmp	r3, #0	; 0x0
  4b8e40:	e08f4004 	add	r4, pc, r4
  4b8e44:	1a000012 	bne	4b8e94 <_ZN6Player15grenadeReleasedEv+0x6c>
  4b8e48:	e5903884 	ldr	r3, [r0, #2180]
  4b8e4c:	e3530000 	cmp	r3, #0	; 0x0
  4b8e50:	0a000007 	beq	4b8e74 <_ZN6Player15grenadeReleasedEv+0x4c>
  4b8e54:	e30038b8 	movw	r3, #2232	; 0x8b8
  4b8e58:	e3a01000 	mov	r1, #0	; 0x0
  4b8e5c:	e18060d3 	ldrd	r6, [r0, r3]
  4b8e60:	e3a00c01 	mov	r0, #256	; 0x100
  4b8e64:	e0062000 	and	r2, r6, r0
  4b8e68:	e0073001 	and	r3, r7, r1
  4b8e6c:	e3520c01 	cmp	r2, #256	; 0x100
  4b8e70:	0a00003e 	beq	4b8f70 <_ZN6Player15grenadeReleasedEv+0x148>
  4b8e74:	e1a00005 	mov	r0, r5
  4b8e78:	e3a01000 	mov	r1, #0	; 0x0
  4b8e7c:	eb02c1ae 	bl	56953c <_ZNK9Character14isInMeleeRangeEP11LevelObject>
  4b8e80:	e3500000 	cmp	r0, #0	; 0x0
  4b8e84:	13a03000 	movne	r3, #0	; 0x0
  4b8e88:	15c53aad 	strbne	r3, [r5, #2733]
  4b8e8c:	15c53aac 	strbne	r3, [r5, #2732]
  4b8e90:	1a000034 	bne	4b8f68 <_ZN6Player15grenadeReleasedEv+0x140>
  4b8e94:	ebfb5fe2 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4b8e98:	e59f30e0 	ldr	r3, [pc, #224]	; 4b8f80 <_ZN6Player15grenadeReleasedEv+0x158>
  4b8e9c:	e3a02004 	mov	r2, #4	; 0x4
  4b8ea0:	e7943003 	ldr	r3, [r4, r3]
  4b8ea4:	e5931000 	ldr	r1, [r3]
  4b8ea8:	ebfe5219 	bl	44d714 <_ZNK13WeaponManager16getWeaponOfClassEP9Characteri>
  4b8eac:	e2506000 	subs	r6, r0, #0	; 0x0
  4b8eb0:	0a000022 	beq	4b8f40 <_ZN6Player15grenadeReleasedEv+0x118>
  4b8eb4:	e5963100 	ldr	r3, [r6, #256]
  4b8eb8:	e3530000 	cmp	r3, #0	; 0x0
  4b8ebc:	0a00001f 	beq	4b8f40 <_ZN6Player15grenadeReleasedEv+0x118>
  4b8ec0:	e59f30bc 	ldr	r3, [pc, #188]	; 4b8f84 <_ZN6Player15grenadeReleasedEv+0x15c>
  4b8ec4:	e7947003 	ldr	r7, [r4, r3]
  4b8ec8:	e5d72000 	ldrb	r2, [r7]
  4b8ecc:	e3520000 	cmp	r2, #0	; 0x0
  4b8ed0:	0a00001b 	beq	4b8f44 <_ZN6Player15grenadeReleasedEv+0x11c>
  4b8ed4:	e59f20ac 	ldr	r2, [pc, #172]	; 4b8f88 <_ZN6Player15grenadeReleasedEv+0x160>
  4b8ed8:	e7942002 	ldr	r2, [r4, r2]
  4b8edc:	e5d28000 	ldrb	r8, [r2]
  4b8ee0:	e3580000 	cmp	r8, #0	; 0x0
  4b8ee4:	1a000016 	bne	4b8f44 <_ZN6Player15grenadeReleasedEv+0x11c>
  4b8ee8:	ebfb4702 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b8eec:	ebfdae84 	bl	424904 <_ZNK11CHudManager18getThrowBarPercentEv>
  4b8ef0:	ee080a10 	fmsr	s16, r0
  4b8ef4:	e1a00006 	mov	r0, r6
  4b8ef8:	ebfe4393 	bl	449d4c <_ZNK6Weapon8getRangeEv>
  4b8efc:	ee070a10 	fmsr	s14, r0
  4b8f00:	eef87ac7 	fsitos	s15, s14
  4b8f04:	e1a00005 	mov	r0, r5
  4b8f08:	ee687a27 	fmuls	s15, s16, s15
  4b8f0c:	ee173a90 	fmrs	r3, s15
  4b8f10:	e58538e8 	str	r3, [r5, #2280]
  4b8f14:	eb030306 	bl	579b34 <_ZN9Character10useGrenadeEv>
  4b8f18:	e1a00005 	mov	r0, r5
  4b8f1c:	eb0368ba 	bl	59320c <_ZN9Character14setAimingTimerEv>
  4b8f20:	ebfb46f4 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b8f24:	e1a01008 	mov	r1, r8
  4b8f28:	ebfdae68 	bl	4248d0 <_ZN11CHudManager12pokeThrowBarEb>
  4b8f2c:	e1a00006 	mov	r0, r6
  4b8f30:	e1a01005 	mov	r1, r5
  4b8f34:	ebfe37e3 	bl	446ec8 <_ZN6Weapon14playShootSoundEP9Character>
  4b8f38:	e5c78000 	strb	r8, [r7]
  4b8f3c:	ea000007 	b	4b8f60 <_ZN6Player15grenadeReleasedEv+0x138>
  4b8f40:	e59f303c 	ldr	r3, [pc, #60]	; 4b8f84 <_ZN6Player15grenadeReleasedEv+0x15c>
  4b8f44:	e7942003 	ldr	r2, [r4, r3]
  4b8f48:	e3a01000 	mov	r1, #0	; 0x0
  4b8f4c:	e59f3038 	ldr	r3, [pc, #56]	; 4b8f8c <_ZN6Player15grenadeReleasedEv+0x164>
  4b8f50:	e5c21000 	strb	r1, [r2]
  4b8f54:	e3a02001 	mov	r2, #1	; 0x1
  4b8f58:	e7943003 	ldr	r3, [r4, r3]
  4b8f5c:	e5c32000 	strb	r2, [r3]
  4b8f60:	e3a03000 	mov	r3, #0	; 0x0
  4b8f64:	e5c53aad 	strb	r3, [r5, #2733]
  4b8f68:	ecbd8b02 	vldmia	sp!, {d8}
  4b8f6c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4b8f70:	e3530000 	cmp	r3, #0	; 0x0
  4b8f74:	1affffbe 	bne	4b8e74 <_ZN6Player15grenadeReleasedEv+0x4c>
  4b8f78:	eaffffc5 	b	4b8e94 <_ZN6Player15grenadeReleasedEv+0x6c>
  4b8f7c:	009cc664 	.word	0x009cc664
  4b8f80:	00003748 	.word	0x00003748
  4b8f84:	00003768 	.word	0x00003768
  4b8f88:	000029d4 	.word	0x000029d4
  4b8f8c:	00002344 	.word	0x00002344
