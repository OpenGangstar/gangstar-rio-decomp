/* _ZN18AchievementManager17recordMissionCashEi
 * AchievementManager::recordMissionCash(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9953
 * Address: 0x00460020  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9953
 * Status: analysis listing
 */

00460020 <_ZN18AchievementManager17recordMissionCashEi>:
  460020:	e92d4070 	push	{r4, r5, r6, lr}
  460024:	e1a04001 	mov	r4, r1
  460028:	e1a02004 	mov	r2, r4
  46002c:	e3a01001 	mov	r1, #1	; 0x1
  460030:	e1a05000 	mov	r5, r0
  460034:	ebfffad4 	bl	45eb8c <_ZN18AchievementManager13incrementStatEii>
  460038:	e1a00005 	mov	r0, r5
  46003c:	e1a02004 	mov	r2, r4
  460040:	e3a01002 	mov	r1, #2	; 0x2
  460044:	e8bd4070 	pop	{r4, r5, r6, lr}
  460048:	eafffacf 	b	45eb8c <_ZN18AchievementManager13incrementStatEii>
