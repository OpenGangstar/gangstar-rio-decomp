/* _ZN17GameObjectManager14removeFromGameEP11LevelObject
 * GameObjectManager::removeFromGame(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7024
 * Address: 0x005df404  Size: 0x11c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 7024
 * Status: analysis listing
 */

005df404 <_ZN17GameObjectManager14removeFromGameEP11LevelObject>:
  5df404:	e92d4070 	push	{r4, r5, r6, lr}
  5df408:	e5d030f0 	ldrb	r3, [r0, #240]
  5df40c:	e24dd010 	sub	sp, sp, #16	; 0x10
  5df410:	e1a05000 	mov	r5, r0
  5df414:	e3530000 	cmp	r3, #0	; 0x0
  5df418:	e1a04001 	mov	r4, r1
  5df41c:	0a000034 	beq	5df4f4 <_ZN17GameObjectManager14removeFromGameEP11LevelObject+0xf0>
  5df420:	e1a00005 	mov	r0, r5
  5df424:	e1a01004 	mov	r1, r4
  5df428:	e5946014 	ldr	r6, [r4, #20]
  5df42c:	ebfffd3e 	bl	5de92c <_ZN17GameObjectManager11RemoveAliasEPK11LevelObject>
  5df430:	eeff7a00 	fconsts	s15, #240
  5df434:	e3e0c000 	mvn	ip, #0	; 0x0
  5df438:	e1a0200c 	mov	r2, ip
  5df43c:	e1a01004 	mov	r1, r4
  5df440:	e1a0300c 	mov	r3, ip
  5df444:	e1a00005 	mov	r0, r5
  5df448:	e58dc000 	str	ip, [sp]
  5df44c:	e58dc004 	str	ip, [sp, #4]
  5df450:	edcd7a02 	fsts	s15, [sp, #8]
  5df454:	ebfffe01 	bl	5dec60 <_ZN17GameObjectManager14SetInteractionEP11LevelObjectiiiif>
  5df458:	e1a00004 	mov	r0, r4
  5df45c:	ebf7b16e 	bl	3cba1c <_ZNK11LevelObject7isActorEv>
  5df460:	e3500000 	cmp	r0, #0	; 0x0
  5df464:	0a00000e 	beq	5df4a4 <_ZN17GameObjectManager14removeFromGameEP11LevelObject+0xa0>
  5df468:	e5943008 	ldr	r3, [r4, #8]
  5df46c:	e3130080 	tst	r3, #128	; 0x80
  5df470:	0a00001a 	beq	5df4e0 <_ZN17GameObjectManager14removeFromGameEP11LevelObject+0xdc>
  5df474:	e1a00004 	mov	r0, r4
  5df478:	ebfb8bf9 	bl	4c2464 <_ZN10SpawnPoint18releaseSpawnObjectEP11LevelObject>
  5df47c:	e1a00004 	mov	r0, r4
  5df480:	e5943000 	ldr	r3, [r4]
  5df484:	e1a0e00f 	mov	lr, pc
  5df488:	e593f014 	ldr	pc, [r3, #20]
  5df48c:	e1a00005 	mov	r0, r5
  5df490:	e1a01004 	mov	r1, r4
  5df494:	e5953000 	ldr	r3, [r5]
  5df498:	e1a0e00f 	mov	lr, pc
  5df49c:	e593f00c 	ldr	pc, [r3, #12]
  5df4a0:	ea00000b 	b	5df4d4 <_ZN17GameObjectManager14removeFromGameEP11LevelObject+0xd0>
  5df4a4:	e5943008 	ldr	r3, [r4, #8]
  5df4a8:	e3130c01 	tst	r3, #256	; 0x100
  5df4ac:	1a000013 	bne	5df500 <_ZN17GameObjectManager14removeFromGameEP11LevelObject+0xfc>
  5df4b0:	e1a00004 	mov	r0, r4
  5df4b4:	e5943000 	ldr	r3, [r4]
  5df4b8:	e1a0e00f 	mov	lr, pc
  5df4bc:	e593f044 	ldr	pc, [r3, #68]
  5df4c0:	e1a00005 	mov	r0, r5
  5df4c4:	e1a01004 	mov	r1, r4
  5df4c8:	e5953000 	ldr	r3, [r5]
  5df4cc:	e1a0e00f 	mov	lr, pc
  5df4d0:	e593f00c 	ldr	pc, [r3, #12]
  5df4d4:	e1a00006 	mov	r0, r6
  5df4d8:	e28dd010 	add	sp, sp, #16	; 0x10
  5df4dc:	e8bd8070 	pop	{r4, r5, r6, pc}
  5df4e0:	e1a00004 	mov	r0, r4
  5df4e4:	e5943000 	ldr	r3, [r4]
  5df4e8:	e1a0e00f 	mov	lr, pc
  5df4ec:	e593f014 	ldr	pc, [r3, #20]
  5df4f0:	eafffff7 	b	5df4d4 <_ZN17GameObjectManager14removeFromGameEP11LevelObject+0xd0>
  5df4f4:	e1a00001 	mov	r0, r1
  5df4f8:	ebf7ba04 	bl	3cdd10 <_ZN11LevelObject26notifyLevelObjectOfDespawnEv>
  5df4fc:	eaffffc7 	b	5df420 <_ZN17GameObjectManager14removeFromGameEP11LevelObject+0x1c>
  5df500:	e1a00004 	mov	r0, r4
  5df504:	ebfb8bd6 	bl	4c2464 <_ZN10SpawnPoint18releaseSpawnObjectEP11LevelObject>
  5df508:	e1a00005 	mov	r0, r5
  5df50c:	e1a01004 	mov	r1, r4
  5df510:	e5953000 	ldr	r3, [r5]
  5df514:	e1a0e00f 	mov	lr, pc
  5df518:	e593f008 	ldr	pc, [r3, #8]
  5df51c:	eaffffec 	b	5df4d4 <_ZN17GameObjectManager14removeFromGameEP11LevelObject+0xd0>
