/* _ZN18AchievementManager12increaseStatEii
 * AchievementManager::increaseStat(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32608
 * Address: 0x004608cc  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32608
 * Status: analysis listing
 */

004608cc <_ZN18AchievementManager12increaseStatEii>:
  4608cc:	e59f3044 	ldr	r3, [pc, #68]	; 460918 <_ZN18AchievementManager12increaseStatEii+0x4c>
  4608d0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4608d4:	e79f7003 	ldr	r7, [pc, r3]
  4608d8:	e0816181 	add	r6, r1, r1, lsl #3
  4608dc:	e1a05000 	mov	r5, r0
  4608e0:	e5970000 	ldr	r0, [r7]
  4608e4:	e1a04001 	mov	r4, r1
  4608e8:	e1a06106 	lsl	r6, r6, #2
  4608ec:	e1a08002 	mov	r8, r2
  4608f0:	e0800006 	add	r0, r0, r6
  4608f4:	ebfff437 	bl	45d9d8 <_ZN18AchievementManager4Stat8getValueEv>
  4608f8:	e5973000 	ldr	r3, [r7]
  4608fc:	e0801008 	add	r1, r0, r8
  460900:	e0830006 	add	r0, r3, r6
  460904:	ebfff438 	bl	45d9ec <_ZN18AchievementManager4Stat8setValueEi>
  460908:	e1a00005 	mov	r0, r5
  46090c:	e1a01004 	mov	r1, r4
  460910:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  460914:	eafff8bf 	b	45ec18 <_ZN18AchievementManager10updateStatEi>
  460918:	00a270d4 	.word	0x00a270d4
