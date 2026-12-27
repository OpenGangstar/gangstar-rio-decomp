/* _ZN9CarSounds17UpdateTurboSoundsEv
 * CarSounds::UpdateTurboSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34500
 * Address: 0x0053a5dc  Size: 0x4b4
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34500
 * Status: analysis listing
 */

0053a5dc <_ZN9CarSounds17UpdateTurboSoundsEv>:
  53a5dc:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  53a5e0:	ed2d8b02 	vstmdb	sp!, {d8}
  53a5e4:	e24dd0a8 	sub	sp, sp, #168	; 0xa8
  53a5e8:	e1a04000 	mov	r4, r0
  53a5ec:	eb0f5839 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  53a5f0:	e2846d22 	add	r6, r4, #2176	; 0x880
  53a5f4:	e2866008 	add	r6, r6, #8	; 0x8
  53a5f8:	e1a01006 	mov	r1, r6
  53a5fc:	e1a05000 	mov	r5, r0
  53a600:	eb0f5b66 	bl	9113a0 <_ZN3vox9VoxEngine7IsValidERNS_13EmitterHandleE>
  53a604:	e250e000 	subs	lr, r0, #0	; 0x0
  53a608:	1a00002c 	bne	53a6c0 <_ZN9CarSounds17UpdateTurboSoundsEv+0xe4>
  53a60c:	e5d4c014 	ldrb	ip, [r4, #20]
  53a610:	e35c0000 	cmp	ip, #0	; 0x0
  53a614:	1a0000d8 	bne	53a97c <_ZN9CarSounds17UpdateTurboSoundsEv+0x3a0>
  53a618:	e28d7080 	add	r7, sp, #128	; 0x80
  53a61c:	e594303c 	ldr	r3, [r4, #60]
  53a620:	e1a00007 	mov	r0, r7
  53a624:	e1a01005 	mov	r1, r5
  53a628:	e2842e86 	add	r2, r4, #2144	; 0x860
  53a62c:	e58dc000 	str	ip, [sp]
  53a630:	eb0f5a56 	bl	910f90 <_ZN3vox9VoxEngine13CreateEmitterERNS_10DataHandleEiPv>
  53a634:	e1a01007 	mov	r1, r7
  53a638:	e1a00006 	mov	r0, r6
  53a63c:	eb0f78d0 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  53a640:	e1a00007 	mov	r0, r7
  53a644:	eb0f786b 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  53a648:	e1a00005 	mov	r0, r5
  53a64c:	e1a01006 	mov	r1, r6
  53a650:	eb0f5b52 	bl	9113a0 <_ZN3vox9VoxEngine7IsValidERNS_13EmitterHandleE>
  53a654:	e3500000 	cmp	r0, #0	; 0x0
  53a658:	1a000014 	bne	53a6b0 <_ZN9CarSounds17UpdateTurboSoundsEv+0xd4>
  53a65c:	e5d438c4 	ldrb	r3, [r4, #2244]
  53a660:	e3530000 	cmp	r3, #0	; 0x0
  53a664:	1a000044 	bne	53a77c <_ZN9CarSounds17UpdateTurboSoundsEv+0x1a0>
  53a668:	e5943924 	ldr	r3, [r4, #2340]
  53a66c:	e3530000 	cmp	r3, #0	; 0x0
  53a670:	da00000b 	ble	53a6a4 <_ZN9CarSounds17UpdateTurboSoundsEv+0xc8>
  53a674:	e59429c8 	ldr	r2, [r4, #2504]
  53a678:	e3520000 	cmp	r2, #0	; 0x0
  53a67c:	ba00007a 	blt	53a86c <_ZN9CarSounds17UpdateTurboSoundsEv+0x290>
  53a680:	e2846e9a 	add	r6, r4, #2464	; 0x9a0
  53a684:	e1a00005 	mov	r0, r5
  53a688:	e1a01006 	mov	r1, r6
  53a68c:	eb0f5b58 	bl	9113f4 <_ZN3vox9VoxEngine6IsDoneERNS_13EmitterHandleE>
  53a690:	e3500000 	cmp	r0, #0	; 0x0
  53a694:	1a0000cd 	bne	53a9d0 <_ZN9CarSounds17UpdateTurboSoundsEv+0x3f4>
  53a698:	e5943004 	ldr	r3, [r4, #4]
  53a69c:	e3530001 	cmp	r3, #1	; 0x1
  53a6a0:	0a0000c5 	beq	53a9bc <_ZN9CarSounds17UpdateTurboSoundsEv+0x3e0>
  53a6a4:	e28dd0a8 	add	sp, sp, #168	; 0xa8
  53a6a8:	ecbd8b02 	vldmia	sp!, {d8}
  53a6ac:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  53a6b0:	e1a00005 	mov	r0, r5
  53a6b4:	e1a01006 	mov	r1, r6
  53a6b8:	e2842018 	add	r2, r4, #24	; 0x18
  53a6bc:	eb0f5b9b 	bl	911530 <_ZN3vox9VoxEngine22Set3DEmitterParametersERNS_13EmitterHandleERKNS_22Vox3DEmitterParametersE>
  53a6c0:	e2841e8b 	add	r1, r4, #2224	; 0x8b0
  53a6c4:	ed947a03 	flds	s14, [r4, #12]
  53a6c8:	e2811008 	add	r1, r1, #8	; 0x8
  53a6cc:	edd17a00 	flds	s15, [r1]
  53a6d0:	ee677a27 	fmuls	s15, s14, s15
  53a6d4:	e59428bc 	ldr	r2, [r4, #2236]
  53a6d8:	e5943854 	ldr	r3, [r4, #2132]
  53a6dc:	e1530002 	cmp	r3, r2
  53a6e0:	ae172a90 	fmrsge	r2, s15
  53a6e4:	aa000003 	bge	53a6f8 <_ZN9CarSounds17UpdateTurboSoundsEv+0x11c>
  53a6e8:	e59418c0 	ldr	r1, [r4, #2240]
  53a6ec:	e1530001 	cmp	r3, r1
  53a6f0:	d3a02000 	movle	r2, #0	; 0x0
  53a6f4:	ca0000a8 	bgt	53a99c <_ZN9CarSounds17UpdateTurboSoundsEv+0x3c0>
  53a6f8:	e59418b4 	ldr	r1, [r4, #2228]
  53a6fc:	ee073a90 	fmsr	s15, r3
  53a700:	ee071a10 	fmsr	s14, r1
  53a704:	eef86ae7 	fsitos	s13, s15
  53a708:	e2841e8b 	add	r1, r4, #2224	; 0x8b0
  53a70c:	edd17a00 	flds	s15, [r1]
  53a710:	e3a03000 	mov	r3, #0	; 0x0
  53a714:	e1a00005 	mov	r0, r5
  53a718:	e1a01006 	mov	r1, r6
  53a71c:	eeb87ac7 	fsitos	s14, s14
  53a720:	ee868a87 	fdivs	s16, s13, s14
  53a724:	eeb77a00 	fconsts	s14, #112
  53a728:	ee377a48 	fsubs	s14, s14, s16
  53a72c:	ee078a27 	fmacs	s16, s14, s15
  53a730:	eb0f5a78 	bl	911118 <_ZN3vox9VoxEngine7SetGainERNS_13EmitterHandleEff>
  53a734:	e1a00005 	mov	r0, r5
  53a738:	e1a01006 	mov	r1, r6
  53a73c:	e5943010 	ldr	r3, [r4, #16]
  53a740:	ee182a10 	fmrs	r2, s16
  53a744:	eb0f5a8a 	bl	911174 <_ZN3vox9VoxEngine8SetPitchERNS_13EmitterHandleEff>
  53a748:	e1a00005 	mov	r0, r5
  53a74c:	e1a01006 	mov	r1, r6
  53a750:	eb0f5b20 	bl	9113d8 <_ZN3vox9VoxEngine9IsPlayingERNS_13EmitterHandleE>
  53a754:	e3500000 	cmp	r0, #0	; 0x0
  53a758:	1affffbf 	bne	53a65c <_ZN9CarSounds17UpdateTurboSoundsEv+0x80>
  53a75c:	e3a03000 	mov	r3, #0	; 0x0
  53a760:	e1a01006 	mov	r1, r6
  53a764:	e1a00005 	mov	r0, r5
  53a768:	e3a02001 	mov	r2, #1	; 0x1
  53a76c:	eb0f5aa7 	bl	911210 <_ZN3vox9VoxEngine4PlayERNS_13EmitterHandleEbf>
  53a770:	e5d438c4 	ldrb	r3, [r4, #2244]
  53a774:	e3530000 	cmp	r3, #0	; 0x0
  53a778:	0affffba 	beq	53a668 <_ZN9CarSounds17UpdateTurboSoundsEv+0x8c>
  53a77c:	e2846e8f 	add	r6, r4, #2288	; 0x8f0
  53a780:	e1a00005 	mov	r0, r5
  53a784:	e1a01006 	mov	r1, r6
  53a788:	eb0f5b04 	bl	9113a0 <_ZN3vox9VoxEngine7IsValidERNS_13EmitterHandleE>
  53a78c:	e250e000 	subs	lr, r0, #0	; 0x0
  53a790:	1a000018 	bne	53a7f8 <_ZN9CarSounds17UpdateTurboSoundsEv+0x21c>
  53a794:	e5d4c014 	ldrb	ip, [r4, #20]
  53a798:	e35c0000 	cmp	ip, #0	; 0x0
  53a79c:	0a000096 	beq	53a9fc <_ZN9CarSounds17UpdateTurboSoundsEv+0x420>
  53a7a0:	e28d7058 	add	r7, sp, #88	; 0x58
  53a7a4:	e2842d23 	add	r2, r4, #2240	; 0x8c0
  53a7a8:	e594303c 	ldr	r3, [r4, #60]
  53a7ac:	e1a00007 	mov	r0, r7
  53a7b0:	e2822008 	add	r2, r2, #8	; 0x8
  53a7b4:	e1a01005 	mov	r1, r5
  53a7b8:	e58de000 	str	lr, [sp]
  53a7bc:	eb0f5a0a 	bl	910fec <_ZN3vox9VoxEngine18CreateEmitterAsyncERNS_10DataHandleEiPv>
  53a7c0:	e1a01007 	mov	r1, r7
  53a7c4:	e1a00006 	mov	r0, r6
  53a7c8:	eb0f786d 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  53a7cc:	e1a00007 	mov	r0, r7
  53a7d0:	eb0f7808 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  53a7d4:	e1a00005 	mov	r0, r5
  53a7d8:	e1a01006 	mov	r1, r6
  53a7dc:	eb0f5aef 	bl	9113a0 <_ZN3vox9VoxEngine7IsValidERNS_13EmitterHandleE>
  53a7e0:	e3500000 	cmp	r0, #0	; 0x0
  53a7e4:	0affff9f 	beq	53a668 <_ZN9CarSounds17UpdateTurboSoundsEv+0x8c>
  53a7e8:	e1a00005 	mov	r0, r5
  53a7ec:	e1a01006 	mov	r1, r6
  53a7f0:	e2842018 	add	r2, r4, #24	; 0x18
  53a7f4:	eb0f5b4d 	bl	911530 <_ZN3vox9VoxEngine22Set3DEmitterParametersERNS_13EmitterHandleERKNS_22Vox3DEmitterParametersE>
  53a7f8:	e2841e91 	add	r1, r4, #2320	; 0x910
  53a7fc:	ed947a03 	flds	s14, [r4, #12]
  53a800:	e2811008 	add	r1, r1, #8	; 0x8
  53a804:	edd17a00 	flds	s15, [r1]
  53a808:	ee677a27 	fmuls	s15, s14, s15
  53a80c:	e594291c 	ldr	r2, [r4, #2332]
  53a810:	e5943854 	ldr	r3, [r4, #2132]
  53a814:	e1530002 	cmp	r3, r2
  53a818:	ae172a90 	fmrsge	r2, s15
  53a81c:	aa000003 	bge	53a830 <_ZN9CarSounds17UpdateTurboSoundsEv+0x254>
  53a820:	e5941920 	ldr	r1, [r4, #2336]
  53a824:	e1530001 	cmp	r3, r1
  53a828:	d3a02000 	movle	r2, #0	; 0x0
  53a82c:	ca00008f 	bgt	53aa70 <_ZN9CarSounds17UpdateTurboSoundsEv+0x494>
  53a830:	e3a03000 	mov	r3, #0	; 0x0
  53a834:	e1a00005 	mov	r0, r5
  53a838:	e1a01006 	mov	r1, r6
  53a83c:	eb0f5a35 	bl	911118 <_ZN3vox9VoxEngine7SetGainERNS_13EmitterHandleEff>
  53a840:	e1a00005 	mov	r0, r5
  53a844:	e1a01006 	mov	r1, r6
  53a848:	eb0f5ae2 	bl	9113d8 <_ZN3vox9VoxEngine9IsPlayingERNS_13EmitterHandleE>
  53a84c:	e3500000 	cmp	r0, #0	; 0x0
  53a850:	1affff84 	bne	53a668 <_ZN9CarSounds17UpdateTurboSoundsEv+0x8c>
  53a854:	e1a01006 	mov	r1, r6
  53a858:	e1a00005 	mov	r0, r5
  53a85c:	e3a02001 	mov	r2, #1	; 0x1
  53a860:	e3a03000 	mov	r3, #0	; 0x0
  53a864:	eb0f5a69 	bl	911210 <_ZN3vox9VoxEngine4PlayERNS_13EmitterHandleEbf>
  53a868:	eaffff7e 	b	53a668 <_ZN9CarSounds17UpdateTurboSoundsEv+0x8c>
  53a86c:	e5942054 	ldr	r2, [r4, #84]
  53a870:	e3520000 	cmp	r2, #0	; 0x0
  53a874:	1affff8a 	bne	53a6a4 <_ZN9CarSounds17UpdateTurboSoundsEv+0xc8>
  53a878:	e5942058 	ldr	r2, [r4, #88]
  53a87c:	e3520000 	cmp	r2, #0	; 0x0
  53a880:	daffff87 	ble	53a6a4 <_ZN9CarSounds17UpdateTurboSoundsEv+0xc8>
  53a884:	e59419cc 	ldr	r1, [r4, #2508]
  53a888:	e5942858 	ldr	r2, [r4, #2136]
  53a88c:	e5910000 	ldr	r0, [r1]
  53a890:	e1520000 	cmp	r2, r0
  53a894:	daffff82 	ble	53a6a4 <_ZN9CarSounds17UpdateTurboSoundsEv+0xc8>
  53a898:	e7910103 	ldr	r0, [r1, r3, lsl #2]
  53a89c:	e1520000 	cmp	r2, r0
  53a8a0:	aaffff7f 	bge	53a6a4 <_ZN9CarSounds17UpdateTurboSoundsEv+0xc8>
  53a8a4:	e5910004 	ldr	r0, [r1, #4]
  53a8a8:	e2811004 	add	r1, r1, #4	; 0x4
  53a8ac:	e1520000 	cmp	r2, r0
  53a8b0:	da000002 	ble	53a8c0 <_ZN9CarSounds17UpdateTurboSoundsEv+0x2e4>
  53a8b4:	e3530001 	cmp	r3, #1	; 0x1
  53a8b8:	13a06001 	movne	r6, #1	; 0x1
  53a8bc:	1a000059 	bne	53aa28 <_ZN9CarSounds17UpdateTurboSoundsEv+0x44c>
  53a8c0:	e3a06000 	mov	r6, #0	; 0x0
  53a8c4:	e5d4c014 	ldrb	ip, [r4, #20]
  53a8c8:	e2848e9a 	add	r8, r4, #2464	; 0x9a0
  53a8cc:	e35c0000 	cmp	ip, #0	; 0x0
  53a8d0:	0a00005a 	beq	53aa40 <_ZN9CarSounds17UpdateTurboSoundsEv+0x464>
  53a8d4:	e0862106 	add	r2, r6, r6, lsl #2
  53a8d8:	e28d7030 	add	r7, sp, #48	; 0x30
  53a8dc:	e594303c 	ldr	r3, [r4, #60]
  53a8e0:	e1a01005 	mov	r1, r5
  53a8e4:	e1a02182 	lsl	r2, r2, #3
  53a8e8:	e1a00007 	mov	r0, r7
  53a8ec:	e2822e92 	add	r2, r2, #2336	; 0x920
  53a8f0:	e3a0c000 	mov	ip, #0	; 0x0
  53a8f4:	e2822008 	add	r2, r2, #8	; 0x8
  53a8f8:	e58dc000 	str	ip, [sp]
  53a8fc:	e0842002 	add	r2, r4, r2
  53a900:	eb0f59b9 	bl	910fec <_ZN3vox9VoxEngine18CreateEmitterAsyncERNS_10DataHandleEiPv>
  53a904:	e1a01007 	mov	r1, r7
  53a908:	e1a00008 	mov	r0, r8
  53a90c:	eb0f781c 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  53a910:	e1a00007 	mov	r0, r7
  53a914:	eb0f77b7 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  53a918:	e1a00005 	mov	r0, r5
  53a91c:	e1a01008 	mov	r1, r8
  53a920:	eb0f5a9e 	bl	9113a0 <_ZN3vox9VoxEngine7IsValidERNS_13EmitterHandleE>
  53a924:	e3500000 	cmp	r0, #0	; 0x0
  53a928:	0affff5d 	beq	53a6a4 <_ZN9CarSounds17UpdateTurboSoundsEv+0xc8>
  53a92c:	e1a00005 	mov	r0, r5
  53a930:	e1a01008 	mov	r1, r8
  53a934:	e2842018 	add	r2, r4, #24	; 0x18
  53a938:	eb0f5afc 	bl	911530 <_ZN3vox9VoxEngine22Set3DEmitterParametersERNS_13EmitterHandleERKNS_22Vox3DEmitterParametersE>
  53a93c:	ed947a03 	flds	s14, [r4, #12]
  53a940:	e2843e9d 	add	r3, r4, #2512	; 0x9d0
  53a944:	edd37a00 	flds	s15, [r3]
  53a948:	ee676a27 	fmuls	s13, s14, s15
  53a94c:	e3a03000 	mov	r3, #0	; 0x0
  53a950:	e1a00005 	mov	r0, r5
  53a954:	e1a01008 	mov	r1, r8
  53a958:	ee162a90 	fmrs	r2, s13
  53a95c:	eb0f59ed 	bl	911118 <_ZN3vox9VoxEngine7SetGainERNS_13EmitterHandleEff>
  53a960:	e1a00005 	mov	r0, r5
  53a964:	e1a01008 	mov	r1, r8
  53a968:	e3a02000 	mov	r2, #0	; 0x0
  53a96c:	e3a03000 	mov	r3, #0	; 0x0
  53a970:	eb0f5a26 	bl	911210 <_ZN3vox9VoxEngine4PlayERNS_13EmitterHandleEbf>
  53a974:	e58469c8 	str	r6, [r4, #2504]
  53a978:	eaffff49 	b	53a6a4 <_ZN9CarSounds17UpdateTurboSoundsEv+0xc8>
  53a97c:	e28d7080 	add	r7, sp, #128	; 0x80
  53a980:	e594303c 	ldr	r3, [r4, #60]
  53a984:	e1a00007 	mov	r0, r7
  53a988:	e1a01005 	mov	r1, r5
  53a98c:	e2842e86 	add	r2, r4, #2144	; 0x860
  53a990:	e58de000 	str	lr, [sp]
  53a994:	eb0f5994 	bl	910fec <_ZN3vox9VoxEngine18CreateEmitterAsyncERNS_10DataHandleEiPv>
  53a998:	eaffff25 	b	53a634 <_ZN9CarSounds17UpdateTurboSoundsEv+0x58>
  53a99c:	e1a00004 	mov	r0, r4
  53a9a0:	edcd7a01 	fsts	s15, [sp, #4]
  53a9a4:	eddf7a38 	flds	s15, [pc, #224]
  53a9a8:	edcd7a00 	fsts	s15, [sp]
  53a9ac:	ebfff8cf 	bl	538cf0 <_ZN9CarSounds20InterpolateFlatEndedEiiiff>
  53a9b0:	e5943854 	ldr	r3, [r4, #2132]
  53a9b4:	e1a02000 	mov	r2, r0
  53a9b8:	eaffff4e 	b	53a6f8 <_ZN9CarSounds17UpdateTurboSoundsEv+0x11c>
  53a9bc:	e1a00005 	mov	r0, r5
  53a9c0:	e1a01006 	mov	r1, r6
  53a9c4:	e3a02000 	mov	r2, #0	; 0x0
  53a9c8:	eb0f5a25 	bl	911264 <_ZN3vox9VoxEngine6ResumeERNS_13EmitterHandleEf>
  53a9cc:	eaffff34 	b	53a6a4 <_ZN9CarSounds17UpdateTurboSoundsEv+0xc8>
  53a9d0:	e28d5008 	add	r5, sp, #8	; 0x8
  53a9d4:	e1a00005 	mov	r0, r5
  53a9d8:	ebff960c 	bl	520210 <_ZN3vox13EmitterHandleC1Ev>
  53a9dc:	e1a01005 	mov	r1, r5
  53a9e0:	e1a00006 	mov	r0, r6
  53a9e4:	eb0f77e6 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  53a9e8:	e1a00005 	mov	r0, r5
  53a9ec:	eb0f7781 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  53a9f0:	e3e03000 	mvn	r3, #0	; 0x0
  53a9f4:	e58439c8 	str	r3, [r4, #2504]
  53a9f8:	eaffff29 	b	53a6a4 <_ZN9CarSounds17UpdateTurboSoundsEv+0xc8>
  53a9fc:	e28d7058 	add	r7, sp, #88	; 0x58
  53aa00:	e2842d23 	add	r2, r4, #2240	; 0x8c0
  53aa04:	e594303c 	ldr	r3, [r4, #60]
  53aa08:	e1a00007 	mov	r0, r7
  53aa0c:	e2822008 	add	r2, r2, #8	; 0x8
  53aa10:	e1a01005 	mov	r1, r5
  53aa14:	e58dc000 	str	ip, [sp]
  53aa18:	eb0f595c 	bl	910f90 <_ZN3vox9VoxEngine13CreateEmitterERNS_10DataHandleEiPv>
  53aa1c:	eaffff67 	b	53a7c0 <_ZN9CarSounds17UpdateTurboSoundsEv+0x1e4>
  53aa20:	e1560003 	cmp	r6, r3
  53aa24:	0a000003 	beq	53aa38 <_ZN9CarSounds17UpdateTurboSoundsEv+0x45c>
  53aa28:	e5b10004 	ldr	r0, [r1, #4]!
  53aa2c:	e2866001 	add	r6, r6, #1	; 0x1
  53aa30:	e1520000 	cmp	r2, r0
  53aa34:	cafffff9 	bgt	53aa20 <_ZN9CarSounds17UpdateTurboSoundsEv+0x444>
  53aa38:	e2466001 	sub	r6, r6, #1	; 0x1
  53aa3c:	eaffffa0 	b	53a8c4 <_ZN9CarSounds17UpdateTurboSoundsEv+0x2e8>
  53aa40:	e0862106 	add	r2, r6, r6, lsl #2
  53aa44:	e28d7030 	add	r7, sp, #48	; 0x30
  53aa48:	e594303c 	ldr	r3, [r4, #60]
  53aa4c:	e1a01005 	mov	r1, r5
  53aa50:	e1a02182 	lsl	r2, r2, #3
  53aa54:	e1a00007 	mov	r0, r7
  53aa58:	e2822e92 	add	r2, r2, #2336	; 0x920
  53aa5c:	e58dc000 	str	ip, [sp]
  53aa60:	e2822008 	add	r2, r2, #8	; 0x8
  53aa64:	e0842002 	add	r2, r4, r2
  53aa68:	eb0f5948 	bl	910f90 <_ZN3vox9VoxEngine13CreateEmitterERNS_10DataHandleEiPv>
  53aa6c:	eaffffa4 	b	53a904 <_ZN9CarSounds17UpdateTurboSoundsEv+0x328>
  53aa70:	e1a00004 	mov	r0, r4
  53aa74:	edcd7a01 	fsts	s15, [sp, #4]
  53aa78:	eddf7a03 	flds	s15, [pc, #12]
  53aa7c:	edcd7a00 	fsts	s15, [sp]
  53aa80:	ebfff89a 	bl	538cf0 <_ZN9CarSounds20InterpolateFlatEndedEiiiff>
  53aa84:	e1a02000 	mov	r2, r0
  53aa88:	eaffff68 	b	53a830 <_ZN9CarSounds17UpdateTurboSoundsEv+0x254>
  53aa8c:	00000000 	.word	0x00000000
