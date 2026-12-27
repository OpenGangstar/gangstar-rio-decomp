/* _ZNK13ScriptManager21enableCinematicCombatEb
 * ScriptManager::enableCinematicCombat(bool) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17722
 * Address: 0x0055879c  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 17722
 * Status: analysis listing
 */

0055879c <_ZNK13ScriptManager21enableCinematicCombatEb>:
  55879c:	e59f3048 	ldr	r3, [pc, #72]	; 5587ec <_ZNK13ScriptManager21enableCinematicCombatEb+0x50>
  5587a0:	e92d43d0 	push	{r4, r6, r7, r8, r9, lr}
  5587a4:	e79f0003 	ldr	r0, [pc, r3]
  5587a8:	e1a04001 	mov	r4, r1
  5587ac:	e3a01000 	mov	r1, #0	; 0x0
  5587b0:	eb02154a 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  5587b4:	e3500000 	cmp	r0, #0	; 0x0
  5587b8:	08bd83d0 	popeq	{r4, r6, r7, r8, r9, pc}
  5587bc:	e3a08002 	mov	r8, #2	; 0x2
  5587c0:	e3a09000 	mov	r9, #0	; 0x0
  5587c4:	e590304c 	ldr	r3, [r0, #76]
  5587c8:	e1c361d8 	ldrd	r6, [r3, #24]
  5587cc:	e0062008 	and	r2, r6, r8
  5587d0:	e0073009 	and	r3, r7, r9
  5587d4:	e1921003 	orrs	r1, r2, r3
  5587d8:	15c0466b 	strbne	r4, [r0, #1643]
  5587dc:	e5900014 	ldr	r0, [r0, #20]
  5587e0:	e3500000 	cmp	r0, #0	; 0x0
  5587e4:	1afffff6 	bne	5587c4 <_ZNK13ScriptManager21enableCinematicCombatEb+0x28>
  5587e8:	e8bd83d0 	pop	{r4, r6, r7, r8, r9, pc}
  5587ec:	00930300 	.word	0x00930300
