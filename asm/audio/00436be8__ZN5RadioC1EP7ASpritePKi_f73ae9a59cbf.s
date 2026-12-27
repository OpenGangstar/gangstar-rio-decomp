/* _ZN5RadioC1EP7ASpritePKi
 * Radio::Radio(ASprite*, int const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7306
 * Address: 0x00436be8  Size: 0x284
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:Radio
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7306
 * Status: analysis listing
 */

00436be8 <_ZN5RadioC1EP7ASpritePKi>:
  436be8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  436bec:	e24dd008 	sub	sp, sp, #8	; 0x8
  436bf0:	e3e03000 	mvn	r3, #0	; 0x0
  436bf4:	e1a05002 	mov	r5, r2
  436bf8:	e59f625c 	ldr	r6, [pc, #604]	; 436e5c <_ZN5RadioC1EP7ASpritePKi+0x274>
  436bfc:	e1a04000 	mov	r4, r0
  436c00:	e5922000 	ldr	r2, [r2]
  436c04:	e3a07000 	mov	r7, #0	; 0x0
  436c08:	e58d7000 	str	r7, [sp]
  436c0c:	eb000e0b 	bl	43a440 <_ZN13SlideSelectorC2EP7ASpriteiii>
  436c10:	e59f2248 	ldr	r2, [pc, #584]	; 436e60 <_ZN5RadioC1EP7ASpritePKi+0x278>
  436c14:	e08f6006 	add	r6, pc, r6
  436c18:	e59f3244 	ldr	r3, [pc, #580]	; 436e64 <_ZN5RadioC1EP7ASpritePKi+0x27c>
  436c1c:	eddf7a8d 	flds	s15, [pc, #564]
  436c20:	e5847128 	str	r7, [r4, #296]
  436c24:	edc47a43 	fsts	s15, [r4, #268]
  436c28:	e7968002 	ldr	r8, [r6, r2]
  436c2c:	edc47a38 	fsts	s15, [r4, #224]
  436c30:	e7963003 	ldr	r3, [r6, r3]
  436c34:	edc47a39 	fsts	s15, [r4, #228]
  436c38:	edc47a3a 	fsts	s15, [r4, #232]
  436c3c:	edc47a3b 	fsts	s15, [r4, #236]
  436c40:	e283208c 	add	r2, r3, #140	; 0x8c
  436c44:	edc47a3c 	fsts	s15, [r4, #240]
  436c48:	e584200c 	str	r2, [r4, #12]
  436c4c:	edc47a3d 	fsts	s15, [r4, #244]
  436c50:	edc47a3e 	fsts	s15, [r4, #248]
  436c54:	edc47a3f 	fsts	s15, [r4, #252]
  436c58:	edc47a40 	fsts	s15, [r4, #256]
  436c5c:	edc47a41 	fsts	s15, [r4, #260]
  436c60:	edc47a42 	fsts	s15, [r4, #264]
  436c64:	e58470c0 	str	r7, [r4, #192]
  436c68:	e2832008 	add	r2, r3, #8	; 0x8
  436c6c:	ed9f7b77 	vldr	d7, [pc, #476]	; 436e50 <_ZN5RadioC1EP7ASpritePKi+0x268>
  436c70:	e5842000 	str	r2, [r4]
  436c74:	e283306c 	add	r3, r3, #108	; 0x6c
  436c78:	ec510b17 	vmov	r0, r1, d7
  436c7c:	e5843004 	str	r3, [r4, #4]
  436c80:	e3a03e12 	mov	r3, #288	; 0x120
  436c84:	e18400f3 	strd	r0, [r4, r3]
  436c88:	e3a03e7d 	mov	r3, #2000	; 0x7d0
  436c8c:	e5843038 	str	r3, [r4, #56]
  436c90:	e3a03ffa 	mov	r3, #1000	; 0x3e8
  436c94:	e584303c 	str	r3, [r4, #60]
  436c98:	e3a03064 	mov	r3, #100	; 0x64
  436c9c:	e5843034 	str	r3, [r4, #52]
  436ca0:	e5987000 	ldr	r7, [r8]
  436ca4:	e3570000 	cmp	r7, #0	; 0x0
  436ca8:	0a00005a 	beq	436e18 <_ZN5RadioC1EP7ASpritePKi+0x230>
  436cac:	e59710c0 	ldr	r1, [r7, #192]
  436cb0:	e1a00004 	mov	r0, r4
  436cb4:	eb00029b 	bl	437728 <_ZNK5Radio23translateStationToFrameEi>
  436cb8:	e1a03000 	mov	r3, r0
  436cbc:	e5840070 	str	r0, [r4, #112]
  436cc0:	e5843068 	str	r3, [r4, #104]
  436cc4:	e1a00004 	mov	r0, r4
  436cc8:	e584306c 	str	r3, [r4, #108]
  436ccc:	e5951000 	ldr	r1, [r5]
  436cd0:	eb0010de 	bl	43b050 <_ZN13SlideSelector14getModuleWidthEi>
  436cd4:	e3a03e12 	mov	r3, #288	; 0x120
  436cd8:	e0833004 	add	r3, r3, r4
  436cdc:	e28410e0 	add	r1, r4, #224	; 0xe0
  436ce0:	ed937b00 	vldr	d7, [r3]
  436ce4:	e3a03f46 	mov	r3, #280	; 0x118
  436ce8:	e6bf0070 	sxth	r0, r0
  436cec:	ee060a10 	fmsr	s12, r0
  436cf0:	eeb86bc6 	fsitod	d6, s12
  436cf4:	e1a00004 	mov	r0, r4
  436cf8:	ee867b07 	fdivd	d7, d6, d7
  436cfc:	ec576b17 	vmov	r6, r7, d7
  436d00:	e18460f3 	strd	r6, [r4, r3]
  436d04:	e5953000 	ldr	r3, [r5]
  436d08:	e58430c4 	str	r3, [r4, #196]
  436d0c:	e5953004 	ldr	r3, [r5, #4]
  436d10:	e58430c8 	str	r3, [r4, #200]
  436d14:	e5953008 	ldr	r3, [r5, #8]
  436d18:	e1a02003 	mov	r2, r3
  436d1c:	e58430cc 	str	r3, [r4, #204]
  436d20:	e595300c 	ldr	r3, [r5, #12]
  436d24:	e58430d0 	str	r3, [r4, #208]
  436d28:	e5953010 	ldr	r3, [r5, #16]
  436d2c:	e58430d4 	str	r3, [r4, #212]
  436d30:	e5953014 	ldr	r3, [r5, #20]
  436d34:	e58430d8 	str	r3, [r4, #216]
  436d38:	e5953018 	ldr	r3, [r5, #24]
  436d3c:	e58430dc 	str	r3, [r4, #220]
  436d40:	ebffede4 	bl	4324d8 <_ZNK10HudElement20calculateFrameRegionERN6glitch4core4rectIfEEi>
  436d44:	e59420d8 	ldr	r2, [r4, #216]
  436d48:	e1a00004 	mov	r0, r4
  436d4c:	e28410f0 	add	r1, r4, #240	; 0xf0
  436d50:	ebffede0 	bl	4324d8 <_ZNK10HudElement20calculateFrameRegionERN6glitch4core4rectIfEEi>
  436d54:	edd47a3e 	flds	s15, [r4, #248]
  436d58:	e594002c 	ldr	r0, [r4, #44]
  436d5c:	edc47a42 	fsts	s15, [r4, #264]
  436d60:	edc47a18 	fsts	s15, [r4, #96]
  436d64:	edd47a3f 	flds	s15, [r4, #252]
  436d68:	edc47a43 	fsts	s15, [r4, #268]
  436d6c:	edc47a19 	fsts	s15, [r4, #100]
  436d70:	edd47a16 	flds	s15, [r4, #88]
  436d74:	edc47a40 	fsts	s15, [r4, #256]
  436d78:	edd47a17 	flds	s15, [r4, #92]
  436d7c:	edc47a41 	fsts	s15, [r4, #260]
  436d80:	e5951000 	ldr	r1, [r5]
  436d84:	eb06d11c 	bl	5eb1fc <_ZNK7ASprite8GetFrameEi>
  436d88:	e1a03000 	mov	r3, r0
  436d8c:	e594002c 	ldr	r0, [r4, #44]
  436d90:	e5d31015 	ldrb	r1, [r3, #21]
  436d94:	e5d33014 	ldrb	r3, [r3, #20]
  436d98:	e1831401 	orr	r1, r3, r1, lsl #8
  436d9c:	e6bf1071 	sxth	r1, r1
  436da0:	eb06d11c 	bl	5eb218 <_ZNK7ASprite10GetFModuleEi>
  436da4:	e5951008 	ldr	r1, [r5, #8]
  436da8:	e1a06000 	mov	r6, r0
  436dac:	e594002c 	ldr	r0, [r4, #44]
  436db0:	eb06d111 	bl	5eb1fc <_ZNK7ASprite8GetFrameEi>
  436db4:	e1a03000 	mov	r3, r0
  436db8:	e594002c 	ldr	r0, [r4, #44]
  436dbc:	e5d31015 	ldrb	r1, [r3, #21]
  436dc0:	e5d33014 	ldrb	r3, [r3, #20]
  436dc4:	e1831401 	orr	r1, r3, r1, lsl #8
  436dc8:	e6bf1071 	sxth	r1, r1
  436dcc:	eb06d111 	bl	5eb218 <_ZNK7ASprite10GetFModuleEi>
  436dd0:	e5d6e003 	ldrb	lr, [r6, #3]
  436dd4:	e5d6c002 	ldrb	ip, [r6, #2]
  436dd8:	e28410b0 	add	r1, r4, #176	; 0xb0
  436ddc:	e1a03000 	mov	r3, r0
  436de0:	e1a00004 	mov	r0, r4
  436de4:	e5d32003 	ldrb	r2, [r3, #3]
  436de8:	e5d33002 	ldrb	r3, [r3, #2]
  436dec:	e1832402 	orr	r2, r3, r2, lsl #8
  436df0:	e18c340e 	orr	r3, ip, lr, lsl #8
  436df4:	e6bf2072 	sxth	r2, r2
  436df8:	e6bf3073 	sxth	r3, r3
  436dfc:	e0633002 	rsb	r3, r3, r2
  436e00:	e584312c 	str	r3, [r4, #300]
  436e04:	e5952018 	ldr	r2, [r5, #24]
  436e08:	ebffedb2 	bl	4324d8 <_ZNK10HudElement20calculateFrameRegionERN6glitch4core4rectIfEEi>
  436e0c:	e1a00004 	mov	r0, r4
  436e10:	e28dd008 	add	sp, sp, #8	; 0x8
  436e14:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  436e18:	eb13662e 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  436e1c:	e59f1044 	ldr	r1, [pc, #68]	; 436e68 <_ZN5RadioC1EP7ASpritePKi+0x280>
  436e20:	e30021df 	movw	r2, #479	; 0x1df
  436e24:	e3a03001 	mov	r3, #1	; 0x1
  436e28:	e08f1001 	add	r1, pc, r1
  436e2c:	e1a06000 	mov	r6, r0
  436e30:	e3a00f56 	mov	r0, #344	; 0x158
  436e34:	ebfd551c 	bl	38c2ac <_Z11CustomAllocjPKcii>
  436e38:	e1a01006 	mov	r1, r6
  436e3c:	e1a07000 	mov	r7, r0
  436e40:	eb0425f2 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  436e44:	e5887000 	str	r7, [r8]
  436e48:	eaffff97 	b	436cac <_ZN5RadioC1EP7ASpritePKi+0xc4>
  436e4c:	e320f000 	nop	{0}
  436e50:	00000000 	.word	0x00000000
  436e54:	40690000 	.word	0x40690000
  436e58:	00000000 	.word	0x00000000
  436e5c:	00a4e890 	.word	0x00a4e890
  436e60:	00001ad4 	.word	0x00001ad4
  436e64:	000040c0 	.word	0x000040c0
  436e68:	008f3110 	.word	0x008f3110
