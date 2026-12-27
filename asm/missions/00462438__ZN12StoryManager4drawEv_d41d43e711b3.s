/* _ZN12StoryManager4drawEv
 * StoryManager::draw()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 475
 * Address: 0x00462438  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 475
 * Status: analysis listing
 */

00462438 <_ZN12StoryManager4drawEv>:
  462438:	e5900004 	ldr	r0, [r0, #4]
  46243c:	e3500000 	cmp	r0, #0	; 0x0
  462440:	012fff1e 	bxeq	lr
  462444:	ea05aa2d 	b	5ccd00 <_ZN7Mission4drawEv>
