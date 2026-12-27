/* _ZN12SoundManager11pauseAllSfxEv
 * SoundManager::pauseAllSfx()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30428
 * Address: 0x005417fc  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 30428
 * Status: analysis listing
 */

005417fc <_ZN12SoundManager11pauseAllSfxEv>:
  5417fc:	e92d4010 	push	{r4, lr}
  541800:	e59030c4 	ldr	r3, [r0, #196]
  541804:	e24dd008 	sub	sp, sp, #8	; 0x8
  541808:	e1a04000 	mov	r4, r0
  54180c:	e3130002 	tst	r3, #2	; 0x2
  541810:	0a000009 	beq	54183c <_ZN12SoundManager11pauseAllSfxEv+0x40>
  541814:	e59f3028 	ldr	r3, [pc, #40]	; 541844 <_ZN12SoundManager11pauseAllSfxEv+0x48>
  541818:	e28d2004 	add	r2, sp, #4	; 0x4
  54181c:	e2800004 	add	r0, r0, #4	; 0x4
  541820:	e79f3003 	ldr	r3, [pc, r3]
  541824:	e5931004 	ldr	r1, [r3, #4]
  541828:	eb1007cd 	bl	943764 <_ZNK3vox15VoxSoundPackXML12GetGroupMaskEPKcRi>
  54182c:	e59400cc 	ldr	r0, [r4, #204]
  541830:	e59d1004 	ldr	r1, [sp, #4]
  541834:	e3a02000 	mov	r2, #0	; 0x0
  541838:	eb0f3ea5 	bl	9112d4 <_ZN3vox9VoxEngine16PauseAllEmittersEjf>
  54183c:	e28dd008 	add	sp, sp, #8	; 0x8
  541840:	e8bd8010 	pop	{r4, pc}
  541844:	00947adc 	.word	0x00947adc
