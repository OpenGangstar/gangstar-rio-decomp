/* _ZN10FileStream6CreateEPKc
 * FileStream::Create(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30761
 * Address: 0x00535fa0  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30761
 * Status: analysis listing
 */

00535fa0 <_ZN10FileStream6CreateEPKc>:
  535fa0:	e92d4010 	push	{r4, lr}
  535fa4:	e3a02020 	mov	r2, #32	; 0x20
  535fa8:	e1a04000 	mov	r4, r0
  535fac:	ebffff27 	bl	535c50 <_ZN10FileStream4OpenEPKci>
  535fb0:	e3500000 	cmp	r0, #0	; 0x0
  535fb4:	08bd8010 	popeq	{r4, pc}
  535fb8:	e1a00004 	mov	r0, r4
  535fbc:	e5943000 	ldr	r3, [r4]
  535fc0:	e1a0e00f 	mov	lr, pc
  535fc4:	e593f008 	ldr	pc, [r3, #8]
  535fc8:	e3a00001 	mov	r0, #1	; 0x1
  535fcc:	e8bd8010 	pop	{r4, pc}
