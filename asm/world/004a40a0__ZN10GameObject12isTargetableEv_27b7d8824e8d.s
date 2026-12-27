/* _ZN10GameObject12isTargetableEv
 * GameObject::isTargetable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27523
 * Address: 0x004a40a0  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObject; source candidate from embedded path
 * Source file candidate: GameObject.cpp
 * Section: .text
 * Alias symbol indices: 27523
 * Status: analysis listing
 */

004a40a0 <_ZN10GameObject12isTargetableEv>:
  4a40a0:	e5900008 	ldr	r0, [r0, #8]
  4a40a4:	e7e00150 	ubfx	r0, r0, #2, #1
  4a40a8:	e12fff1e 	bx	lr
