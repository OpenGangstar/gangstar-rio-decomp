/* _ZNK9Character15isCurrentPlayerEv
 * Character::isCurrentPlayer() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10688
 * Address: 0x0056ad04  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 10688
 * Status: analysis listing
 */

0056ad04 <_ZNK9Character15isCurrentPlayerEv>:
  56ad04:	e59f3014 	ldr	r3, [pc, #20]	; 56ad20 <_ZNK9Character15isCurrentPlayerEv+0x1c>
  56ad08:	e79f3003 	ldr	r3, [pc, r3]
  56ad0c:	e5933000 	ldr	r3, [r3]
  56ad10:	e1530000 	cmp	r3, r0
  56ad14:	13a00000 	movne	r0, #0	; 0x0
  56ad18:	03a00001 	moveq	r0, #1	; 0x1
  56ad1c:	e12fff1e 	bx	lr
  56ad20:	0091dee4 	.word	0x0091dee4
