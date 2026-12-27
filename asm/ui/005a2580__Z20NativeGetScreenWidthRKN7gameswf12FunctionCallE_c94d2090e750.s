/* _Z20NativeGetScreenWidthRKN7gameswf12FunctionCallE
 * NativeGetScreenWidth(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35026
 * Address: 0x005a2580  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35026
 * Status: analysis listing
 */

005a2580 <_Z20NativeGetScreenWidthRKN7gameswf12FunctionCallE>:
  5a2580:	e59f306c 	ldr	r3, [pc, #108]	; 5a25f4 <_Z20NativeGetScreenWidthRKN7gameswf12FunctionCallE+0x74>
  5a2584:	e92d4030 	push	{r4, r5, lr}
  5a2588:	e79f3003 	ldr	r3, [pc, r3]
  5a258c:	e24dd024 	sub	sp, sp, #36	; 0x24
  5a2590:	e1a05000 	mov	r5, r0
  5a2594:	e28d101c 	add	r1, sp, #28	; 0x1c
  5a2598:	e28d2018 	add	r2, sp, #24	; 0x18
  5a259c:	e5930000 	ldr	r0, [r3]
  5a25a0:	e28d4004 	add	r4, sp, #4	; 0x4
  5a25a4:	ebf7da2f 	bl	398e68 <_ZNK11Application19GetScreenDimensionsERiS0_>
  5a25a8:	ed9d7a07 	flds	s14, [sp, #28]
  5a25ac:	eeb87bc7 	fsitod	d7, s14
  5a25b0:	e28d1010 	add	r1, sp, #16	; 0x10
  5a25b4:	e5952000 	ldr	r2, [r5]
  5a25b8:	e3a00002 	mov	r0, #2	; 0x2
  5a25bc:	e5cd0004 	strb	r0, [sp, #4]
  5a25c0:	e3a00000 	mov	r0, #0	; 0x0
  5a25c4:	e5cd0005 	strb	r0, [sp, #5]
  5a25c8:	e2843004 	add	r3, r4, #4	; 0x4
  5a25cc:	ed8d7b04 	vstr	d7, [sp, #16]
  5a25d0:	e8910003 	ldm	r1, {r0, r1}
  5a25d4:	e8830003 	stm	r3, {r0, r1}
  5a25d8:	e1a00002 	mov	r0, r2
  5a25dc:	e1a01004 	mov	r1, r4
  5a25e0:	eb11d7dd 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5a25e4:	e1a00004 	mov	r0, r4
  5a25e8:	eb11d8b6 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a25ec:	e28dd024 	add	sp, sp, #36	; 0x24
  5a25f0:	e8bd8030 	pop	{r4, r5, pc}
  5a25f4:	008e76fc 	.word	0x008e76fc
