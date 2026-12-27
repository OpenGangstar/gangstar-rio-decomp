/* _ZN12AIController8Decision3topEv
 * AIController::Decision::top()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25902
 * Address: 0x0044e04c  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:AIController
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25902
 * Status: analysis listing
 */

0044e04c <_ZN12AIController8Decision3topEv>:
  44e04c:	e5903058 	ldr	r3, [r0, #88]
  44e050:	e3530000 	cmp	r3, #0	; 0x0
  44e054:	c2433001 	subgt	r3, r3, #1	; 0x1
  44e058:	d3a00000 	movle	r0, #0	; 0x0
  44e05c:	c0800183 	addgt	r0, r0, r3, lsl #3
  44e060:	e12fff1e 	bx	lr
