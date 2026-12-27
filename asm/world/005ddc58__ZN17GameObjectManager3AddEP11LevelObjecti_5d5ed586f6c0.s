/* _ZN17GameObjectManager3AddEP11LevelObjecti
 * GameObjectManager::Add(LevelObject*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27485
 * Address: 0x005ddc58  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 27485
 * Status: analysis listing
 */

005ddc58 <_ZN17GameObjectManager3AddEP11LevelObjecti>:
  5ddc58:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5ddc5c:	e1a04002 	mov	r4, r2
  5ddc60:	e1a05001 	mov	r5, r1
  5ddc64:	e3a02000 	mov	r2, #0	; 0x0
  5ddc68:	e1a0c204 	lsl	ip, r4, #4
  5ddc6c:	e080300c 	add	r3, r0, ip
  5ddc70:	e283004c 	add	r0, r3, #76	; 0x4c
  5ddc74:	e593304c 	ldr	r3, [r3, #76]
  5ddc78:	e1a0e00f 	mov	lr, pc
  5ddc7c:	e593f008 	ldr	pc, [r3, #8]
  5ddc80:	e595304c 	ldr	r3, [r5, #76]
  5ddc84:	e3a01000 	mov	r1, #0	; 0x0
  5ddc88:	e3a00002 	mov	r0, #2	; 0x2
  5ddc8c:	e1c361d8 	ldrd	r6, [r3, #24]
  5ddc90:	e0062000 	and	r2, r6, r0
  5ddc94:	e0073001 	and	r3, r7, r1
  5ddc98:	e1921003 	orrs	r1, r2, r3
  5ddc9c:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  5ddca0:	e3540000 	cmp	r4, #0	; 0x0
  5ddca4:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  5ddca8:	ebfb36a1 	bl	4ab734 <_ZN20NPCRoundRobinManager11getInstanceEv>
  5ddcac:	e1a01005 	mov	r1, r5
  5ddcb0:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  5ddcb4:	eafb36b3 	b	4ab788 <_ZN20NPCRoundRobinManager9AddObjectEP9Character>
