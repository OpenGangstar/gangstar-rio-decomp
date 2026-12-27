/* _ZN12SoundManager11endCutsceneEv
 * SoundManager::endCutscene()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34850
 * Address: 0x005428e4  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 34850
 * Status: analysis listing
 */

005428e4 <_ZN12SoundManager11endCutsceneEv>:
  5428e4:	e92d4030 	push	{r4, r5, lr}
  5428e8:	e59030c4 	ldr	r3, [r0, #196]
  5428ec:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5428f0:	e1a04000 	mov	r4, r0
  5428f4:	e3130010 	tst	r3, #16	; 0x10
  5428f8:	0a00001f 	beq	54297c <_ZN12SoundManager11endCutsceneEv+0x98>
  5428fc:	e59f30b0 	ldr	r3, [pc, #176]	; 5429b4 <_ZN12SoundManager11endCutsceneEv+0xd0>
  542900:	e79f2003 	ldr	r2, [pc, r3]
  542904:	e5923000 	ldr	r3, [r2]
  542908:	e2433001 	sub	r3, r3, #1	; 0x1
  54290c:	e5823000 	str	r3, [r2]
  542910:	e3530000 	cmp	r3, #0	; 0x0
  542914:	1a000018 	bne	54297c <_ZN12SoundManager11endCutsceneEv+0x98>
  542918:	e59030c4 	ldr	r3, [r0, #196]
  54291c:	e28d2004 	add	r2, sp, #4	; 0x4
  542920:	e59f1090 	ldr	r1, [pc, #144]	; 5429b8 <_ZN12SoundManager11endCutsceneEv+0xd4>
  542924:	e2800004 	add	r0, r0, #4	; 0x4
  542928:	e3c33010 	bic	r3, r3, #16	; 0x10
  54292c:	e2845098 	add	r5, r4, #152	; 0x98
  542930:	e58430c4 	str	r3, [r4, #196]
  542934:	e08f1001 	add	r1, pc, r1
  542938:	eb100389 	bl	943764 <_ZNK3vox15VoxSoundPackXML12GetGroupMaskEPKcRi>
  54293c:	e59400cc 	ldr	r0, [r4, #204]
  542940:	e1a01005 	mov	r1, r5
  542944:	eb0f3a95 	bl	9113a0 <_ZN3vox9VoxEngine7IsValidERNS_13EmitterHandleE>
  542948:	e3500000 	cmp	r0, #0	; 0x0
  54294c:	0a000006 	beq	54296c <_ZN12SoundManager11endCutsceneEv+0x88>
  542950:	e59430c4 	ldr	r3, [r4, #196]
  542954:	e3130001 	tst	r3, #1	; 0x1
  542958:	1a00000f 	bne	54299c <_ZN12SoundManager11endCutsceneEv+0xb8>
  54295c:	e1a01005 	mov	r1, r5
  542960:	e59400cc 	ldr	r0, [r4, #204]
  542964:	e3a02000 	mov	r2, #0	; 0x0
  542968:	eb0f3a2f 	bl	91122c <_ZN3vox9VoxEngine4StopERNS_13EmitterHandleEf>
  54296c:	e59430c4 	ldr	r3, [r4, #196]
  542970:	e2033021 	and	r3, r3, #33	; 0x21
  542974:	e3530021 	cmp	r3, #33	; 0x21
  542978:	0a000001 	beq	542984 <_ZN12SoundManager11endCutsceneEv+0xa0>
  54297c:	e28dd00c 	add	sp, sp, #12	; 0xc
  542980:	e8bd8030 	pop	{r4, r5, pc}
  542984:	e1a00004 	mov	r0, r4
  542988:	eb000430 	bl	543a50 <_ZN12SoundManager8iPodPlayEv>
  54298c:	e59430c4 	ldr	r3, [r4, #196]
  542990:	e3c33c01 	bic	r3, r3, #256	; 0x100
  542994:	e58430c4 	str	r3, [r4, #196]
  542998:	eafffff7 	b	54297c <_ZN12SoundManager11endCutsceneEv+0x98>
  54299c:	e1a01005 	mov	r1, r5
  5429a0:	e59400cc 	ldr	r0, [r4, #204]
  5429a4:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  5429a8:	e3a03000 	mov	r3, #0	; 0x0
  5429ac:	eb0f39d9 	bl	911118 <_ZN3vox9VoxEngine7SetGainERNS_13EmitterHandleEff>
  5429b0:	eaffffed 	b	54296c <_ZN12SoundManager11endCutsceneEv+0x88>
  5429b4:	00946ce8 	.word	0x00946ce8
  5429b8:	00804020 	.word	0x00804020
