/* _ZN12SoundManager20isLowFpsMusicPlayingEv
 * SoundManager::isLowFpsMusicPlaying()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9908
 * Address: 0x00540f4c  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 9908
 * Status: analysis listing
 */

00540f4c <_ZN12SoundManager20isLowFpsMusicPlayingEv>:
  540f4c:	e2801070 	add	r1, r0, #112	; 0x70
  540f50:	e59000cc 	ldr	r0, [r0, #204]
  540f54:	ea0f411f 	b	9113d8 <_ZN3vox9VoxEngine9IsPlayingERNS_13EmitterHandleE>
