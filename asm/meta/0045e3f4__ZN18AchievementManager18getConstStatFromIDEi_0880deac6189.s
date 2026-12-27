/* _ZN18AchievementManager18getConstStatFromIDEi
 * AchievementManager::getConstStatFromID(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30090
 * Address: 0x0045e3f4  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30090
 * Status: analysis listing
 */

0045e3f4 <_ZN18AchievementManager18getConstStatFromIDEi>:
  45e3f4:	e59f3010 	ldr	r3, [pc, #16]	; 45e40c <_ZN18AchievementManager18getConstStatFromIDEi+0x18>
  45e3f8:	e0811181 	add	r1, r1, r1, lsl #3
  45e3fc:	e79f3003 	ldr	r3, [pc, r3]
  45e400:	e5933000 	ldr	r3, [r3]
  45e404:	e0830101 	add	r0, r3, r1, lsl #2
  45e408:	e12fff1e 	bx	lr
  45e40c:	00a295ac 	.word	0x00a295ac
