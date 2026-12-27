/* _ZN12SoundManager13beginCutsceneEv
 * SoundManager::beginCutscene()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13946
 * Address: 0x0054286c  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 13946
 * Status: analysis listing
 */

0054286c <_ZN12SoundManager13beginCutsceneEv>:
  54286c:	e59f3068 	ldr	r3, [pc, #104]	; 5428dc <_ZN12SoundManager13beginCutsceneEv+0x70>
  542870:	e92d4010 	push	{r4, lr}
  542874:	e79f3003 	ldr	r3, [pc, r3]
  542878:	e24dd008 	sub	sp, sp, #8	; 0x8
  54287c:	e1a04000 	mov	r4, r0
  542880:	e5932000 	ldr	r2, [r3]
  542884:	e2822001 	add	r2, r2, #1	; 0x1
  542888:	e5832000 	str	r2, [r3]
  54288c:	e59030c4 	ldr	r3, [r0, #196]
  542890:	e3130010 	tst	r3, #16	; 0x10
  542894:	0a000001 	beq	5428a0 <_ZN12SoundManager13beginCutsceneEv+0x34>
  542898:	e28dd008 	add	sp, sp, #8	; 0x8
  54289c:	e8bd8010 	pop	{r4, pc}
  5428a0:	e3833010 	orr	r3, r3, #16	; 0x10
  5428a4:	e58030c4 	str	r3, [r0, #196]
  5428a8:	e59f3030 	ldr	r3, [pc, #48]	; 5428e0 <_ZN12SoundManager13beginCutsceneEv+0x74>
  5428ac:	e2800004 	add	r0, r0, #4	; 0x4
  5428b0:	e28d2004 	add	r2, sp, #4	; 0x4
  5428b4:	e79f3003 	ldr	r3, [pc, r3]
  5428b8:	e5931000 	ldr	r1, [r3]
  5428bc:	eb1003a8 	bl	943764 <_ZNK3vox15VoxSoundPackXML12GetGroupMaskEPKcRi>
  5428c0:	e59430c4 	ldr	r3, [r4, #196]
  5428c4:	e2033021 	and	r3, r3, #33	; 0x21
  5428c8:	e3530021 	cmp	r3, #33	; 0x21
  5428cc:	1afffff1 	bne	542898 <_ZN12SoundManager13beginCutsceneEv+0x2c>
  5428d0:	e1a00004 	mov	r0, r4
  5428d4:	eb00044d 	bl	543a10 <_ZN12SoundManager9iPodPauseEv>
  5428d8:	eaffffee 	b	542898 <_ZN12SoundManager13beginCutsceneEv+0x2c>
  5428dc:	00946d74 	.word	0x00946d74
  5428e0:	00946a48 	.word	0x00946a48
