/* _ZN12SoundManager9getVolumeERN3vox13EmitterHandleE
 * SoundManager::getVolume(vox::EmitterHandle&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19357
 * Address: 0x00542434  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 19357
 * Status: analysis listing
 */

00542434 <_ZN12SoundManager9getVolumeERN3vox13EmitterHandleE>:
  542434:	e59030c4 	ldr	r3, [r0, #196]
  542438:	e3130002 	tst	r3, #2	; 0x2
  54243c:	1a000001 	bne	542448 <_ZN12SoundManager9getVolumeERN3vox13EmitterHandleE+0x14>
  542440:	e3a00000 	mov	r0, #0	; 0x0
  542444:	e12fff1e 	bx	lr
  542448:	e59000cc 	ldr	r0, [r0, #204]
  54244c:	ea0f3b38 	b	911134 <_ZN3vox9VoxEngine7GetGainERNS_13EmitterHandleE>
