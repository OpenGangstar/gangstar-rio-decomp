/* _ZN6Player18nextLvlupAnimationEv
 * Player::nextLvlupAnimation()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25969
 * Address: 0x004b7374  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 25969
 * Status: analysis listing
 */

004b7374 <_ZN6Player18nextLvlupAnimationEv>:
  4b7374:	e5903cd4 	ldr	r3, [r0, #3284]
  4b7378:	e2833001 	add	r3, r3, #1	; 0x1
  4b737c:	e5803cd4 	str	r3, [r0, #3284]
  4b7380:	e3530003 	cmp	r3, #3	; 0x3
  4b7384:	03a03000 	moveq	r3, #0	; 0x0
  4b7388:	05803cd4 	streq	r3, [r0, #3284]
  4b738c:	e12fff1e 	bx	lr
