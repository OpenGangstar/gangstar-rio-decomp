/* _Z22has_ScreenHeight_RangeRN7Structs11PerfProfileE
 * has_ScreenHeight_Range(Structs::PerfProfile&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8495
 * Address: 0x003b4f20  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:has_ScreenHeight_Range
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8495
 * Status: analysis listing
 */

003b4f20 <_Z22has_ScreenHeight_RangeRN7Structs11PerfProfileE>:
  3b4f20:	e5903034 	ldr	r3, [r0, #52]
  3b4f24:	e5900038 	ldr	r0, [r0, #56]
  3b4f28:	e0630000 	rsb	r0, r3, r0
  3b4f2c:	e1a00140 	asr	r0, r0, #2
  3b4f30:	e3500002 	cmp	r0, #2	; 0x2
  3b4f34:	13a00000 	movne	r0, #0	; 0x0
  3b4f38:	03a00001 	moveq	r0, #1	; 0x1
  3b4f3c:	e12fff1e 	bx	lr
