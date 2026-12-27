/* _ZN12SoundManager18isUserMediaPlayingEv
 * SoundManager::isUserMediaPlaying()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30878
 * Address: 0x005438f4  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 30878
 * Status: analysis listing
 */

005438f4 <_ZN12SoundManager18isUserMediaPlayingEv>:
  5438f4:	e59000c4 	ldr	r0, [r0, #196]
  5438f8:	e7e002d0 	ubfx	r0, r0, #5, #1
  5438fc:	e12fff1e 	bx	lr
