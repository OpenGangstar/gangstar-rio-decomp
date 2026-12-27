/* _ZN8Airplane14setTransparentEbf
 * Airplane::setTransparent(bool, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19118
 * Address: 0x004d77f4  Size: 0x20c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Airplane; source candidate from embedded path
 * Source file candidate: Airplane.cpp
 * Section: .text
 * Alias symbol indices: 19118
 * Status: analysis listing
 */

004d77f4 <_ZN8Airplane14setTransparentEbf>:
  4d77f4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4d77f8:	ed2d8b02 	vstmdb	sp!, {d8}
  4d77fc:	e2515000 	subs	r5, r1, #0	; 0x0
  4d7800:	ee082a10 	fmsr	s16, r2
  4d7804:	e24dd010 	sub	sp, sp, #16	; 0x10
  4d7808:	e1a04000 	mov	r4, r0
  4d780c:	1a00003e 	bne	4d790c <_ZN8Airplane14setTransparentEbf+0x118>
  4d7810:	eeb78a00 	fconsts	s16, #112
  4d7814:	e59f81ac 	ldr	r8, [pc, #428]	; 4d79c8 <_ZN8Airplane14setTransparentEbf+0x1d4>
  4d7818:	e08f8008 	add	r8, pc, r8
  4d781c:	e5d436c2 	ldrb	r3, [r4, #1730]
  4d7820:	e1530005 	cmp	r3, r5
  4d7824:	0a000020 	beq	4d78ac <_ZN8Airplane14setTransparentEbf+0xb8>
  4d7828:	e5947024 	ldr	r7, [r4, #36]
  4d782c:	ebfae765 	bl	3915c8 <_Z14GetVideoDriverv>
  4d7830:	e59f2194 	ldr	r2, [pc, #404]	; 4d79cc <_ZN8Airplane14setTransparentEbf+0x1d8>
  4d7834:	e28d6008 	add	r6, sp, #8	; 0x8
  4d7838:	e1a01007 	mov	r1, r7
  4d783c:	e08f2002 	add	r2, pc, r2
  4d7840:	e1a03000 	mov	r3, r0
  4d7844:	e1a00006 	mov	r0, r6
  4d7848:	eb0bda3f 	bl	7ce14c <_ZN6glitch7collada14CRootSceneNode11getMaterialEPKcPNS_5video12IVideoDriverE>
  4d784c:	e59d7008 	ldr	r7, [sp, #8]
  4d7850:	e3570000 	cmp	r7, #0	; 0x0
  4d7854:	0a000012 	beq	4d78a4 <_ZN8Airplane14setTransparentEbf+0xb0>
  4d7858:	e5970004 	ldr	r0, [r7, #4]
  4d785c:	e3500000 	cmp	r0, #0	; 0x0
  4d7860:	0a000044 	beq	4d7978 <_ZN8Airplane14setTransparentEbf+0x184>
  4d7864:	e1a01008 	mov	r1, r8
  4d7868:	eb09da17 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  4d786c:	e35000ff 	cmp	r0, #255	; 0xff
  4d7870:	e1a07000 	mov	r7, r0
  4d7874:	0a00000a 	beq	4d78a4 <_ZN8Airplane14setTransparentEbf+0xb0>
  4d7878:	e59f3150 	ldr	r3, [pc, #336]	; 4d79d0 <_ZN8Airplane14setTransparentEbf+0x1dc>
  4d787c:	e79f3003 	ldr	r3, [pc, r3]
  4d7880:	e5933000 	ldr	r3, [r3]
  4d7884:	e5d33109 	ldrb	r3, [r3, #265]
  4d7888:	e3530000 	cmp	r3, #0	; 0x0
  4d788c:	e59d3008 	ldr	r3, [sp, #8]
  4d7890:	02807006 	addeq	r7, r0, #6	; 0x6
  4d7894:	06ef7077 	uxtbeq	r7, r7
  4d7898:	e3530000 	cmp	r3, #0	; 0x0
  4d789c:	0a00002a 	beq	4d794c <_ZN8Airplane14setTransparentEbf+0x158>
  4d78a0:	e5c37008 	strb	r7, [r3, #8]
  4d78a4:	e1a00006 	mov	r0, r6
  4d78a8:	ebfc745d 	bl	3f4a24 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  4d78ac:	e59f1120 	ldr	r1, [pc, #288]	; 4d79d4 <_ZN8Airplane14setTransparentEbf+0x1e0>
  4d78b0:	e28d6004 	add	r6, sp, #4	; 0x4
  4d78b4:	e5947024 	ldr	r7, [r4, #36]
  4d78b8:	e1a00006 	mov	r0, r6
  4d78bc:	e08f1001 	add	r1, pc, r1
  4d78c0:	e28d200c 	add	r2, sp, #12	; 0xc
  4d78c4:	ebfc75df 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  4d78c8:	e1a01006 	mov	r1, r6
  4d78cc:	e1a00007 	mov	r0, r7
  4d78d0:	ee182a10 	fmrs	r2, s16
  4d78d4:	ebfb4778 	bl	3a96bc <_ZN9GS3DStuff8SetAlphaEPN6glitch5scene10ISceneNodeESbIcSt11char_traitsIcE13GameAllocatorIcEEf>
  4d78d8:	e59d6004 	ldr	r6, [sp, #4]
  4d78dc:	e59f30f4 	ldr	r3, [pc, #244]	; 4d79d8 <_ZN8Airplane14setTransparentEbf+0x1e4>
  4d78e0:	e246600c 	sub	r6, r6, #12	; 0xc
  4d78e4:	e79f3003 	ldr	r3, [pc, r3]
  4d78e8:	e1560003 	cmp	r6, r3
  4d78ec:	1a00002b 	bne	4d79a0 <_ZN8Airplane14setTransparentEbf+0x1ac>
  4d78f0:	e1a00004 	mov	r0, r4
  4d78f4:	e1a01005 	mov	r1, r5
  4d78f8:	ee182a10 	fmrs	r2, s16
  4d78fc:	eb0539f4 	bl	6260d4 <_ZN7Vehicle14setTransparentEbf>
  4d7900:	e28dd010 	add	sp, sp, #16	; 0x10
  4d7904:	ecbd8b02 	vldmia	sp!, {d8}
  4d7908:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4d790c:	eef77a00 	fconsts	s15, #112
  4d7910:	eeb48ae7 	fcmpes	s16, s15
  4d7914:	eef1fa10 	fmstat
  4d7918:	c59f80bc 	ldrgt	r8, [pc, #188]	; 4d79dc <_ZN8Airplane14setTransparentEbf+0x1e8>
  4d791c:	ceb08a67 	fcpysgt	s16, s15
  4d7920:	c08f8008 	addgt	r8, pc, r8
  4d7924:	caffffbc 	bgt	4d781c <_ZN8Airplane14setTransparentEbf+0x28>
  4d7928:	eeb58ac0 	fcmpezs	s16
  4d792c:	eef1fa10 	fmstat
  4d7930:	459f80a8 	ldrmi	r8, [pc, #168]	; 4d79e0 <_ZN8Airplane14setTransparentEbf+0x1ec>
  4d7934:	4d9f8a22 	fldsmi	s16, [pc, #136]
  4d7938:	408f8008 	addmi	r8, pc, r8
  4d793c:	4affffb6 	bmi	4d781c <_ZN8Airplane14setTransparentEbf+0x28>
  4d7940:	e59f809c 	ldr	r8, [pc, #156]	; 4d79e4 <_ZN8Airplane14setTransparentEbf+0x1f0>
  4d7944:	e08f8008 	add	r8, pc, r8
  4d7948:	eaffffb3 	b	4d781c <_ZN8Airplane14setTransparentEbf+0x28>
  4d794c:	e59f0094 	ldr	r0, [pc, #148]	; 4d79e8 <_ZN8Airplane14setTransparentEbf+0x1f4>
  4d7950:	e3a010a6 	mov	r1, #166	; 0xa6
  4d7954:	e59f2090 	ldr	r2, [pc, #144]	; 4d79ec <_ZN8Airplane14setTransparentEbf+0x1f8>
  4d7958:	e59f3090 	ldr	r3, [pc, #144]	; 4d79f0 <_ZN8Airplane14setTransparentEbf+0x1fc>
  4d795c:	e08f0000 	add	r0, pc, r0
  4d7960:	e08f2002 	add	r2, pc, r2
  4d7964:	e08f3003 	add	r3, pc, r3
  4d7968:	ebfa6684 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d796c:	e59d3008 	ldr	r3, [sp, #8]
  4d7970:	e5c37008 	strb	r7, [r3, #8]
  4d7974:	eaffffca 	b	4d78a4 <_ZN8Airplane14setTransparentEbf+0xb0>
  4d7978:	e59f0074 	ldr	r0, [pc, #116]	; 4d79f4 <_ZN8Airplane14setTransparentEbf+0x200>
  4d797c:	e3a010a6 	mov	r1, #166	; 0xa6
  4d7980:	e59f2070 	ldr	r2, [pc, #112]	; 4d79f8 <_ZN8Airplane14setTransparentEbf+0x204>
  4d7984:	e59f3070 	ldr	r3, [pc, #112]	; 4d79fc <_ZN8Airplane14setTransparentEbf+0x208>
  4d7988:	e08f0000 	add	r0, pc, r0
  4d798c:	e08f2002 	add	r2, pc, r2
  4d7990:	e08f3003 	add	r3, pc, r3
  4d7994:	ebfa6679 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d7998:	e5970004 	ldr	r0, [r7, #4]
  4d799c:	eaffffb0 	b	4d7864 <_ZN8Airplane14setTransparentEbf+0x70>
  4d79a0:	e2860008 	add	r0, r6, #8	; 0x8
  4d79a4:	e3e01000 	mvn	r1, #0	; 0x0
  4d79a8:	eb1eb14c 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4d79ac:	e3500000 	cmp	r0, #0	; 0x0
  4d79b0:	caffffce 	bgt	4d78f0 <_ZN8Airplane14setTransparentEbf+0xfc>
  4d79b4:	e1a00006 	mov	r0, r6
  4d79b8:	e3a01000 	mov	r1, #0	; 0x0
  4d79bc:	ebfad26f 	bl	38c380 <_Z10CustomFreePvi>
  4d79c0:	eaffffca 	b	4d78f0 <_ZN8Airplane14setTransparentEbf+0xfc>
  4d79c4:	00000000 	.word	0x00000000
  4d79c8:	0086bd48 	.word	0x0086bd48
  4d79cc:	0086bd04 	.word	0x0086bd04
  4d79d0:	009af620 	.word	0x009af620
  4d79d4:	0086bc84 	.word	0x0086bc84
  4d79d8:	009b1d78 	.word	0x009b1d78
  4d79dc:	0086bc34 	.word	0x0086bc34
  4d79e0:	0086bc1c 	.word	0x0086bc1c
  4d79e4:	0086bc10 	.word	0x0086bc10
  4d79e8:	00852438 	.word	0x00852438
  4d79ec:	0086d21c 	.word	0x0086d21c
  4d79f0:	0085246c 	.word	0x0085246c
  4d79f4:	0085240c 	.word	0x0085240c
  4d79f8:	0086d298 	.word	0x0086d298
  4d79fc:	00852440 	.word	0x00852440
