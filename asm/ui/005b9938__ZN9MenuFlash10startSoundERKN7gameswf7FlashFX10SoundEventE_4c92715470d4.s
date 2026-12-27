/* _ZN9MenuFlash10startSoundERKN7gameswf7FlashFX10SoundEventE
 * MenuFlash::startSound(gameswf::FlashFX::SoundEvent const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18559
 * Address: 0x005b9938  Size: 0x1b8
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuFlash
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18559
 * Status: analysis listing
 */

005b9938 <_ZN9MenuFlash10startSoundERKN7gameswf7FlashFX10SoundEventE>:
  5b9938:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5b993c:	e59f4198 	ldr	r4, [pc, #408]	; 5b9adc <_ZN9MenuFlash10startSoundERKN7gameswf7FlashFX10SoundEventE+0x1a4>
  5b9940:	e59f8198 	ldr	r8, [pc, #408]	; 5b9ae0 <_ZN9MenuFlash10startSoundERKN7gameswf7FlashFX10SoundEventE+0x1a8>
  5b9944:	e3a03000 	mov	r3, #0	; 0x0
  5b9948:	e08f4004 	add	r4, pc, r4
  5b994c:	e59f5190 	ldr	r5, [pc, #400]	; 5b9ae4 <_ZN9MenuFlash10startSoundERKN7gameswf7FlashFX10SoundEventE+0x1ac>
  5b9950:	e24dd06c 	sub	sp, sp, #108	; 0x6c
  5b9954:	e1a07001 	mov	r7, r1
  5b9958:	e794a008 	ldr	sl, [r4, r8]
  5b995c:	e3e00000 	mvn	r0, #0	; 0x0
  5b9960:	e7942005 	ldr	r2, [r4, r5]
  5b9964:	e3e01000 	mvn	r1, #0	; 0x0
  5b9968:	e58d3060 	str	r3, [sp, #96]
  5b996c:	e59a6000 	ldr	r6, [sl]
  5b9970:	e2822008 	add	r2, r2, #8	; 0x8
  5b9974:	e1cd04f8 	strd	r0, [sp, #72]
  5b9978:	e1560003 	cmp	r6, r3
  5b997c:	e58d2040 	str	r2, [sp, #64]
  5b9980:	e58d3050 	str	r3, [sp, #80]
  5b9984:	e58d3054 	str	r3, [sp, #84]
  5b9988:	e58d3058 	str	r3, [sp, #88]
  5b998c:	e58d305c 	str	r3, [sp, #92]
  5b9990:	0a000036 	beq	5b9a70 <_ZN9MenuFlash10startSoundERKN7gameswf7FlashFX10SoundEventE+0x138>
  5b9994:	e597b000 	ldr	fp, [r7]
  5b9998:	e5d79008 	ldrb	r9, [r7, #8]
  5b999c:	ebfe234d 	bl	5426d8 <_ZN12SoundManager11isSuspendedEv>
  5b99a0:	e250a000 	subs	sl, r0, #0	; 0x0
  5b99a4:	0a00001f 	beq	5b9a28 <_ZN9MenuFlash10startSoundERKN7gameswf7FlashFX10SoundEventE+0xf0>
  5b99a8:	e7942005 	ldr	r2, [r4, r5]
  5b99ac:	e28d5068 	add	r5, sp, #104	; 0x68
  5b99b0:	e3a03000 	mov	r3, #0	; 0x0
  5b99b4:	e3e00000 	mvn	r0, #0	; 0x0
  5b99b8:	e2822008 	add	r2, r2, #8	; 0x8
  5b99bc:	e3e01000 	mvn	r1, #0	; 0x0
  5b99c0:	e58d3038 	str	r3, [sp, #56]
  5b99c4:	e5252050 	str	r2, [r5, #-80]!
  5b99c8:	e58d3028 	str	r3, [sp, #40]
  5b99cc:	e1cd02f0 	strd	r0, [sp, #32]
  5b99d0:	e58d302c 	str	r3, [sp, #44]
  5b99d4:	e58d3030 	str	r3, [sp, #48]
  5b99d8:	e58d3034 	str	r3, [sp, #52]
  5b99dc:	e28d6040 	add	r6, sp, #64	; 0x40
  5b99e0:	e1a01005 	mov	r1, r5
  5b99e4:	e1a00006 	mov	r0, r6
  5b99e8:	eb0d7be5 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  5b99ec:	e1a00005 	mov	r0, r5
  5b99f0:	eb0d7b80 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  5b99f4:	e7944008 	ldr	r4, [r4, r8]
  5b99f8:	e5948000 	ldr	r8, [r4]
  5b99fc:	e3580000 	cmp	r8, #0	; 0x0
  5b9a00:	0a000027 	beq	5b9aa4 <_ZN9MenuFlash10startSoundERKN7gameswf7FlashFX10SoundEventE+0x16c>
  5b9a04:	e5972004 	ldr	r2, [r7, #4]
  5b9a08:	e1a00008 	mov	r0, r8
  5b9a0c:	e1a01006 	mov	r1, r6
  5b9a10:	ebfe2281 	bl	54241c <_ZN12SoundManager9setVolumeERN3vox13EmitterHandleEf>
  5b9a14:	e1a00006 	mov	r0, r6
  5b9a18:	eb0d7b76 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  5b9a1c:	e3a00001 	mov	r0, #1	; 0x1
  5b9a20:	e28dd06c 	add	sp, sp, #108	; 0x6c
  5b9a24:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5b9a28:	eef77a00 	fconsts	s15, #112
  5b9a2c:	e28d5018 	add	r5, sp, #24	; 0x18
  5b9a30:	e3a0c001 	mov	ip, #1	; 0x1
  5b9a34:	e1a0200b 	mov	r2, fp
  5b9a38:	e5c6c13c 	strb	ip, [r6, #316]
  5b9a3c:	e1a00005 	mov	r0, r5
  5b9a40:	e1a01006 	mov	r1, r6
  5b9a44:	e1a0300a 	mov	r3, sl
  5b9a48:	ed9f7a22 	flds	s14, [pc, #136]
  5b9a4c:	e58d9000 	str	r9, [sp]
  5b9a50:	e58dc00c 	str	ip, [sp, #12]
  5b9a54:	ed8d7a02 	fsts	s14, [sp, #8]
  5b9a58:	e58da014 	str	sl, [sp, #20]
  5b9a5c:	edcd7a04 	fsts	s15, [sp, #16]
  5b9a60:	edcd7a01 	fsts	s15, [sp, #4]
  5b9a64:	ebfe1d74 	bl	54103c <_ZN12SoundManager6playExEPKcPKN6glitch4core8vector3dIfEEbffbfPFvRN3vox13EmitterHandleEPvNS8_18EmitterExternStateEE>
  5b9a68:	e5c6a13c 	strb	sl, [r6, #316]
  5b9a6c:	eaffffda 	b	5b99dc <_ZN9MenuFlash10startSoundERKN7gameswf7FlashFX10SoundEventE+0xa4>
  5b9a70:	eb0d5b18 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  5b9a74:	e59f106c 	ldr	r1, [pc, #108]	; 5b9ae8 <_ZN9MenuFlash10startSoundERKN7gameswf7FlashFX10SoundEventE+0x1b0>
  5b9a78:	e30021df 	movw	r2, #479	; 0x1df
  5b9a7c:	e3a03001 	mov	r3, #1	; 0x1
  5b9a80:	e08f1001 	add	r1, pc, r1
  5b9a84:	e1a09000 	mov	r9, r0
  5b9a88:	e3a00f56 	mov	r0, #344	; 0x158
  5b9a8c:	ebf74a06 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5b9a90:	e1a01009 	mov	r1, r9
  5b9a94:	e1a06000 	mov	r6, r0
  5b9a98:	ebfe1adc 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  5b9a9c:	e58a6000 	str	r6, [sl]
  5b9aa0:	eaffffbb 	b	5b9994 <_ZN9MenuFlash10startSoundERKN7gameswf7FlashFX10SoundEventE+0x5c>
  5b9aa4:	eb0d5b0b 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  5b9aa8:	e59f103c 	ldr	r1, [pc, #60]	; 5b9aec <_ZN9MenuFlash10startSoundERKN7gameswf7FlashFX10SoundEventE+0x1b4>
  5b9aac:	e30021df 	movw	r2, #479	; 0x1df
  5b9ab0:	e3a03001 	mov	r3, #1	; 0x1
  5b9ab4:	e08f1001 	add	r1, pc, r1
  5b9ab8:	e1a05000 	mov	r5, r0
  5b9abc:	e3a00f56 	mov	r0, #344	; 0x158
  5b9ac0:	ebf749f9 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5b9ac4:	e1a01005 	mov	r1, r5
  5b9ac8:	e1a08000 	mov	r8, r0
  5b9acc:	ebfe1acf 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  5b9ad0:	e5848000 	str	r8, [r4]
  5b9ad4:	eaffffca 	b	5b9a04 <_ZN9MenuFlash10startSoundERKN7gameswf7FlashFX10SoundEventE+0xcc>
  5b9ad8:	00000000 	.word	0x00000000
  5b9adc:	008cbb5c 	.word	0x008cbb5c
  5b9ae0:	00001ad4 	.word	0x00001ad4
  5b9ae4:	00002e28 	.word	0x00002e28
  5b9ae8:	007704b8 	.word	0x007704b8
  5b9aec:	00770484 	.word	0x00770484
