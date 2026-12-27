/* _ZN13ScriptManager19isLevelObjectInGameEP11LevelObject
 * ScriptManager::isLevelObjectInGame(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29997
 * Address: 0x00559554  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 29997
 * Status: analysis listing
 */

00559554 <_ZN13ScriptManager19isLevelObjectInGameEP11LevelObject>:
  559554:	e92d4370 	push	{r4, r5, r6, r8, r9, lr}
  559558:	e590304c 	ldr	r3, [r0, #76]
  55955c:	e3a08002 	mov	r8, #2	; 0x2
  559560:	e3a09000 	mov	r9, #0	; 0x0
  559564:	e1a06000 	mov	r6, r0
  559568:	e1c321d8 	ldrd	r2, [r3, #24]
  55956c:	e0024008 	and	r4, r2, r8
  559570:	e0035009 	and	r5, r3, r9
  559574:	e1941005 	orrs	r1, r4, r5
  559578:	1a000001 	bne	559584 <_ZN13ScriptManager19isLevelObjectInGameEP11LevelObject+0x30>
  55957c:	e7e00ad2 	ubfx	r0, r2, #21, #1
  559580:	e8bd8370 	pop	{r4, r5, r6, r8, r9, pc}
  559584:	ebf9c924 	bl	3cba1c <_ZNK11LevelObject7isActorEv>
  559588:	e3500000 	cmp	r0, #0	; 0x0
  55958c:	1a000003 	bne	5595a0 <_ZN13ScriptManager19isLevelObjectInGameEP11LevelObject+0x4c>
  559590:	e596304c 	ldr	r3, [r6, #76]
  559594:	e1c321d8 	ldrd	r2, [r3, #24]
  559598:	e7e00ad2 	ubfx	r0, r2, #21, #1
  55959c:	e8bd8370 	pop	{r4, r5, r6, r8, r9, pc}
  5595a0:	e1a00006 	mov	r0, r6
  5595a4:	ebf9cb12 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  5595a8:	e3500000 	cmp	r0, #0	; 0x0
  5595ac:	0afffff7 	beq	559590 <_ZN13ScriptManager19isLevelObjectInGameEP11LevelObject+0x3c>
  5595b0:	e1a00006 	mov	r0, r6
  5595b4:	ebf9c923 	bl	3cba48 <_ZNK11LevelObject9isSpawnedEv>
  5595b8:	e3500000 	cmp	r0, #0	; 0x0
  5595bc:	03a00001 	moveq	r0, #1	; 0x1
  5595c0:	1afffff2 	bne	559590 <_ZN13ScriptManager19isLevelObjectInGameEP11LevelObject+0x3c>
  5595c4:	e8bd8370 	pop	{r4, r5, r6, r8, r9, pc}
