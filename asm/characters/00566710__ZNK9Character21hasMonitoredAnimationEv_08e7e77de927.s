/* _ZNK9Character21hasMonitoredAnimationEv
 * Character::hasMonitoredAnimation() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2413
 * Address: 0x00566710  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 2413
 * Status: analysis listing
 */

00566710 <_ZNK9Character21hasMonitoredAnimationEv>:
  566710:	e5903764 	ldr	r3, [r0, #1892]
  566714:	e3730001 	cmn	r3, #1	; 0x1
  566718:	03a00000 	moveq	r0, #0	; 0x0
  56671c:	15d00769 	ldrbne	r0, [r0, #1897]
  566720:	12200001 	eorne	r0, r0, #1	; 0x1
  566724:	e12fff1e 	bx	lr
