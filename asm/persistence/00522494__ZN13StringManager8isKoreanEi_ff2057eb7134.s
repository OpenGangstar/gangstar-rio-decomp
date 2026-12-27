/* _ZN13StringManager8isKoreanEi
 * StringManager::isKorean(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3089
 * Address: 0x00522494  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3089
 * Status: analysis listing
 */

00522494 <_ZN13StringManager8isKoreanEi>:
  522494:	e3500006 	cmp	r0, #6	; 0x6
  522498:	13a00000 	movne	r0, #0	; 0x0
  52249c:	03a00001 	moveq	r0, #1	; 0x1
  5224a0:	e12fff1e 	bx	lr
