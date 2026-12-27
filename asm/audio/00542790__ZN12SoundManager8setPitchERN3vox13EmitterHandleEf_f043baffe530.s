/* _ZN12SoundManager8setPitchERN3vox13EmitterHandleEf
 * SoundManager::setPitch(vox::EmitterHandle&, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16625
 * Address: 0x00542790  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 16625
 * Status: analysis listing
 */

00542790 <_ZN12SoundManager8setPitchERN3vox13EmitterHandleEf>:
  542790:	e59030c4 	ldr	r3, [r0, #196]
  542794:	e3130002 	tst	r3, #2	; 0x2
  542798:	012fff1e 	bxeq	lr
  54279c:	e59000cc 	ldr	r0, [r0, #204]
  5427a0:	e3a03000 	mov	r3, #0	; 0x0
  5427a4:	ea0f3a72 	b	911174 <_ZN3vox9VoxEngine8SetPitchERNS_13EmitterHandleEff>
