/* _ZN11CHudManager26toggleNitroIndicatorButtonEb
 * CHudManager::toggleNitroIndicatorButton(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9996
 * Address: 0x004251c0  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 9996
 * Status: analysis listing
 */

004251c0 <_ZN11CHudManager26toggleNitroIndicatorButtonEb>:
  4251c0:	e3510000 	cmp	r1, #0	; 0x0
  4251c4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4251c8:	e1a04000 	mov	r4, r0
  4251cc:	1a00000c 	bne	425204 <_ZN11CHudManager26toggleNitroIndicatorButtonEb+0x44>
  4251d0:	e5903094 	ldr	r3, [r0, #148]
  4251d4:	e3e05c02 	mvn	r5, #512	; 0x200
  4251d8:	e1a00003 	mov	r0, r3
  4251dc:	e5933000 	ldr	r3, [r3]
  4251e0:	e1a0e00f 	mov	lr, pc
  4251e4:	e593f010 	ldr	pc, [r3, #16]
  4251e8:	e5943004 	ldr	r3, [r4, #4]
  4251ec:	e3e04000 	mvn	r4, #0	; 0x0
  4251f0:	e1c360d8 	ldrd	r6, [r3, #8]
  4251f4:	e0060004 	and	r0, r6, r4
  4251f8:	e0071005 	and	r1, r7, r5
  4251fc:	e1c300f8 	strd	r0, [r3, #8]
  425200:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  425204:	ebfff70e 	bl	422e44 <_ZNK11CHudManager9isVisibleEv>
  425208:	e5943004 	ldr	r3, [r4, #4]
  42520c:	e3a05c02 	mov	r5, #512	; 0x200
  425210:	e3a04000 	mov	r4, #0	; 0x0
  425214:	e1c360d8 	ldrd	r6, [r3, #8]
  425218:	e1860004 	orr	r0, r6, r4
  42521c:	e1871005 	orr	r1, r7, r5
  425220:	e1c300f8 	strd	r0, [r3, #8]
  425224:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
