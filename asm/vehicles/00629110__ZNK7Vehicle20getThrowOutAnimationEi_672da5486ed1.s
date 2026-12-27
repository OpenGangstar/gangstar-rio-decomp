/* _ZNK7Vehicle20getThrowOutAnimationEi
 * Vehicle::getThrowOutAnimation(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29857
 * Address: 0x00629110  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 29857
 * Status: analysis listing
 */

00629110 <_ZNK7Vehicle20getThrowOutAnimationEi>:
  629110:	e3510003 	cmp	r1, #3	; 0x3
  629114:	83e00000 	mvnhi	r0, #0	; 0x0
  629118:	812fff1e 	bxhi	lr
  62911c:	e59f3008 	ldr	r3, [pc, #8]	; 62912c <_ZNK7Vehicle20getThrowOutAnimationEi+0x1c>
  629120:	e08f3003 	add	r3, pc, r3
  629124:	e7930101 	ldr	r0, [r3, r1, lsl #2]
  629128:	e12fff1e 	bx	lr
  62912c:	0072d014 	.word	0x0072d014
