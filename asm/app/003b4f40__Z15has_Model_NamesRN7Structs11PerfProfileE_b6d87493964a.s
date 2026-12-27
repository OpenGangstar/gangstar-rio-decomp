/* _Z15has_Model_NamesRN7Structs11PerfProfileE
 * has_Model_Names(Structs::PerfProfile&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11965
 * Address: 0x003b4f40  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:has_Model_Names
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11965
 * Status: analysis listing
 */

003b4f40 <_Z15has_Model_NamesRN7Structs11PerfProfileE>:
  3b4f40:	e5902028 	ldr	r2, [r0, #40]
  3b4f44:	e5903024 	ldr	r3, [r0, #36]
  3b4f48:	e0630002 	rsb	r0, r3, r2
  3b4f4c:	e1b00140 	asrs	r0, r0, #2
  3b4f50:	012fff1e 	bxeq	lr
  3b4f54:	e5933000 	ldr	r3, [r3]
  3b4f58:	e513000c 	ldr	r0, [r3, #-12]
  3b4f5c:	e2500000 	subs	r0, r0, #0	; 0x0
  3b4f60:	13a00001 	movne	r0, #1	; 0x1
  3b4f64:	e12fff1e 	bx	lr
