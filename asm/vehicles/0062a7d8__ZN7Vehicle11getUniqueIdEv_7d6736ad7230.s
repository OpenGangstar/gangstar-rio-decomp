/* _ZN7Vehicle11getUniqueIdEv
 * Vehicle::getUniqueId()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 835
 * Address: 0x0062a7d8  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 835
 * Status: analysis listing
 */

0062a7d8 <_ZN7Vehicle11getUniqueIdEv>:
  62a7d8:	e5900570 	ldr	r0, [r0, #1392]
  62a7dc:	e2400a03 	sub	r0, r0, #12288	; 0x3000
  62a7e0:	e240002a 	sub	r0, r0, #42	; 0x2a
  62a7e4:	e12fff1e 	bx	lr
