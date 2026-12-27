/* _ZNK18AchievementManager24getAchievementRuleFromIDEi
 * AchievementManager::getAchievementRuleFromID(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28196
 * Address: 0x0045e3d4  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28196
 * Status: analysis listing
 */

0045e3d4 <_ZNK18AchievementManager24getAchievementRuleFromIDEi>:
  45e3d4:	e59f3014 	ldr	r3, [pc, #20]	; 45e3f0 <_ZNK18AchievementManager24getAchievementRuleFromIDEi+0x1c>
  45e3d8:	e1a00101 	lsl	r0, r1, #2
  45e3dc:	e0601281 	rsb	r1, r0, r1, lsl #5
  45e3e0:	e79f3003 	ldr	r3, [pc, r3]
  45e3e4:	e5930000 	ldr	r0, [r3]
  45e3e8:	e0800001 	add	r0, r0, r1
  45e3ec:	e12fff1e 	bx	lr
  45e3f0:	00a296e4 	.word	0x00a296e4
