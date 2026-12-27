/* _Z13has_GPU_NamesRN7Structs11PerfProfileE
 * has_GPU_Names(Structs::PerfProfile&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7531
 * Address: 0x003b4eb8  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:has_GPU_Names
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7531
 * Status: analysis listing
 */

003b4eb8 <_Z13has_GPU_NamesRN7Structs11PerfProfileE>:
  3b4eb8:	e5902010 	ldr	r2, [r0, #16]
  3b4ebc:	e590300c 	ldr	r3, [r0, #12]
  3b4ec0:	e0630002 	rsb	r0, r3, r2
  3b4ec4:	e1b00140 	asrs	r0, r0, #2
  3b4ec8:	012fff1e 	bxeq	lr
  3b4ecc:	e5933000 	ldr	r3, [r3]
  3b4ed0:	e513000c 	ldr	r0, [r3, #-12]
  3b4ed4:	e2500000 	subs	r0, r0, #0	; 0x0
  3b4ed8:	13a00001 	movne	r0, #1	; 0x1
  3b4edc:	e12fff1e 	bx	lr
