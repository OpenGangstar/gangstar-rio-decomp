/* _ZNK10GameObject6isDeadEv
 * GameObject::isDead() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29328
 * Address: 0x004f6cb0  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObject; source candidate from embedded path
 * Source file candidate: GameObject.cpp
 * Section: .text
 * Alias symbol indices: 29328
 * Status: analysis listing
 */

004f6cb0 <_ZNK10GameObject6isDeadEv>:
  4f6cb0:	e59000b8 	ldr	r0, [r0, #184]
  4f6cb4:	e2700001 	rsbs	r0, r0, #1	; 0x1
  4f6cb8:	33a00000 	movcc	r0, #0	; 0x0
  4f6cbc:	e12fff1e 	bx	lr
