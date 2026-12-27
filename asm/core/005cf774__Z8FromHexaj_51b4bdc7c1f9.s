/* _Z8FromHexaj
 * FromHexa(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26174
 * Address: 0x005cf774  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FromHexa
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26174
 * Status: analysis listing
 */

005cf774 <_Z8FromHexaj>:
  5cf774:	e1a02820 	lsr	r2, r0, #16
  5cf778:	e3a03000 	mov	r3, #0	; 0x0
  5cf77c:	e1a01420 	lsr	r1, r0, #8
  5cf780:	e7c73012 	bfi	r3, r2, #0, #8
  5cf784:	e7cf3411 	bfi	r3, r1, #8, #8
  5cf788:	e1a02c20 	lsr	r2, r0, #24
  5cf78c:	e7d73810 	bfi	r3, r0, #16, #8
  5cf790:	e7df3c12 	bfi	r3, r2, #24, #8
  5cf794:	e1a00003 	mov	r0, r3
  5cf798:	e12fff1e 	bx	lr
