/* _ZN21DrivingControlHandler19enableAccelerometerEv
 * DrivingControlHandler::enableAccelerometer()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35214
 * Address: 0x0043ed44  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35214
 * Status: analysis listing
 */

0043ed44 <_ZN21DrivingControlHandler19enableAccelerometerEv>:
  43ed44:	e3a03001 	mov	r3, #1	; 0x1
  43ed48:	e5c03008 	strb	r3, [r0, #8]
  43ed4c:	e12fff1e 	bx	lr
