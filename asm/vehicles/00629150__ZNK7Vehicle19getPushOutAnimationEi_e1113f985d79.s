/* _ZNK7Vehicle19getPushOutAnimationEi
 * Vehicle::getPushOutAnimation(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35022
 * Address: 0x00629150  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 35022
 * Status: analysis listing
 */

00629150 <_ZNK7Vehicle19getPushOutAnimationEi>:
  629150:	e3510003 	cmp	r1, #3	; 0x3
  629154:	83e00000 	mvnhi	r0, #0	; 0x0
  629158:	812fff1e 	bxhi	lr
  62915c:	e59f3008 	ldr	r3, [pc, #8]	; 62916c <_ZNK7Vehicle19getPushOutAnimationEi+0x1c>
  629160:	e08f3003 	add	r3, pc, r3
  629164:	e7930101 	ldr	r0, [r3, r1, lsl #2]
  629168:	e12fff1e 	bx	lr
  62916c:	0072cff4 	.word	0x0072cff4
