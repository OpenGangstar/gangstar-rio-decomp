/* _Z21has_ScreenWidth_RangeRN7Structs11PerfProfileE
 * has_ScreenWidth_Range(Structs::PerfProfile&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10433
 * Address: 0x003b4f00  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:has_ScreenWidth_Range
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10433
 * Status: analysis listing
 */

003b4f00 <_Z21has_ScreenWidth_RangeRN7Structs11PerfProfileE>:
  3b4f00:	e5903040 	ldr	r3, [r0, #64]
  3b4f04:	e5900044 	ldr	r0, [r0, #68]
  3b4f08:	e0630000 	rsb	r0, r3, r0
  3b4f0c:	e1a00140 	asr	r0, r0, #2
  3b4f10:	e3500002 	cmp	r0, #2	; 0x2
  3b4f14:	13a00000 	movne	r0, #0	; 0x0
  3b4f18:	03a00001 	moveq	r0, #1	; 0x1
  3b4f1c:	e12fff1e 	bx	lr
