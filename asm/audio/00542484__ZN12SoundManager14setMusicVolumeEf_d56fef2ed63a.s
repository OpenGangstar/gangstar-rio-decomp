/* _ZN12SoundManager14setMusicVolumeEf
 * SoundManager::setMusicVolume(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34067
 * Address: 0x00542484  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 34067
 * Status: analysis listing
 */

00542484 <_ZN12SoundManager14setMusicVolumeEf>:
  542484:	e59f3068 	ldr	r3, [pc, #104]	; 5424f4 <_ZN12SoundManager14setMusicVolumeEf+0x70>
  542488:	e2800004 	add	r0, r0, #4	; 0x4
  54248c:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  542490:	ed2d8b02 	vstmdb	sp!, {d8}
  542494:	e79f3003 	ldr	r3, [pc, r3]
  542498:	ee081a10 	fmsr	s16, r1
  54249c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5424a0:	e5931000 	ldr	r1, [r3]
  5424a4:	e28d2004 	add	r2, sp, #4	; 0x4
  5424a8:	eb1004ad 	bl	943764 <_ZNK3vox15VoxSoundPackXML12GetGroupMaskEPKcRi>
  5424ac:	eb0f3889 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  5424b0:	eef77a00 	fconsts	s15, #112
  5424b4:	e59d1004 	ldr	r1, [sp, #4]
  5424b8:	eeb48ae7 	fcmpes	s16, s15
  5424bc:	eef1fa10 	fmstat
  5424c0:	ceb08a67 	fcpysgt	s16, s15
  5424c4:	ca000003 	bgt	5424d8 <_ZN12SoundManager14setMusicVolumeEf+0x54>
  5424c8:	eeb58a40 	fcmpzs	s16
  5424cc:	eddf7a07 	flds	s15, [pc, #28]
  5424d0:	eef1fa10 	fmstat
  5424d4:	4eb08a67 	fcpysmi	s16, s15
  5424d8:	ee182a10 	fmrs	r2, s16
  5424dc:	e3a03000 	mov	r3, #0	; 0x0
  5424e0:	eb0f3be8 	bl	911488 <_ZN3vox9VoxEngine12SetGroupGainEjff>
  5424e4:	e28dd00c 	add	sp, sp, #12	; 0xc
  5424e8:	ecbd8b02 	vldmia	sp!, {d8}
  5424ec:	e8bd8000 	pop	{pc}
  5424f0:	00000000 	.word	0x00000000
  5424f4:	00946e68 	.word	0x00946e68
