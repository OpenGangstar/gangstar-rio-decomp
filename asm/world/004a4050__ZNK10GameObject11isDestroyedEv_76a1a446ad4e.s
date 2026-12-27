/* _ZNK10GameObject11isDestroyedEv
 * GameObject::isDestroyed() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34212
 * Address: 0x004a4050  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObject; source candidate from embedded path
 * Source file candidate: GameObject.cpp
 * Section: .text
 * Alias symbol indices: 34212
 * Status: analysis listing
 */

004a4050 <_ZNK10GameObject11isDestroyedEv>:
  4a4050:	e5d000ec 	ldrb	r0, [r0, #236]
  4a4054:	ee070a90 	fmsr	s15, r0
  4a4058:	eef87a67 	fuitos	s15, s15
  4a405c:	ee170a90 	fmrs	r0, s15
  4a4060:	e12fff1e 	bx	lr
