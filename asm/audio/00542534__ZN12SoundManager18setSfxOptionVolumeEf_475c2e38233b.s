/* _ZN12SoundManager18setSfxOptionVolumeEf
 * SoundManager::setSfxOptionVolume(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27836
 * Address: 0x00542534  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 27836
 * Status: analysis listing
 */

00542534 <_ZN12SoundManager18setSfxOptionVolumeEf>:
  542534:	e3a03001 	mov	r3, #1	; 0x1
  542538:	e5801144 	str	r1, [r0, #324]
  54253c:	e5c03150 	strb	r3, [r0, #336]
  542540:	e12fff1e 	bx	lr
