/* _ZN5World16UpdateBillboardsEv
 * World::UpdateBillboards()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9503
 * Address: 0x003ef9ec  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:World; source candidate from embedded path
 * Source file candidate: World.cpp
 * Section: .text
 * Alias symbol indices: 9503
 * Status: analysis listing
 */

003ef9ec <_ZN5World16UpdateBillboardsEv>:
  3ef9ec:	e5900020 	ldr	r0, [r0, #32]
  3ef9f0:	e3500000 	cmp	r0, #0	; 0x0
  3ef9f4:	012fff1e 	bxeq	lr
  3ef9f8:	eafff284 	b	3ec410 <_ZN9WorldPart16updateBillboardsEv>
