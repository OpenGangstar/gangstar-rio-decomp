/* _ZNK6Script11peekCommandEi
 * Script::peekCommand(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16764
 * Address: 0x004835dc  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script; source candidate from embedded path
 * Source file candidate: Script.cpp
 * Section: .text
 * Alias symbol indices: 16764
 * Status: analysis listing
 */

004835dc <_ZNK6Script11peekCommandEi>:
  4835dc:	e5902008 	ldr	r2, [r0, #8]
  4835e0:	e5903004 	ldr	r3, [r0, #4]
  4835e4:	e0812002 	add	r2, r1, r2
  4835e8:	e1c22fc2 	bic	r2, r2, r2, asr #31
  4835ec:	e1530002 	cmp	r3, r2
  4835f0:	d3a00000 	movle	r0, #0	; 0x0
  4835f4:	c5903014 	ldrgt	r3, [r0, #20]
  4835f8:	c7930102 	ldrgt	r0, [r3, r2, lsl #2]
  4835fc:	e12fff1e 	bx	lr
