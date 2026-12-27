/* _ZN12SoundManager15resumeAllSoundsEv
 * SoundManager::resumeAllSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8695
 * Address: 0x005413c8  Size: 0xfc
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 8695
 * Status: analysis listing
 */

005413c8 <_ZN12SoundManager15resumeAllSoundsEv>:
  5413c8:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5413cc:	e59030c4 	ldr	r3, [r0, #196]
  5413d0:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5413d4:	e1a04000 	mov	r4, r0
  5413d8:	e3130002 	tst	r3, #2	; 0x2
  5413dc:	0a000026 	beq	54147c <_ZN12SoundManager15resumeAllSoundsEv+0xb4>
  5413e0:	e59f20d8 	ldr	r2, [pc, #216]	; 5414c0 <_ZN12SoundManager15resumeAllSoundsEv+0xf8>
  5413e4:	e2807004 	add	r7, r0, #4	; 0x4
  5413e8:	e28d5004 	add	r5, sp, #4	; 0x4
  5413ec:	e3c33080 	bic	r3, r3, #128	; 0x80
  5413f0:	e79f6002 	ldr	r6, [pc, r2]
  5413f4:	e58030c4 	str	r3, [r0, #196]
  5413f8:	e1a02005 	mov	r2, r5
  5413fc:	e1a00007 	mov	r0, r7
  541400:	e5961000 	ldr	r1, [r6]
  541404:	eb1008d6 	bl	943764 <_ZNK3vox15VoxSoundPackXML12GetGroupMaskEPKcRi>
  541408:	e59d1004 	ldr	r1, [sp, #4]
  54140c:	e3a02000 	mov	r2, #0	; 0x0
  541410:	e59400cc 	ldr	r0, [r4, #204]
  541414:	eb0f3fb5 	bl	9112f0 <_ZN3vox9VoxEngine17ResumeAllEmittersEjf>
  541418:	e5961004 	ldr	r1, [r6, #4]
  54141c:	e1a02005 	mov	r2, r5
  541420:	e1a00007 	mov	r0, r7
  541424:	eb1008ce 	bl	943764 <_ZNK3vox15VoxSoundPackXML12GetGroupMaskEPKcRi>
  541428:	e59d1004 	ldr	r1, [sp, #4]
  54142c:	e3a02000 	mov	r2, #0	; 0x0
  541430:	e59400cc 	ldr	r0, [r4, #204]
  541434:	eb0f3fad 	bl	9112f0 <_ZN3vox9VoxEngine17ResumeAllEmittersEjf>
  541438:	e5961008 	ldr	r1, [r6, #8]
  54143c:	e1a02005 	mov	r2, r5
  541440:	e1a00007 	mov	r0, r7
  541444:	eb1008c6 	bl	943764 <_ZNK3vox15VoxSoundPackXML12GetGroupMaskEPKcRi>
  541448:	e59400cc 	ldr	r0, [r4, #204]
  54144c:	e59d1004 	ldr	r1, [sp, #4]
  541450:	e3a02000 	mov	r2, #0	; 0x0
  541454:	eb0f3fa5 	bl	9112f0 <_ZN3vox9VoxEngine17ResumeAllEmittersEjf>
  541458:	e59430c4 	ldr	r3, [r4, #196]
  54145c:	e3130001 	tst	r3, #1	; 0x1
  541460:	0a000003 	beq	541474 <_ZN12SoundManager15resumeAllSoundsEv+0xac>
  541464:	e3130020 	tst	r3, #32	; 0x20
  541468:	1a00000c 	bne	5414a0 <_ZN12SoundManager15resumeAllSoundsEv+0xd8>
  54146c:	e3130c01 	tst	r3, #256	; 0x100
  541470:	1a000003 	bne	541484 <_ZN12SoundManager15resumeAllSoundsEv+0xbc>
  541474:	e3c33c01 	bic	r3, r3, #256	; 0x100
  541478:	e58430c4 	str	r3, [r4, #196]
  54147c:	e28dd00c 	add	sp, sp, #12	; 0xc
  541480:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  541484:	e3c33001 	bic	r3, r3, #1	; 0x1
  541488:	e1a00004 	mov	r0, r4
  54148c:	e58430c4 	str	r3, [r4, #196]
  541490:	e3e01000 	mvn	r1, #0	; 0x0
  541494:	eb000848 	bl	5435bc <_ZN12SoundManager9playRadioEi>
  541498:	e59430c4 	ldr	r3, [r4, #196]
  54149c:	eafffff4 	b	541474 <_ZN12SoundManager15resumeAllSoundsEv+0xac>
  5414a0:	e2841098 	add	r1, r4, #152	; 0x98
  5414a4:	e3a02000 	mov	r2, #0	; 0x0
  5414a8:	e1a00004 	mov	r0, r4
  5414ac:	eb000004 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  5414b0:	e1a00004 	mov	r0, r4
  5414b4:	eb000965 	bl	543a50 <_ZN12SoundManager8iPodPlayEv>
  5414b8:	e59430c4 	ldr	r3, [r4, #196]
  5414bc:	eaffffec 	b	541474 <_ZN12SoundManager15resumeAllSoundsEv+0xac>
  5414c0:	00947f0c 	.word	0x00947f0c
