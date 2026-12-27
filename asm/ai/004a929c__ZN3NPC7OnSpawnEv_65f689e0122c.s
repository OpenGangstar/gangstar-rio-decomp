/* _ZN3NPC7OnSpawnEv
 * NPC::OnSpawn()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28274
 * Address: 0x004a929c  Size: 0xe0
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28274
 * Status: analysis listing
 */

004a929c <_ZN3NPC7OnSpawnEv>:
  4a929c:	e92d4010 	push	{r4, lr}
  4a92a0:	e1a04000 	mov	r4, r0
  4a92a4:	eb032a42 	bl	573bb4 <_ZN9Character7OnSpawnEv>
  4a92a8:	e3a02001 	mov	r2, #1	; 0x1
  4a92ac:	e5943700 	ldr	r3, [r4, #1792]
  4a92b0:	e5c426e8 	strb	r2, [r4, #1768]
  4a92b4:	e3530000 	cmp	r3, #0	; 0x0
  4a92b8:	e3a03ffa 	mov	r3, #1000	; 0x3e8
  4a92bc:	e58436e4 	str	r3, [r4, #1764]
  4a92c0:	0a000028 	beq	4a9368 <_ZN3NPC7OnSpawnEv+0xcc>
  4a92c4:	ebfb9ed6 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4a92c8:	e5941700 	ldr	r1, [r4, #1792]
  4a92cc:	e3a02001 	mov	r2, #1	; 0x1
  4a92d0:	ebfe8911 	bl	44b71c <_ZN13WeaponManager13usingFullListER11WeaponInfosb>
  4a92d4:	ebfb9ed2 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4a92d8:	e3a02001 	mov	r2, #1	; 0x1
  4a92dc:	e5941700 	ldr	r1, [r4, #1792]
  4a92e0:	ebfe890f 	bl	44b724 <_ZN13WeaponManager13unlimitedAmmoER11WeaponInfosb>
  4a92e4:	e3a01001 	mov	r1, #1	; 0x1
  4a92e8:	e1a00004 	mov	r0, r4
  4a92ec:	e5943000 	ldr	r3, [r4]
  4a92f0:	e1a0e00f 	mov	lr, pc
  4a92f4:	e593f120 	ldr	pc, [r3, #288]
  4a92f8:	e5943000 	ldr	r3, [r4]
  4a92fc:	e1a00004 	mov	r0, r4
  4a9300:	e1a0e00f 	mov	lr, pc
  4a9304:	e593f164 	ldr	pc, [r3, #356]
  4a9308:	e3a02000 	mov	r2, #0	; 0x0
  4a930c:	e3a03001 	mov	r3, #1	; 0x1
  4a9310:	e1a01000 	mov	r1, r0
  4a9314:	e1a00004 	mov	r0, r4
  4a9318:	eb033e22 	bl	578ba8 <_ZN9Character11equipWeaponEP6Weaponbb>
  4a931c:	e1a00004 	mov	r0, r4
  4a9320:	ebfc89bd 	bl	3cba1c <_ZNK11LevelObject7isActorEv>
  4a9324:	e3500000 	cmp	r0, #0	; 0x0
  4a9328:	0a000009 	beq	4a9354 <_ZN3NPC7OnSpawnEv+0xb8>
  4a932c:	e59f3044 	ldr	r3, [pc, #68]	; 4a9378 <_ZN3NPC7OnSpawnEv+0xdc>
  4a9330:	e79f3003 	ldr	r3, [pc, r3]
  4a9334:	e5d33000 	ldrb	r3, [r3]
  4a9338:	e3530000 	cmp	r3, #0	; 0x0
  4a933c:	08bd8010 	popeq	{r4, pc}
  4a9340:	e1a00004 	mov	r0, r4
  4a9344:	e5943000 	ldr	r3, [r4]
  4a9348:	e1a0e00f 	mov	lr, pc
  4a934c:	e593f0fc 	ldr	pc, [r3, #252]
  4a9350:	e8bd8010 	pop	{r4, pc}
  4a9354:	e1a00004 	mov	r0, r4
  4a9358:	e3a01001 	mov	r1, #1	; 0x1
  4a935c:	e3a02000 	mov	r2, #0	; 0x0
  4a9360:	ebfffce2 	bl	4a86f0 <_ZN3NPC14setTransparentEbf>
  4a9364:	eafffff0 	b	4a932c <_ZN3NPC7OnSpawnEv+0x90>
  4a9368:	ebfb9ead 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4a936c:	ebfe8e2b 	bl	44cc20 <_ZN13WeaponManager15grabWeaponInfosEv>
  4a9370:	e5840700 	str	r0, [r4, #1792]
  4a9374:	eaffffd2 	b	4a92c4 <_ZN3NPC7OnSpawnEv+0x28>
  4a9378:	009de1e0 	.word	0x009de1e0
