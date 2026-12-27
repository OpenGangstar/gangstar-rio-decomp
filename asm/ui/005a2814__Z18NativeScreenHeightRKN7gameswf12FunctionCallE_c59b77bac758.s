/* _Z18NativeScreenHeightRKN7gameswf12FunctionCallE
 * NativeScreenHeight(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10228
 * Address: 0x005a2814  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10228
 * Status: analysis listing
 */

005a2814 <_Z18NativeScreenHeightRKN7gameswf12FunctionCallE>:
  5a2814:	e59f308c 	ldr	r3, [pc, #140]	; 5a28a8 <_Z18NativeScreenHeightRKN7gameswf12FunctionCallE+0x94>
  5a2818:	ed9f6a20 	flds	s12, [pc, #128]
  5a281c:	e92d4010 	push	{r4, lr}
  5a2820:	eddf7a1f 	flds	s15, [pc, #124]
  5a2824:	e79f3003 	ldr	r3, [pc, r3]
  5a2828:	ed937a00 	flds	s14, [r3]
  5a282c:	eeb87ac7 	fsitos	s14, s14
  5a2830:	e59f3074 	ldr	r3, [pc, #116]	; 5a28ac <_Z18NativeScreenHeightRKN7gameswf12FunctionCallE+0x98>
  5a2834:	e24dd018 	sub	sp, sp, #24	; 0x18
  5a2838:	e5902000 	ldr	r2, [r0]
  5a283c:	e79f3003 	ldr	r3, [pc, r3]
  5a2840:	edd36a00 	flds	s13, [r3]
  5a2844:	e28d1010 	add	r1, sp, #16	; 0x10
  5a2848:	e28d4004 	add	r4, sp, #4	; 0x4
  5a284c:	e3a00002 	mov	r0, #2	; 0x2
  5a2850:	e5cd0004 	strb	r0, [sp, #4]
  5a2854:	e3a00000 	mov	r0, #0	; 0x0
  5a2858:	e5cd0005 	strb	r0, [sp, #5]
  5a285c:	e2843004 	add	r3, r4, #4	; 0x4
  5a2860:	ee867a07 	fdivs	s14, s12, s14
  5a2864:	eef86ae6 	fsitos	s13, s13
  5a2868:	ee467a87 	fmacs	s15, s13, s14
  5a286c:	eeb77a00 	fconsts	s14, #112
  5a2870:	ee777a87 	fadds	s15, s15, s14
  5a2874:	eeb77ae7 	fcvtds	d7, s15
  5a2878:	ed8d7b04 	vstr	d7, [sp, #16]
  5a287c:	e8910003 	ldm	r1, {r0, r1}
  5a2880:	e8830003 	stm	r3, {r0, r1}
  5a2884:	e1a00002 	mov	r0, r2
  5a2888:	e1a01004 	mov	r1, r4
  5a288c:	eb11d732 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5a2890:	e1a00004 	mov	r0, r4
  5a2894:	eb11d80b 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a2898:	e28dd018 	add	sp, sp, #24	; 0x18
  5a289c:	e8bd8010 	pop	{r4, pc}
  5a28a0:	44800000 	.word	0x44800000
  5a28a4:	00000000 	.word	0x00000000
  5a28a8:	008e6630 	.word	0x008e6630
  5a28ac:	008e333c 	.word	0x008e333c
