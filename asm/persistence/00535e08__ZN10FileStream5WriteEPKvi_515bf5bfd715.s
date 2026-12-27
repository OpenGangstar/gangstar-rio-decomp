/* _ZN10FileStream5WriteEPKvi
 * FileStream::Write(void const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34947
 * Address: 0x00535e08  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34947
 * Status: analysis listing
 */

00535e08 <_ZN10FileStream5WriteEPKvi>:
  535e08:	e5903578 	ldr	r3, [r0, #1400]
  535e0c:	e3530000 	cmp	r3, #0	; 0x0
  535e10:	0a000001 	beq	535e1c <_ZN10FileStream5WriteEPKvi+0x14>
  535e14:	e3a00000 	mov	r0, #0	; 0x0
  535e18:	e12fff1e 	bx	lr
  535e1c:	e2800008 	add	r0, r0, #8	; 0x8
  535e20:	ea0f61a3 	b	90e4b4 <_ZN3glf10FileStream5WriteEPKvj>
