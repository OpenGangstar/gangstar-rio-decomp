/* _ZN12SoundManager15useBuiltInRadioEv
 * SoundManager::useBuiltInRadio()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31829
 * Address: 0x005418a4  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 31829
 * Status: analysis listing
 */

005418a4 <_ZN12SoundManager15useBuiltInRadioEv>:
  5418a4:	e59030c4 	ldr	r3, [r0, #196]
  5418a8:	e3e02001 	mvn	r2, #1	; 0x1
  5418ac:	e58020d0 	str	r2, [r0, #208]
  5418b0:	e3c33020 	bic	r3, r3, #32	; 0x20
  5418b4:	e58030c4 	str	r3, [r0, #196]
  5418b8:	e12fff1e 	bx	lr
