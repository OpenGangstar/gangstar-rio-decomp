/* _ZNK9Character9isCoveredEv
 * Character::isCovered() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21775
 * Address: 0x0056c51c  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 21775
 * Status: analysis listing
 */

0056c51c <_ZNK9Character9isCoveredEv>:
  56c51c:	e59006b8 	ldr	r0, [r0, #1720]
  56c520:	e3500001 	cmp	r0, #1	; 0x1
  56c524:	13a00000 	movne	r0, #0	; 0x0
  56c528:	03a00001 	moveq	r0, #1	; 0x1
  56c52c:	e12fff1e 	bx	lr
