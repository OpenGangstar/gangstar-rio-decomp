/* _ZN18AchievementManager4StatC2Ev
 * AchievementManager::Stat::Stat()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27313
 * Address: 0x0045d8f0  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27313
 * Status: analysis listing
 */

0045d8f0 <_ZN18AchievementManager4StatC2Ev>:
  45d8f0:	e92d4010 	push	{r4, lr}
  45d8f4:	e3a03000 	mov	r3, #0	; 0x0
  45d8f8:	e1a04000 	mov	r4, r0
  45d8fc:	e5803020 	str	r3, [r0, #32]
  45d900:	e5803014 	str	r3, [r0, #20]
  45d904:	e5803018 	str	r3, [r0, #24]
  45d908:	e580301c 	str	r3, [r0, #28]
  45d90c:	eb000014 	bl	45d964 <_ZN18AchievementManager4Stat6encodeEv>
  45d910:	e1a00004 	mov	r0, r4
  45d914:	e8bd8010 	pop	{r4, pc}
