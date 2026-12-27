/* _ZN12SoundManager20setMusicOptionVolumeEf
 * SoundManager::setMusicOptionVolume(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35285
 * Address: 0x00542564  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 35285
 * Status: analysis listing
 */

00542564 <_ZN12SoundManager20setMusicOptionVolumeEf>:
  542564:	e3a03001 	mov	r3, #1	; 0x1
  542568:	e580114c 	str	r1, [r0, #332]
  54256c:	e5c03152 	strb	r3, [r0, #338]
  542570:	e12fff1e 	bx	lr
