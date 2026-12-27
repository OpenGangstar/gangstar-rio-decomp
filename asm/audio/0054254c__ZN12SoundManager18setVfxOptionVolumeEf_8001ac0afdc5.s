/* _ZN12SoundManager18setVfxOptionVolumeEf
 * SoundManager::setVfxOptionVolume(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24406
 * Address: 0x0054254c  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 24406
 * Status: analysis listing
 */

0054254c <_ZN12SoundManager18setVfxOptionVolumeEf>:
  54254c:	e3a03001 	mov	r3, #1	; 0x1
  542550:	e5801148 	str	r1, [r0, #328]
  542554:	e5c03151 	strb	r3, [r0, #337]
  542558:	e12fff1e 	bx	lr
