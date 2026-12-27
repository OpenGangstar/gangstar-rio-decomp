/* _ZN10FileStreamD0Ev
 * FileStream::~FileStream()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32621
 * Address: 0x00535c34  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32621
 * Status: analysis listing
 */

00535c34 <_ZN10FileStreamD0Ev>:
  535c34:	e92d4010 	push	{r4, lr}
  535c38:	e1a04000 	mov	r4, r0
  535c3c:	ebffffe9 	bl	535be8 <_ZN10FileStreamD1Ev>
  535c40:	e1a00004 	mov	r0, r4
  535c44:	ebf95a86 	bl	38c664 <_ZdlPv>
  535c48:	e1a00004 	mov	r0, r4
  535c4c:	e8bd8010 	pop	{r4, pc}
