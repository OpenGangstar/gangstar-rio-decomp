/* _ZN12SoundManager20setLowFpsMusicVolumeEf
 * SoundManager::setLowFpsMusicVolume(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2567
 * Address: 0x00540f58  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 2567
 * Status: analysis listing
 */

00540f58 <_ZN12SoundManager20setLowFpsMusicVolumeEf>:
  540f58:	e1a02001 	mov	r2, r1
  540f5c:	e2801070 	add	r1, r0, #112	; 0x70
  540f60:	ea00052d 	b	54241c <_ZN12SoundManager9setVolumeERN3vox13EmitterHandleEf>
