/* _ZN13StringManager9isChineseEi
 * StringManager::isChinese(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4464
 * Address: 0x005224b4  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4464
 * Status: analysis listing
 */

005224b4 <_ZN13StringManager9isChineseEi>:
  5224b4:	e3500007 	cmp	r0, #7	; 0x7
  5224b8:	13a00000 	movne	r0, #0	; 0x0
  5224bc:	03a00001 	moveq	r0, #1	; 0x1
  5224c0:	e12fff1e 	bx	lr
