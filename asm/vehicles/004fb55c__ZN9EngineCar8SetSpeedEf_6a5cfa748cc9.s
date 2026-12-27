/* _ZN9EngineCar8SetSpeedEf
 * EngineCar::SetSpeed(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5929
 * Address: 0x004fb55c  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:EngineCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5929
 * Status: analysis listing
 */

004fb55c <_ZN9EngineCar8SetSpeedEf>:
  4fb55c:	e3a03000 	mov	r3, #0	; 0x0
  4fb560:	e580116c 	str	r1, [r0, #364]
  4fb564:	e5c03168 	strb	r3, [r0, #360]
  4fb568:	e12fff1e 	bx	lr
