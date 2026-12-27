/* _ZNK12SoundManager15getPlaylistNameEiPc
 * SoundManager::getPlaylistName(int, char*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22739
 * Address: 0x005418d4  Size: 0x98
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 22739
 * Status: analysis listing
 */

005418d4 <_ZNK12SoundManager15getPlaylistNameEiPc>:
  5418d4:	e3710001 	cmn	r1, #1	; 0x1
  5418d8:	e92d4070 	push	{r4, r5, r6, lr}
  5418dc:	e1a04002 	mov	r4, r2
  5418e0:	ba000012 	blt	541930 <_ZNK12SoundManager15getPlaylistNameEiPc+0x5c>
  5418e4:	0a000017 	beq	541948 <_ZNK12SoundManager15getPlaylistNameEiPc+0x74>
  5418e8:	e59f3070 	ldr	r3, [pc, #112]	; 541960 <_ZNK12SoundManager15getPlaylistNameEiPc+0x8c>
  5418ec:	e79f3003 	ldr	r3, [pc, r3]
  5418f0:	e7935101 	ldr	r5, [r3, r1, lsl #2]
  5418f4:	e1a00005 	mov	r0, r5
  5418f8:	ebf8bb19 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  5418fc:	e350007f 	cmp	r0, #127	; 0x7f
  541900:	8a000003 	bhi	541914 <_ZNK12SoundManager15getPlaylistNameEiPc+0x40>
  541904:	e1a00004 	mov	r0, r4
  541908:	e1a01005 	mov	r1, r5
  54190c:	e8bd4070 	pop	{r4, r5, r6, lr}
  541910:	eaf8bccc 	b	370c48 <_ZN3glf11GlobalsBaseD1Ev-0x900>
  541914:	e1a01005 	mov	r1, r5
  541918:	e1a00004 	mov	r0, r4
  54191c:	e3a0207f 	mov	r2, #127	; 0x7f
  541920:	ebf8bda3 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  541924:	e3a03000 	mov	r3, #0	; 0x0
  541928:	e5c4307f 	strb	r3, [r4, #127]
  54192c:	e8bd8070 	pop	{r4, r5, r6, pc}
  541930:	e59f102c 	ldr	r1, [pc, #44]	; 541964 <_ZNK12SoundManager15getPlaylistNameEiPc+0x90>
  541934:	e1a00002 	mov	r0, r2
  541938:	e3a0200e 	mov	r2, #14	; 0xe
  54193c:	e08f1001 	add	r1, pc, r1
  541940:	e8bd4070 	pop	{r4, r5, r6, lr}
  541944:	eaf8bd9a 	b	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  541948:	e59f1018 	ldr	r1, [pc, #24]	; 541968 <_ZNK12SoundManager15getPlaylistNameEiPc+0x94>
  54194c:	e1a00002 	mov	r0, r2
  541950:	e3a02013 	mov	r2, #19	; 0x13
  541954:	e08f1001 	add	r1, pc, r1
  541958:	e8bd4070 	pop	{r4, r5, r6, lr}
  54195c:	eaf8bd94 	b	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  541960:	009468ac 	.word	0x009468ac
  541964:	00804fdc 	.word	0x00804fdc
  541968:	00804fd4 	.word	0x00804fd4
