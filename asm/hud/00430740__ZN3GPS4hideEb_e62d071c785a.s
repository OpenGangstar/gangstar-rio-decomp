/* _ZN3GPS4hideEb
 * GPS::hide(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18293
 * Address: 0x00430740  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:GPS; source candidate from embedded path
 * Source file candidate: GPS.cpp
 * Section: .text
 * Alias symbol indices: 18293
 * Status: analysis listing
 */

00430740 <_ZN3GPS4hideEb>:
  430740:	e3510000 	cmp	r1, #0	; 0x0
  430744:	13a03000 	movne	r3, #0	; 0x0
  430748:	15c0303b 	strbne	r3, [r0, #59]
  43074c:	e3a03000 	mov	r3, #0	; 0x0
  430750:	e5c0303a 	strb	r3, [r0, #58]
  430754:	e12fff1e 	bx	lr
