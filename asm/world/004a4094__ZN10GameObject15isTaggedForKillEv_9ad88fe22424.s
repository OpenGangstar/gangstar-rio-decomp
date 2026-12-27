/* _ZN10GameObject15isTaggedForKillEv
 * GameObject::isTaggedForKill()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23429
 * Address: 0x004a4094  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObject; source candidate from embedded path
 * Source file candidate: GameObject.cpp
 * Section: .text
 * Alias symbol indices: 23429
 * Status: analysis listing
 */

004a4094 <_ZN10GameObject15isTaggedForKillEv>:
  4a4094:	e1d00bb6 	ldrh	r0, [r0, #182]
  4a4098:	e2000001 	and	r0, r0, #1	; 0x1
  4a409c:	e12fff1e 	bx	lr
