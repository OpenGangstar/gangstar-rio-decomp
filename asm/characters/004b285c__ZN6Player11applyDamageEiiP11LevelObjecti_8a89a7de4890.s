/* _ZN6Player11applyDamageEiiP11LevelObjecti
 * Player::applyDamage(int, int, LevelObject*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31773
 * Address: 0x004b285c  Size: 0x1ec
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 31773
 * Status: analysis listing
 */

004b285c <_ZN6Player11applyDamageEiiP11LevelObjecti>:
  4b285c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4b2860:	e59f41c0 	ldr	r4, [pc, #448]	; 4b2a28 <_ZN6Player11applyDamageEiiP11LevelObjecti+0x1cc>
  4b2864:	e24dd004 	sub	sp, sp, #4	; 0x4
  4b2868:	e2536000 	subs	r6, r3, #0	; 0x0
  4b286c:	e08f4004 	add	r4, pc, r4
  4b2870:	e1a05000 	mov	r5, r0
  4b2874:	e1a08001 	mov	r8, r1
  4b2878:	e1a07002 	mov	r7, r2
  4b287c:	e59d9028 	ldr	r9, [sp, #40]
  4b2880:	0a000007 	beq	4b28a4 <_ZN6Player11applyDamageEiiP11LevelObjecti+0x48>
  4b2884:	e596304c 	ldr	r3, [r6, #76]
  4b2888:	e3a01000 	mov	r1, #0	; 0x0
  4b288c:	e3a00002 	mov	r0, #2	; 0x2
  4b2890:	e1c3a1d8 	ldrd	sl, [r3, #24]
  4b2894:	e00a2000 	and	r2, sl, r0
  4b2898:	e00b3001 	and	r3, fp, r1
  4b289c:	e1921003 	orrs	r1, r2, r3
  4b28a0:	1a000025 	bne	4b293c <_ZN6Player11applyDamageEiiP11LevelObjecti+0xe0>
  4b28a4:	e1a00005 	mov	r0, r5
  4b28a8:	eb02e115 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  4b28ac:	e3500000 	cmp	r0, #0	; 0x0
  4b28b0:	0a000011 	beq	4b28fc <_ZN6Player11applyDamageEiiP11LevelObjecti+0xa0>
  4b28b4:	e59f3170 	ldr	r3, [pc, #368]	; 4b2a2c <_ZN6Player11applyDamageEiiP11LevelObjecti+0x1d0>
  4b28b8:	e7943003 	ldr	r3, [r4, r3]
  4b28bc:	e5d32000 	ldrb	r2, [r3]
  4b28c0:	e3520000 	cmp	r2, #0	; 0x0
  4b28c4:	1a00002c 	bne	4b297c <_ZN6Player11applyDamageEiiP11LevelObjecti+0x120>
  4b28c8:	ebfb608a 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b28cc:	ebfdc66c 	bl	424284 <_ZNK11CHudManager13isInSniperHudEv>
  4b28d0:	e3500000 	cmp	r0, #0	; 0x0
  4b28d4:	0a000025 	beq	4b2970 <_ZN6Player11applyDamageEiiP11LevelObjecti+0x114>
  4b28d8:	e3570000 	cmp	r7, #0	; 0x0
  4b28dc:	1a000042 	bne	4b29ec <_ZN6Player11applyDamageEiiP11LevelObjecti+0x190>
  4b28e0:	e59f3148 	ldr	r3, [pc, #328]	; 4b2a30 <_ZN6Player11applyDamageEiiP11LevelObjecti+0x1d4>
  4b28e4:	eddf7a4e 	flds	s15, [pc, #312]
  4b28e8:	e7943003 	ldr	r3, [r4, r3]
  4b28ec:	edc37a00 	fsts	s15, [r3]
  4b28f0:	e59f313c 	ldr	r3, [pc, #316]	; 4b2a34 <_ZN6Player11applyDamageEiiP11LevelObjecti+0x1d8>
  4b28f4:	e7940003 	ldr	r0, [r4, r3]
  4b28f8:	ebfeb040 	bl	45ea00 <_ZN18AchievementManager15recordBulletHitEv>
  4b28fc:	e5953000 	ldr	r3, [r5]
  4b2900:	e1a01006 	mov	r1, r6
  4b2904:	e1a00005 	mov	r0, r5
  4b2908:	e1a0e00f 	mov	lr, pc
  4b290c:	e593f174 	ldr	pc, [r3, #372]
  4b2910:	ebfb6078 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b2914:	e3a01000 	mov	r1, #0	; 0x0
  4b2918:	ebfdc79f 	bl	42479c <_ZN11CHudManager13pokeHealthBarEb>
  4b291c:	e1a00005 	mov	r0, r5
  4b2920:	e1a01008 	mov	r1, r8
  4b2924:	e1a02007 	mov	r2, r7
  4b2928:	e1a03006 	mov	r3, r6
  4b292c:	e58d9028 	str	r9, [sp, #40]
  4b2930:	e28dd004 	add	sp, sp, #4	; 0x4
  4b2934:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4b2938:	ea03245a 	b	57baa8 <_ZN9Character11applyDamageEiiP11LevelObjecti>
  4b293c:	e1a00006 	mov	r0, r6
  4b2940:	eb02e0e9 	bl	56acec <_ZNK9Character8isPlayerEv>
  4b2944:	e250a000 	subs	sl, r0, #0	; 0x0
  4b2948:	1affffd5 	bne	4b28a4 <_ZN6Player11applyDamageEiiP11LevelObjecti+0x48>
  4b294c:	ebfb76e0 	bl	3904d4 <_ZN15FactionsManager11getInstanceEv>
  4b2950:	e59518d0 	ldr	r1, [r5, #2256]
  4b2954:	e59628d0 	ldr	r2, [r6, #2256]
  4b2958:	ebff5df0 	bl	48a120 <_ZN15FactionsManager10isFriendlyEii>
  4b295c:	e3500000 	cmp	r0, #0	; 0x0
  4b2960:	0affffcf 	beq	4b28a4 <_ZN6Player11applyDamageEiiP11LevelObjecti+0x48>
  4b2964:	e1a0000a 	mov	r0, sl
  4b2968:	e28dd004 	add	sp, sp, #4	; 0x4
  4b296c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4b2970:	e3570000 	cmp	r7, #0	; 0x0
  4b2974:	1affffe0 	bne	4b28fc <_ZN6Player11applyDamageEiiP11LevelObjecti+0xa0>
  4b2978:	eaffffdc 	b	4b28f0 <_ZN6Player11applyDamageEiiP11LevelObjecti+0x94>
  4b297c:	e59f20b4 	ldr	r2, [pc, #180]	; 4b2a38 <_ZN6Player11applyDamageEiiP11LevelObjecti+0x1dc>
  4b2980:	e3a0c000 	mov	ip, #0	; 0x0
  4b2984:	e3a0b001 	mov	fp, #1	; 0x1
  4b2988:	e5c3c000 	strb	ip, [r3]
  4b298c:	e794a002 	ldr	sl, [r4, r2]
  4b2990:	e59f20a4 	ldr	r2, [pc, #164]	; 4b2a3c <_ZN6Player11applyDamageEiiP11LevelObjecti+0x1e0>
  4b2994:	e59a0000 	ldr	r0, [sl]
  4b2998:	e7941002 	ldr	r1, [r4, r2]
  4b299c:	e59f209c 	ldr	r2, [pc, #156]	; 4b2a40 <_ZN6Player11applyDamageEiiP11LevelObjecti+0x1e4>
  4b29a0:	e5c1b000 	strb	fp, [r1]
  4b29a4:	e7942002 	ldr	r2, [r4, r2]
  4b29a8:	e5c2b000 	strb	fp, [r2]
  4b29ac:	eb00191d 	bl	4b8e28 <_ZN6Player15grenadeReleasedEv>
  4b29b0:	ebfb6050 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b29b4:	e1a0100b 	mov	r1, fp
  4b29b8:	ebfdc6dc 	bl	424530 <_ZN11CHudManager18toggleAttackButtonEb>
  4b29bc:	e59ab000 	ldr	fp, [sl]
  4b29c0:	e5953000 	ldr	r3, [r5]
  4b29c4:	e1a00005 	mov	r0, r5
  4b29c8:	e59b2000 	ldr	r2, [fp]
  4b29cc:	e592a120 	ldr	sl, [r2, #288]
  4b29d0:	e1a0e00f 	mov	lr, pc
  4b29d4:	e593f164 	ldr	pc, [r3, #356]
  4b29d8:	ebfe5ccf 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  4b29dc:	e1a01000 	mov	r1, r0
  4b29e0:	e1a0000b 	mov	r0, fp
  4b29e4:	e12fff3a 	blx	sl
  4b29e8:	eaffffb6 	b	4b28c8 <_ZN6Player11applyDamageEiiP11LevelObjecti+0x6c>
  4b29ec:	e59f2050 	ldr	r2, [pc, #80]	; 4b2a44 <_ZN6Player11applyDamageEiiP11LevelObjecti+0x1e8>
  4b29f0:	e3073af4 	movw	r3, #31476	; 0x7af4
  4b29f4:	e3403001 	movt	r3, #1	; 0x1
  4b29f8:	e7942002 	ldr	r2, [r4, r2]
  4b29fc:	e5922000 	ldr	r2, [r2]
  4b2a00:	e7924003 	ldr	r4, [r2, r3]
  4b2a04:	ebfb7885 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  4b2a08:	eb028fbf 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  4b2a0c:	e3a02000 	mov	r2, #0	; 0x0
  4b2a10:	e2201001 	eor	r1, r0, #1	; 0x1
  4b2a14:	e1a00004 	mov	r0, r4
  4b2a18:	e6ef1071 	uxtb	r1, r1
  4b2a1c:	ebfe2e30 	bl	43e2e4 <_ZN15CControlManager11exitSnipingEbb>
  4b2a20:	eaffffb5 	b	4b28fc <_ZN6Player11applyDamageEiiP11LevelObjecti+0xa0>
  4b2a24:	43fa0000 	.word	0x43fa0000
  4b2a28:	009d2c38 	.word	0x009d2c38
  4b2a2c:	00003768 	.word	0x00003768
  4b2a30:	00003b3c 	.word	0x00003b3c
  4b2a34:	00001670 	.word	0x00001670
  4b2a38:	00003748 	.word	0x00003748
  4b2a3c:	000029d4 	.word	0x000029d4
  4b2a40:	00002344 	.word	0x00002344
  4b2a44:	000047e0 	.word	0x000047e0
