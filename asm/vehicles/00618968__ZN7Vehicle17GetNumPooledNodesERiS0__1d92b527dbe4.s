/* _ZN7Vehicle17GetNumPooledNodesERiS0_
 * Vehicle::GetNumPooledNodes(int&, int&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9188
 * Address: 0x00618968  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 9188
 * Status: analysis listing
 */

00618968 <_ZN7Vehicle17GetNumPooledNodesERiS0_>:
  618968:	e3a03014 	mov	r3, #20	; 0x14
  61896c:	e5813000 	str	r3, [r1]
  618970:	e3a03050 	mov	r3, #80	; 0x50
  618974:	e5803000 	str	r3, [r0]
  618978:	e12fff1e 	bx	lr
