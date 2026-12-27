/* _ZN16JetpackingCamera5enterEv
 * JetpackingCamera::enter()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3561
 * Address: 0x005086bc  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:JetpackingCamera; source candidate from embedded path
 * Source file candidate: JetpackingCamera.cpp
 * Section: .text
 * Alias symbol indices: 3561
 * Status: analysis listing
 */

005086bc <_ZN16JetpackingCamera5enterEv>:
  5086bc:	e5903004 	ldr	r3, [r0, #4]
  5086c0:	e3530000 	cmp	r3, #0	; 0x0
  5086c4:	13a02001 	movne	r2, #1	; 0x1
  5086c8:	15c32557 	strbne	r2, [r3, #1367]
  5086cc:	e3a03001 	mov	r3, #1	; 0x1
  5086d0:	e5c03020 	strb	r3, [r0, #32]
  5086d4:	e12fff1e 	bx	lr
