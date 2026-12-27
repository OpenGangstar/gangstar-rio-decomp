/* _Z16NativeGetEndTypeRKN7gameswf12FunctionCallE
 * NativeGetEndType(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16243
 * Address: 0x005aa9f0  Size: 0x200
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16243
 * Status: analysis listing
 */

005aa9f0 <_Z16NativeGetEndTypeRKN7gameswf12FunctionCallE>:
  5aa9f0:	e92d4070 	push	{r4, r5, r6, lr}
  5aa9f4:	e24dd038 	sub	sp, sp, #56	; 0x38
  5aa9f8:	e1a04000 	mov	r4, r0
  5aa9fc:	ebf798cb 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5aaa00:	ebfe5f99 	bl	54286c <_ZN12SoundManager13beginCutsceneEv>
  5aaa04:	e59f31cc 	ldr	r3, [pc, #460]	; 5aabd8 <_Z16NativeGetEndTypeRKN7gameswf12FunctionCallE+0x1e8>
  5aaa08:	e79f5003 	ldr	r5, [pc, r3]
  5aaa0c:	e5953000 	ldr	r3, [r5]
  5aaa10:	e1a00003 	mov	r0, r3
  5aaa14:	e5933000 	ldr	r3, [r3]
  5aaa18:	e1a0e00f 	mov	lr, pc
  5aaa1c:	e593f098 	ldr	pc, [r3, #152]
  5aaa20:	e3500000 	cmp	r0, #0	; 0x0
  5aaa24:	1a00003c 	bne	5aab1c <_Z16NativeGetEndTypeRKN7gameswf12FunctionCallE+0x12c>
  5aaa28:	e5953000 	ldr	r3, [r5]
  5aaa2c:	e5d35af2 	ldrb	r5, [r3, #2802]
  5aaa30:	e3550000 	cmp	r5, #0	; 0x0
  5aaa34:	1a000054 	bne	5aab8c <_Z16NativeGetEndTypeRKN7gameswf12FunctionCallE+0x19c>
  5aaa38:	e5d328fa 	ldrb	r2, [r3, #2298]
  5aaa3c:	e3520000 	cmp	r2, #0	; 0x0
  5aaa40:	1a000017 	bne	5aaaa4 <_Z16NativeGetEndTypeRKN7gameswf12FunctionCallE+0xb4>
  5aaa44:	ebf798b9 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5aaa48:	e59f118c 	ldr	r1, [pc, #396]	; 5aabdc <_Z16NativeGetEndTypeRKN7gameswf12FunctionCallE+0x1ec>
  5aaa4c:	e3a02000 	mov	r2, #0	; 0x0
  5aaa50:	e1a0500d 	mov	r5, sp
  5aaa54:	e08f1001 	add	r1, pc, r1
  5aaa58:	ebfe62b6 	bl	543538 <_ZN12SoundManager17playPriorityAudioEPKcb>
  5aaa5c:	eeb07b00 	fconstd	d7, #0
  5aaa60:	e28d1030 	add	r1, sp, #48	; 0x30
  5aaa64:	e5942000 	ldr	r2, [r4]
  5aaa68:	e3a00002 	mov	r0, #2	; 0x2
  5aaa6c:	e5cd0000 	strb	r0, [sp]
  5aaa70:	e3a00000 	mov	r0, #0	; 0x0
  5aaa74:	e5cd0001 	strb	r0, [sp, #1]
  5aaa78:	e28d3004 	add	r3, sp, #4	; 0x4
  5aaa7c:	ed8d7b0c 	vstr	d7, [sp, #48]
  5aaa80:	e8910003 	ldm	r1, {r0, r1}
  5aaa84:	e8830003 	stm	r3, {r0, r1}
  5aaa88:	e1a00002 	mov	r0, r2
  5aaa8c:	e1a0100d 	mov	r1, sp
  5aaa90:	eb11b6b1 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5aaa94:	e1a0000d 	mov	r0, sp
  5aaa98:	eb11b78a 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5aaa9c:	e28dd038 	add	sp, sp, #56	; 0x38
  5aaaa0:	e8bd8070 	pop	{r4, r5, r6, pc}
  5aaaa4:	e5d33af0 	ldrb	r3, [r3, #2800]
  5aaaa8:	e3530000 	cmp	r3, #0	; 0x0
  5aaaac:	0affffe4 	beq	5aaa44 <_Z16NativeGetEndTypeRKN7gameswf12FunctionCallE+0x54>
  5aaab0:	ebf7989e 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5aaab4:	e59f1124 	ldr	r1, [pc, #292]	; 5aabe0 <_Z16NativeGetEndTypeRKN7gameswf12FunctionCallE+0x1f0>
  5aaab8:	e3a02000 	mov	r2, #0	; 0x0
  5aaabc:	e28d600c 	add	r6, sp, #12	; 0xc
  5aaac0:	e08f1001 	add	r1, pc, r1
  5aaac4:	ebfe5a8e 	bl	541504 <_ZN12SoundManager4stopEPKcf>
  5aaac8:	ebf79898 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5aaacc:	e59f1110 	ldr	r1, [pc, #272]	; 5aabe4 <_Z16NativeGetEndTypeRKN7gameswf12FunctionCallE+0x1f4>
  5aaad0:	e1a02005 	mov	r2, r5
  5aaad4:	e08f1001 	add	r1, pc, r1
  5aaad8:	ebfe6296 	bl	543538 <_ZN12SoundManager17playPriorityAudioEPKcb>
  5aaadc:	eebf7b00 	fconstd	d7, #240
  5aaae0:	e28d1030 	add	r1, sp, #48	; 0x30
  5aaae4:	e5942000 	ldr	r2, [r4]
  5aaae8:	e3a00002 	mov	r0, #2	; 0x2
  5aaaec:	e5cd500d 	strb	r5, [sp, #13]
  5aaaf0:	e5cd000c 	strb	r0, [sp, #12]
  5aaaf4:	e2863004 	add	r3, r6, #4	; 0x4
  5aaaf8:	ed8d7b0c 	vstr	d7, [sp, #48]
  5aaafc:	e8910003 	ldm	r1, {r0, r1}
  5aab00:	e8830003 	stm	r3, {r0, r1}
  5aab04:	e1a00002 	mov	r0, r2
  5aab08:	e1a01006 	mov	r1, r6
  5aab0c:	eb11b692 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5aab10:	e1a00006 	mov	r0, r6
  5aab14:	eb11b76b 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5aab18:	eaffffdf 	b	5aaa9c <_Z16NativeGetEndTypeRKN7gameswf12FunctionCallE+0xac>
  5aab1c:	ebf79883 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5aab20:	e59f10c0 	ldr	r1, [pc, #192]	; 5aabe8 <_Z16NativeGetEndTypeRKN7gameswf12FunctionCallE+0x1f8>
  5aab24:	e3a02000 	mov	r2, #0	; 0x0
  5aab28:	e28d5024 	add	r5, sp, #36	; 0x24
  5aab2c:	e08f1001 	add	r1, pc, r1
  5aab30:	ebfe5a73 	bl	541504 <_ZN12SoundManager4stopEPKcf>
  5aab34:	ebf7987d 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5aab38:	e59f10ac 	ldr	r1, [pc, #172]	; 5aabec <_Z16NativeGetEndTypeRKN7gameswf12FunctionCallE+0x1fc>
  5aab3c:	e3a02000 	mov	r2, #0	; 0x0
  5aab40:	e08f1001 	add	r1, pc, r1
  5aab44:	ebfe627b 	bl	543538 <_ZN12SoundManager17playPriorityAudioEPKcb>
  5aab48:	ed9f7b20 	vldr	d7, [pc, #128]	; 5aabd0 <_Z16NativeGetEndTypeRKN7gameswf12FunctionCallE+0x1e0>
  5aab4c:	e28d3030 	add	r3, sp, #48	; 0x30
  5aab50:	e3a0c002 	mov	ip, #2	; 0x2
  5aab54:	ed8d7b0c 	vstr	d7, [sp, #48]
  5aab58:	e8930003 	ldm	r3, {r0, r1}
  5aab5c:	e2853004 	add	r3, r5, #4	; 0x4
  5aab60:	e5942000 	ldr	r2, [r4]
  5aab64:	e5cdc024 	strb	ip, [sp, #36]
  5aab68:	e8830003 	stm	r3, {r0, r1}
  5aab6c:	e1a00002 	mov	r0, r2
  5aab70:	e1a01005 	mov	r1, r5
  5aab74:	e3a03000 	mov	r3, #0	; 0x0
  5aab78:	e5cd3025 	strb	r3, [sp, #37]
  5aab7c:	eb11b676 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5aab80:	e1a00005 	mov	r0, r5
  5aab84:	eb11b74f 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5aab88:	eaffffc3 	b	5aaa9c <_Z16NativeGetEndTypeRKN7gameswf12FunctionCallE+0xac>
  5aab8c:	eeb77b00 	fconstd	d7, #112
  5aab90:	e28d1030 	add	r1, sp, #48	; 0x30
  5aab94:	e5942000 	ldr	r2, [r4]
  5aab98:	e28d5018 	add	r5, sp, #24	; 0x18
  5aab9c:	e5cd0019 	strb	r0, [sp, #25]
  5aaba0:	e3a00002 	mov	r0, #2	; 0x2
  5aaba4:	e5cd0018 	strb	r0, [sp, #24]
  5aaba8:	e2853004 	add	r3, r5, #4	; 0x4
  5aabac:	ed8d7b0c 	vstr	d7, [sp, #48]
  5aabb0:	e8910003 	ldm	r1, {r0, r1}
  5aabb4:	e8830003 	stm	r3, {r0, r1}
  5aabb8:	e1a00002 	mov	r0, r2
  5aabbc:	e1a01005 	mov	r1, r5
  5aabc0:	eb11b665 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5aabc4:	e1a00005 	mov	r0, r5
  5aabc8:	eb11b73e 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5aabcc:	eaffffb2 	b	5aaa9c <_Z16NativeGetEndTypeRKN7gameswf12FunctionCallE+0xac>
  5aabd0:	00000000 	.word	0x00000000
  5aabd4:	00000000 	.word	0x00000000
  5aabd8:	008de1e4 	.word	0x008de1e4
  5aabdc:	00782b6c 	.word	0x00782b6c
  5aabe0:	00798d18 	.word	0x00798d18
  5aabe4:	00782afc 	.word	0x00782afc
  5aabe8:	00798cac 	.word	0x00798cac
  5aabec:	00782a90 	.word	0x00782a90
