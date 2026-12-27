/* _ZN3NPC11applyDamageEiiP11LevelObjecti
 * NPC::applyDamage(int, int, LevelObject*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24556
 * Address: 0x004a8d78  Size: 0x1f4
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24556
 * Status: analysis listing
 */

004a8d78 <_ZN3NPC11applyDamageEiiP11LevelObjecti>:
  4a8d78:	e92d4df0 	push	{r4, r5, r6, r7, r8, sl, fp, lr}
  4a8d7c:	e1a08002 	mov	r8, r2
  4a8d80:	e5902850 	ldr	r2, [r0, #2128]
  4a8d84:	e24dd008 	sub	sp, sp, #8	; 0x8
  4a8d88:	e59f51d0 	ldr	r5, [pc, #464]	; 4a8f60 <_ZN3NPC11applyDamageEiiP11LevelObjecti+0x1e8>
  4a8d8c:	e1a06000 	mov	r6, r0
  4a8d90:	e3520000 	cmp	r2, #0	; 0x0
  4a8d94:	e1a07001 	mov	r7, r1
  4a8d98:	e08f5005 	add	r5, pc, r5
  4a8d9c:	e1a04003 	mov	r4, r3
  4a8da0:	0a000001 	beq	4a8dac <_ZN3NPC11applyDamageEiiP11LevelObjecti+0x34>
  4a8da4:	e1530002 	cmp	r3, r2
  4a8da8:	0a000029 	beq	4a8e54 <_ZN3NPC11applyDamageEiiP11LevelObjecti+0xdc>
  4a8dac:	e3540000 	cmp	r4, #0	; 0x0
  4a8db0:	0a000007 	beq	4a8dd4 <_ZN3NPC11applyDamageEiiP11LevelObjecti+0x5c>
  4a8db4:	e594304c 	ldr	r3, [r4, #76]
  4a8db8:	e3a01000 	mov	r1, #0	; 0x0
  4a8dbc:	e3a00002 	mov	r0, #2	; 0x2
  4a8dc0:	e1c3a1d8 	ldrd	sl, [r3, #24]
  4a8dc4:	e00a2000 	and	r2, sl, r0
  4a8dc8:	e00b3001 	and	r3, fp, r1
  4a8dcc:	e1921003 	orrs	r1, r2, r3
  4a8dd0:	1a000015 	bne	4a8e2c <_ZN3NPC11applyDamageEiiP11LevelObjecti+0xb4>
  4a8dd4:	e59dc028 	ldr	ip, [sp, #40]
  4a8dd8:	e1a01007 	mov	r1, r7
  4a8ddc:	e1a00006 	mov	r0, r6
  4a8de0:	e1a02008 	mov	r2, r8
  4a8de4:	e1a03004 	mov	r3, r4
  4a8de8:	e58dc000 	str	ip, [sp]
  4a8dec:	eb034b2d 	bl	57baa8 <_ZN9Character11applyDamageEiiP11LevelObjecti>
  4a8df0:	e2507000 	subs	r7, r0, #0	; 0x0
  4a8df4:	0a000036 	beq	4a8ed4 <_ZN3NPC11applyDamageEiiP11LevelObjecti+0x15c>
  4a8df8:	e59fa164 	ldr	sl, [pc, #356]	; 4a8f64 <_ZN3NPC11applyDamageEiiP11LevelObjecti+0x1ec>
  4a8dfc:	e795300a 	ldr	r3, [r5, sl]
  4a8e00:	e5930000 	ldr	r0, [r3]
  4a8e04:	e1500004 	cmp	r0, r4
  4a8e08:	0a00004a 	beq	4a8f38 <_ZN3NPC11applyDamageEiiP11LevelObjecti+0x1c0>
  4a8e0c:	e3540000 	cmp	r4, #0	; 0x0
  4a8e10:	0a00003c 	beq	4a8f08 <_ZN3NPC11applyDamageEiiP11LevelObjecti+0x190>
  4a8e14:	e1a01004 	mov	r1, r4
  4a8e18:	e5963000 	ldr	r3, [r6]
  4a8e1c:	e1a00006 	mov	r0, r6
  4a8e20:	e1a0e00f 	mov	lr, pc
  4a8e24:	e593f174 	ldr	pc, [r3, #372]
  4a8e28:	ea000030 	b	4a8ef0 <_ZN3NPC11applyDamageEiiP11LevelObjecti+0x178>
  4a8e2c:	e1a00004 	mov	r0, r4
  4a8e30:	eb0307ad 	bl	56acec <_ZNK9Character8isPlayerEv>
  4a8e34:	e3500000 	cmp	r0, #0	; 0x0
  4a8e38:	1affffe5 	bne	4a8dd4 <_ZN3NPC11applyDamageEiiP11LevelObjecti+0x5c>
  4a8e3c:	ebfb9da4 	bl	3904d4 <_ZN15FactionsManager11getInstanceEv>
  4a8e40:	e59618d0 	ldr	r1, [r6, #2256]
  4a8e44:	e59428d0 	ldr	r2, [r4, #2256]
  4a8e48:	ebff84b4 	bl	48a120 <_ZN15FactionsManager10isFriendlyEii>
  4a8e4c:	e3500000 	cmp	r0, #0	; 0x0
  4a8e50:	0affffdf 	beq	4a8dd4 <_ZN3NPC11applyDamageEiiP11LevelObjecti+0x5c>
  4a8e54:	e3a07000 	mov	r7, #0	; 0x0
  4a8e58:	e1a00007 	mov	r0, r7
  4a8e5c:	e28dd008 	add	sp, sp, #8	; 0x8
  4a8e60:	e8bd8df0 	pop	{r4, r5, r6, r7, r8, sl, fp, pc}
  4a8e64:	e795300a 	ldr	r3, [r5, sl]
  4a8e68:	e1a01006 	mov	r1, r6
  4a8e6c:	e5962678 	ldr	r2, [r6, #1656]
  4a8e70:	e5930000 	ldr	r0, [r3]
  4a8e74:	eb00218d 	bl	4b14b0 <_ZN6Player14onObjectKilledEP11LevelObjecti>
  4a8e78:	e59616fc 	ldr	r1, [r6, #1788]
  4a8e7c:	e3510000 	cmp	r1, #0	; 0x0
  4a8e80:	ba000002 	blt	4a8e90 <_ZN3NPC11applyDamageEiiP11LevelObjecti+0x118>
  4a8e84:	e59f30dc 	ldr	r3, [pc, #220]	; 4a8f68 <_ZN3NPC11applyDamageEiiP11LevelObjecti+0x1f0>
  4a8e88:	e7950003 	ldr	r0, [r5, r3]
  4a8e8c:	ebfedea2 	bl	46091c <_ZN18AchievementManager22recordKilledWithWeaponEi>
  4a8e90:	ebfee001 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  4a8e94:	ebfee2f5 	bl	461a70 <_ZNK12StoryManager11isInMissionEv>
  4a8e98:	e3500000 	cmp	r0, #0	; 0x0
  4a8e9c:	0a00000c 	beq	4a8ed4 <_ZN3NPC11applyDamageEiiP11LevelObjecti+0x15c>
  4a8ea0:	ebfedffd 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  4a8ea4:	e5903004 	ldr	r3, [r0, #4]
  4a8ea8:	e59320b8 	ldr	r2, [r3, #184]
  4a8eac:	e2822001 	add	r2, r2, #1	; 0x1
  4a8eb0:	e58320b8 	str	r2, [r3, #184]
  4a8eb4:	ebfedff8 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  4a8eb8:	e5963678 	ldr	r3, [r6, #1656]
  4a8ebc:	ee073a90 	fmsr	s15, r3
  4a8ec0:	eef87ae7 	fsitos	s15, s15
  4a8ec4:	e5903004 	ldr	r3, [r0, #4]
  4a8ec8:	ed937a30 	flds	s14, [r3, #192]
  4a8ecc:	ee777a27 	fadds	s15, s14, s15
  4a8ed0:	edc37a30 	fsts	s15, [r3, #192]
  4a8ed4:	e5963000 	ldr	r3, [r6]
  4a8ed8:	e1a00006 	mov	r0, r6
  4a8edc:	e1a01004 	mov	r1, r4
  4a8ee0:	e1a0e00f 	mov	lr, pc
  4a8ee4:	e593f174 	ldr	pc, [r3, #372]
  4a8ee8:	e3540000 	cmp	r4, #0	; 0x0
  4a8eec:	0affffd9 	beq	4a8e58 <_ZN3NPC11applyDamageEiiP11LevelObjecti+0xe0>
  4a8ef0:	e1a00006 	mov	r0, r6
  4a8ef4:	e5963000 	ldr	r3, [r6]
  4a8ef8:	e3a0100b 	mov	r1, #11	; 0xb
  4a8efc:	e1a0e00f 	mov	lr, pc
  4a8f00:	e593f0d8 	ldr	pc, [r3, #216]
  4a8f04:	eaffffd3 	b	4a8e58 <_ZN3NPC11applyDamageEiiP11LevelObjecti+0xe0>
  4a8f08:	e59636f8 	ldr	r3, [r6, #1784]
  4a8f0c:	e1500003 	cmp	r0, r3
  4a8f10:	0a000005 	beq	4a8f2c <_ZN3NPC11applyDamageEiiP11LevelObjecti+0x1b4>
  4a8f14:	e1a00006 	mov	r0, r6
  4a8f18:	e5963000 	ldr	r3, [r6]
  4a8f1c:	e3a01000 	mov	r1, #0	; 0x0
  4a8f20:	e1a0e00f 	mov	lr, pc
  4a8f24:	e593f174 	ldr	pc, [r3, #372]
  4a8f28:	eaffffca 	b	4a8e58 <_ZN3NPC11applyDamageEiiP11LevelObjecti+0xe0>
  4a8f2c:	e358000c 	cmp	r8, #12	; 0xc
  4a8f30:	1358000e 	cmpne	r8, #14	; 0xe
  4a8f34:	1afffff6 	bne	4a8f14 <_ZN3NPC11applyDamageEiiP11LevelObjecti+0x19c>
  4a8f38:	e1a01006 	mov	r1, r6
  4a8f3c:	eb003cbf 	bl	4b8240 <_ZN6Player23notifyFollowersToAttackEP11LevelObject>
  4a8f40:	e596389c 	ldr	r3, [r6, #2204]
  4a8f44:	e3530000 	cmp	r3, #0	; 0x0
  4a8f48:	daffffc5 	ble	4a8e64 <_ZN3NPC11applyDamageEiiP11LevelObjecti+0xec>
  4a8f4c:	e795300a 	ldr	r3, [r5, sl]
  4a8f50:	e1a01006 	mov	r1, r6
  4a8f54:	e5930000 	ldr	r0, [r3]
  4a8f58:	eb0021c7 	bl	4b167c <_ZN6Player16onObjectAttackedEP11LevelObject>
  4a8f5c:	eaffffdc 	b	4a8ed4 <_ZN3NPC11applyDamageEiiP11LevelObjecti+0x15c>
  4a8f60:	009dc70c 	.word	0x009dc70c
  4a8f64:	00003748 	.word	0x00003748
  4a8f68:	00001670 	.word	0x00001670
