/* _ZN9CarSounds17UpdateClutchSoundEv
 * CarSounds::UpdateClutchSound()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8566
 * Address: 0x00539794  Size: 0x17c
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8566
 * Status: analysis listing
 */

00539794 <_ZN9CarSounds17UpdateClutchSoundEv>:
  539794:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  539798:	e24dd05c 	sub	sp, sp, #92	; 0x5c
  53979c:	e1a04000 	mov	r4, r0
  5397a0:	eb0f5bcc 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  5397a4:	e5d430a0 	ldrb	r3, [r4, #160]
  5397a8:	e3530000 	cmp	r3, #0	; 0x0
  5397ac:	e1a05000 	mov	r5, r0
  5397b0:	1a000004 	bne	5397c8 <_ZN9CarSounds17UpdateClutchSoundEv+0x34>
  5397b4:	e5943848 	ldr	r3, [r4, #2120]
  5397b8:	e3530001 	cmp	r3, #1	; 0x1
  5397bc:	0a000031 	beq	539888 <_ZN9CarSounds17UpdateClutchSoundEv+0xf4>
  5397c0:	e28dd05c 	add	sp, sp, #92	; 0x5c
  5397c4:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  5397c8:	e2846e82 	add	r6, r4, #2080	; 0x820
  5397cc:	e1a01006 	mov	r1, r6
  5397d0:	eb0f5ef2 	bl	9113a0 <_ZN3vox9VoxEngine7IsValidERNS_13EmitterHandleE>
  5397d4:	e250e000 	subs	lr, r0, #0	; 0x0
  5397d8:	1a00000f 	bne	53981c <_ZN9CarSounds17UpdateClutchSoundEv+0x88>
  5397dc:	e5d4c014 	ldrb	ip, [r4, #20]
  5397e0:	e35c0000 	cmp	ip, #0	; 0x0
  5397e4:	0a000035 	beq	5398c0 <_ZN9CarSounds17UpdateClutchSoundEv+0x12c>
  5397e8:	e28d7030 	add	r7, sp, #48	; 0x30
  5397ec:	e2842e7f 	add	r2, r4, #2032	; 0x7f0
  5397f0:	e594303c 	ldr	r3, [r4, #60]
  5397f4:	e1a00007 	mov	r0, r7
  5397f8:	e2822008 	add	r2, r2, #8	; 0x8
  5397fc:	e1a01005 	mov	r1, r5
  539800:	e58de000 	str	lr, [sp]
  539804:	eb0f5df8 	bl	910fec <_ZN3vox9VoxEngine18CreateEmitterAsyncERNS_10DataHandleEiPv>
  539808:	e1a00006 	mov	r0, r6
  53980c:	e1a01007 	mov	r1, r7
  539810:	eb0f7c5b 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  539814:	e1a00007 	mov	r0, r7
  539818:	eb0f7bf6 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  53981c:	e1a00005 	mov	r0, r5
  539820:	e1a01006 	mov	r1, r6
  539824:	eb0f5edd 	bl	9113a0 <_ZN3vox9VoxEngine7IsValidERNS_13EmitterHandleE>
  539828:	e3500000 	cmp	r0, #0	; 0x0
  53982c:	0affffe0 	beq	5397b4 <_ZN9CarSounds17UpdateClutchSoundEv+0x20>
  539830:	e1a00005 	mov	r0, r5
  539834:	e1a01006 	mov	r1, r6
  539838:	e2842018 	add	r2, r4, #24	; 0x18
  53983c:	e3a03001 	mov	r3, #1	; 0x1
  539840:	e5843848 	str	r3, [r4, #2120]
  539844:	eb0f5f39 	bl	911530 <_ZN3vox9VoxEngine22Set3DEmitterParametersERNS_13EmitterHandleERKNS_22Vox3DEmitterParametersE>
  539848:	e2843d21 	add	r3, r4, #2112	; 0x840
  53984c:	ed947a03 	flds	s14, [r4, #12]
  539850:	e283300c 	add	r3, r3, #12	; 0xc
  539854:	edd37a00 	flds	s15, [r3]
  539858:	ee676a27 	fmuls	s13, s14, s15
  53985c:	e1a00005 	mov	r0, r5
  539860:	e1a01006 	mov	r1, r6
  539864:	e3a03000 	mov	r3, #0	; 0x0
  539868:	ee162a90 	fmrs	r2, s13
  53986c:	eb0f5e29 	bl	911118 <_ZN3vox9VoxEngine7SetGainERNS_13EmitterHandleEff>
  539870:	e1a00005 	mov	r0, r5
  539874:	e1a01006 	mov	r1, r6
  539878:	e3a02000 	mov	r2, #0	; 0x0
  53987c:	e3a03000 	mov	r3, #0	; 0x0
  539880:	eb0f5e62 	bl	911210 <_ZN3vox9VoxEngine4PlayERNS_13EmitterHandleEbf>
  539884:	eaffffca 	b	5397b4 <_ZN9CarSounds17UpdateClutchSoundEv+0x20>
  539888:	e2846e82 	add	r6, r4, #2080	; 0x820
  53988c:	e1a00005 	mov	r0, r5
  539890:	e1a01006 	mov	r1, r6
  539894:	eb0f5ed6 	bl	9113f4 <_ZN3vox9VoxEngine6IsDoneERNS_13EmitterHandleE>
  539898:	e3500000 	cmp	r0, #0	; 0x0
  53989c:	1a000010 	bne	5398e4 <_ZN9CarSounds17UpdateClutchSoundEv+0x150>
  5398a0:	e5943004 	ldr	r3, [r4, #4]
  5398a4:	e3530001 	cmp	r3, #1	; 0x1
  5398a8:	1affffc4 	bne	5397c0 <_ZN9CarSounds17UpdateClutchSoundEv+0x2c>
  5398ac:	e1a00005 	mov	r0, r5
  5398b0:	e1a01006 	mov	r1, r6
  5398b4:	e3a02000 	mov	r2, #0	; 0x0
  5398b8:	eb0f5e69 	bl	911264 <_ZN3vox9VoxEngine6ResumeERNS_13EmitterHandleEf>
  5398bc:	eaffffbf 	b	5397c0 <_ZN9CarSounds17UpdateClutchSoundEv+0x2c>
  5398c0:	e28d7030 	add	r7, sp, #48	; 0x30
  5398c4:	e2842e7f 	add	r2, r4, #2032	; 0x7f0
  5398c8:	e594303c 	ldr	r3, [r4, #60]
  5398cc:	e1a00007 	mov	r0, r7
  5398d0:	e2822008 	add	r2, r2, #8	; 0x8
  5398d4:	e1a01005 	mov	r1, r5
  5398d8:	e58dc000 	str	ip, [sp]
  5398dc:	eb0f5dab 	bl	910f90 <_ZN3vox9VoxEngine13CreateEmitterERNS_10DataHandleEiPv>
  5398e0:	eaffffc8 	b	539808 <_ZN9CarSounds17UpdateClutchSoundEv+0x74>
  5398e4:	e28d5008 	add	r5, sp, #8	; 0x8
  5398e8:	e1a00005 	mov	r0, r5
  5398ec:	ebff9a47 	bl	520210 <_ZN3vox13EmitterHandleC1Ev>
  5398f0:	e1a01005 	mov	r1, r5
  5398f4:	e1a00006 	mov	r0, r6
  5398f8:	eb0f7c21 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  5398fc:	e1a00005 	mov	r0, r5
  539900:	eb0f7bbc 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  539904:	e3a03000 	mov	r3, #0	; 0x0
  539908:	e5843848 	str	r3, [r4, #2120]
  53990c:	eaffffab 	b	5397c0 <_ZN9CarSounds17UpdateClutchSoundEv+0x2c>
