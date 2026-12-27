/* _ZNK4Race14isPlayerWinnerEv
 * Race::isPlayerWinner() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6489
 * Address: 0x0048093c  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Race
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6489
 * Status: analysis listing
 */

0048093c <_ZNK4Race14isPlayerWinnerEv>:
  48093c:	e5900010 	ldr	r0, [r0, #16]
  480940:	e3500001 	cmp	r0, #1	; 0x1
  480944:	13a00000 	movne	r0, #0	; 0x0
  480948:	03a00001 	moveq	r0, #1	; 0x1
  48094c:	e12fff1e 	bx	lr
