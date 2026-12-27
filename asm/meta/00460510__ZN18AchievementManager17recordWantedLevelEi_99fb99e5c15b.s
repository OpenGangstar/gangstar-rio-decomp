/* _ZN18AchievementManager17recordWantedLevelEi
 * AchievementManager::recordWantedLevel(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22425
 * Address: 0x00460510  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22425
 * Status: analysis listing
 */

00460510 <_ZN18AchievementManager17recordWantedLevelEi>:
  460510:	e59f3024 	ldr	r3, [pc, #36]	; 46053c <_ZN18AchievementManager17recordWantedLevelEi+0x2c>
  460514:	e92d4010 	push	{r4, lr}
  460518:	e79f3003 	ldr	r3, [pc, r3]
  46051c:	e1a04000 	mov	r4, r0
  460520:	e5930000 	ldr	r0, [r3]
  460524:	e2800d1b 	add	r0, r0, #1728	; 0x6c0
  460528:	ebfff52f 	bl	45d9ec <_ZN18AchievementManager4Stat8setValueEi>
  46052c:	e1a00004 	mov	r0, r4
  460530:	e3a01030 	mov	r1, #48	; 0x30
  460534:	e8bd4010 	pop	{r4, lr}
  460538:	eafff9b6 	b	45ec18 <_ZN18AchievementManager10updateStatEi>
  46053c:	00a27490 	.word	0x00a27490
