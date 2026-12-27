/* _ZN13StringManager9isRussianEi
 * StringManager::isRussian(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24539
 * Address: 0x00522484  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24539
 * Status: analysis listing
 */

00522484 <_ZN13StringManager9isRussianEi>:
  522484:	e3500009 	cmp	r0, #9	; 0x9
  522488:	13a00000 	movne	r0, #0	; 0x0
  52248c:	03a00001 	moveq	r0, #1	; 0x1
  522490:	e12fff1e 	bx	lr
