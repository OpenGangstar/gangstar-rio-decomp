/* _ZN5RadioC2EP7ASpritePKi
 * Radio::Radio(ASprite*, int const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12955
 * Address: 0x00436960  Size: 0x284
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:Radio
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12955
 * Status: analysis listing
 */

00436960 <_ZN5RadioC2EP7ASpritePKi>:
  436960:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  436964:	e24dd008 	sub	sp, sp, #8	; 0x8
  436968:	e3e03000 	mvn	r3, #0	; 0x0
  43696c:	e1a05002 	mov	r5, r2
  436970:	e59f625c 	ldr	r6, [pc, #604]	; 436bd4 <_ZN5RadioC2EP7ASpritePKi+0x274>
  436974:	e1a04000 	mov	r4, r0
  436978:	e5922000 	ldr	r2, [r2]
  43697c:	e3a07000 	mov	r7, #0	; 0x0
  436980:	e58d7000 	str	r7, [sp]
  436984:	eb000ead 	bl	43a440 <_ZN13SlideSelectorC2EP7ASpriteiii>
  436988:	e59f2248 	ldr	r2, [pc, #584]	; 436bd8 <_ZN5RadioC2EP7ASpritePKi+0x278>
  43698c:	e08f6006 	add	r6, pc, r6
  436990:	e59f3244 	ldr	r3, [pc, #580]	; 436bdc <_ZN5RadioC2EP7ASpritePKi+0x27c>
  436994:	eddf7a8d 	flds	s15, [pc, #564]
  436998:	e5847128 	str	r7, [r4, #296]
  43699c:	edc47a43 	fsts	s15, [r4, #268]
  4369a0:	e7968002 	ldr	r8, [r6, r2]
  4369a4:	edc47a38 	fsts	s15, [r4, #224]
  4369a8:	e7963003 	ldr	r3, [r6, r3]
  4369ac:	edc47a39 	fsts	s15, [r4, #228]
  4369b0:	edc47a3a 	fsts	s15, [r4, #232]
  4369b4:	edc47a3b 	fsts	s15, [r4, #236]
  4369b8:	e283208c 	add	r2, r3, #140	; 0x8c
  4369bc:	edc47a3c 	fsts	s15, [r4, #240]
  4369c0:	e584200c 	str	r2, [r4, #12]
  4369c4:	edc47a3d 	fsts	s15, [r4, #244]
  4369c8:	edc47a3e 	fsts	s15, [r4, #248]
  4369cc:	edc47a3f 	fsts	s15, [r4, #252]
  4369d0:	edc47a40 	fsts	s15, [r4, #256]
  4369d4:	edc47a41 	fsts	s15, [r4, #260]
  4369d8:	edc47a42 	fsts	s15, [r4, #264]
  4369dc:	e58470c0 	str	r7, [r4, #192]
  4369e0:	e2832008 	add	r2, r3, #8	; 0x8
  4369e4:	ed9f7b77 	vldr	d7, [pc, #476]	; 436bc8 <_ZN5RadioC2EP7ASpritePKi+0x268>
  4369e8:	e5842000 	str	r2, [r4]
  4369ec:	e283306c 	add	r3, r3, #108	; 0x6c
  4369f0:	ec510b17 	vmov	r0, r1, d7
  4369f4:	e5843004 	str	r3, [r4, #4]
  4369f8:	e3a03e12 	mov	r3, #288	; 0x120
  4369fc:	e18400f3 	strd	r0, [r4, r3]
  436a00:	e3a03e7d 	mov	r3, #2000	; 0x7d0
  436a04:	e5843038 	str	r3, [r4, #56]
  436a08:	e3a03ffa 	mov	r3, #1000	; 0x3e8
  436a0c:	e584303c 	str	r3, [r4, #60]
  436a10:	e3a03064 	mov	r3, #100	; 0x64
  436a14:	e5843034 	str	r3, [r4, #52]
  436a18:	e5987000 	ldr	r7, [r8]
  436a1c:	e3570000 	cmp	r7, #0	; 0x0
  436a20:	0a00005a 	beq	436b90 <_ZN5RadioC2EP7ASpritePKi+0x230>
  436a24:	e59710c0 	ldr	r1, [r7, #192]
  436a28:	e1a00004 	mov	r0, r4
  436a2c:	eb00033d 	bl	437728 <_ZNK5Radio23translateStationToFrameEi>
  436a30:	e1a03000 	mov	r3, r0
  436a34:	e5840070 	str	r0, [r4, #112]
  436a38:	e5843068 	str	r3, [r4, #104]
  436a3c:	e1a00004 	mov	r0, r4
  436a40:	e584306c 	str	r3, [r4, #108]
  436a44:	e5951000 	ldr	r1, [r5]
  436a48:	eb001180 	bl	43b050 <_ZN13SlideSelector14getModuleWidthEi>
  436a4c:	e3a03e12 	mov	r3, #288	; 0x120
  436a50:	e0833004 	add	r3, r3, r4
  436a54:	e28410e0 	add	r1, r4, #224	; 0xe0
  436a58:	ed937b00 	vldr	d7, [r3]
  436a5c:	e3a03f46 	mov	r3, #280	; 0x118
  436a60:	e6bf0070 	sxth	r0, r0
  436a64:	ee060a10 	fmsr	s12, r0
  436a68:	eeb86bc6 	fsitod	d6, s12
  436a6c:	e1a00004 	mov	r0, r4
  436a70:	ee867b07 	fdivd	d7, d6, d7
  436a74:	ec576b17 	vmov	r6, r7, d7
  436a78:	e18460f3 	strd	r6, [r4, r3]
  436a7c:	e5953000 	ldr	r3, [r5]
  436a80:	e58430c4 	str	r3, [r4, #196]
  436a84:	e5953004 	ldr	r3, [r5, #4]
  436a88:	e58430c8 	str	r3, [r4, #200]
  436a8c:	e5953008 	ldr	r3, [r5, #8]
  436a90:	e1a02003 	mov	r2, r3
  436a94:	e58430cc 	str	r3, [r4, #204]
  436a98:	e595300c 	ldr	r3, [r5, #12]
  436a9c:	e58430d0 	str	r3, [r4, #208]
  436aa0:	e5953010 	ldr	r3, [r5, #16]
  436aa4:	e58430d4 	str	r3, [r4, #212]
  436aa8:	e5953014 	ldr	r3, [r5, #20]
  436aac:	e58430d8 	str	r3, [r4, #216]
  436ab0:	e5953018 	ldr	r3, [r5, #24]
  436ab4:	e58430dc 	str	r3, [r4, #220]
  436ab8:	ebffee86 	bl	4324d8 <_ZNK10HudElement20calculateFrameRegionERN6glitch4core4rectIfEEi>
  436abc:	e59420d8 	ldr	r2, [r4, #216]
  436ac0:	e1a00004 	mov	r0, r4
  436ac4:	e28410f0 	add	r1, r4, #240	; 0xf0
  436ac8:	ebffee82 	bl	4324d8 <_ZNK10HudElement20calculateFrameRegionERN6glitch4core4rectIfEEi>
  436acc:	edd47a3e 	flds	s15, [r4, #248]
  436ad0:	e594002c 	ldr	r0, [r4, #44]
  436ad4:	edc47a42 	fsts	s15, [r4, #264]
  436ad8:	edc47a18 	fsts	s15, [r4, #96]
  436adc:	edd47a3f 	flds	s15, [r4, #252]
  436ae0:	edc47a43 	fsts	s15, [r4, #268]
  436ae4:	edc47a19 	fsts	s15, [r4, #100]
  436ae8:	edd47a16 	flds	s15, [r4, #88]
  436aec:	edc47a40 	fsts	s15, [r4, #256]
  436af0:	edd47a17 	flds	s15, [r4, #92]
  436af4:	edc47a41 	fsts	s15, [r4, #260]
  436af8:	e5951000 	ldr	r1, [r5]
  436afc:	eb06d1be 	bl	5eb1fc <_ZNK7ASprite8GetFrameEi>
  436b00:	e1a03000 	mov	r3, r0
  436b04:	e594002c 	ldr	r0, [r4, #44]
  436b08:	e5d31015 	ldrb	r1, [r3, #21]
  436b0c:	e5d33014 	ldrb	r3, [r3, #20]
  436b10:	e1831401 	orr	r1, r3, r1, lsl #8
  436b14:	e6bf1071 	sxth	r1, r1
  436b18:	eb06d1be 	bl	5eb218 <_ZNK7ASprite10GetFModuleEi>
  436b1c:	e5951008 	ldr	r1, [r5, #8]
  436b20:	e1a06000 	mov	r6, r0
  436b24:	e594002c 	ldr	r0, [r4, #44]
  436b28:	eb06d1b3 	bl	5eb1fc <_ZNK7ASprite8GetFrameEi>
  436b2c:	e1a03000 	mov	r3, r0
  436b30:	e594002c 	ldr	r0, [r4, #44]
  436b34:	e5d31015 	ldrb	r1, [r3, #21]
  436b38:	e5d33014 	ldrb	r3, [r3, #20]
  436b3c:	e1831401 	orr	r1, r3, r1, lsl #8
  436b40:	e6bf1071 	sxth	r1, r1
  436b44:	eb06d1b3 	bl	5eb218 <_ZNK7ASprite10GetFModuleEi>
  436b48:	e5d6e003 	ldrb	lr, [r6, #3]
  436b4c:	e5d6c002 	ldrb	ip, [r6, #2]
  436b50:	e28410b0 	add	r1, r4, #176	; 0xb0
  436b54:	e1a03000 	mov	r3, r0
  436b58:	e1a00004 	mov	r0, r4
  436b5c:	e5d32003 	ldrb	r2, [r3, #3]
  436b60:	e5d33002 	ldrb	r3, [r3, #2]
  436b64:	e1832402 	orr	r2, r3, r2, lsl #8
  436b68:	e18c340e 	orr	r3, ip, lr, lsl #8
  436b6c:	e6bf2072 	sxth	r2, r2
  436b70:	e6bf3073 	sxth	r3, r3
  436b74:	e0633002 	rsb	r3, r3, r2
  436b78:	e584312c 	str	r3, [r4, #300]
  436b7c:	e5952018 	ldr	r2, [r5, #24]
  436b80:	ebffee54 	bl	4324d8 <_ZNK10HudElement20calculateFrameRegionERN6glitch4core4rectIfEEi>
  436b84:	e1a00004 	mov	r0, r4
  436b88:	e28dd008 	add	sp, sp, #8	; 0x8
  436b8c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  436b90:	eb1366d0 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  436b94:	e59f1044 	ldr	r1, [pc, #68]	; 436be0 <_ZN5RadioC2EP7ASpritePKi+0x280>
  436b98:	e30021df 	movw	r2, #479	; 0x1df
  436b9c:	e3a03001 	mov	r3, #1	; 0x1
  436ba0:	e08f1001 	add	r1, pc, r1
  436ba4:	e1a06000 	mov	r6, r0
  436ba8:	e3a00f56 	mov	r0, #344	; 0x158
  436bac:	ebfd55be 	bl	38c2ac <_Z11CustomAllocjPKcii>
  436bb0:	e1a01006 	mov	r1, r6
  436bb4:	e1a07000 	mov	r7, r0
  436bb8:	eb042694 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  436bbc:	e5887000 	str	r7, [r8]
  436bc0:	eaffff97 	b	436a24 <_ZN5RadioC2EP7ASpritePKi+0xc4>
  436bc4:	e320f000 	nop	{0}
  436bc8:	00000000 	.word	0x00000000
  436bcc:	40690000 	.word	0x40690000
  436bd0:	00000000 	.word	0x00000000
  436bd4:	00a4eb18 	.word	0x00a4eb18
  436bd8:	00001ad4 	.word	0x00001ad4
  436bdc:	000040c0 	.word	0x000040c0
  436be0:	008f3398 	.word	0x008f3398
