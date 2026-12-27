/* _ZNK18AchievementManager20getAchievementFromIDEi
 * AchievementManager::getAchievementFromID(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10568
 * Address: 0x0045e3b8  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10568
 * Status: analysis listing
 */

0045e3b8 <_ZNK18AchievementManager20getAchievementFromIDEi>:
  45e3b8:	e59f3010 	ldr	r3, [pc, #16]	; 45e3d0 <_ZNK18AchievementManager20getAchievementFromIDEi+0x18>
  45e3bc:	e0811101 	add	r1, r1, r1, lsl #2
  45e3c0:	e79f3003 	ldr	r3, [pc, r3]
  45e3c4:	e5933000 	ldr	r3, [r3]
  45e3c8:	e0830181 	add	r0, r3, r1, lsl #3
  45e3cc:	e12fff1e 	bx	lr
  45e3d0:	00a2acf8 	.word	0x00a2acf8
