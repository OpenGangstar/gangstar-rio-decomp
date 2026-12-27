/* _ZN18AchievementManager4StatC1Ev
 * AchievementManager::Stat::Stat()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17688
 * Address: 0x0045d918  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17688
 * Status: analysis listing
 */

0045d918 <_ZN18AchievementManager4StatC1Ev>:
  45d918:	e92d4010 	push	{r4, lr}
  45d91c:	e3a03000 	mov	r3, #0	; 0x0
  45d920:	e1a04000 	mov	r4, r0
  45d924:	e5803020 	str	r3, [r0, #32]
  45d928:	e5803014 	str	r3, [r0, #20]
  45d92c:	e5803018 	str	r3, [r0, #24]
  45d930:	e580301c 	str	r3, [r0, #28]
  45d934:	eb00000a 	bl	45d964 <_ZN18AchievementManager4Stat6encodeEv>
  45d938:	e1a00004 	mov	r0, r4
  45d93c:	e8bd8010 	pop	{r4, pc}
