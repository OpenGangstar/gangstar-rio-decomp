/* _ZN18WantedLevelManager19setWantedLevelRangeEii
 * WantedLevelManager::setWantedLevelRange(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6626
 * Address: 0x00451c04  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:WantedLevelManager; source candidate from embedded path
 * Source file candidate: WantedLevelManager.cpp
 * Section: .text
 * Alias symbol indices: 6626
 * Status: analysis listing
 */

00451c04 <_ZN18WantedLevelManager19setWantedLevelRangeEii>:
  451c04:	e3710001 	cmn	r1, #1	; 0x1
  451c08:	03a01000 	moveq	r1, #0	; 0x0
  451c0c:	e3720001 	cmn	r2, #1	; 0x1
  451c10:	03a02005 	moveq	r2, #5	; 0x5
  451c14:	e5801074 	str	r1, [r0, #116]
  451c18:	e5802078 	str	r2, [r0, #120]
  451c1c:	e12fff1e 	bx	lr
