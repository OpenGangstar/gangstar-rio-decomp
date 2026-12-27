/* _ZNK7Vehicle15isTaggedForKillEv
 * Vehicle::isTaggedForKill() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20056
 * Address: 0x004a4dd0  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 20056
 * Status: analysis listing
 */

004a4dd0 <_ZNK7Vehicle15isTaggedForKillEv>:
  4a4dd0:	e5900518 	ldr	r0, [r0, #1304]
  4a4dd4:	e7e00cd0 	ubfx	r0, r0, #25, #1
  4a4dd8:	e12fff1e 	bx	lr
