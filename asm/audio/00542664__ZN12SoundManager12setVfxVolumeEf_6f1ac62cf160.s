/* _ZN12SoundManager12setVfxVolumeEf
 * SoundManager::setVfxVolume(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27552
 * Address: 0x00542664  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 27552
 * Status: analysis listing
 */

00542664 <_ZN12SoundManager12setVfxVolumeEf>:
  542664:	e59f3068 	ldr	r3, [pc, #104]	; 5426d4 <_ZN12SoundManager12setVfxVolumeEf+0x70>
  542668:	e2800004 	add	r0, r0, #4	; 0x4
  54266c:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  542670:	ed2d8b02 	vstmdb	sp!, {d8}
  542674:	e79f3003 	ldr	r3, [pc, r3]
  542678:	ee081a10 	fmsr	s16, r1
  54267c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  542680:	e5931008 	ldr	r1, [r3, #8]
  542684:	e28d2004 	add	r2, sp, #4	; 0x4
  542688:	eb100435 	bl	943764 <_ZNK3vox15VoxSoundPackXML12GetGroupMaskEPKcRi>
  54268c:	eb0f3811 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  542690:	eef77a00 	fconsts	s15, #112
  542694:	e59d1004 	ldr	r1, [sp, #4]
  542698:	eeb48ae7 	fcmpes	s16, s15
  54269c:	eef1fa10 	fmstat
  5426a0:	ceb08a67 	fcpysgt	s16, s15
  5426a4:	ca000003 	bgt	5426b8 <_ZN12SoundManager12setVfxVolumeEf+0x54>
  5426a8:	eeb58a40 	fcmpzs	s16
  5426ac:	eddf7a07 	flds	s15, [pc, #28]
  5426b0:	eef1fa10 	fmstat
  5426b4:	4eb08a67 	fcpysmi	s16, s15
  5426b8:	ee182a10 	fmrs	r2, s16
  5426bc:	e3a03000 	mov	r3, #0	; 0x0
  5426c0:	eb0f3b70 	bl	911488 <_ZN3vox9VoxEngine12SetGroupGainEjff>
  5426c4:	e28dd00c 	add	sp, sp, #12	; 0xc
  5426c8:	ecbd8b02 	vldmia	sp!, {d8}
  5426cc:	e8bd8000 	pop	{pc}
  5426d0:	00000000 	.word	0x00000000
  5426d4:	00946c88 	.word	0x00946c88
