/* _ZN12SoundManager10stopAllSfxEv
 * SoundManager::stopAllSfx()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16477
 * Address: 0x005417b0  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 16477
 * Status: analysis listing
 */

005417b0 <_ZN12SoundManager10stopAllSfxEv>:
  5417b0:	e92d4010 	push	{r4, lr}
  5417b4:	e59030c4 	ldr	r3, [r0, #196]
  5417b8:	e24dd008 	sub	sp, sp, #8	; 0x8
  5417bc:	e1a04000 	mov	r4, r0
  5417c0:	e3130002 	tst	r3, #2	; 0x2
  5417c4:	0a000009 	beq	5417f0 <_ZN12SoundManager10stopAllSfxEv+0x40>
  5417c8:	e59f3028 	ldr	r3, [pc, #40]	; 5417f8 <_ZN12SoundManager10stopAllSfxEv+0x48>
  5417cc:	e28d2004 	add	r2, sp, #4	; 0x4
  5417d0:	e2800004 	add	r0, r0, #4	; 0x4
  5417d4:	e79f3003 	ldr	r3, [pc, r3]
  5417d8:	e5931004 	ldr	r1, [r3, #4]
  5417dc:	eb1007e0 	bl	943764 <_ZNK3vox15VoxSoundPackXML12GetGroupMaskEPKcRi>
  5417e0:	e59400cc 	ldr	r0, [r4, #204]
  5417e4:	e59d1004 	ldr	r1, [sp, #4]
  5417e8:	e3a02000 	mov	r2, #0	; 0x0
  5417ec:	eb0f3eb1 	bl	9112b8 <_ZN3vox9VoxEngine15StopAllEmittersEjf>
  5417f0:	e28dd008 	add	sp, sp, #8	; 0x8
  5417f4:	e8bd8010 	pop	{r4, pc}
  5417f8:	00947b28 	.word	0x00947b28
