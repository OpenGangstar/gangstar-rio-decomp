/* _ZN12SoundManager12resumeAllSfxEv
 * SoundManager::resumeAllSfx()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17895
 * Address: 0x00541848  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 17895
 * Status: analysis listing
 */

00541848 <_ZN12SoundManager12resumeAllSfxEv>:
  541848:	e92d4010 	push	{r4, lr}
  54184c:	e59030c4 	ldr	r3, [r0, #196]
  541850:	e24dd008 	sub	sp, sp, #8	; 0x8
  541854:	e1a04000 	mov	r4, r0
  541858:	e3130002 	tst	r3, #2	; 0x2
  54185c:	0a000009 	beq	541888 <_ZN12SoundManager12resumeAllSfxEv+0x40>
  541860:	e59f3028 	ldr	r3, [pc, #40]	; 541890 <_ZN12SoundManager12resumeAllSfxEv+0x48>
  541864:	e28d2004 	add	r2, sp, #4	; 0x4
  541868:	e2800004 	add	r0, r0, #4	; 0x4
  54186c:	e79f3003 	ldr	r3, [pc, r3]
  541870:	e5931004 	ldr	r1, [r3, #4]
  541874:	eb1007ba 	bl	943764 <_ZNK3vox15VoxSoundPackXML12GetGroupMaskEPKcRi>
  541878:	e59400cc 	ldr	r0, [r4, #204]
  54187c:	e59d1004 	ldr	r1, [sp, #4]
  541880:	e3a02000 	mov	r2, #0	; 0x0
  541884:	eb0f3e99 	bl	9112f0 <_ZN3vox9VoxEngine17ResumeAllEmittersEjf>
  541888:	e28dd008 	add	sp, sp, #8	; 0x8
  54188c:	e8bd8010 	pop	{r4, pc}
  541890:	00947a90 	.word	0x00947a90
