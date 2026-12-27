/* _ZNK7Vehicle17getEnterAnimationEi
 * Vehicle::getEnterAnimation(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6075
 * Address: 0x00629010  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 6075
 * Status: analysis listing
 */

00629010 <_ZNK7Vehicle17getEnterAnimationEi>:
  629010:	e3510003 	cmp	r1, #3	; 0x3
  629014:	83e00000 	mvnhi	r0, #0	; 0x0
  629018:	812fff1e 	bxhi	lr
  62901c:	e59f3008 	ldr	r3, [pc, #8]	; 62902c <_ZNK7Vehicle17getEnterAnimationEi+0x1c>
  629020:	e08f3003 	add	r3, pc, r3
  629024:	e7930101 	ldr	r0, [r3, r1, lsl #2]
  629028:	e12fff1e 	bx	lr
  62902c:	0072d094 	.word	0x0072d094
