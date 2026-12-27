/* _ZN12SoundManager9setVolumeERN3vox13EmitterHandleEf
 * SoundManager::setVolume(vox::EmitterHandle&, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34609
 * Address: 0x0054241c  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 34609
 * Status: analysis listing
 */

0054241c <_ZN12SoundManager9setVolumeERN3vox13EmitterHandleEf>:
  54241c:	e59030c4 	ldr	r3, [r0, #196]
  542420:	e3130002 	tst	r3, #2	; 0x2
  542424:	012fff1e 	bxeq	lr
  542428:	e59000cc 	ldr	r0, [r0, #204]
  54242c:	e3a03000 	mov	r3, #0	; 0x0
  542430:	ea0f3b38 	b	911118 <_ZN3vox9VoxEngine7SetGainERNS_13EmitterHandleEff>
