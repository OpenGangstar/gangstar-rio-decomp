/* _ZNK12StoryManager15getMaximumLevelEv
 * StoryManager::getMaximumLevel() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7066
 * Address: 0x0046306c  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 7066
 * Status: analysis listing
 */

0046306c <_ZNK12StoryManager15getMaximumLevelEv>:
  46306c:	e5903024 	ldr	r3, [r0, #36]
  463070:	e5900028 	ldr	r0, [r0, #40]
  463074:	e0630000 	rsb	r0, r3, r0
  463078:	e1a00140 	asr	r0, r0, #2
  46307c:	e12fff1e 	bx	lr
