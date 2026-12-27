/* _Z19NativeActivateSpawnRKN7gameswf12FunctionCallE
 * NativeActivateSpawn(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27743
 * Address: 0x005b0730  Size: 0x288
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27743
 * Status: analysis listing
 */

005b0730 <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE>:
  5b0730:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5b0734:	ed2d8b02 	vstmdb	sp!, {d8}
  5b0738:	e590200c 	ldr	r2, [r0, #12]
  5b073c:	e5903014 	ldr	r3, [r0, #20]
  5b0740:	e1a05000 	mov	r5, r0
  5b0744:	e59f4238 	ldr	r4, [pc, #568]	; 5b0984 <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x254>
  5b0748:	e5922000 	ldr	r2, [r2]
  5b074c:	e0833083 	add	r3, r3, r3, lsl #1
  5b0750:	e08f4004 	add	r4, pc, r4
  5b0754:	e0820103 	add	r0, r2, r3, lsl #2
  5b0758:	eb119ed6 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  5b075c:	e5953014 	ldr	r3, [r5, #20]
  5b0760:	e595200c 	ldr	r2, [r5, #12]
  5b0764:	e2433001 	sub	r3, r3, #1	; 0x1
  5b0768:	e5922000 	ldr	r2, [r2]
  5b076c:	e0833083 	add	r3, r3, r3, lsl #1
  5b0770:	ec410b18 	vmov	d8, r0, r1
  5b0774:	e0820103 	add	r0, r2, r3, lsl #2
  5b0778:	eb119ece 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  5b077c:	eebd8bc8 	ftosizd	s16, d8
  5b0780:	ec410b17 	vmov	d7, r0, r1
  5b0784:	ee181a10 	fmrs	r1, s16
  5b0788:	eefd8bc7 	ftosizd	s17, d7
  5b078c:	e3510007 	cmp	r1, #7	; 0x7
  5b0790:	908ff101 	addls	pc, pc, r1, lsl #2
  5b0794:	ea000011 	b	5b07e0 <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0xb0>
  5b0798:	ea000006 	b	5b07b8 <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x88>
  5b079c:	ea000055 	b	5b08f8 <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x1c8>
  5b07a0:	ea000057 	b	5b0904 <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x1d4>
  5b07a4:	ea000059 	b	5b0910 <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x1e0>
  5b07a8:	ea00005b 	b	5b091c <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x1ec>
  5b07ac:	ea00005d 	b	5b0928 <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x1f8>
  5b07b0:	ea00005f 	b	5b0934 <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x204>
  5b07b4:	ea000046 	b	5b08d4 <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x1a4>
  5b07b8:	e59f31c8 	ldr	r3, [pc, #456]	; 5b0988 <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x258>
  5b07bc:	e7946003 	ldr	r6, [r4, r3]
  5b07c0:	e5963000 	ldr	r3, [r6]
  5b07c4:	e3130001 	tst	r3, #1	; 0x1
  5b07c8:	0a00005c 	beq	5b0940 <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x210>
  5b07cc:	e59f51b8 	ldr	r5, [pc, #440]	; 5b098c <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x25c>
  5b07d0:	e7940005 	ldr	r0, [r4, r5]
  5b07d4:	ee181a90 	fmrs	r1, s17
  5b07d8:	e3a02000 	mov	r2, #0	; 0x0
  5b07dc:	eb008725 	bl	5d2478 <_ZN7DayTime7setTimeEii>
  5b07e0:	ebf781bd 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5b07e4:	e5902010 	ldr	r2, [r0, #16]
  5b07e8:	e5903014 	ldr	r3, [r0, #20]
  5b07ec:	e0622003 	rsb	r2, r2, r3
  5b07f0:	e1b02122 	lsrs	r2, r2, #2
  5b07f4:	0a000013 	beq	5b0848 <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x118>
  5b07f8:	e5135004 	ldr	r5, [r3, #-4]
  5b07fc:	e3550000 	cmp	r5, #0	; 0x0
  5b0800:	0a000010 	beq	5b0848 <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x118>
  5b0804:	e5953000 	ldr	r3, [r5]
  5b0808:	e1a00005 	mov	r0, r5
  5b080c:	e1a0e00f 	mov	lr, pc
  5b0810:	e593f008 	ldr	pc, [r3, #8]
  5b0814:	e3500000 	cmp	r0, #0	; 0x0
  5b0818:	0a00000a 	beq	5b0848 <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x118>
  5b081c:	e59f316c 	ldr	r3, [pc, #364]	; 5b0990 <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x260>
  5b0820:	e7942003 	ldr	r2, [r4, r3]
  5b0824:	e1500002 	cmp	r0, r2
  5b0828:	1a000003 	bne	5b083c <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x10c>
  5b082c:	ea000006 	b	5b084c <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x11c>
  5b0830:	e7942003 	ldr	r2, [r4, r3]
  5b0834:	e1500002 	cmp	r0, r2
  5b0838:	0a000003 	beq	5b084c <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x11c>
  5b083c:	e5900004 	ldr	r0, [r0, #4]
  5b0840:	e3500000 	cmp	r0, #0	; 0x0
  5b0844:	1afffff9 	bne	5b0830 <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x100>
  5b0848:	e3a05000 	mov	r5, #0	; 0x0
  5b084c:	e3a03001 	mov	r3, #1	; 0x1
  5b0850:	e5c53012 	strb	r3, [r5, #18]
  5b0854:	ebf781a0 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5b0858:	e5902010 	ldr	r2, [r0, #16]
  5b085c:	e5903014 	ldr	r3, [r0, #20]
  5b0860:	e0622003 	rsb	r2, r2, r3
  5b0864:	e1b02122 	lsrs	r2, r2, #2
  5b0868:	0a000013 	beq	5b08bc <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x18c>
  5b086c:	e5135004 	ldr	r5, [r3, #-4]
  5b0870:	e3550000 	cmp	r5, #0	; 0x0
  5b0874:	0a000010 	beq	5b08bc <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x18c>
  5b0878:	e5953000 	ldr	r3, [r5]
  5b087c:	e1a00005 	mov	r0, r5
  5b0880:	e1a0e00f 	mov	lr, pc
  5b0884:	e593f008 	ldr	pc, [r3, #8]
  5b0888:	e3500000 	cmp	r0, #0	; 0x0
  5b088c:	0a00000a 	beq	5b08bc <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x18c>
  5b0890:	e59f30f8 	ldr	r3, [pc, #248]	; 5b0990 <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x260>
  5b0894:	e7942003 	ldr	r2, [r4, r3]
  5b0898:	e1500002 	cmp	r0, r2
  5b089c:	1a000003 	bne	5b08b0 <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x180>
  5b08a0:	ea000009 	b	5b08cc <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x19c>
  5b08a4:	e7942003 	ldr	r2, [r4, r3]
  5b08a8:	e1500002 	cmp	r0, r2
  5b08ac:	0a000006 	beq	5b08cc <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x19c>
  5b08b0:	e5900004 	ldr	r0, [r0, #4]
  5b08b4:	e3500000 	cmp	r0, #0	; 0x0
  5b08b8:	1afffff9 	bne	5b08a4 <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x174>
  5b08bc:	e3a00000 	mov	r0, #0	; 0x0
  5b08c0:	ecbd8b02 	vldmia	sp!, {d8}
  5b08c4:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  5b08c8:	eaf83905 	b	3bece4 <_ZN14GSCashShopMenu13askForClosingEv>
  5b08cc:	e1a00005 	mov	r0, r5
  5b08d0:	eafffffa 	b	5b08c0 <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x190>
  5b08d4:	e59f30b8 	ldr	r3, [pc, #184]	; 5b0994 <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x264>
  5b08d8:	e7945003 	ldr	r5, [r4, r3]
  5b08dc:	ebfc3ff5 	bl	4c08b8 <_ZN8SpawnMgr3GetEv>
  5b08e0:	e5953000 	ldr	r3, [r5]
  5b08e4:	ee181a90 	fmrs	r1, s17
  5b08e8:	e7932101 	ldr	r2, [r3, r1, lsl #2]
  5b08ec:	e30e310c 	movw	r3, #57612	; 0xe10c
  5b08f0:	e7802003 	str	r2, [r0, r3]
  5b08f4:	eaffffb9 	b	5b07e0 <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0xb0>
  5b08f8:	e59f3098 	ldr	r3, [pc, #152]	; 5b0998 <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x268>
  5b08fc:	e7945003 	ldr	r5, [r4, r3]
  5b0900:	eafffff5 	b	5b08dc <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x1ac>
  5b0904:	e59f3090 	ldr	r3, [pc, #144]	; 5b099c <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x26c>
  5b0908:	e7945003 	ldr	r5, [r4, r3]
  5b090c:	eafffff2 	b	5b08dc <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x1ac>
  5b0910:	e59f3088 	ldr	r3, [pc, #136]	; 5b09a0 <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x270>
  5b0914:	e7945003 	ldr	r5, [r4, r3]
  5b0918:	eaffffef 	b	5b08dc <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x1ac>
  5b091c:	e59f3080 	ldr	r3, [pc, #128]	; 5b09a4 <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x274>
  5b0920:	e7945003 	ldr	r5, [r4, r3]
  5b0924:	eaffffec 	b	5b08dc <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x1ac>
  5b0928:	e59f3078 	ldr	r3, [pc, #120]	; 5b09a8 <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x278>
  5b092c:	e7945003 	ldr	r5, [r4, r3]
  5b0930:	eaffffe9 	b	5b08dc <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x1ac>
  5b0934:	e59f3070 	ldr	r3, [pc, #112]	; 5b09ac <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x27c>
  5b0938:	e7945003 	ldr	r5, [r4, r3]
  5b093c:	eaffffe6 	b	5b08dc <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x1ac>
  5b0940:	e1a00006 	mov	r0, r6
  5b0944:	ebf7015b 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5b0948:	e3500000 	cmp	r0, #0	; 0x0
  5b094c:	0affff9e 	beq	5b07cc <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x9c>
  5b0950:	e59f5034 	ldr	r5, [pc, #52]	; 5b098c <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x25c>
  5b0954:	e7947005 	ldr	r7, [r4, r5]
  5b0958:	e1a00007 	mov	r0, r7
  5b095c:	eb0080bc 	bl	5d0c54 <_ZN7DayTimeC1Ev>
  5b0960:	e1a00006 	mov	r0, r6
  5b0964:	ebf70201 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  5b0968:	e59f3040 	ldr	r3, [pc, #64]	; 5b09b0 <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x280>
  5b096c:	e1a00007 	mov	r0, r7
  5b0970:	e7941003 	ldr	r1, [r4, r3]
  5b0974:	e59f3038 	ldr	r3, [pc, #56]	; 5b09b4 <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0x284>
  5b0978:	e7942003 	ldr	r2, [r4, r3]
  5b097c:	ebf70027 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5b0980:	eaffff92 	b	5b07d0 <_Z19NativeActivateSpawnRKN7gameswf12FunctionCallE+0xa0>
  5b0984:	008d4d54 	.word	0x008d4d54
  5b0988:	00002a20 	.word	0x00002a20
  5b098c:	000037d8 	.word	0x000037d8
  5b0990:	00001a18 	.word	0x00001a18
  5b0994:	00003260 	.word	0x00003260
  5b0998:	00001720 	.word	0x00001720
  5b099c:	00001e1c 	.word	0x00001e1c
  5b09a0:	000025ac 	.word	0x000025ac
  5b09a4:	000016a4 	.word	0x000016a4
  5b09a8:	000049dc 	.word	0x000049dc
  5b09ac:	000033b0 	.word	0x000033b0
  5b09b0:	00003878 	.word	0x00003878
  5b09b4:	00001838 	.word	0x00001838
