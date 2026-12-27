/* _ZN13StringManager7isAsianEi
 * StringManager::isAsian(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31976
 * Address: 0x00522470  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31976
 * Status: analysis listing
 */

00522470 <_ZN13StringManager7isAsianEi>:
  522470:	e2400005 	sub	r0, r0, #5	; 0x5
  522474:	e3500002 	cmp	r0, #2	; 0x2
  522478:	83a00000 	movhi	r0, #0	; 0x0
  52247c:	93a00001 	movls	r0, #1	; 0x1
  522480:	e12fff1e 	bx	lr
