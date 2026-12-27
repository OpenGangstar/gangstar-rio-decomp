/* _ZN18WantedLevelManager16forceWantedLevelEi
 * WantedLevelManager::forceWantedLevel(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7856
 * Address: 0x00451544  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:WantedLevelManager; source candidate from embedded path
 * Source file candidate: WantedLevelManager.cpp
 * Section: .text
 * Alias symbol indices: 7856
 * Status: analysis listing
 */

00451544 <_ZN18WantedLevelManager16forceWantedLevelEi>:
  451544:	e3a03064 	mov	r3, #100	; 0x64
  451548:	e3a02000 	mov	r2, #0	; 0x0
  45154c:	e5801004 	str	r1, [r0, #4]
  451550:	e0030193 	mul	r3, r3, r1
  451554:	e5c02069 	strb	r2, [r0, #105]
  451558:	e3a02001 	mov	r2, #1	; 0x1
  45155c:	e5c0206b 	strb	r2, [r0, #107]
  451560:	e580300c 	str	r3, [r0, #12]
  451564:	e12fff1e 	bx	lr
