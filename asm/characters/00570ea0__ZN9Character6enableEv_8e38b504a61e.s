/* _ZN9Character6enableEv
 * Character::enable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16310
 * Address: 0x00570ea0  Size: 0xa8
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 16310
 * Status: analysis listing
 */

00570ea0 <_ZN9Character6enableEv>:
  570ea0:	e92d4070 	push	{r4, r5, r6, lr}
  570ea4:	e24dd008 	sub	sp, sp, #8	; 0x8
  570ea8:	e1a04000 	mov	r4, r0
  570eac:	ebf96cd0 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  570eb0:	e1a05000 	mov	r5, r0
  570eb4:	e1a00004 	mov	r0, r4
  570eb8:	ebf96c61 	bl	3cc044 <_ZN11LevelObject6enableEv>
  570ebc:	e3a01000 	mov	r1, #0	; 0x0
  570ec0:	e1a00004 	mov	r0, r4
  570ec4:	e1a02001 	mov	r2, r1
  570ec8:	eb002aa6 	bl	57b968 <_ZN9Character11setAttackedEP11LevelObjectb>
  570ecc:	e3550000 	cmp	r5, #0	; 0x0
  570ed0:	e3a03001 	mov	r3, #1	; 0x1
  570ed4:	e5c4366c 	strb	r3, [r4, #1644]
  570ed8:	e3a03000 	mov	r3, #0	; 0x0
  570edc:	e5843670 	str	r3, [r4, #1648]
  570ee0:	1a000013 	bne	570f34 <_ZN9Character6enableEv+0x94>
  570ee4:	e1a00004 	mov	r0, r4
  570ee8:	e5943000 	ldr	r3, [r4]
  570eec:	e1a0e00f 	mov	lr, pc
  570ef0:	e593f0c8 	ldr	pc, [r3, #200]
  570ef4:	e59fc048 	ldr	ip, [pc, #72]	; 570f44 <_ZN9Character6enableEv+0xa4>
  570ef8:	e3a0104f 	mov	r1, #79	; 0x4f
  570efc:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  570f00:	e1a03005 	mov	r3, r5
  570f04:	e1a00004 	mov	r0, r4
  570f08:	e79f600c 	ldr	r6, [pc, ip]
  570f0c:	e58d5004 	str	r5, [sp, #4]
  570f10:	e58d6000 	str	r6, [sp]
  570f14:	eb0018d9 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  570f18:	e1a03005 	mov	r3, r5
  570f1c:	e1a00004 	mov	r0, r4
  570f20:	e3a01059 	mov	r1, #89	; 0x59
  570f24:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  570f28:	e58d6000 	str	r6, [sp]
  570f2c:	e58d5004 	str	r5, [sp, #4]
  570f30:	eb0018d2 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  570f34:	e594002c 	ldr	r0, [r4, #44]
  570f38:	e28dd008 	add	sp, sp, #8	; 0x8
  570f3c:	e8bd4070 	pop	{r4, r5, r6, lr}
  570f40:	eaf999d9 	b	3d76ac <_ZN16PhysicAttributes17ResetPlaneGroundsEv>
  570f44:	009168dc 	.word	0x009168dc
