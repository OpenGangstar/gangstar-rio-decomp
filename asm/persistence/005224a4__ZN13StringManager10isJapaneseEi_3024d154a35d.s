/* _ZN13StringManager10isJapaneseEi
 * StringManager::isJapanese(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14893
 * Address: 0x005224a4  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14893
 * Status: analysis listing
 */

005224a4 <_ZN13StringManager10isJapaneseEi>:
  5224a4:	e3500005 	cmp	r0, #5	; 0x5
  5224a8:	13a00000 	movne	r0, #0	; 0x0
  5224ac:	03a00001 	moveq	r0, #1	; 0x1
  5224b0:	e12fff1e 	bx	lr
