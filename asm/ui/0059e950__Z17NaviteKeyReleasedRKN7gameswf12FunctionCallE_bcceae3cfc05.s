/* _Z17NaviteKeyReleasedRKN7gameswf12FunctionCallE
 * NaviteKeyReleased(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30811
 * Address: 0x0059e950  Size: 0x108
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30811
 * Status: analysis listing
 */

0059e950 <_Z17NaviteKeyReleasedRKN7gameswf12FunctionCallE>:
  59e950:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  59e954:	e59f40ec 	ldr	r4, [pc, #236]	; 59ea48 <_Z17NaviteKeyReleasedRKN7gameswf12FunctionCallE+0xf8>
  59e958:	e24dd024 	sub	sp, sp, #36	; 0x24
  59e95c:	e1a07000 	mov	r7, r0
  59e960:	ebf75a75 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  59e964:	e59f30e0 	ldr	r3, [pc, #224]	; 59ea4c <_Z17NaviteKeyReleasedRKN7gameswf12FunctionCallE+0xfc>
  59e968:	e08f4004 	add	r4, pc, r4
  59e96c:	e7943003 	ldr	r3, [r4, r3]
  59e970:	e5d33000 	ldrb	r3, [r3]
  59e974:	e3530000 	cmp	r3, #0	; 0x0
  59e978:	1a000016 	bne	59e9d8 <_Z17NaviteKeyReleasedRKN7gameswf12FunctionCallE+0x88>
  59e97c:	ed9f7b2f 	vldr	d7, [pc, #188]	; 59ea40 <_Z17NaviteKeyReleasedRKN7gameswf12FunctionCallE+0xf0>
  59e980:	e28d3018 	add	r3, sp, #24	; 0x18
  59e984:	e28d500c 	add	r5, sp, #12	; 0xc
  59e988:	e3a0c002 	mov	ip, #2	; 0x2
  59e98c:	ed8d7b06 	vstr	d7, [sp, #24]
  59e990:	e8930003 	ldm	r3, {r0, r1}
  59e994:	e2853004 	add	r3, r5, #4	; 0x4
  59e998:	e5972000 	ldr	r2, [r7]
  59e99c:	e5cdc00c 	strb	ip, [sp, #12]
  59e9a0:	e8830003 	stm	r3, {r0, r1}
  59e9a4:	e1a00002 	mov	r0, r2
  59e9a8:	e1a01005 	mov	r1, r5
  59e9ac:	e3a03000 	mov	r3, #0	; 0x0
  59e9b0:	e5cd300d 	strb	r3, [sp, #13]
  59e9b4:	eb11e6e8 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  59e9b8:	e1a00005 	mov	r0, r5
  59e9bc:	e59f508c 	ldr	r5, [pc, #140]	; 59ea50 <_Z17NaviteKeyReleasedRKN7gameswf12FunctionCallE+0x100>
  59e9c0:	eb11e7c0 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59e9c4:	e7943005 	ldr	r3, [r4, r5]
  59e9c8:	e3a02000 	mov	r2, #0	; 0x0
  59e9cc:	e5832000 	str	r2, [r3]
  59e9d0:	e28dd024 	add	sp, sp, #36	; 0x24
  59e9d4:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  59e9d8:	e59f3074 	ldr	r3, [pc, #116]	; 59ea54 <_Z17NaviteKeyReleasedRKN7gameswf12FunctionCallE+0x104>
  59e9dc:	e7943003 	ldr	r3, [r4, r3]
  59e9e0:	e5d33000 	ldrb	r3, [r3]
  59e9e4:	e3530000 	cmp	r3, #0	; 0x0
  59e9e8:	0affffe3 	beq	59e97c <_Z17NaviteKeyReleasedRKN7gameswf12FunctionCallE+0x2c>
  59e9ec:	e59f505c 	ldr	r5, [pc, #92]	; 59ea50 <_Z17NaviteKeyReleasedRKN7gameswf12FunctionCallE+0x100>
  59e9f0:	e28d1018 	add	r1, sp, #24	; 0x18
  59e9f4:	e5972000 	ldr	r2, [r7]
  59e9f8:	e3a0c002 	mov	ip, #2	; 0x2
  59e9fc:	e5cdc000 	strb	ip, [sp]
  59ea00:	e3a0c000 	mov	ip, #0	; 0x0
  59ea04:	e7940005 	ldr	r0, [r4, r5]
  59ea08:	ed907a00 	flds	s14, [r0]
  59ea0c:	eeb87bc7 	fsitod	d7, s14
  59ea10:	e5cdc001 	strb	ip, [sp, #1]
  59ea14:	e28d3004 	add	r3, sp, #4	; 0x4
  59ea18:	e1a0600d 	mov	r6, sp
  59ea1c:	ed8d7b06 	vstr	d7, [sp, #24]
  59ea20:	e8910003 	ldm	r1, {r0, r1}
  59ea24:	e8830003 	stm	r3, {r0, r1}
  59ea28:	e1a00002 	mov	r0, r2
  59ea2c:	e1a0100d 	mov	r1, sp
  59ea30:	eb11e6c9 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  59ea34:	e1a0000d 	mov	r0, sp
  59ea38:	eb11e7a2 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59ea3c:	eaffffe0 	b	59e9c4 <_Z17NaviteKeyReleasedRKN7gameswf12FunctionCallE+0x74>
  59ea40:	00000000 	.word	0x00000000
  59ea44:	00000000 	.word	0x00000000
  59ea48:	008e6b3c 	.word	0x008e6b3c
  59ea4c:	000009c0 	.word	0x000009c0
  59ea50:	000025fc 	.word	0x000025fc
  59ea54:	00003c28 	.word	0x00003c28
