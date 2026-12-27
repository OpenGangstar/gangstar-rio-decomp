/* _ZNK17GameObjectManager8GetFirstEi
 * GameObjectManager::GetFirst(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23314
 * Address: 0x005ddce0  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 23314
 * Status: analysis listing
 */

005ddce0 <_ZNK17GameObjectManager8GetFirstEi>:
  5ddce0:	e0801201 	add	r1, r0, r1, lsl #4
  5ddce4:	e5910054 	ldr	r0, [r1, #84]
  5ddce8:	e12fff1e 	bx	lr
