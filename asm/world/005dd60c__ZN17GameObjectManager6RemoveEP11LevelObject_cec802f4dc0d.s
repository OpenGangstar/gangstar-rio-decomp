/* _ZN17GameObjectManager6RemoveEP11LevelObject
 * GameObjectManager::Remove(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4475
 * Address: 0x005dd60c  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 4475
 * Status: analysis listing
 */

005dd60c <_ZN17GameObjectManager6RemoveEP11LevelObject>:
  5dd60c:	e92d4010 	push	{r4, lr}
  5dd610:	e5910034 	ldr	r0, [r1, #52]
  5dd614:	e1a04001 	mov	r4, r1
  5dd618:	e3500000 	cmp	r0, #0	; 0x0
  5dd61c:	08bd8010 	popeq	{r4, pc}
  5dd620:	ebfb3843 	bl	4ab734 <_ZN20NPCRoundRobinManager11getInstanceEv>
  5dd624:	e1a01004 	mov	r1, r4
  5dd628:	ebfb3860 	bl	4ab7b0 <_ZN20NPCRoundRobinManager6RemoveEP9Character>
  5dd62c:	e5943034 	ldr	r3, [r4, #52]
  5dd630:	e1a01004 	mov	r1, r4
  5dd634:	e1a00003 	mov	r0, r3
  5dd638:	e5933000 	ldr	r3, [r3]
  5dd63c:	e1a0e00f 	mov	lr, pc
  5dd640:	e593f00c 	ldr	pc, [r3, #12]
  5dd644:	e8bd8010 	pop	{r4, pc}
