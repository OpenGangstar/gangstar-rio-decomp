/* _ZN18AchievementManager4Stat8setValueEi
 * AchievementManager::Stat::setValue(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23854
 * Address: 0x0045d9ec  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23854
 * Status: analysis listing
 */

0045d9ec <_ZN18AchievementManager4Stat8setValueEi>:
  45d9ec:	e92d4070 	push	{r4, r5, r6, lr}
  45d9f0:	e1a04000 	mov	r4, r0
  45d9f4:	e1a05001 	mov	r5, r1
  45d9f8:	ebffffd0 	bl	45d940 <_ZN18AchievementManager4Stat6decodeEv>
  45d9fc:	e1a00004 	mov	r0, r4
  45da00:	e5845014 	str	r5, [r4, #20]
  45da04:	e8bd4070 	pop	{r4, r5, r6, lr}
  45da08:	eaffffd5 	b	45d964 <_ZN18AchievementManager4Stat6encodeEv>
