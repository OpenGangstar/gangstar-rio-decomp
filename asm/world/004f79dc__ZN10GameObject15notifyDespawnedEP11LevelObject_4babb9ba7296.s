/* _ZN10GameObject15notifyDespawnedEP11LevelObject
 * GameObject::notifyDespawned(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20636
 * Address: 0x004f79dc  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObject; source candidate from embedded path
 * Source file candidate: GameObject.cpp
 * Section: .text
 * Alias symbol indices: 20636
 * Status: analysis listing
 */

004f79dc <_ZN10GameObject15notifyDespawnedEP11LevelObject>:
  4f79dc:	e5903104 	ldr	r3, [r0, #260]
  4f79e0:	e1530001 	cmp	r3, r1
  4f79e4:	03a03000 	moveq	r3, #0	; 0x0
  4f79e8:	05803104 	streq	r3, [r0, #260]
  4f79ec:	e12fff1e 	bx	lr
