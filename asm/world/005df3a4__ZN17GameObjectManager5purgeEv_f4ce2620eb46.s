/* _ZN17GameObjectManager5purgeEv
 * GameObjectManager::purge()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2490
 * Address: 0x005df3a4  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 2490
 * Status: analysis listing
 */

005df3a4 <_ZN17GameObjectManager5purgeEv>:
  5df3a4:	e92d4070 	push	{r4, r5, r6, lr}
  5df3a8:	e3a01004 	mov	r1, #4	; 0x4
  5df3ac:	e1a05000 	mov	r5, r0
  5df3b0:	ebfffa4a 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  5df3b4:	e2506000 	subs	r6, r0, #0	; 0x0
  5df3b8:	1a000003 	bne	5df3cc <_ZN17GameObjectManager5purgeEv+0x28>
  5df3bc:	e8bd8070 	pop	{r4, r5, r6, pc}
  5df3c0:	e3540000 	cmp	r4, #0	; 0x0
  5df3c4:	e1a06004 	mov	r6, r4
  5df3c8:	0a00000c 	beq	5df400 <_ZN17GameObjectManager5purgeEv+0x5c>
  5df3cc:	e5963000 	ldr	r3, [r6]
  5df3d0:	e1a00006 	mov	r0, r6
  5df3d4:	e5964014 	ldr	r4, [r6, #20]
  5df3d8:	e1a0e00f 	mov	lr, pc
  5df3dc:	e593f0f8 	ldr	pc, [r3, #248]
  5df3e0:	e3500000 	cmp	r0, #0	; 0x0
  5df3e4:	0afffff5 	beq	5df3c0 <_ZN17GameObjectManager5purgeEv+0x1c>
  5df3e8:	e1a01006 	mov	r1, r6
  5df3ec:	e1a00005 	mov	r0, r5
  5df3f0:	eb000003 	bl	5df404 <_ZN17GameObjectManager14removeFromGameEP11LevelObject>
  5df3f4:	e3540000 	cmp	r4, #0	; 0x0
  5df3f8:	e1a06004 	mov	r6, r4
  5df3fc:	1afffff2 	bne	5df3cc <_ZN17GameObjectManager5purgeEv+0x28>
  5df400:	e8bd8070 	pop	{r4, r5, r6, pc}
