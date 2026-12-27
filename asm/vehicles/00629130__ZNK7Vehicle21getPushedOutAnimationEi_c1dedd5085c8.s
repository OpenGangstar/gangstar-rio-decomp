/* _ZNK7Vehicle21getPushedOutAnimationEi
 * Vehicle::getPushedOutAnimation(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21416
 * Address: 0x00629130  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 21416
 * Status: analysis listing
 */

00629130 <_ZNK7Vehicle21getPushedOutAnimationEi>:
  629130:	e3510003 	cmp	r1, #3	; 0x3
  629134:	83e00000 	mvnhi	r0, #0	; 0x0
  629138:	812fff1e 	bxhi	lr
  62913c:	e59f3008 	ldr	r3, [pc, #8]	; 62914c <_ZNK7Vehicle21getPushedOutAnimationEi+0x1c>
  629140:	e08f3003 	add	r3, pc, r3
  629144:	e7930101 	ldr	r0, [r3, r1, lsl #2]
  629148:	e12fff1e 	bx	lr
  62914c:	0072d004 	.word	0x0072d004
