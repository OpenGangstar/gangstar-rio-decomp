/* _ZNK7Vehicle17getEjectAnimationEi
 * Vehicle::getEjectAnimation(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13926
 * Address: 0x00629050  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 13926
 * Status: analysis listing
 */

00629050 <_ZNK7Vehicle17getEjectAnimationEi>:
  629050:	e3510003 	cmp	r1, #3	; 0x3
  629054:	83e00000 	mvnhi	r0, #0	; 0x0
  629058:	812fff1e 	bxhi	lr
  62905c:	e59f3008 	ldr	r3, [pc, #8]	; 62906c <_ZNK7Vehicle17getEjectAnimationEi+0x1c>
  629060:	e08f3003 	add	r3, pc, r3
  629064:	e7930101 	ldr	r0, [r3, r1, lsl #2]
  629068:	e12fff1e 	bx	lr
  62906c:	0072d074 	.word	0x0072d074
