/* _ZN15FactionsManager10isFriendlyEii
 * FactionsManager::isFriendly(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25145
 * Address: 0x0048a120  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:FactionsManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25145
 * Status: analysis listing
 */

0048a120 <_ZN15FactionsManager10isFriendlyEii>:
  48a120:	e59f301c 	ldr	r3, [pc, #28]	; 48a144 <_ZN15FactionsManager10isFriendlyEii+0x24>
  48a124:	e0611181 	rsb	r1, r1, r1, lsl #3
  48a128:	e0812002 	add	r2, r1, r2
  48a12c:	e79f3003 	ldr	r3, [pc, r3]
  48a130:	e7930102 	ldr	r0, [r3, r2, lsl #2]
  48a134:	e3500000 	cmp	r0, #0	; 0x0
  48a138:	d3a00000 	movle	r0, #0	; 0x0
  48a13c:	c3a00001 	movgt	r0, #1	; 0x1
  48a140:	e12fff1e 	bx	lr
  48a144:	009fc7a0 	.word	0x009fc7a0
