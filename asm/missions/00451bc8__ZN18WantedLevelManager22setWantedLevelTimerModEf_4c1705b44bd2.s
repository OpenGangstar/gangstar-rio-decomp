/* _ZN18WantedLevelManager22setWantedLevelTimerModEf
 * WantedLevelManager::setWantedLevelTimerMod(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21863
 * Address: 0x00451bc8  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:WantedLevelManager; source candidate from embedded path
 * Source file candidate: WantedLevelManager.cpp
 * Section: .text
 * Alias symbol indices: 21863
 * Status: analysis listing
 */

00451bc8 <_ZN18WantedLevelManager22setWantedLevelTimerModEf>:
  451bc8:	eef77a00 	fconsts	s15, #112
  451bcc:	ee071a10 	fmsr	s14, r1
  451bd0:	ee777a27 	fadds	s15, s14, s15
  451bd4:	edc07a09 	fsts	s15, [r0, #36]
  451bd8:	e12fff1e 	bx	lr
