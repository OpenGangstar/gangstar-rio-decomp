/* _ZN18AchievementManager22IsAchievementCompletedEi
 * AchievementManager::IsAchievementCompleted(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14983
 * Address: 0x0045e838  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14983
 * Status: analysis listing
 */

0045e838 <_ZN18AchievementManager22IsAchievementCompletedEi>:
  45e838:	e59f3018 	ldr	r3, [pc, #24]	; 45e858 <_ZN18AchievementManager22IsAchievementCompletedEi+0x20>
  45e83c:	e0811101 	add	r1, r1, r1, lsl #2
  45e840:	e79f3003 	ldr	r3, [pc, r3]
  45e844:	e5933000 	ldr	r3, [r3]
  45e848:	e0831181 	add	r1, r3, r1, lsl #3
  45e84c:	e5910024 	ldr	r0, [r1, #36]
  45e850:	e7e000d0 	ubfx	r0, r0, #1, #1
  45e854:	e12fff1e 	bx	lr
  45e858:	00a2a878 	.word	0x00a2a878
