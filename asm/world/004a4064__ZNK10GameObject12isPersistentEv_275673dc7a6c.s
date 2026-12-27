/* _ZNK10GameObject12isPersistentEv
 * GameObject::isPersistent() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28239
 * Address: 0x004a4064  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObject; source candidate from embedded path
 * Source file candidate: GameObject.cpp
 * Section: .text
 * Alias symbol indices: 28239
 * Status: analysis listing
 */

004a4064 <_ZNK10GameObject12isPersistentEv>:
  4a4064:	e5d000ed 	ldrb	r0, [r0, #237]
  4a4068:	ee070a90 	fmsr	s15, r0
  4a406c:	eef87a67 	fuitos	s15, s15
  4a4070:	ee170a90 	fmrs	r0, s15
  4a4074:	e12fff1e 	bx	lr
