/* _ZNK9Character20isMonitoredAnimationEi
 * Character::isMonitoredAnimation(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30312
 * Address: 0x005666f0  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 30312
 * Status: analysis listing
 */

005666f0 <_ZNK9Character20isMonitoredAnimationEi>:
  5666f0:	e5903764 	ldr	r3, [r0, #1892]
  5666f4:	e3730001 	cmn	r3, #1	; 0x1
  5666f8:	03a00000 	moveq	r0, #0	; 0x0
  5666fc:	012fff1e 	bxeq	lr
  566700:	e1530001 	cmp	r3, r1
  566704:	13a00000 	movne	r0, #0	; 0x0
  566708:	03a00001 	moveq	r0, #1	; 0x1
  56670c:	e12fff1e 	bx	lr
