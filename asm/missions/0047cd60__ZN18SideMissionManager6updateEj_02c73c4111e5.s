/* _ZN18SideMissionManager6updateEj
 * SideMissionManager::update(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21239
 * Address: 0x0047cd60  Size: 0x1fc
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMissionManager; source candidate from embedded path
 * Source file candidate: SideMissionManager.cpp
 * Section: .text
 * Alias symbol indices: 21239
 * Status: analysis listing
 */

0047cd60 <_ZN18SideMissionManager6updateEj>:
  47cd60:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  47cd64:	e59f41d4 	ldr	r4, [pc, #468]	; 47cf40 <_ZN18SideMissionManager6updateEj+0x1e0>
  47cd68:	e59f51d4 	ldr	r5, [pc, #468]	; 47cf44 <_ZN18SideMissionManager6updateEj+0x1e4>
  47cd6c:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  47cd70:	e08f4004 	add	r4, pc, r4
  47cd74:	e7943005 	ldr	r3, [r4, r5]
  47cd78:	e5933000 	ldr	r3, [r3]
  47cd7c:	e3530006 	cmp	r3, #6	; 0x6
  47cd80:	908ff103 	addls	pc, pc, r3, lsl #2
  47cd84:	ea000010 	b	47cdcc <_ZN18SideMissionManager6updateEj+0x6c>
  47cd88:	ea000005 	b	47cda4 <_ZN18SideMissionManager6updateEj+0x44>
  47cd8c:	ea000011 	b	47cdd8 <_ZN18SideMissionManager6updateEj+0x78>
  47cd90:	ea000018 	b	47cdf8 <_ZN18SideMissionManager6updateEj+0x98>
  47cd94:	ea00001f 	b	47ce18 <_ZN18SideMissionManager6updateEj+0xb8>
  47cd98:	ea000022 	b	47ce28 <_ZN18SideMissionManager6updateEj+0xc8>
  47cd9c:	ea000029 	b	47ce48 <_ZN18SideMissionManager6updateEj+0xe8>
  47cda0:	ea000033 	b	47ce74 <_ZN18SideMissionManager6updateEj+0x114>
  47cda4:	eb00006c 	bl	47cf5c <_ZN18SideMissionManager11initMissionEv>
  47cda8:	e59f3198 	ldr	r3, [pc, #408]	; 47cf48 <_ZN18SideMissionManager6updateEj+0x1e8>
  47cdac:	e7943003 	ldr	r3, [r4, r3]
  47cdb0:	e5933000 	ldr	r3, [r3]
  47cdb4:	e3530000 	cmp	r3, #0	; 0x0
  47cdb8:	0a000003 	beq	47cdcc <_ZN18SideMissionManager6updateEj+0x6c>
  47cdbc:	eb0000b4 	bl	47d094 <_ZN18SideMissionManager19setNextMissionTimerEv>
  47cdc0:	e7943005 	ldr	r3, [r4, r5]
  47cdc4:	e3a02001 	mov	r2, #1	; 0x1
  47cdc8:	e5832000 	str	r2, [r3]
  47cdcc:	eb0000bf 	bl	47d0d0 <_ZN18SideMissionManager4drawEv>
  47cdd0:	e28dd02c 	add	sp, sp, #44	; 0x2c
  47cdd4:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  47cdd8:	e59f316c 	ldr	r3, [pc, #364]	; 47cf4c <_ZN18SideMissionManager6updateEj+0x1ec>
  47cddc:	e7943003 	ldr	r3, [r4, r3]
  47cde0:	e5932000 	ldr	r2, [r3]
  47cde4:	e0600002 	rsb	r0, r0, r2
  47cde8:	e5830000 	str	r0, [r3]
  47cdec:	eb00008e 	bl	47d02c <_ZN18SideMissionManager18isMissionAvailableEv>
  47cdf0:	e3500000 	cmp	r0, #0	; 0x0
  47cdf4:	1a000036 	bne	47ced4 <_ZN18SideMissionManager6updateEj+0x174>
  47cdf8:	e59f6148 	ldr	r6, [pc, #328]	; 47cf48 <_ZN18SideMissionManager6updateEj+0x1e8>
  47cdfc:	eb000056 	bl	47cf5c <_ZN18SideMissionManager11initMissionEv>
  47ce00:	e7943006 	ldr	r3, [r4, r6]
  47ce04:	e5930000 	ldr	r0, [r3]
  47ce08:	e3500000 	cmp	r0, #0	; 0x0
  47ce0c:	0affffee 	beq	47cdcc <_ZN18SideMissionManager6updateEj+0x6c>
  47ce10:	ebfffcfb 	bl	47c204 <_ZN11SideMission4initEv>
  47ce14:	eaffffec 	b	47cdcc <_ZN18SideMissionManager6updateEj+0x6c>
  47ce18:	e7943005 	ldr	r3, [r4, r5]
  47ce1c:	e3a02004 	mov	r2, #4	; 0x4
  47ce20:	e5832000 	str	r2, [r3]
  47ce24:	eaffffe8 	b	47cdcc <_ZN18SideMissionManager6updateEj+0x6c>
  47ce28:	e59f3118 	ldr	r3, [pc, #280]	; 47cf48 <_ZN18SideMissionManager6updateEj+0x1e8>
  47ce2c:	e7943003 	ldr	r3, [r4, r3]
  47ce30:	e5930000 	ldr	r0, [r3]
  47ce34:	ebfffd00 	bl	47c23c <_ZN11SideMission5startEv>
  47ce38:	e7943005 	ldr	r3, [r4, r5]
  47ce3c:	e3a02005 	mov	r2, #5	; 0x5
  47ce40:	e5832000 	str	r2, [r3]
  47ce44:	eaffffe0 	b	47cdcc <_ZN18SideMissionManager6updateEj+0x6c>
  47ce48:	e59f30f8 	ldr	r3, [pc, #248]	; 47cf48 <_ZN18SideMissionManager6updateEj+0x1e8>
  47ce4c:	e1a01000 	mov	r1, r0
  47ce50:	e7943003 	ldr	r3, [r4, r3]
  47ce54:	e5930000 	ldr	r0, [r3]
  47ce58:	ebfffd2c 	bl	47c310 <_ZN11SideMission6updateEi>
  47ce5c:	eb000085 	bl	47d078 <_ZN18SideMissionManager15isInSideMissionEv>
  47ce60:	e3500000 	cmp	r0, #0	; 0x0
  47ce64:	07943005 	ldreq	r3, [r4, r5]
  47ce68:	03a02006 	moveq	r2, #6	; 0x6
  47ce6c:	05832000 	streq	r2, [r3]
  47ce70:	eaffffd5 	b	47cdcc <_ZN18SideMissionManager6updateEj+0x6c>
  47ce74:	e59f30cc 	ldr	r3, [pc, #204]	; 47cf48 <_ZN18SideMissionManager6updateEj+0x1e8>
  47ce78:	e7946003 	ldr	r6, [r4, r3]
  47ce7c:	e5960000 	ldr	r0, [r6]
  47ce80:	ebfffe6f 	bl	47c844 <_ZN11SideMission9getRewardEv>
  47ce84:	e59f30c4 	ldr	r3, [pc, #196]	; 47cf50 <_ZN18SideMissionManager6updateEj+0x1f0>
  47ce88:	e3002bb8 	movw	r2, #3000	; 0xbb8
  47ce8c:	e7943003 	ldr	r3, [r4, r3]
  47ce90:	e1a01000 	mov	r1, r0
  47ce94:	e1a07000 	mov	r7, r0
  47ce98:	e5930000 	ldr	r0, [r3]
  47ce9c:	eb00e079 	bl	4b5088 <_ZN6Player7addCashEii>
  47cea0:	e59f30ac 	ldr	r3, [pc, #172]	; 47cf54 <_ZN18SideMissionManager6updateEj+0x1f4>
  47cea4:	e1a01007 	mov	r1, r7
  47cea8:	e7940003 	ldr	r0, [r4, r3]
  47ceac:	ebff8c5b 	bl	460020 <_ZN18AchievementManager17recordMissionCashEi>
  47ceb0:	e5960000 	ldr	r0, [r6]
  47ceb4:	ebfffe5c 	bl	47c82c <_ZN11SideMission8finishedEv>
  47ceb8:	e3500000 	cmp	r0, #0	; 0x0
  47cebc:	1a000019 	bne	47cf28 <_ZN18SideMissionManager6updateEj+0x1c8>
  47cec0:	eb000073 	bl	47d094 <_ZN18SideMissionManager19setNextMissionTimerEv>
  47cec4:	e7943005 	ldr	r3, [r4, r5]
  47cec8:	e3a02003 	mov	r2, #3	; 0x3
  47cecc:	e5832000 	str	r2, [r3]
  47ced0:	eaffffbd 	b	47cdcc <_ZN18SideMissionManager6updateEj+0x6c>
  47ced4:	ebfc4f95 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  47ced8:	e59f2078 	ldr	r2, [pc, #120]	; 47cf58 <_ZN18SideMissionManager6updateEj+0x1f8>
  47cedc:	e3a03000 	mov	r3, #0	; 0x0
  47cee0:	e59f6060 	ldr	r6, [pc, #96]	; 47cf48 <_ZN18SideMissionManager6updateEj+0x1e8>
  47cee4:	e08f2002 	add	r2, pc, r2
  47cee8:	e1a0700d 	mov	r7, sp
  47ceec:	e1a01000 	mov	r1, r0
  47cef0:	e1a0000d 	mov	r0, sp
  47cef4:	eb0086e8 	bl	49ea9c <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0xffc>
  47cef8:	e1a0000d 	mov	r0, sp
  47cefc:	eb126e3d 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  47cf00:	ebfc36fc 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  47cf04:	e3a01001 	mov	r1, #1	; 0x1
  47cf08:	ebfe9d12 	bl	424358 <_ZN11CHudManager13toggleRadioCBEb>
  47cf0c:	e7943006 	ldr	r3, [r4, r6]
  47cf10:	e5930000 	ldr	r0, [r3]
  47cf14:	ebfffcba 	bl	47c204 <_ZN11SideMission4initEv>
  47cf18:	e7943005 	ldr	r3, [r4, r5]
  47cf1c:	e3a02002 	mov	r2, #2	; 0x2
  47cf20:	e5832000 	str	r2, [r3]
  47cf24:	eaffffb4 	b	47cdfc <_ZN18SideMissionManager6updateEj+0x9c>
  47cf28:	e7942005 	ldr	r2, [r4, r5]
  47cf2c:	e3a03000 	mov	r3, #0	; 0x0
  47cf30:	e1a00003 	mov	r0, r3
  47cf34:	e5823000 	str	r3, [r2]
  47cf38:	ebffff59 	bl	47cca4 <_ZN18SideMissionManager4stopEb>
  47cf3c:	eaffffa2 	b	47cdcc <_ZN18SideMissionManager6updateEj+0x6c>
  47cf40:	00a08734 	.word	0x00a08734
  47cf44:	0000318c 	.word	0x0000318c
  47cf48:	00002638 	.word	0x00002638
  47cf4c:	000017cc 	.word	0x000017cc
  47cf50:	00003748 	.word	0x00003748
  47cf54:	00001670 	.word	0x00001670
  47cf58:	008bb9a8 	.word	0x008bb9a8
