/* _ZN12SoundManager11toggleSoundEv
 * SoundManager::toggleSound()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16201
 * Address: 0x00540ea0  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 16201
 * Status: analysis listing
 */

00540ea0 <_ZN12SoundManager11toggleSoundEv>:
  540ea0:	e59030c4 	ldr	r3, [r0, #196]
  540ea4:	e3130002 	tst	r3, #2	; 0x2
  540ea8:	1a000000 	bne	540eb0 <_ZN12SoundManager11toggleSoundEv+0x10>
  540eac:	eafffefb 	b	540aa0 <_ZN12SoundManager4initEv>
  540eb0:	eafffff0 	b	540e78 <_ZN12SoundManager6unInitEv>
