/* _ZN12SoundManager13stopAllSoundsEv
 * SoundManager::stopAllSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14870
 * Address: 0x005416c4  Size: 0xa0
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 14870
 * Status: analysis listing
 */

005416c4 <_ZN12SoundManager13stopAllSoundsEv>:
  5416c4:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5416c8:	e59030c4 	ldr	r3, [r0, #196]
  5416cc:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5416d0:	e1a04000 	mov	r4, r0
  5416d4:	e3130002 	tst	r3, #2	; 0x2
  5416d8:	0a00001e 	beq	541758 <_ZN12SoundManager13stopAllSoundsEv+0x94>
  5416dc:	e59f307c 	ldr	r3, [pc, #124]	; 541760 <_ZN12SoundManager13stopAllSoundsEv+0x9c>
  5416e0:	e2807004 	add	r7, r0, #4	; 0x4
  5416e4:	e28d5004 	add	r5, sp, #4	; 0x4
  5416e8:	e1a00007 	mov	r0, r7
  5416ec:	e79f6003 	ldr	r6, [pc, r3]
  5416f0:	e1a02005 	mov	r2, r5
  5416f4:	e5961000 	ldr	r1, [r6]
  5416f8:	eb100819 	bl	943764 <_ZNK3vox15VoxSoundPackXML12GetGroupMaskEPKcRi>
  5416fc:	e59d1004 	ldr	r1, [sp, #4]
  541700:	e3a02000 	mov	r2, #0	; 0x0
  541704:	e59400cc 	ldr	r0, [r4, #204]
  541708:	eb0f3eea 	bl	9112b8 <_ZN3vox9VoxEngine15StopAllEmittersEjf>
  54170c:	e5961004 	ldr	r1, [r6, #4]
  541710:	e1a02005 	mov	r2, r5
  541714:	e1a00007 	mov	r0, r7
  541718:	eb100811 	bl	943764 <_ZNK3vox15VoxSoundPackXML12GetGroupMaskEPKcRi>
  54171c:	e59d1004 	ldr	r1, [sp, #4]
  541720:	e3a02000 	mov	r2, #0	; 0x0
  541724:	e59400cc 	ldr	r0, [r4, #204]
  541728:	eb0f3ee2 	bl	9112b8 <_ZN3vox9VoxEngine15StopAllEmittersEjf>
  54172c:	e5961008 	ldr	r1, [r6, #8]
  541730:	e1a02005 	mov	r2, r5
  541734:	e1a00007 	mov	r0, r7
  541738:	eb100809 	bl	943764 <_ZNK3vox15VoxSoundPackXML12GetGroupMaskEPKcRi>
  54173c:	e59400cc 	ldr	r0, [r4, #204]
  541740:	e59d1004 	ldr	r1, [sp, #4]
  541744:	e3a02000 	mov	r2, #0	; 0x0
  541748:	eb0f3eda 	bl	9112b8 <_ZN3vox9VoxEngine15StopAllEmittersEjf>
  54174c:	e59430c4 	ldr	r3, [r4, #196]
  541750:	e3c33081 	bic	r3, r3, #129	; 0x81
  541754:	e58430c4 	str	r3, [r4, #196]
  541758:	e28dd00c 	add	sp, sp, #12	; 0xc
  54175c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  541760:	00947c10 	.word	0x00947c10
