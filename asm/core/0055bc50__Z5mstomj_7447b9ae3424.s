/* _Z5mstomj
 * mstom(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29529
 * Address: 0x0055bc50  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:mstom
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29529
 * Status: analysis listing
 */

0055bc50 <_Z5mstomj>:
  55bc50:	e30b3273 	movw	r3, #45683	; 0xb273
  55bc54:	e34435e7 	movt	r3, #17895	; 0x45e7
  55bc58:	e0832093 	umull	r2, r3, r3, r0
  55bc5c:	e30e2a60 	movw	r2, #60000	; 0xea60
  55bc60:	e1a03723 	lsr	r3, r3, #14
  55bc64:	e0020392 	mul	r2, r2, r3
  55bc68:	e1500002 	cmp	r0, r2
  55bc6c:	82833001 	addhi	r3, r3, #1	; 0x1
  55bc70:	e1a00003 	mov	r0, r3
  55bc74:	e12fff1e 	bx	lr
