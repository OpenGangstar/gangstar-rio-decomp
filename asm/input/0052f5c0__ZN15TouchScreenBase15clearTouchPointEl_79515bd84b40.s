/* _ZN15TouchScreenBase15clearTouchPointEl
 * TouchScreenBase::clearTouchPoint(long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19091
 * Address: 0x0052f5c0  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19091
 * Status: analysis listing
 */

0052f5c0 <_ZN15TouchScreenBase15clearTouchPointEl>:
  52f5c0:	e1a03181 	lsl	r3, r1, #3
  52f5c4:	e3a02000 	mov	r2, #0	; 0x0
  52f5c8:	e0633301 	rsb	r3, r3, r1, lsl #6
  52f5cc:	e0803003 	add	r3, r0, r3
  52f5d0:	e2833030 	add	r3, r3, #48	; 0x30
  52f5d4:	e5c32004 	strb	r2, [r3, #4]
  52f5d8:	e12fff1e 	bx	lr
