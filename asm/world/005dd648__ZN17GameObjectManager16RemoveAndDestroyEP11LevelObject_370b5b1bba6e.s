/* _ZN17GameObjectManager16RemoveAndDestroyEP11LevelObject
 * GameObjectManager::RemoveAndDestroy(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17675
 * Address: 0x005dd648  Size: 0xdc
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 17675
 * Status: analysis listing
 */

005dd648 <_ZN17GameObjectManager16RemoveAndDestroyEP11LevelObject>:
  5dd648:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5dd64c:	e2514000 	subs	r4, r1, #0	; 0x0
  5dd650:	e1a03000 	mov	r3, r0
  5dd654:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5dd658:	01a00004 	moveq	r0, r4
  5dd65c:	0a000012 	beq	5dd6ac <_ZN17GameObjectManager16RemoveAndDestroyEP11LevelObject+0x64>
  5dd660:	e59f20b4 	ldr	r2, [pc, #180]	; 5dd71c <_ZN17GameObjectManager16RemoveAndDestroyEP11LevelObject+0xd4>
  5dd664:	e79f2002 	ldr	r2, [pc, r2]
  5dd668:	e5d22000 	ldrb	r2, [r2]
  5dd66c:	e3520000 	cmp	r2, #0	; 0x0
  5dd670:	1a00001a 	bne	5dd6e0 <_ZN17GameObjectManager16RemoveAndDestroyEP11LevelObject+0x98>
  5dd674:	e594304c 	ldr	r3, [r4, #76]
  5dd678:	e3a01000 	mov	r1, #0	; 0x0
  5dd67c:	e3a00002 	mov	r0, #2	; 0x2
  5dd680:	e1c361d8 	ldrd	r6, [r3, #24]
  5dd684:	e0062000 	and	r2, r6, r0
  5dd688:	e0073001 	and	r3, r7, r1
  5dd68c:	e1921003 	orrs	r1, r2, r3
  5dd690:	1a000007 	bne	5dd6b4 <_ZN17GameObjectManager16RemoveAndDestroyEP11LevelObject+0x6c>
  5dd694:	e5943034 	ldr	r3, [r4, #52]
  5dd698:	e1a00003 	mov	r0, r3
  5dd69c:	e1a01004 	mov	r1, r4
  5dd6a0:	e5933000 	ldr	r3, [r3]
  5dd6a4:	e1a0e00f 	mov	lr, pc
  5dd6a8:	e593f010 	ldr	pc, [r3, #16]
  5dd6ac:	e28dd00c 	add	sp, sp, #12	; 0xc
  5dd6b0:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  5dd6b4:	e5940034 	ldr	r0, [r4, #52]
  5dd6b8:	e3500000 	cmp	r0, #0	; 0x0
  5dd6bc:	01a03000 	moveq	r3, r0
  5dd6c0:	0afffff4 	beq	5dd698 <_ZN17GameObjectManager16RemoveAndDestroyEP11LevelObject+0x50>
  5dd6c4:	ebf7b270 	bl	3ca08c <_ZN14GameObjectList20GetObjectFrameActionEv>
  5dd6c8:	e3500000 	cmp	r0, #0	; 0x0
  5dd6cc:	1afffff0 	bne	5dd694 <_ZN17GameObjectManager16RemoveAndDestroyEP11LevelObject+0x4c>
  5dd6d0:	ebfb3817 	bl	4ab734 <_ZN20NPCRoundRobinManager11getInstanceEv>
  5dd6d4:	e1a01004 	mov	r1, r4
  5dd6d8:	ebfb3834 	bl	4ab7b0 <_ZN20NPCRoundRobinManager6RemoveEP9Character>
  5dd6dc:	eaffffec 	b	5dd694 <_ZN17GameObjectManager16RemoveAndDestroyEP11LevelObject+0x4c>
  5dd6e0:	e5942050 	ldr	r2, [r4, #80]
  5dd6e4:	e5933010 	ldr	r3, [r3, #16]
  5dd6e8:	e5946030 	ldr	r6, [r4, #48]
  5dd6ec:	e1a0c302 	lsl	ip, r2, #6
  5dd6f0:	e04c2182 	sub	r2, ip, r2, lsl #3
  5dd6f4:	e7935002 	ldr	r5, [r3, r2]
  5dd6f8:	eb000531 	bl	5debc4 <_ZNK17GameObjectManager8GetAliasEPK11LevelObject>
  5dd6fc:	e1a03006 	mov	r3, r6
  5dd700:	e3a01000 	mov	r1, #0	; 0x0
  5dd704:	e1a02005 	mov	r2, r5
  5dd708:	e58d0000 	str	r0, [sp]
  5dd70c:	e59f000c 	ldr	r0, [pc, #12]	; 5dd720 <_ZN17GameObjectManager16RemoveAndDestroyEP11LevelObject+0xd8>
  5dd710:	e08f0000 	add	r0, pc, r0
  5dd714:	eb0c9dfb 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5dd718:	eaffffd5 	b	5dd674 <_ZN17GameObjectManager16RemoveAndDestroyEP11LevelObject+0x2c>
  5dd71c:	008ac4b0 	.word	0x008ac4b0
  5dd720:	0077550c 	.word	0x0077550c
