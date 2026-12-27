/* _Z28NativeGetMainLoadingProgressRKN7gameswf12FunctionCallE
 * NativeGetMainLoadingProgress(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15982
 * Address: 0x0059ea58  Size: 0x198
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15982
 * Status: analysis listing
 */

0059ea58 <_Z28NativeGetMainLoadingProgressRKN7gameswf12FunctionCallE>:
  59ea58:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  59ea5c:	e24dd024 	sub	sp, sp, #36	; 0x24
  59ea60:	e1a06000 	mov	r6, r0
  59ea64:	ebf7c91c 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  59ea68:	e59f4170 	ldr	r4, [pc, #368]	; 59ebe0 <_Z28NativeGetMainLoadingProgressRKN7gameswf12FunctionCallE+0x188>
  59ea6c:	e08f4004 	add	r4, pc, r4
  59ea70:	e5902010 	ldr	r2, [r0, #16]
  59ea74:	e5903014 	ldr	r3, [r0, #20]
  59ea78:	e0622003 	rsb	r2, r2, r3
  59ea7c:	e1b02122 	lsrs	r2, r2, #2
  59ea80:	0a000013 	beq	59ead4 <_Z28NativeGetMainLoadingProgressRKN7gameswf12FunctionCallE+0x7c>
  59ea84:	e5135004 	ldr	r5, [r3, #-4]
  59ea88:	e3550000 	cmp	r5, #0	; 0x0
  59ea8c:	0a000010 	beq	59ead4 <_Z28NativeGetMainLoadingProgressRKN7gameswf12FunctionCallE+0x7c>
  59ea90:	e5953000 	ldr	r3, [r5]
  59ea94:	e1a00005 	mov	r0, r5
  59ea98:	e1a0e00f 	mov	lr, pc
  59ea9c:	e593f008 	ldr	pc, [r3, #8]
  59eaa0:	e3500000 	cmp	r0, #0	; 0x0
  59eaa4:	0a00000a 	beq	59ead4 <_Z28NativeGetMainLoadingProgressRKN7gameswf12FunctionCallE+0x7c>
  59eaa8:	e59f2134 	ldr	r2, [pc, #308]	; 59ebe4 <_Z28NativeGetMainLoadingProgressRKN7gameswf12FunctionCallE+0x18c>
  59eaac:	e7943002 	ldr	r3, [r4, r2]
  59eab0:	e1500003 	cmp	r0, r3
  59eab4:	1a000003 	bne	59eac8 <_Z28NativeGetMainLoadingProgressRKN7gameswf12FunctionCallE+0x70>
  59eab8:	ea000006 	b	59ead8 <_Z28NativeGetMainLoadingProgressRKN7gameswf12FunctionCallE+0x80>
  59eabc:	e7943002 	ldr	r3, [r4, r2]
  59eac0:	e1500003 	cmp	r0, r3
  59eac4:	0a000003 	beq	59ead8 <_Z28NativeGetMainLoadingProgressRKN7gameswf12FunctionCallE+0x80>
  59eac8:	e5900004 	ldr	r0, [r0, #4]
  59eacc:	e3500000 	cmp	r0, #0	; 0x0
  59ead0:	1afffff9 	bne	59eabc <_Z28NativeGetMainLoadingProgressRKN7gameswf12FunctionCallE+0x64>
  59ead4:	e3a05000 	mov	r5, #0	; 0x0
  59ead8:	e5953008 	ldr	r3, [r5, #8]
  59eadc:	e5d350b5 	ldrb	r5, [r3, #181]
  59eae0:	e3550000 	cmp	r5, #0	; 0x0
  59eae4:	0a000017 	beq	59eb48 <_Z28NativeGetMainLoadingProgressRKN7gameswf12FunctionCallE+0xf0>
  59eae8:	ed9f7b3a 	vldr	d7, [pc, #232]	; 59ebd8 <_Z28NativeGetMainLoadingProgressRKN7gameswf12FunctionCallE+0x180>
  59eaec:	e28d3018 	add	r3, sp, #24	; 0x18
  59eaf0:	e28d500c 	add	r5, sp, #12	; 0xc
  59eaf4:	e59f40ec 	ldr	r4, [pc, #236]	; 59ebe8 <_Z28NativeGetMainLoadingProgressRKN7gameswf12FunctionCallE+0x190>
  59eaf8:	ed8d7b06 	vstr	d7, [sp, #24]
  59eafc:	e08f4004 	add	r4, pc, r4
  59eb00:	e8930003 	ldm	r3, {r0, r1}
  59eb04:	e2853004 	add	r3, r5, #4	; 0x4
  59eb08:	e5962000 	ldr	r2, [r6]
  59eb0c:	e8830003 	stm	r3, {r0, r1}
  59eb10:	e1a00002 	mov	r0, r2
  59eb14:	e1a01005 	mov	r1, r5
  59eb18:	e3a03002 	mov	r3, #2	; 0x2
  59eb1c:	e5cd300c 	strb	r3, [sp, #12]
  59eb20:	e3a03000 	mov	r3, #0	; 0x0
  59eb24:	e5cd300d 	strb	r3, [sp, #13]
  59eb28:	eb11e68b 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  59eb2c:	e1a00005 	mov	r0, r5
  59eb30:	eb11e764 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59eb34:	e5d43000 	ldrb	r3, [r4]
  59eb38:	e3530000 	cmp	r3, #0	; 0x0
  59eb3c:	0a00001f 	beq	59ebc0 <_Z28NativeGetMainLoadingProgressRKN7gameswf12FunctionCallE+0x168>
  59eb40:	e28dd024 	add	sp, sp, #36	; 0x24
  59eb44:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  59eb48:	ebf7c8e3 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  59eb4c:	e1a0700d 	mov	r7, sp
  59eb50:	ebf7c8db 	bl	390ec4 <_ZN12StateMachine8getStateEv>
  59eb54:	ebf99a9f 	bl	4055d8 <_ZN3glf11DynamicCastI6GSMain9StateBaseEEPT_PT0_>
  59eb58:	e5962000 	ldr	r2, [r6]
  59eb5c:	e28d1018 	add	r1, sp, #24	; 0x18
  59eb60:	e28d3004 	add	r3, sp, #4	; 0x4
  59eb64:	e5900004 	ldr	r0, [r0, #4]
  59eb68:	e5906008 	ldr	r6, [r0, #8]
  59eb6c:	e3a00002 	mov	r0, #2	; 0x2
  59eb70:	e5cd0000 	strb	r0, [sp]
  59eb74:	e3560064 	cmp	r6, #100	; 0x64
  59eb78:	b1a00006 	movlt	r0, r6
  59eb7c:	a3a00064 	movge	r0, #100	; 0x64
  59eb80:	ee070a10 	fmsr	s14, r0
  59eb84:	eeb87bc7 	fsitod	d7, s14
  59eb88:	e5cd5001 	strb	r5, [sp, #1]
  59eb8c:	ed8d7b06 	vstr	d7, [sp, #24]
  59eb90:	e8910003 	ldm	r1, {r0, r1}
  59eb94:	e8830003 	stm	r3, {r0, r1}
  59eb98:	e1a00002 	mov	r0, r2
  59eb9c:	e1a0100d 	mov	r1, sp
  59eba0:	eb11e66d 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  59eba4:	e1a0000d 	mov	r0, sp
  59eba8:	eb11e746 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59ebac:	e3560000 	cmp	r6, #0	; 0x0
  59ebb0:	c59f3034 	ldrgt	r3, [pc, #52]	; 59ebec <_Z28NativeGetMainLoadingProgressRKN7gameswf12FunctionCallE+0x194>
  59ebb4:	c7943003 	ldrgt	r3, [r4, r3]
  59ebb8:	c5c35000 	strbgt	r5, [r3]
  59ebbc:	eaffffdf 	b	59eb40 <_Z28NativeGetMainLoadingProgressRKN7gameswf12FunctionCallE+0xe8>
  59ebc0:	e3a00001 	mov	r0, #1	; 0x1
  59ebc4:	ebf74d65 	bl	372160 <_ZN3glf21AndroidSetPSKeyEnableEb>
  59ebc8:	e3a03001 	mov	r3, #1	; 0x1
  59ebcc:	e5c43000 	strb	r3, [r4]
  59ebd0:	eaffffda 	b	59eb40 <_Z28NativeGetMainLoadingProgressRKN7gameswf12FunctionCallE+0xe8>
  59ebd4:	e320f000 	nop	{0}
  59ebd8:	00000000 	.word	0x00000000
  59ebdc:	40590000 	.word	0x40590000
  59ebe0:	008e6a38 	.word	0x008e6a38
  59ebe4:	00003b8c 	.word	0x00003b8c
  59ebe8:	00a91b9c 	.word	0x00a91b9c
  59ebec:	00002b48 	.word	0x00002b48
