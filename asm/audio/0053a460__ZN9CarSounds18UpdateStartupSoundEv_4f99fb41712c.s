/* _ZN9CarSounds18UpdateStartupSoundEv
 * CarSounds::UpdateStartupSound()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24184
 * Address: 0x0053a460  Size: 0x17c
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24184
 * Status: analysis listing
 */

0053a460 <_ZN9CarSounds18UpdateStartupSoundEv>:
  53a460:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  53a464:	e24dd05c 	sub	sp, sp, #92	; 0x5c
  53a468:	e1a04000 	mov	r4, r0
  53a46c:	eb0f5899 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  53a470:	e5d43795 	ldrb	r3, [r4, #1941]
  53a474:	e3530000 	cmp	r3, #0	; 0x0
  53a478:	e1a05000 	mov	r5, r0
  53a47c:	1a000004 	bne	53a494 <_ZN9CarSounds18UpdateStartupSoundEv+0x34>
  53a480:	e59437e8 	ldr	r3, [r4, #2024]
  53a484:	e3530001 	cmp	r3, #1	; 0x1
  53a488:	0a000031 	beq	53a554 <_ZN9CarSounds18UpdateStartupSoundEv+0xf4>
  53a48c:	e28dd05c 	add	sp, sp, #92	; 0x5c
  53a490:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  53a494:	e2846d1f 	add	r6, r4, #1984	; 0x7c0
  53a498:	e1a01006 	mov	r1, r6
  53a49c:	eb0f5bbf 	bl	9113a0 <_ZN3vox9VoxEngine7IsValidERNS_13EmitterHandleE>
  53a4a0:	e250e000 	subs	lr, r0, #0	; 0x0
  53a4a4:	1a00000f 	bne	53a4e8 <_ZN9CarSounds18UpdateStartupSoundEv+0x88>
  53a4a8:	e5d4c014 	ldrb	ip, [r4, #20]
  53a4ac:	e35c0000 	cmp	ip, #0	; 0x0
  53a4b0:	0a000035 	beq	53a58c <_ZN9CarSounds18UpdateStartupSoundEv+0x12c>
  53a4b4:	e28d7030 	add	r7, sp, #48	; 0x30
  53a4b8:	e2842e79 	add	r2, r4, #1936	; 0x790
  53a4bc:	e5943038 	ldr	r3, [r4, #56]
  53a4c0:	e1a00007 	mov	r0, r7
  53a4c4:	e2822008 	add	r2, r2, #8	; 0x8
  53a4c8:	e1a01005 	mov	r1, r5
  53a4cc:	e58de000 	str	lr, [sp]
  53a4d0:	eb0f5ac5 	bl	910fec <_ZN3vox9VoxEngine18CreateEmitterAsyncERNS_10DataHandleEiPv>
  53a4d4:	e1a00006 	mov	r0, r6
  53a4d8:	e1a01007 	mov	r1, r7
  53a4dc:	eb0f7928 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  53a4e0:	e1a00007 	mov	r0, r7
  53a4e4:	eb0f78c3 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  53a4e8:	e1a00005 	mov	r0, r5
  53a4ec:	e1a01006 	mov	r1, r6
  53a4f0:	eb0f5baa 	bl	9113a0 <_ZN3vox9VoxEngine7IsValidERNS_13EmitterHandleE>
  53a4f4:	e3500000 	cmp	r0, #0	; 0x0
  53a4f8:	0affffe0 	beq	53a480 <_ZN9CarSounds18UpdateStartupSoundEv+0x20>
  53a4fc:	e1a00005 	mov	r0, r5
  53a500:	e1a01006 	mov	r1, r6
  53a504:	e2842018 	add	r2, r4, #24	; 0x18
  53a508:	e3a03001 	mov	r3, #1	; 0x1
  53a50c:	e58437e8 	str	r3, [r4, #2024]
  53a510:	eb0f5c06 	bl	911530 <_ZN3vox9VoxEngine22Set3DEmitterParametersERNS_13EmitterHandleERKNS_22Vox3DEmitterParametersE>
  53a514:	e2843e7e 	add	r3, r4, #2016	; 0x7e0
  53a518:	ed947a03 	flds	s14, [r4, #12]
  53a51c:	e283300c 	add	r3, r3, #12	; 0xc
  53a520:	edd37a00 	flds	s15, [r3]
  53a524:	ee676a27 	fmuls	s13, s14, s15
  53a528:	e1a00005 	mov	r0, r5
  53a52c:	e1a01006 	mov	r1, r6
  53a530:	e3a03000 	mov	r3, #0	; 0x0
  53a534:	ee162a90 	fmrs	r2, s13
  53a538:	eb0f5af6 	bl	911118 <_ZN3vox9VoxEngine7SetGainERNS_13EmitterHandleEff>
  53a53c:	e1a00005 	mov	r0, r5
  53a540:	e1a01006 	mov	r1, r6
  53a544:	e3a02000 	mov	r2, #0	; 0x0
  53a548:	e3a03000 	mov	r3, #0	; 0x0
  53a54c:	eb0f5b2f 	bl	911210 <_ZN3vox9VoxEngine4PlayERNS_13EmitterHandleEbf>
  53a550:	eaffffca 	b	53a480 <_ZN9CarSounds18UpdateStartupSoundEv+0x20>
  53a554:	e2846d1f 	add	r6, r4, #1984	; 0x7c0
  53a558:	e1a00005 	mov	r0, r5
  53a55c:	e1a01006 	mov	r1, r6
  53a560:	eb0f5ba3 	bl	9113f4 <_ZN3vox9VoxEngine6IsDoneERNS_13EmitterHandleE>
  53a564:	e3500000 	cmp	r0, #0	; 0x0
  53a568:	1a000010 	bne	53a5b0 <_ZN9CarSounds18UpdateStartupSoundEv+0x150>
  53a56c:	e5943004 	ldr	r3, [r4, #4]
  53a570:	e3530001 	cmp	r3, #1	; 0x1
  53a574:	1affffc4 	bne	53a48c <_ZN9CarSounds18UpdateStartupSoundEv+0x2c>
  53a578:	e1a00005 	mov	r0, r5
  53a57c:	e1a01006 	mov	r1, r6
  53a580:	e3a02000 	mov	r2, #0	; 0x0
  53a584:	eb0f5b36 	bl	911264 <_ZN3vox9VoxEngine6ResumeERNS_13EmitterHandleEf>
  53a588:	eaffffbf 	b	53a48c <_ZN9CarSounds18UpdateStartupSoundEv+0x2c>
  53a58c:	e28d7030 	add	r7, sp, #48	; 0x30
  53a590:	e2842e79 	add	r2, r4, #1936	; 0x790
  53a594:	e5943038 	ldr	r3, [r4, #56]
  53a598:	e1a00007 	mov	r0, r7
  53a59c:	e2822008 	add	r2, r2, #8	; 0x8
  53a5a0:	e1a01005 	mov	r1, r5
  53a5a4:	e58dc000 	str	ip, [sp]
  53a5a8:	eb0f5a78 	bl	910f90 <_ZN3vox9VoxEngine13CreateEmitterERNS_10DataHandleEiPv>
  53a5ac:	eaffffc8 	b	53a4d4 <_ZN9CarSounds18UpdateStartupSoundEv+0x74>
  53a5b0:	e28d5008 	add	r5, sp, #8	; 0x8
  53a5b4:	e1a00005 	mov	r0, r5
  53a5b8:	ebff9714 	bl	520210 <_ZN3vox13EmitterHandleC1Ev>
  53a5bc:	e1a01005 	mov	r1, r5
  53a5c0:	e1a00006 	mov	r0, r6
  53a5c4:	eb0f78ee 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  53a5c8:	e1a00005 	mov	r0, r5
  53a5cc:	eb0f7889 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  53a5d0:	e3a03000 	mov	r3, #0	; 0x0
  53a5d4:	e58437e8 	str	r3, [r4, #2024]
  53a5d8:	eaffffab 	b	53a48c <_ZN9CarSounds18UpdateStartupSoundEv+0x2c>
