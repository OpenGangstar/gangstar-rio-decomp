/* _ZN12SoundManagerD2Ev
 * SoundManager::~SoundManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6639
 * Address: 0x005408c4  Size: 0xc8
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 6639
 * Status: analysis listing
 */

005408c4 <_ZN12SoundManagerD2Ev>:
  5408c4:	e59f30b8 	ldr	r3, [pc, #184]	; 540984 <_ZN12SoundManagerD2Ev+0xc0>
  5408c8:	e59f20b8 	ldr	r2, [pc, #184]	; 540988 <_ZN12SoundManagerD2Ev+0xc4>
  5408cc:	e08f3003 	add	r3, pc, r3
  5408d0:	e92d4070 	push	{r4, r5, r6, lr}
  5408d4:	e7932002 	ldr	r2, [r3, r2]
  5408d8:	e1a05000 	mov	r5, r0
  5408dc:	e2822008 	add	r2, r2, #8	; 0x8
  5408e0:	e5802000 	str	r2, [r0]
  5408e4:	eb000163 	bl	540e78 <_ZN12SoundManager6unInitEv>
  5408e8:	e5953064 	ldr	r3, [r5, #100]
  5408ec:	e3530000 	cmp	r3, #0	; 0x0
  5408f0:	0a000011 	beq	54093c <_ZN12SoundManagerD2Ev+0x78>
  5408f4:	e5134004 	ldr	r4, [r3, #-4]
  5408f8:	e2856064 	add	r6, r5, #100	; 0x64
  5408fc:	e0844104 	add	r4, r4, r4, lsl #2
  540900:	e0834184 	add	r4, r3, r4, lsl #3
  540904:	e1530004 	cmp	r3, r4
  540908:	0a000007 	beq	54092c <_ZN12SoundManagerD2Ev+0x68>
  54090c:	e5343028 	ldr	r3, [r4, #-40]!
  540910:	e1a00004 	mov	r0, r4
  540914:	e1a0e00f 	mov	lr, pc
  540918:	e593f000 	ldr	pc, [r3]
  54091c:	e5963000 	ldr	r3, [r6]
  540920:	e1530004 	cmp	r3, r4
  540924:	1afffff8 	bne	54090c <_ZN12SoundManagerD2Ev+0x48>
  540928:	e5954064 	ldr	r4, [r5, #100]
  54092c:	e2440008 	sub	r0, r4, #8	; 0x8
  540930:	ebf92f4d 	bl	38c66c <_ZdaPv>
  540934:	e3a03000 	mov	r3, #0	; 0x0
  540938:	e5853064 	str	r3, [r5, #100]
  54093c:	e59500dc 	ldr	r0, [r5, #220]
  540940:	e3500000 	cmp	r0, #0	; 0x0
  540944:	0a000000 	beq	54094c <_ZN12SoundManagerD2Ev+0x88>
  540948:	ebf92f47 	bl	38c66c <_ZdaPv>
  54094c:	e3a03000 	mov	r3, #0	; 0x0
  540950:	e58530dc 	str	r3, [r5, #220]
  540954:	eb0008da 	bl	542cc4 <_ZN12SoundManager24destroyVehicleSoundPacksEv>
  540958:	eb0f3f6f 	bl	91071c <_ZN3vox9VoxEngine16DestroyVoxEngineEv>
  54095c:	e28500ec 	add	r0, r5, #236	; 0xec
  540960:	ebfff849 	bl	53ea8c <_ZN22RadioStationControllerD1Ev>
  540964:	e2850098 	add	r0, r5, #152	; 0x98
  540968:	eb0f5fa2 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  54096c:	e2850070 	add	r0, r5, #112	; 0x70
  540970:	eb0f5fa0 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  540974:	e2850004 	add	r0, r5, #4	; 0x4
  540978:	eb0ffb1a 	bl	93f5e8 <_ZN3vox15VoxSoundPackXMLD1Ev>
  54097c:	e1a00005 	mov	r0, r5
  540980:	e8bd8070 	pop	{r4, r5, r6, pc}
  540984:	00944bd8 	.word	0x00944bd8
  540988:	00004a34 	.word	0x00004a34
