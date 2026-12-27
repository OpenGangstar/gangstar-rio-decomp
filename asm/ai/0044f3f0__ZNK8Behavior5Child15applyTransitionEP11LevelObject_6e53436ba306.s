/* _ZNK8Behavior5Child15applyTransitionEP11LevelObject
 * Behavior::Child::applyTransition(LevelObject*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5654
 * Address: 0x0044f3f0  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:Behavior; source candidate from embedded path
 * Source file candidate: Behavior.cpp
 * Section: .text
 * Alias symbol indices: 5654
 * Status: analysis listing
 */

0044f3f0 <_ZNK8Behavior5Child15applyTransitionEP11LevelObject>:
  44f3f0:	e5903010 	ldr	r3, [r0, #16]
  44f3f4:	e3530000 	cmp	r3, #0	; 0x0
  44f3f8:	012fff1e 	bxeq	lr
  44f3fc:	e5831018 	str	r1, [r3, #24]
  44f400:	e5900010 	ldr	r0, [r0, #16]
  44f404:	ea00cf78 	b	4831ec <_ZN6Script8updateAIEv>
