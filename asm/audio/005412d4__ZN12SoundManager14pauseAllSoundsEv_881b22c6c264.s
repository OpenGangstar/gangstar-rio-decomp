/* _ZN12SoundManager14pauseAllSoundsEv
 * SoundManager::pauseAllSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35891
 * Address: 0x005412d4  Size: 0xb8
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 35891
 * Status: analysis listing
 */

005412d4 <_ZN12SoundManager14pauseAllSoundsEv>:
  5412d4:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5412d8:	e59030c4 	ldr	r3, [r0, #196]
  5412dc:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5412e0:	e1a04000 	mov	r4, r0
  5412e4:	e3130002 	tst	r3, #2	; 0x2
  5412e8:	0a000021 	beq	541374 <_ZN12SoundManager14pauseAllSoundsEv+0xa0>
  5412ec:	e59f2094 	ldr	r2, [pc, #148]	; 541388 <_ZN12SoundManager14pauseAllSoundsEv+0xb4>
  5412f0:	e2807004 	add	r7, r0, #4	; 0x4
  5412f4:	e28d5004 	add	r5, sp, #4	; 0x4
  5412f8:	e3833080 	orr	r3, r3, #128	; 0x80
  5412fc:	e79f6002 	ldr	r6, [pc, r2]
  541300:	e58030c4 	str	r3, [r0, #196]
  541304:	e1a02005 	mov	r2, r5
  541308:	e1a00007 	mov	r0, r7
  54130c:	e5961000 	ldr	r1, [r6]
  541310:	eb100913 	bl	943764 <_ZNK3vox15VoxSoundPackXML12GetGroupMaskEPKcRi>
  541314:	e59d1004 	ldr	r1, [sp, #4]
  541318:	e3a02000 	mov	r2, #0	; 0x0
  54131c:	e59400cc 	ldr	r0, [r4, #204]
  541320:	eb0f3feb 	bl	9112d4 <_ZN3vox9VoxEngine16PauseAllEmittersEjf>
  541324:	e5961004 	ldr	r1, [r6, #4]
  541328:	e1a02005 	mov	r2, r5
  54132c:	e1a00007 	mov	r0, r7
  541330:	eb10090b 	bl	943764 <_ZNK3vox15VoxSoundPackXML12GetGroupMaskEPKcRi>
  541334:	e59d1004 	ldr	r1, [sp, #4]
  541338:	e3a02000 	mov	r2, #0	; 0x0
  54133c:	e59400cc 	ldr	r0, [r4, #204]
  541340:	eb0f3fe3 	bl	9112d4 <_ZN3vox9VoxEngine16PauseAllEmittersEjf>
  541344:	e5961008 	ldr	r1, [r6, #8]
  541348:	e1a02005 	mov	r2, r5
  54134c:	e1a00007 	mov	r0, r7
  541350:	eb100903 	bl	943764 <_ZNK3vox15VoxSoundPackXML12GetGroupMaskEPKcRi>
  541354:	e59400cc 	ldr	r0, [r4, #204]
  541358:	e59d1004 	ldr	r1, [sp, #4]
  54135c:	e3a02000 	mov	r2, #0	; 0x0
  541360:	eb0f3fdb 	bl	9112d4 <_ZN3vox9VoxEngine16PauseAllEmittersEjf>
  541364:	e59430c4 	ldr	r3, [r4, #196]
  541368:	e2033021 	and	r3, r3, #33	; 0x21
  54136c:	e3530021 	cmp	r3, #33	; 0x21
  541370:	0a000001 	beq	54137c <_ZN12SoundManager14pauseAllSoundsEv+0xa8>
  541374:	e28dd00c 	add	sp, sp, #12	; 0xc
  541378:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  54137c:	e1a00004 	mov	r0, r4
  541380:	eb0009a2 	bl	543a10 <_ZN12SoundManager9iPodPauseEv>
  541384:	eafffffa 	b	541374 <_ZN12SoundManager14pauseAllSoundsEv+0xa0>
  541388:	00948000 	.word	0x00948000
