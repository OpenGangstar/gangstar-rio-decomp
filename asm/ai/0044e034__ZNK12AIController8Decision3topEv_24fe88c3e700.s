/* _ZNK12AIController8Decision3topEv
 * AIController::Decision::top() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6563
 * Address: 0x0044e034  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:AIController
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6563
 * Status: analysis listing
 */

0044e034 <_ZNK12AIController8Decision3topEv>:
  44e034:	e5903058 	ldr	r3, [r0, #88]
  44e038:	e3530000 	cmp	r3, #0	; 0x0
  44e03c:	c2433001 	subgt	r3, r3, #1	; 0x1
  44e040:	d3a00000 	movle	r0, #0	; 0x0
  44e044:	c0800183 	addgt	r0, r0, r3, lsl #3
  44e048:	e12fff1e 	bx	lr
