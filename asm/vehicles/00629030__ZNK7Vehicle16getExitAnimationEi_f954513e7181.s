/* _ZNK7Vehicle16getExitAnimationEi
 * Vehicle::getExitAnimation(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31430
 * Address: 0x00629030  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 31430
 * Status: analysis listing
 */

00629030 <_ZNK7Vehicle16getExitAnimationEi>:
  629030:	e3510003 	cmp	r1, #3	; 0x3
  629034:	83e00000 	mvnhi	r0, #0	; 0x0
  629038:	812fff1e 	bxhi	lr
  62903c:	e59f3008 	ldr	r3, [pc, #8]	; 62904c <_ZNK7Vehicle16getExitAnimationEi+0x1c>
  629040:	e08f3003 	add	r3, pc, r3
  629044:	e7930101 	ldr	r0, [r3, r1, lsl #2]
  629048:	e12fff1e 	bx	lr
  62904c:	0072d084 	.word	0x0072d084
