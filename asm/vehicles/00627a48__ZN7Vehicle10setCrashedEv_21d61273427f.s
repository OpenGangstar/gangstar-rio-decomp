/* _ZN7Vehicle10setCrashedEv
 * Vehicle::setCrashed()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24900
 * Address: 0x00627a48  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 24900
 * Status: analysis listing
 */

00627a48 <_ZN7Vehicle10setCrashedEv>:
  627a48:	e3a03001 	mov	r3, #1	; 0x1
  627a4c:	e5c03394 	strb	r3, [r0, #916]
  627a50:	e12fff1e 	bx	lr
