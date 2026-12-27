/* _ZNK12StoryManager13LockSafeHouseEPKc
 * StoryManager::LockSafeHouse(char const*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29987
 * Address: 0x00463d38  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 29987
 * Status: analysis listing
 */

00463d38 <_ZNK12StoryManager13LockSafeHouseEPKc>:
  463d38:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  463d3c:	e59f4098 	ldr	r4, [pc, #152]	; 463ddc <_ZNK12StoryManager13LockSafeHouseEPKc+0xa4>
  463d40:	e59f5098 	ldr	r5, [pc, #152]	; 463de0 <_ZNK12StoryManager13LockSafeHouseEPKc+0xa8>
  463d44:	e3a02000 	mov	r2, #0	; 0x0
  463d48:	e08f4004 	add	r4, pc, r4
  463d4c:	e7940005 	ldr	r0, [r4, r5]
  463d50:	eb05e673 	bl	5dd724 <_ZNK17GameObjectManager19GetGameObjectByNameEPKcb>
  463d54:	e2507000 	subs	r7, r0, #0	; 0x0
  463d58:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  463d5c:	ebfda124 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  463d60:	e3500000 	cmp	r0, #0	; 0x0
  463d64:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  463d68:	ebfc9b62 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  463d6c:	e59000c8 	ldr	r0, [r0, #200]
  463d70:	e3500000 	cmp	r0, #0	; 0x0
  463d74:	0a000001 	beq	463d80 <_ZNK12StoryManager13LockSafeHouseEPKc+0x48>
  463d78:	e1a01007 	mov	r1, r7
  463d7c:	ebff4439 	bl	434e68 <_ZN7MiniMap24deregisterForMapTrackingEP11LevelObject>
  463d80:	ebfcb321 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  463d84:	e1a08000 	mov	r8, r0
  463d88:	e5b8a0fc 	ldr	sl, [r8, #252]!
  463d8c:	e15a0008 	cmp	sl, r8
  463d90:	0a000006 	beq	463db0 <_ZNK12StoryManager13LockSafeHouseEPKc+0x78>
  463d94:	e59a3008 	ldr	r3, [sl, #8]
  463d98:	e59a6000 	ldr	r6, [sl]
  463d9c:	e1570003 	cmp	r7, r3
  463da0:	0a000007 	beq	463dc4 <_ZNK12StoryManager13LockSafeHouseEPKc+0x8c>
  463da4:	e1580006 	cmp	r8, r6
  463da8:	e1a0a006 	mov	sl, r6
  463dac:	1afffff8 	bne	463d94 <_ZNK12StoryManager13LockSafeHouseEPKc+0x5c>
  463db0:	e7940005 	ldr	r0, [r4, r5]
  463db4:	e1a01007 	mov	r1, r7
  463db8:	e3a02001 	mov	r2, #1	; 0x1
  463dbc:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  463dc0:	ea05ec9b 	b	5df034 <_ZN17GameObjectManager7disableEP11LevelObjectb>
  463dc4:	e1a0000a 	mov	r0, sl
  463dc8:	eb1f5d9a 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  463dcc:	e1a0000a 	mov	r0, sl
  463dd0:	e3a01000 	mov	r1, #0	; 0x0
  463dd4:	ebfca169 	bl	38c380 <_Z10CustomFreePvi>
  463dd8:	eafffff1 	b	463da4 <_ZNK12StoryManager13LockSafeHouseEPKc+0x6c>
  463ddc:	00a2175c 	.word	0x00a2175c
  463de0:	00003600 	.word	0x00003600
