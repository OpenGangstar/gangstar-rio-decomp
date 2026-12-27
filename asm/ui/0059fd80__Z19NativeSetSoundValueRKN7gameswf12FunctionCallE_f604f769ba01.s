/* _Z19NativeSetSoundValueRKN7gameswf12FunctionCallE
 * NativeSetSoundValue(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7552
 * Address: 0x0059fd80  Size: 0x198
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7552
 * Status: analysis listing
 */

0059fd80 <_Z19NativeSetSoundValueRKN7gameswf12FunctionCallE>:
  59fd80:	e92d4030 	push	{r4, r5, lr}
  59fd84:	ed2d8b02 	vstmdb	sp!, {d8}
  59fd88:	e590300c 	ldr	r3, [r0, #12]
  59fd8c:	e5902014 	ldr	r2, [r0, #20]
  59fd90:	e1a05000 	mov	r5, r0
  59fd94:	e24dd00c 	sub	sp, sp, #12	; 0xc
  59fd98:	e5933000 	ldr	r3, [r3]
  59fd9c:	e0820082 	add	r0, r2, r2, lsl #1
  59fda0:	e7d31100 	ldrb	r1, [r3, r0, lsl #2]
  59fda4:	e0830100 	add	r0, r3, r0, lsl #2
  59fda8:	e2411003 	sub	r1, r1, #3	; 0x3
  59fdac:	e6ef1071 	uxtb	r1, r1
  59fdb0:	e3510001 	cmp	r1, #1	; 0x1
  59fdb4:	83a04000 	movhi	r4, #0	; 0x0
  59fdb8:	9a000045 	bls	59fed4 <_Z19NativeSetSoundValueRKN7gameswf12FunctionCallE+0x154>
  59fdbc:	e2422001 	sub	r2, r2, #1	; 0x1
  59fdc0:	e0822082 	add	r2, r2, r2, lsl #1
  59fdc4:	e0830102 	add	r0, r3, r2, lsl #2
  59fdc8:	eb11e13a 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  59fdcc:	ec410b18 	vmov	d8, r0, r1
  59fdd0:	e59f1134 	ldr	r1, [pc, #308]	; 59ff0c <_Z19NativeSetSoundValueRKN7gameswf12FunctionCallE+0x18c>
  59fdd4:	e1a00004 	mov	r0, r4
  59fdd8:	e08f1001 	add	r1, pc, r1
  59fddc:	ebf74315 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  59fde0:	e3500000 	cmp	r0, #0	; 0x0
  59fde4:	0a000028 	beq	59fe8c <_Z19NativeSetSoundValueRKN7gameswf12FunctionCallE+0x10c>
  59fde8:	e59f1120 	ldr	r1, [pc, #288]	; 59ff10 <_Z19NativeSetSoundValueRKN7gameswf12FunctionCallE+0x190>
  59fdec:	e1a00004 	mov	r0, r4
  59fdf0:	e08f1001 	add	r1, pc, r1
  59fdf4:	ebf7430f 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  59fdf8:	e3500000 	cmp	r0, #0	; 0x0
  59fdfc:	0a00003a 	beq	59feec <_Z19NativeSetSoundValueRKN7gameswf12FunctionCallE+0x16c>
  59fe00:	e59f110c 	ldr	r1, [pc, #268]	; 59ff14 <_Z19NativeSetSoundValueRKN7gameswf12FunctionCallE+0x194>
  59fe04:	e1a00004 	mov	r0, r4
  59fe08:	e08f1001 	add	r1, pc, r1
  59fe0c:	ebf74309 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  59fe10:	e3500000 	cmp	r0, #0	; 0x0
  59fe14:	0a00000b 	beq	59fe48 <_Z19NativeSetSoundValueRKN7gameswf12FunctionCallE+0xc8>
  59fe18:	e1a0000d 	mov	r0, sp
  59fe1c:	e1a0400d 	mov	r4, sp
  59fe20:	ebfad6fe 	bl	455a20 <_ZN11PreferencesC1Ev>
  59fe24:	ebfadd27 	bl	4572c8 <_ZN11Preferences18GetDefaultFilenameEv>
  59fe28:	e1a01000 	mov	r1, r0
  59fe2c:	e1a0000d 	mov	r0, sp
  59fe30:	ebfad728 	bl	455ad8 <_ZN11Preferences13SampleAndSaveEPKc>
  59fe34:	e1a0000d 	mov	r0, sp
  59fe38:	ebfad712 	bl	455a88 <_ZN11PreferencesD1Ev>
  59fe3c:	e28dd00c 	add	sp, sp, #12	; 0xc
  59fe40:	ecbd8b02 	vldmia	sp!, {d8}
  59fe44:	e8bd8030 	pop	{r4, r5, pc}
  59fe48:	eeb78bc8 	fcvtsd	s16, d8
  59fe4c:	ebf7c3b7 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  59fe50:	ee181a10 	fmrs	r1, s16
  59fe54:	ebfe898a 	bl	542484 <_ZN12SoundManager14setMusicVolumeEf>
  59fe58:	ebf7c3b4 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  59fe5c:	ee181a10 	fmrs	r1, s16
  59fe60:	ebfe89bf 	bl	542564 <_ZN12SoundManager20setMusicOptionVolumeEf>
  59fe64:	ebf7c41c 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  59fe68:	ebf7c415 	bl	390ec4 <_ZN12StateMachine8getStateEv>
  59fe6c:	ebf995be 	bl	40556c <_ZN3glf11DynamicCastI12GSInGameMenu9StateBaseEEPT_PT0_>
  59fe70:	e3500000 	cmp	r0, #0	; 0x0
  59fe74:	0a00000c 	beq	59feac <_Z19NativeSetSoundValueRKN7gameswf12FunctionCallE+0x12c>
  59fe78:	ebf7c417 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  59fe7c:	ebf7c410 	bl	390ec4 <_ZN12StateMachine8getStateEv>
  59fe80:	ebf995b9 	bl	40556c <_ZN3glf11DynamicCastI12GSInGameMenu9StateBaseEEPT_PT0_>
  59fe84:	ebf88c5a 	bl	3c2ff4 <_ZN12GSInGameMenu19HandleSetSoundValueEv>
  59fe88:	eaffffe2 	b	59fe18 <_Z19NativeSetSoundValueRKN7gameswf12FunctionCallE+0x98>
  59fe8c:	eeb78bc8 	fcvtsd	s16, d8
  59fe90:	ebf7c3a6 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  59fe94:	ee181a10 	fmrs	r1, s16
  59fe98:	ebfe89c6 	bl	5425b8 <_ZN12SoundManager12setSfxVolumeEf>
  59fe9c:	ebf7c3a3 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  59fea0:	ee181a10 	fmrs	r1, s16
  59fea4:	ebfe89a2 	bl	542534 <_ZN12SoundManager18setSfxOptionVolumeEf>
  59fea8:	eaffffda 	b	59fe18 <_Z19NativeSetSoundValueRKN7gameswf12FunctionCallE+0x98>
  59feac:	ebf7c40a 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  59feb0:	ebf7c403 	bl	390ec4 <_ZN12StateMachine8getStateEv>
  59feb4:	ebf995c7 	bl	4055d8 <_ZN3glf11DynamicCastI6GSMain9StateBaseEEPT_PT0_>
  59feb8:	e3500000 	cmp	r0, #0	; 0x0
  59febc:	0affffd5 	beq	59fe18 <_Z19NativeSetSoundValueRKN7gameswf12FunctionCallE+0x98>
  59fec0:	ebf7c405 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  59fec4:	ebf7c3fe 	bl	390ec4 <_ZN12StateMachine8getStateEv>
  59fec8:	ebf995c2 	bl	4055d8 <_ZN3glf11DynamicCastI6GSMain9StateBaseEEPT_PT0_>
  59fecc:	ebf899f4 	bl	3c66a4 <_ZN6GSMain19HandleSetSoundValueEv>
  59fed0:	eaffffd0 	b	59fe18 <_Z19NativeSetSoundValueRKN7gameswf12FunctionCallE+0x98>
  59fed4:	eb11df8e 	bl	a17d14 <_ZNK7gameswf7ASValue6toCStrEv>
  59fed8:	e595300c 	ldr	r3, [r5, #12]
  59fedc:	e5952014 	ldr	r2, [r5, #20]
  59fee0:	e5933000 	ldr	r3, [r3]
  59fee4:	e1a04000 	mov	r4, r0
  59fee8:	eaffffb3 	b	59fdbc <_Z19NativeSetSoundValueRKN7gameswf12FunctionCallE+0x3c>
  59feec:	eeb78bc8 	fcvtsd	s16, d8
  59fef0:	ebf7c38e 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  59fef4:	ee181a10 	fmrs	r1, s16
  59fef8:	ebfe89d9 	bl	542664 <_ZN12SoundManager12setVfxVolumeEf>
  59fefc:	ebf7c38b 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  59ff00:	ee181a10 	fmrs	r1, s16
  59ff04:	ebfe8990 	bl	54254c <_ZN12SoundManager18setVfxOptionVolumeEf>
  59ff08:	eaffffc2 	b	59fe18 <_Z19NativeSetSoundValueRKN7gameswf12FunctionCallE+0x98>
  59ff0c:	007a68e0 	.word	0x007a68e0
  59ff10:	007afecc 	.word	0x007afecc
  59ff14:	007afebc 	.word	0x007afebc
