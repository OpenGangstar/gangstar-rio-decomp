/* _Z18NativeApplyProfileRKN7gameswf12FunctionCallE
 * NativeApplyProfile(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2258
 * Address: 0x005acb70  Size: 0xdc
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2258
 * Status: analysis listing
 */

005acb70 <_Z18NativeApplyProfileRKN7gameswf12FunctionCallE>:
  5acb70:	e92d4010 	push	{r4, lr}
  5acb74:	e5903014 	ldr	r3, [r0, #20]
  5acb78:	e590200c 	ldr	r2, [r0, #12]
  5acb7c:	e59f40b0 	ldr	r4, [pc, #176]	; 5acc34 <_Z18NativeApplyProfileRKN7gameswf12FunctionCallE+0xc4>
  5acb80:	e0833083 	add	r3, r3, r3, lsl #1
  5acb84:	e5922000 	ldr	r2, [r2]
  5acb88:	e08f4004 	add	r4, pc, r4
  5acb8c:	e0820103 	add	r0, r2, r3, lsl #2
  5acb90:	eb11adc8 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  5acb94:	e59f309c 	ldr	r3, [pc, #156]	; 5acc38 <_Z18NativeApplyProfileRKN7gameswf12FunctionCallE+0xc8>
  5acb98:	e7942003 	ldr	r2, [r4, r3]
  5acb9c:	e892000c 	ldm	r2, {r2, r3}
  5acba0:	e0623003 	rsb	r3, r2, r3
  5acba4:	e1a03143 	asr	r3, r3, #2
  5acba8:	e0633183 	rsb	r3, r3, r3, lsl #3
  5acbac:	e0833483 	add	r3, r3, r3, lsl #9
  5acbb0:	e0833903 	add	r3, r3, r3, lsl #18
  5acbb4:	e2633000 	rsb	r3, r3, #0	; 0x0
  5acbb8:	ec410b17 	vmov	d7, r0, r1
  5acbbc:	eefd7bc7 	ftosizd	s15, d7
  5acbc0:	ee171a90 	fmrs	r1, s15
  5acbc4:	e1510003 	cmp	r1, r3
  5acbc8:	28bd8010 	popcs	{r4, pc}
  5acbcc:	e3a03f49 	mov	r3, #292	; 0x124
  5acbd0:	e3a00001 	mov	r0, #1	; 0x1
  5acbd4:	e0222193 	mla	r2, r3, r1, r2
  5acbd8:	e59f305c 	ldr	r3, [pc, #92]	; 5acc3c <_Z18NativeApplyProfileRKN7gameswf12FunctionCallE+0xcc>
  5acbdc:	e59f105c 	ldr	r1, [pc, #92]	; 5acc40 <_Z18NativeApplyProfileRKN7gameswf12FunctionCallE+0xd0>
  5acbe0:	e7943003 	ldr	r3, [r4, r3]
  5acbe4:	e3520000 	cmp	r2, #0	; 0x0
  5acbe8:	e7941001 	ldr	r1, [r4, r1]
  5acbec:	e5832000 	str	r2, [r3]
  5acbf0:	e5c10000 	strb	r0, [r1]
  5acbf4:	0a000007 	beq	5acc18 <_Z18NativeApplyProfileRKN7gameswf12FunctionCallE+0xa8>
  5acbf8:	e5d2310e 	ldrb	r3, [r2, #270]
  5acbfc:	e3530000 	cmp	r3, #0	; 0x0
  5acc00:	0a000004 	beq	5acc18 <_Z18NativeApplyProfileRKN7gameswf12FunctionCallE+0xa8>
  5acc04:	e59f3038 	ldr	r3, [pc, #56]	; 5acc44 <_Z18NativeApplyProfileRKN7gameswf12FunctionCallE+0xd4>
  5acc08:	e7943003 	ldr	r3, [r4, r3]
  5acc0c:	e5933000 	ldr	r3, [r3]
  5acc10:	e3530000 	cmp	r3, #0	; 0x0
  5acc14:	0a000001 	beq	5acc20 <_Z18NativeApplyProfileRKN7gameswf12FunctionCallE+0xb0>
  5acc18:	e8bd4010 	pop	{r4, lr}
  5acc1c:	eaf82e28 	b	3b84c4 <_ZN9GS3DStuff18UpdateWaterShadersEv>
  5acc20:	e59f3020 	ldr	r3, [pc, #32]	; 5acc48 <_Z18NativeApplyProfileRKN7gameswf12FunctionCallE+0xd8>
  5acc24:	e7943003 	ldr	r3, [r4, r3]
  5acc28:	e5930000 	ldr	r0, [r3]
  5acc2c:	ebf7a380 	bl	395a34 <_ZN11Application16InitRenderTargetEv>
  5acc30:	eafffff8 	b	5acc18 <_Z18NativeApplyProfileRKN7gameswf12FunctionCallE+0xa8>
  5acc34:	008d891c 	.word	0x008d891c
  5acc38:	0000429c 	.word	0x0000429c
  5acc3c:	000019f8 	.word	0x000019f8
  5acc40:	000015e4 	.word	0x000015e4
  5acc44:	00000848 	.word	0x00000848
  5acc48:	000047e0 	.word	0x000047e0
