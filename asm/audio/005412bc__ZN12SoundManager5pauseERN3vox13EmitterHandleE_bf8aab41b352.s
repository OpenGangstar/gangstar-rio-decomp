/* _ZN12SoundManager5pauseERN3vox13EmitterHandleE
 * SoundManager::pause(vox::EmitterHandle&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30294
 * Address: 0x005412bc  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 30294
 * Status: analysis listing
 */

005412bc <_ZN12SoundManager5pauseERN3vox13EmitterHandleE>:
  5412bc:	e59030c4 	ldr	r3, [r0, #196]
  5412c0:	e3130002 	tst	r3, #2	; 0x2
  5412c4:	012fff1e 	bxeq	lr
  5412c8:	e59000cc 	ldr	r0, [r0, #204]
  5412cc:	e3a02000 	mov	r2, #0	; 0x0
  5412d0:	ea0f3fdc 	b	911248 <_ZN3vox9VoxEngine5PauseERNS_13EmitterHandleEf>
