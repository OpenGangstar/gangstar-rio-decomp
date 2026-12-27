/* _ZN13WeaponManager12isBetterThanEii
 * WeaponManager::isBetterThan(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20508
 * Address: 0x0044c8c0  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 20508
 * Status: analysis listing
 */

0044c8c0 <_ZN13WeaponManager12isBetterThanEii>:
  44c8c0:	e1510002 	cmp	r1, r2
  44c8c4:	d3a00000 	movle	r0, #0	; 0x0
  44c8c8:	c3a00001 	movgt	r0, #1	; 0x1
  44c8cc:	e12fff1e 	bx	lr
