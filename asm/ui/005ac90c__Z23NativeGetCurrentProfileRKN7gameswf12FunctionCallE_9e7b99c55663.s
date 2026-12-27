/* _Z23NativeGetCurrentProfileRKN7gameswf12FunctionCallE
 * NativeGetCurrentProfile(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8935
 * Address: 0x005ac90c  Size: 0x264
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8935
 * Status: analysis listing
 */

005ac90c <_Z23NativeGetCurrentProfileRKN7gameswf12FunctionCallE>:
  5ac90c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5ac910:	e59f723c 	ldr	r7, [pc, #572]	; 5acb54 <_Z23NativeGetCurrentProfileRKN7gameswf12FunctionCallE+0x248>
  5ac914:	e24ddf41 	sub	sp, sp, #260	; 0x104
  5ac918:	e59f8238 	ldr	r8, [pc, #568]	; 5acb58 <_Z23NativeGetCurrentProfileRKN7gameswf12FunctionCallE+0x24c>
  5ac91c:	e08f7007 	add	r7, pc, r7
  5ac920:	e28db028 	add	fp, sp, #40	; 0x28
  5ac924:	e58d0024 	str	r0, [sp, #36]
  5ac928:	e1a0000b 	mov	r0, fp
  5ac92c:	eb002b68 	bl	5b76d4 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x47b0>
  5ac930:	e7973008 	ldr	r3, [r7, r8]
  5ac934:	e5932004 	ldr	r2, [r3, #4]
  5ac938:	e5933000 	ldr	r3, [r3]
  5ac93c:	e0632002 	rsb	r2, r3, r2
  5ac940:	e1a02142 	asr	r2, r2, #2
  5ac944:	e0622182 	rsb	r2, r2, r2, lsl #3
  5ac948:	e0822482 	add	r2, r2, r2, lsl #9
  5ac94c:	e0822902 	add	r2, r2, r2, lsl #18
  5ac950:	e3520000 	cmp	r2, #0	; 0x0
  5ac954:	0a00005e 	beq	5acad4 <_Z23NativeGetCurrentProfileRKN7gameswf12FunctionCallE+0x1c8>
  5ac958:	e59f21fc 	ldr	r2, [pc, #508]	; 5acb5c <_Z23NativeGetCurrentProfileRKN7gameswf12FunctionCallE+0x250>
  5ac95c:	e28d10e4 	add	r1, sp, #228	; 0xe4
  5ac960:	e58d1018 	str	r1, [sp, #24]
  5ac964:	e3a06000 	mov	r6, #0	; 0x0
  5ac968:	e59f11f0 	ldr	r1, [pc, #496]	; 5acb60 <_Z23NativeGetCurrentProfileRKN7gameswf12FunctionCallE+0x254>
  5ac96c:	e1a09006 	mov	r9, r6
  5ac970:	e7972002 	ldr	r2, [r7, r2]
  5ac974:	e28d50f8 	add	r5, sp, #248	; 0xf8
  5ac978:	e08f1001 	add	r1, pc, r1
  5ac97c:	e58d1010 	str	r1, [sp, #16]
  5ac980:	e59f11dc 	ldr	r1, [pc, #476]	; 5acb64 <_Z23NativeGetCurrentProfileRKN7gameswf12FunctionCallE+0x258>
  5ac984:	e59fa1dc 	ldr	sl, [pc, #476]	; 5acb68 <_Z23NativeGetCurrentProfileRKN7gameswf12FunctionCallE+0x25c>
  5ac988:	e08f1001 	add	r1, pc, r1
  5ac98c:	e58d1014 	str	r1, [sp, #20]
  5ac990:	e59f11d4 	ldr	r1, [pc, #468]	; 5acb6c <_Z23NativeGetCurrentProfileRKN7gameswf12FunctionCallE+0x260>
  5ac994:	e08fa00a 	add	sl, pc, sl
  5ac998:	e58d2004 	str	r2, [sp, #4]
  5ac99c:	e282200c 	add	r2, r2, #12	; 0xc
  5ac9a0:	e58d2008 	str	r2, [sp, #8]
  5ac9a4:	e59d2018 	ldr	r2, [sp, #24]
  5ac9a8:	e58d100c 	str	r1, [sp, #12]
  5ac9ac:	e28d10f0 	add	r1, sp, #240	; 0xf0
  5ac9b0:	e2822004 	add	r2, r2, #4	; 0x4
  5ac9b4:	e58d1020 	str	r1, [sp, #32]
  5ac9b8:	e58d201c 	str	r2, [sp, #28]
  5ac9bc:	e59d2008 	ldr	r2, [sp, #8]
  5ac9c0:	e0833006 	add	r3, r3, r6
  5ac9c4:	e58d20f8 	str	r2, [sp, #248]
  5ac9c8:	e59320b0 	ldr	r2, [r3, #176]
  5ac9cc:	e59330ac 	ldr	r3, [r3, #172]
  5ac9d0:	e0632002 	rsb	r2, r3, r2
  5ac9d4:	e1b02122 	lsrs	r2, r2, #2
  5ac9d8:	0a000015 	beq	5aca34 <_Z23NativeGetCurrentProfileRKN7gameswf12FunctionCallE+0x128>
  5ac9dc:	e3a04000 	mov	r4, #0	; 0x0
  5ac9e0:	e7931104 	ldr	r1, [r3, r4, lsl #2]
  5ac9e4:	e2844001 	add	r4, r4, #1	; 0x1
  5ac9e8:	e1a00001 	mov	r0, r1
  5ac9ec:	e58d1000 	str	r1, [sp]
  5ac9f0:	ebf70edb 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  5ac9f4:	e59d1000 	ldr	r1, [sp]
  5ac9f8:	e1a02000 	mov	r2, r0
  5ac9fc:	e1a00005 	mov	r0, r5
  5aca00:	eb1b09b0 	bl	c6f0c8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x36f8c>
  5aca04:	e3a02001 	mov	r2, #1	; 0x1
  5aca08:	e1a00005 	mov	r0, r5
  5aca0c:	e1a0100a 	mov	r1, sl
  5aca10:	eb1b09ac 	bl	c6f0c8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x36f8c>
  5aca14:	e7973008 	ldr	r3, [r7, r8]
  5aca18:	e5933000 	ldr	r3, [r3]
  5aca1c:	e0833006 	add	r3, r3, r6
  5aca20:	e59320b0 	ldr	r2, [r3, #176]
  5aca24:	e59330ac 	ldr	r3, [r3, #172]
  5aca28:	e0632002 	rsb	r2, r3, r2
  5aca2c:	e1540142 	cmp	r4, r2, asr #2
  5aca30:	3affffea 	bcc	5ac9e0 <_Z23NativeGetCurrentProfileRKN7gameswf12FunctionCallE+0xd4>
  5aca34:	e1a01009 	mov	r1, r9
  5aca38:	e28b0008 	add	r0, fp, #8	; 0x8
  5aca3c:	eb1ae435 	bl	c65b18 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2d9dc>
  5aca40:	e59d1010 	ldr	r1, [sp, #16]
  5aca44:	e3a02001 	mov	r2, #1	; 0x1
  5aca48:	e1a04000 	mov	r4, r0
  5aca4c:	eb1ae6e1 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  5aca50:	e59d10f8 	ldr	r1, [sp, #248]
  5aca54:	e1a00004 	mov	r0, r4
  5aca58:	e511200c 	ldr	r2, [r1, #-12]
  5aca5c:	eb1ae6dd 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  5aca60:	e59d1014 	ldr	r1, [sp, #20]
  5aca64:	e3a02001 	mov	r2, #1	; 0x1
  5aca68:	eb1ae6da 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  5aca6c:	e59d100c 	ldr	r1, [sp, #12]
  5aca70:	e7973008 	ldr	r3, [r7, r8]
  5aca74:	e7972001 	ldr	r2, [r7, r1]
  5aca78:	e5933000 	ldr	r3, [r3]
  5aca7c:	e5922000 	ldr	r2, [r2]
  5aca80:	e0833006 	add	r3, r3, r6
  5aca84:	e1520003 	cmp	r2, r3
  5aca88:	0a000015 	beq	5acae4 <_Z23NativeGetCurrentProfileRKN7gameswf12FunctionCallE+0x1d8>
  5aca8c:	e59d40f8 	ldr	r4, [sp, #248]
  5aca90:	e59d3004 	ldr	r3, [sp, #4]
  5aca94:	e244400c 	sub	r4, r4, #12	; 0xc
  5aca98:	e1540003 	cmp	r4, r3
  5aca9c:	1a000023 	bne	5acb30 <_Z23NativeGetCurrentProfileRKN7gameswf12FunctionCallE+0x224>
  5acaa0:	e7973008 	ldr	r3, [r7, r8]
  5acaa4:	e2899001 	add	r9, r9, #1	; 0x1
  5acaa8:	e2866f49 	add	r6, r6, #292	; 0x124
  5acaac:	e5932004 	ldr	r2, [r3, #4]
  5acab0:	e5933000 	ldr	r3, [r3]
  5acab4:	e0632002 	rsb	r2, r3, r2
  5acab8:	e1a02142 	asr	r2, r2, #2
  5acabc:	e0622182 	rsb	r2, r2, r2, lsl #3
  5acac0:	e0822482 	add	r2, r2, r2, lsl #9
  5acac4:	e0822902 	add	r2, r2, r2, lsl #18
  5acac8:	e2622000 	rsb	r2, r2, #0	; 0x0
  5acacc:	e1590002 	cmp	r9, r2
  5acad0:	3affffb9 	bcc	5ac9bc <_Z23NativeGetCurrentProfileRKN7gameswf12FunctionCallE+0xb0>
  5acad4:	e1a0000b 	mov	r0, fp
  5acad8:	eb1af360 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  5acadc:	e28ddf41 	add	sp, sp, #260	; 0x104
  5acae0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5acae4:	ee069a90 	fmsr	s13, r9
  5acae8:	eeb87be6 	fsitod	d7, s13
  5acaec:	e59d1024 	ldr	r1, [sp, #36]
  5acaf0:	e3a02002 	mov	r2, #2	; 0x2
  5acaf4:	e5913000 	ldr	r3, [r1]
  5acaf8:	e5cd20e4 	strb	r2, [sp, #228]
  5acafc:	e3a02000 	mov	r2, #0	; 0x0
  5acb00:	e5cd20e5 	strb	r2, [sp, #229]
  5acb04:	e59d2020 	ldr	r2, [sp, #32]
  5acb08:	ed8d7b3c 	vstr	d7, [sp, #240]
  5acb0c:	e8920003 	ldm	r2, {r0, r1}
  5acb10:	e59d201c 	ldr	r2, [sp, #28]
  5acb14:	e8820003 	stm	r2, {r0, r1}
  5acb18:	e1a00003 	mov	r0, r3
  5acb1c:	e59d1018 	ldr	r1, [sp, #24]
  5acb20:	eb11ae8d 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5acb24:	e59d0018 	ldr	r0, [sp, #24]
  5acb28:	eb11af66 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5acb2c:	eaffffd6 	b	5aca8c <_Z23NativeGetCurrentProfileRKN7gameswf12FunctionCallE+0x180>
  5acb30:	e2840008 	add	r0, r4, #8	; 0x8
  5acb34:	e3e01000 	mvn	r1, #0	; 0x0
  5acb38:	eb1b5ce8 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5acb3c:	e3500000 	cmp	r0, #0	; 0x0
  5acb40:	caffffd6 	bgt	5acaa0 <_Z23NativeGetCurrentProfileRKN7gameswf12FunctionCallE+0x194>
  5acb44:	e1a00004 	mov	r0, r4
  5acb48:	e28d10fc 	add	r1, sp, #252	; 0xfc
  5acb4c:	eb1b0508 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  5acb50:	eaffffd2 	b	5acaa0 <_Z23NativeGetCurrentProfileRKN7gameswf12FunctionCallE+0x194>
  5acb54:	008d8b88 	.word	0x008d8b88
  5acb58:	0000429c 	.word	0x0000429c
  5acb5c:	00004b4c 	.word	0x00004b4c
  5acb60:	007fb084 	.word	0x007fb084
  5acb64:	007a4f68 	.word	0x007a4f68
  5acb68:	007eda1c 	.word	0x007eda1c
  5acb6c:	000019f8 	.word	0x000019f8
