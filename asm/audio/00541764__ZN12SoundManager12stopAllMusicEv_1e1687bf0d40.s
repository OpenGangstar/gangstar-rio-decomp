/* _ZN12SoundManager12stopAllMusicEv
 * SoundManager::stopAllMusic()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13444
 * Address: 0x00541764  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 13444
 * Status: analysis listing
 */

00541764 <_ZN12SoundManager12stopAllMusicEv>:
  541764:	e92d4010 	push	{r4, lr}
  541768:	e59030c4 	ldr	r3, [r0, #196]
  54176c:	e24dd008 	sub	sp, sp, #8	; 0x8
  541770:	e1a04000 	mov	r4, r0
  541774:	e3130002 	tst	r3, #2	; 0x2
  541778:	0a000009 	beq	5417a4 <_ZN12SoundManager12stopAllMusicEv+0x40>
  54177c:	e59f3028 	ldr	r3, [pc, #40]	; 5417ac <_ZN12SoundManager12stopAllMusicEv+0x48>
  541780:	e28d2004 	add	r2, sp, #4	; 0x4
  541784:	e2800004 	add	r0, r0, #4	; 0x4
  541788:	e79f3003 	ldr	r3, [pc, r3]
  54178c:	e5931000 	ldr	r1, [r3]
  541790:	eb1007f3 	bl	943764 <_ZNK3vox15VoxSoundPackXML12GetGroupMaskEPKcRi>
  541794:	e59400cc 	ldr	r0, [r4, #204]
  541798:	e59d1004 	ldr	r1, [sp, #4]
  54179c:	e3a02000 	mov	r2, #0	; 0x0
  5417a0:	eb0f3ec4 	bl	9112b8 <_ZN3vox9VoxEngine15StopAllEmittersEjf>
  5417a4:	e28dd008 	add	sp, sp, #8	; 0x8
  5417a8:	e8bd8010 	pop	{r4, pc}
  5417ac:	00947b74 	.word	0x00947b74
