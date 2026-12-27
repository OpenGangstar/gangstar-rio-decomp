/* _ZN7Vehicle14setTargetSpeedEfb
 * Vehicle::setTargetSpeed(float, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5455
 * Address: 0x0062d21c  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 5455
 * Status: analysis listing
 */

0062d21c <_ZN7Vehicle14setTargetSpeedEfb>:
  62d21c:	e5903518 	ldr	r3, [r0, #1304]
  62d220:	e3130202 	tst	r3, #536870912	; 0x20000000
  62d224:	0a000001 	beq	62d230 <_ZN7Vehicle14setTargetSpeedEfb+0x14>
  62d228:	e3520000 	cmp	r2, #0	; 0x0
  62d22c:	012fff1e 	bxeq	lr
  62d230:	e58011b4 	str	r1, [r0, #436]
  62d234:	e12fff1e 	bx	lr
