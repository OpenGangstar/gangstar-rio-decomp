/* _ZN12SoundManagerD1Ev
 * SoundManager::~SoundManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13986
 * Address: 0x0054098c  Size: 0xc8
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 13986
 * Status: analysis listing
 */

0054098c <_ZN12SoundManagerD1Ev>:
  54098c:	e59f30b8 	ldr	r3, [pc, #184]	; 540a4c <_ZN12SoundManagerD1Ev+0xc0>
  540990:	e59f20b8 	ldr	r2, [pc, #184]	; 540a50 <_ZN12SoundManagerD1Ev+0xc4>
  540994:	e08f3003 	add	r3, pc, r3
  540998:	e92d4070 	push	{r4, r5, r6, lr}
  54099c:	e7932002 	ldr	r2, [r3, r2]
  5409a0:	e1a05000 	mov	r5, r0
  5409a4:	e2822008 	add	r2, r2, #8	; 0x8
  5409a8:	e5802000 	str	r2, [r0]
  5409ac:	eb000131 	bl	540e78 <_ZN12SoundManager6unInitEv>
  5409b0:	e5953064 	ldr	r3, [r5, #100]
  5409b4:	e3530000 	cmp	r3, #0	; 0x0
  5409b8:	0a000011 	beq	540a04 <_ZN12SoundManagerD1Ev+0x78>
  5409bc:	e5134004 	ldr	r4, [r3, #-4]
  5409c0:	e2856064 	add	r6, r5, #100	; 0x64
  5409c4:	e0844104 	add	r4, r4, r4, lsl #2
  5409c8:	e0834184 	add	r4, r3, r4, lsl #3
  5409cc:	e1530004 	cmp	r3, r4
  5409d0:	0a000007 	beq	5409f4 <_ZN12SoundManagerD1Ev+0x68>
  5409d4:	e5343028 	ldr	r3, [r4, #-40]!
  5409d8:	e1a00004 	mov	r0, r4
  5409dc:	e1a0e00f 	mov	lr, pc
  5409e0:	e593f000 	ldr	pc, [r3]
  5409e4:	e5963000 	ldr	r3, [r6]
  5409e8:	e1530004 	cmp	r3, r4
  5409ec:	1afffff8 	bne	5409d4 <_ZN12SoundManagerD1Ev+0x48>
  5409f0:	e5954064 	ldr	r4, [r5, #100]
  5409f4:	e2440008 	sub	r0, r4, #8	; 0x8
  5409f8:	ebf92f1b 	bl	38c66c <_ZdaPv>
  5409fc:	e3a03000 	mov	r3, #0	; 0x0
  540a00:	e5853064 	str	r3, [r5, #100]
  540a04:	e59500dc 	ldr	r0, [r5, #220]
  540a08:	e3500000 	cmp	r0, #0	; 0x0
  540a0c:	0a000000 	beq	540a14 <_ZN12SoundManagerD1Ev+0x88>
  540a10:	ebf92f15 	bl	38c66c <_ZdaPv>
  540a14:	e3a03000 	mov	r3, #0	; 0x0
  540a18:	e58530dc 	str	r3, [r5, #220]
  540a1c:	eb0008a8 	bl	542cc4 <_ZN12SoundManager24destroyVehicleSoundPacksEv>
  540a20:	eb0f3f3d 	bl	91071c <_ZN3vox9VoxEngine16DestroyVoxEngineEv>
  540a24:	e28500ec 	add	r0, r5, #236	; 0xec
  540a28:	ebfff817 	bl	53ea8c <_ZN22RadioStationControllerD1Ev>
  540a2c:	e2850098 	add	r0, r5, #152	; 0x98
  540a30:	eb0f5f70 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  540a34:	e2850070 	add	r0, r5, #112	; 0x70
  540a38:	eb0f5f6e 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  540a3c:	e2850004 	add	r0, r5, #4	; 0x4
  540a40:	eb0ffae8 	bl	93f5e8 <_ZN3vox15VoxSoundPackXMLD1Ev>
  540a44:	e1a00005 	mov	r0, r5
  540a48:	e8bd8070 	pop	{r4, r5, r6, pc}
  540a4c:	00944b10 	.word	0x00944b10
  540a50:	00004a34 	.word	0x00004a34
