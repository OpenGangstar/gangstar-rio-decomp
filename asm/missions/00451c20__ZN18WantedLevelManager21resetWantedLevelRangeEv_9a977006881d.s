/* _ZN18WantedLevelManager21resetWantedLevelRangeEv
 * WantedLevelManager::resetWantedLevelRange()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10330
 * Address: 0x00451c20  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:WantedLevelManager; source candidate from embedded path
 * Source file candidate: WantedLevelManager.cpp
 * Section: .text
 * Alias symbol indices: 10330
 * Status: analysis listing
 */

00451c20 <_ZN18WantedLevelManager21resetWantedLevelRangeEv>:
  451c20:	e3a03005 	mov	r3, #5	; 0x5
  451c24:	e5803078 	str	r3, [r0, #120]
  451c28:	e3a03000 	mov	r3, #0	; 0x0
  451c2c:	e5803074 	str	r3, [r0, #116]
  451c30:	e12fff1e 	bx	lr
