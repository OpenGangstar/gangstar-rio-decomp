/* _ZNK7Vehicle31getCloseDoorFromInsideAnimationEi
 * Vehicle::getCloseDoorFromInsideAnimation(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23129
 * Address: 0x00629090  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 23129
 * Status: analysis listing
 */

00629090 <_ZNK7Vehicle31getCloseDoorFromInsideAnimationEi>:
  629090:	e3510003 	cmp	r1, #3	; 0x3
  629094:	83e00000 	mvnhi	r0, #0	; 0x0
  629098:	812fff1e 	bxhi	lr
  62909c:	e59f3008 	ldr	r3, [pc, #8]	; 6290ac <_ZNK7Vehicle31getCloseDoorFromInsideAnimationEi+0x1c>
  6290a0:	e08f3003 	add	r3, pc, r3
  6290a4:	e7930101 	ldr	r0, [r3, r1, lsl #2]
  6290a8:	e12fff1e 	bx	lr
  6290ac:	0072d054 	.word	0x0072d054
