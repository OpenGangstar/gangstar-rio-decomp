/* _ZN7Vehicle7reverseEf
 * Vehicle::reverse(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15280
 * Address: 0x00620c10  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 15280
 * Status: analysis listing
 */

00620c10 <_ZN7Vehicle7reverseEf>:
  620c10:	e5903518 	ldr	r3, [r0, #1304]
  620c14:	e580152c 	str	r1, [r0, #1324]
  620c18:	e3833008 	orr	r3, r3, #8	; 0x8
  620c1c:	e3c33003 	bic	r3, r3, #3	; 0x3
  620c20:	e5803518 	str	r3, [r0, #1304]
  620c24:	e12fff1e 	bx	lr
