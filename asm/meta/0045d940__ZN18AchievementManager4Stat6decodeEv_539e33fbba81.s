/* _ZN18AchievementManager4Stat6decodeEv
 * AchievementManager::Stat::decode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27543
 * Address: 0x0045d940  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27543
 * Status: analysis listing
 */

0045d940 <_ZN18AchievementManager4Stat6decodeEv>:
  45d940:	e92d4010 	push	{r4, lr}
  45d944:	e1a04000 	mov	r4, r0
  45d948:	e5900010 	ldr	r0, [r0, #16]
  45d94c:	e594100c 	ldr	r1, [r4, #12]
  45d950:	ebfc8ef6 	bl	381530 <__aeabi_idiv>
  45d954:	e5943014 	ldr	r3, [r4, #20]
  45d958:	e1530000 	cmp	r3, r0
  45d95c:	15840014 	strne	r0, [r4, #20]
  45d960:	e8bd8010 	pop	{r4, pc}
