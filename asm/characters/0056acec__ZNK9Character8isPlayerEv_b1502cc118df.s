/* _ZNK9Character8isPlayerEv
 * Character::isPlayer() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27481
 * Address: 0x0056acec  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 27481
 * Status: analysis listing
 */

0056acec <_ZNK9Character8isPlayerEv>:
  56acec:	e590304c 	ldr	r3, [r0, #76]
  56acf0:	e5930010 	ldr	r0, [r3, #16]
  56acf4:	e350000d 	cmp	r0, #13	; 0xd
  56acf8:	13a00000 	movne	r0, #0	; 0x0
  56acfc:	03a00001 	moveq	r0, #1	; 0x1
  56ad00:	e12fff1e 	bx	lr
