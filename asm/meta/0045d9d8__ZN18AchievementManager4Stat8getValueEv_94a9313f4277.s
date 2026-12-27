/* _ZN18AchievementManager4Stat8getValueEv
 * AchievementManager::Stat::getValue()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15756
 * Address: 0x0045d9d8  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15756
 * Status: analysis listing
 */

0045d9d8 <_ZN18AchievementManager4Stat8getValueEv>:
  45d9d8:	e92d4010 	push	{r4, lr}
  45d9dc:	e1a04000 	mov	r4, r0
  45d9e0:	ebffffd6 	bl	45d940 <_ZN18AchievementManager4Stat6decodeEv>
  45d9e4:	e5940014 	ldr	r0, [r4, #20]
  45d9e8:	e8bd8010 	pop	{r4, pc}
