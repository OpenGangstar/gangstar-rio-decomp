/* _ZNK7Vehicle6isDeadEv
 * Vehicle::isDead() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 933
 * Address: 0x004a4dbc  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 933
 * Status: analysis listing
 */

004a4dbc <_ZNK7Vehicle6isDeadEv>:
  4a4dbc:	e59005dc 	ldr	r0, [r0, #1500]
  4a4dc0:	e3500000 	cmp	r0, #0	; 0x0
  4a4dc4:	c3a00000 	movgt	r0, #0	; 0x0
  4a4dc8:	d3a00001 	movle	r0, #1	; 0x1
  4a4dcc:	e12fff1e 	bx	lr
