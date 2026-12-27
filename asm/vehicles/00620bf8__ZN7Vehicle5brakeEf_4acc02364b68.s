/* _ZN7Vehicle5brakeEf
 * Vehicle::brake(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8824
 * Address: 0x00620bf8  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 8824
 * Status: analysis listing
 */

00620bf8 <_ZN7Vehicle5brakeEf>:
  620bf8:	e5903518 	ldr	r3, [r0, #1304]
  620bfc:	e580152c 	str	r1, [r0, #1324]
  620c00:	e3833002 	orr	r3, r3, #2	; 0x2
  620c04:	e3c33009 	bic	r3, r3, #9	; 0x9
  620c08:	e5803518 	str	r3, [r0, #1304]
  620c0c:	e12fff1e 	bx	lr
