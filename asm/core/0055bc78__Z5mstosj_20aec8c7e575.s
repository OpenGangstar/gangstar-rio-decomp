/* _Z5mstosj
 * mstos(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18387
 * Address: 0x0055bc78  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:mstos
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18387
 * Status: analysis listing
 */

0055bc78 <_Z5mstosj>:
  55bc78:	e3043dd3 	movw	r3, #19923	; 0x4dd3
  55bc7c:	e3413062 	movt	r3, #4194	; 0x1062
  55bc80:	e0832093 	umull	r2, r3, r3, r0
  55bc84:	e3a02ffa 	mov	r2, #1000	; 0x3e8
  55bc88:	e1a03323 	lsr	r3, r3, #6
  55bc8c:	e0020392 	mul	r2, r2, r3
  55bc90:	e1500002 	cmp	r0, r2
  55bc94:	82833001 	addhi	r3, r3, #1	; 0x1
  55bc98:	e1a00003 	mov	r0, r3
  55bc9c:	e12fff1e 	bx	lr
