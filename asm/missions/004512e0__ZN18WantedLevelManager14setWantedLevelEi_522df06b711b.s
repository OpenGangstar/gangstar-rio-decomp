/* _ZN18WantedLevelManager14setWantedLevelEi
 * WantedLevelManager::setWantedLevel(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16355
 * Address: 0x004512e0  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:WantedLevelManager; source candidate from embedded path
 * Source file candidate: WantedLevelManager.cpp
 * Section: .text
 * Alias symbol indices: 16355
 * Status: analysis listing
 */

004512e0 <_ZN18WantedLevelManager14setWantedLevelEi>:
  4512e0:	e5903004 	ldr	r3, [r0, #4]
  4512e4:	e1530001 	cmp	r3, r1
  4512e8:	a12fff1e 	bxge	lr
  4512ec:	ea000094 	b	451544 <_ZN18WantedLevelManager16forceWantedLevelEi>
