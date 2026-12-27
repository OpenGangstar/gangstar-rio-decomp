/* _ZN12SoundManager12setSfxVolumeEf
 * SoundManager::setSfxVolume(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1524
 * Address: 0x005425b8  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 1524
 * Status: analysis listing
 */

005425b8 <_ZN12SoundManager12setSfxVolumeEf>:
  5425b8:	e59f306c 	ldr	r3, [pc, #108]	; 54262c <_ZN12SoundManager12setSfxVolumeEf+0x74>
  5425bc:	e92d4010 	push	{r4, lr}
  5425c0:	ed2d8b02 	vstmdb	sp!, {d8}
  5425c4:	e79f3003 	ldr	r3, [pc, r3]
  5425c8:	ee081a10 	fmsr	s16, r1
  5425cc:	e24dd008 	sub	sp, sp, #8	; 0x8
  5425d0:	e1a04000 	mov	r4, r0
  5425d4:	e5931004 	ldr	r1, [r3, #4]
  5425d8:	e2800004 	add	r0, r0, #4	; 0x4
  5425dc:	e28d2004 	add	r2, sp, #4	; 0x4
  5425e0:	eb10045f 	bl	943764 <_ZNK3vox15VoxSoundPackXML12GetGroupMaskEPKcRi>
  5425e4:	eef77a00 	fconsts	s15, #112
  5425e8:	e59400cc 	ldr	r0, [r4, #204]
  5425ec:	e59d1004 	ldr	r1, [sp, #4]
  5425f0:	eeb48ae7 	fcmpes	s16, s15
  5425f4:	eef1fa10 	fmstat
  5425f8:	ceb08a67 	fcpysgt	s16, s15
  5425fc:	ca000003 	bgt	542610 <_ZN12SoundManager12setSfxVolumeEf+0x58>
  542600:	eeb58a40 	fcmpzs	s16
  542604:	eddf7a07 	flds	s15, [pc, #28]
  542608:	eef1fa10 	fmstat
  54260c:	4eb08a67 	fcpysmi	s16, s15
  542610:	ee182a10 	fmrs	r2, s16
  542614:	e3a03000 	mov	r3, #0	; 0x0
  542618:	eb0f3b9a 	bl	911488 <_ZN3vox9VoxEngine12SetGroupGainEjff>
  54261c:	e28dd008 	add	sp, sp, #8	; 0x8
  542620:	ecbd8b02 	vldmia	sp!, {d8}
  542624:	e8bd8010 	pop	{r4, pc}
  542628:	00000000 	.word	0x00000000
  54262c:	00946d38 	.word	0x00946d38
