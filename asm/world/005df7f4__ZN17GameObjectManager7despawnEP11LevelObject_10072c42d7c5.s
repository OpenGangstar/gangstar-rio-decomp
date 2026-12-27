/* _ZN17GameObjectManager7despawnEP11LevelObject
 * GameObjectManager::despawn(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5517
 * Address: 0x005df7f4  Size: 0x10c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 5517
 * Status: analysis listing
 */

005df7f4 <_ZN17GameObjectManager7despawnEP11LevelObject>:
  5df7f4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5df7f8:	e1a04001 	mov	r4, r1
  5df7fc:	e1a06000 	mov	r6, r0
  5df800:	ebfffd12 	bl	5dec50 <_ZN17GameObjectManager8HasOwnerEP11LevelObject>
  5df804:	e2507000 	subs	r7, r0, #0	; 0x0
  5df808:	15945014 	ldrne	r5, [r4, #20]
  5df80c:	0a000001 	beq	5df818 <_ZN17GameObjectManager7despawnEP11LevelObject+0x24>
  5df810:	e1a00005 	mov	r0, r5
  5df814:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5df818:	e1a00004 	mov	r0, r4
  5df81c:	ebf7b07e 	bl	3cba1c <_ZNK11LevelObject7isActorEv>
  5df820:	e3500000 	cmp	r0, #0	; 0x0
  5df824:	0a000017 	beq	5df888 <_ZN17GameObjectManager7despawnEP11LevelObject+0x94>
  5df828:	e5942008 	ldr	r2, [r4, #8]
  5df82c:	e5945014 	ldr	r5, [r4, #20]
  5df830:	e2122080 	ands	r2, r2, #128	; 0x80
  5df834:	0a00000e 	beq	5df874 <_ZN17GameObjectManager7despawnEP11LevelObject+0x80>
  5df838:	e1a00004 	mov	r0, r4
  5df83c:	ebf7b933 	bl	3cdd10 <_ZN11LevelObject26notifyLevelObjectOfDespawnEv>
  5df840:	e1a00004 	mov	r0, r4
  5df844:	ebfb8b06 	bl	4c2464 <_ZN10SpawnPoint18releaseSpawnObjectEP11LevelObject>
  5df848:	e1a01004 	mov	r1, r4
  5df84c:	e1a02007 	mov	r2, r7
  5df850:	e1a00006 	mov	r0, r6
  5df854:	ebfffdf6 	bl	5df034 <_ZN17GameObjectManager7disableEP11LevelObjectb>
  5df858:	e1a00006 	mov	r0, r6
  5df85c:	e1a01004 	mov	r1, r4
  5df860:	e5963000 	ldr	r3, [r6]
  5df864:	e1a0e00f 	mov	lr, pc
  5df868:	e593f00c 	ldr	pc, [r3, #12]
  5df86c:	e1a00005 	mov	r0, r5
  5df870:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5df874:	e1a00006 	mov	r0, r6
  5df878:	e1a01004 	mov	r1, r4
  5df87c:	ebfffdec 	bl	5df034 <_ZN17GameObjectManager7disableEP11LevelObjectb>
  5df880:	e1a00005 	mov	r0, r5
  5df884:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5df888:	e5943000 	ldr	r3, [r4]
  5df88c:	e1a00004 	mov	r0, r4
  5df890:	e1a0e00f 	mov	lr, pc
  5df894:	e593f044 	ldr	pc, [r3, #68]
  5df898:	e5943008 	ldr	r3, [r4, #8]
  5df89c:	e3130c01 	tst	r3, #256	; 0x100
  5df8a0:	0a00000f 	beq	5df8e4 <_ZN17GameObjectManager7despawnEP11LevelObject+0xf0>
  5df8a4:	e594304c 	ldr	r3, [r4, #76]
  5df8a8:	e5932010 	ldr	r2, [r3, #16]
  5df8ac:	e352000a 	cmp	r2, #10	; 0xa
  5df8b0:	0a000002 	beq	5df8c0 <_ZN17GameObjectManager7despawnEP11LevelObject+0xcc>
  5df8b4:	e5d33020 	ldrb	r3, [r3, #32]
  5df8b8:	e3530000 	cmp	r3, #0	; 0x0
  5df8bc:	0a000008 	beq	5df8e4 <_ZN17GameObjectManager7despawnEP11LevelObject+0xf0>
  5df8c0:	e1a00004 	mov	r0, r4
  5df8c4:	ebfb8ae6 	bl	4c2464 <_ZN10SpawnPoint18releaseSpawnObjectEP11LevelObject>
  5df8c8:	e1a00006 	mov	r0, r6
  5df8cc:	e1a01004 	mov	r1, r4
  5df8d0:	e5963000 	ldr	r3, [r6]
  5df8d4:	e1a0e00f 	mov	lr, pc
  5df8d8:	e593f008 	ldr	pc, [r3, #8]
  5df8dc:	e1a05000 	mov	r5, r0
  5df8e0:	eaffffca 	b	5df810 <_ZN17GameObjectManager7despawnEP11LevelObject+0x1c>
  5df8e4:	e1a00006 	mov	r0, r6
  5df8e8:	e1a01004 	mov	r1, r4
  5df8ec:	e5963000 	ldr	r3, [r6]
  5df8f0:	e1a0e00f 	mov	lr, pc
  5df8f4:	e593f00c 	ldr	pc, [r3, #12]
  5df8f8:	e1a05000 	mov	r5, r0
  5df8fc:	eaffffc3 	b	5df810 <_ZN17GameObjectManager7despawnEP11LevelObject+0x1c>
