/* _ZNK12StoryManager15UnlockSafeHouseEPKc
 * StoryManager::UnlockSafeHouse(char const*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4674
 * Address: 0x00463cc8  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 4674
 * Status: analysis listing
 */

00463cc8 <_ZNK12StoryManager15UnlockSafeHouseEPKc>:
  463cc8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  463ccc:	e59f405c 	ldr	r4, [pc, #92]	; 463d30 <_ZNK12StoryManager15UnlockSafeHouseEPKc+0x68>
  463cd0:	e59f505c 	ldr	r5, [pc, #92]	; 463d34 <_ZNK12StoryManager15UnlockSafeHouseEPKc+0x6c>
  463cd4:	e3a02000 	mov	r2, #0	; 0x0
  463cd8:	e08f4004 	add	r4, pc, r4
  463cdc:	e7940005 	ldr	r0, [r4, r5]
  463ce0:	eb05e68f 	bl	5dd724 <_ZNK17GameObjectManager19GetGameObjectByNameEPKcb>
  463ce4:	e2506000 	subs	r6, r0, #0	; 0x0
  463ce8:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  463cec:	ebfda140 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  463cf0:	e2507000 	subs	r7, r0, #0	; 0x0
  463cf4:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  463cf8:	ebfcb343 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  463cfc:	e1a01006 	mov	r1, r6
  463d00:	ebffc6ff 	bl	455904 <_ZN7MenuMgr15AddTrackingSpotEP11LevelObject>
  463d04:	ebfc9b7b 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  463d08:	e59000c8 	ldr	r0, [r0, #200]
  463d0c:	e3500000 	cmp	r0, #0	; 0x0
  463d10:	0a000002 	beq	463d20 <_ZNK12StoryManager15UnlockSafeHouseEPKc+0x58>
  463d14:	e1a02007 	mov	r2, r7
  463d18:	e1a01006 	mov	r1, r6
  463d1c:	ebff4315 	bl	434978 <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb>
  463d20:	e7940005 	ldr	r0, [r4, r5]
  463d24:	e1a01006 	mov	r1, r6
  463d28:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  463d2c:	ea05ec97 	b	5def90 <_ZN17GameObjectManager6enableEP11LevelObject>
  463d30:	00a217cc 	.word	0x00a217cc
  463d34:	00003600 	.word	0x00003600
