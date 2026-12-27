/* _ZN18WantedLevelManager4lockEi
 * WantedLevelManager::lock(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6409
 * Address: 0x00451750  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:WantedLevelManager; source candidate from embedded path
 * Source file candidate: WantedLevelManager.cpp
 * Section: .text
 * Alias symbol indices: 6409
 * Status: analysis listing
 */

00451750 <_ZN18WantedLevelManager4lockEi>:
  451750:	e3710001 	cmn	r1, #1	; 0x1
  451754:	e3a03001 	mov	r3, #1	; 0x1
  451758:	15801008 	strne	r1, [r0, #8]
  45175c:	e5c0306a 	strb	r3, [r0, #106]
  451760:	e12fff1e 	bx	lr
