/* _ZN17GameObjectManager15SpawnGameObjectEi
 * GameObjectManager::SpawnGameObject(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9668
 * Address: 0x005dd580  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 9668
 * Status: analysis listing
 */

005dd580 <_ZN17GameObjectManager15SpawnGameObjectEi>:
  5dd580:	e92d4070 	push	{r4, r5, r6, lr}
  5dd584:	e24dd008 	sub	sp, sp, #8	; 0x8
  5dd588:	e1a06000 	mov	r6, r0
  5dd58c:	ebffffca 	bl	5dd4bc <_ZN17GameObjectManager28CreateGameObjectFromMetatypeEi>
  5dd590:	e59f506c 	ldr	r5, [pc, #108]	; 5dd604 <_ZN17GameObjectManager15SpawnGameObjectEi+0x84>
  5dd594:	e08f5005 	add	r5, pc, r5
  5dd598:	e1a04000 	mov	r4, r0
  5dd59c:	ebf7b5c4 	bl	3cacb4 <_ZNK11LevelObject15getFrameActionsEv>
  5dd5a0:	e1a01004 	mov	r1, r4
  5dd5a4:	e1a02000 	mov	r2, r0
  5dd5a8:	e1a00006 	mov	r0, r6
  5dd5ac:	eb0001a9 	bl	5ddc58 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  5dd5b0:	e59f3050 	ldr	r3, [pc, #80]	; 5dd608 <_ZN17GameObjectManager15SpawnGameObjectEi+0x88>
  5dd5b4:	e7953003 	ldr	r3, [r5, r3]
  5dd5b8:	e283200c 	add	r2, r3, #12	; 0xc
  5dd5bc:	e5931008 	ldr	r1, [r3, #8]
  5dd5c0:	e3510000 	cmp	r1, #0	; 0x0
  5dd5c4:	b3a01000 	movlt	r1, #0	; 0x0
  5dd5c8:	b5831008 	strlt	r1, [r3, #8]
  5dd5cc:	e5940030 	ldr	r0, [r4, #48]
  5dd5d0:	e28d1004 	add	r1, sp, #4	; 0x4
  5dd5d4:	e240000c 	sub	r0, r0, #12	; 0xc
  5dd5d8:	e5903008 	ldr	r3, [r0, #8]
  5dd5dc:	e3530000 	cmp	r3, #0	; 0x0
  5dd5e0:	b3a03000 	movlt	r3, #0	; 0x0
  5dd5e4:	b5803008 	strlt	r3, [r0, #8]
  5dd5e8:	b5940030 	ldrlt	r0, [r4, #48]
  5dd5ec:	e5842030 	str	r2, [r4, #48]
  5dd5f0:	b240000c 	sublt	r0, r0, #12	; 0xc
  5dd5f4:	ebf89e99 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5dd5f8:	e1a00004 	mov	r0, r4
  5dd5fc:	e28dd008 	add	sp, sp, #8	; 0x8
  5dd600:	e8bd8070 	pop	{r4, r5, r6, pc}
  5dd604:	008a7f10 	.word	0x008a7f10
  5dd608:	000041b8 	.word	0x000041b8
