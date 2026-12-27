/* _ZN18AchievementManager18recordMissionEndedEv
 * AchievementManager::recordMissionEnded()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 344
 * Address: 0x0046071c  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 344
 * Status: analysis listing
 */

0046071c <_ZN18AchievementManager18recordMissionEndedEv>:
  46071c:	e92d4010 	push	{r4, lr}
  460720:	e3a0103b 	mov	r1, #59	; 0x3b
  460724:	e3a02001 	mov	r2, #1	; 0x1
  460728:	e1a04000 	mov	r4, r0
  46072c:	ebfff916 	bl	45eb8c <_ZN18AchievementManager13incrementStatEii>
  460730:	e1a00004 	mov	r0, r4
  460734:	e8bd4010 	pop	{r4, lr}
  460738:	ea00000c 	b	460770 <_ZN18AchievementManager18updateProgressStatEv>
