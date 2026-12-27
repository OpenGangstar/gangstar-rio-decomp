/* _Z16has_Memory_RangeRN7Structs11PerfProfileE
 * has_Memory_Range(Structs::PerfProfile&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25916
 * Address: 0x003b4ee0  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:has_Memory_Range
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25916
 * Status: analysis listing
 */

003b4ee0 <_Z16has_Memory_RangeRN7Structs11PerfProfileE>:
  3b4ee0:	e5903018 	ldr	r3, [r0, #24]
  3b4ee4:	e590001c 	ldr	r0, [r0, #28]
  3b4ee8:	e0630000 	rsb	r0, r3, r0
  3b4eec:	e1a00140 	asr	r0, r0, #2
  3b4ef0:	e3500002 	cmp	r0, #2	; 0x2
  3b4ef4:	13a00000 	movne	r0, #0	; 0x0
  3b4ef8:	03a00001 	moveq	r0, #1	; 0x1
  3b4efc:	e12fff1e 	bx	lr
