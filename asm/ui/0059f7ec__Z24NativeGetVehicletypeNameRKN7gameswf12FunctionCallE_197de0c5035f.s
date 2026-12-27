/* _Z24NativeGetVehicletypeNameRKN7gameswf12FunctionCallE
 * NativeGetVehicletypeName(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3286
 * Address: 0x0059f7ec  Size: 0xe4
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3286
 * Status: analysis listing
 */

0059f7ec <_Z24NativeGetVehicletypeNameRKN7gameswf12FunctionCallE>:
  59f7ec:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  59f7f0:	e5903014 	ldr	r3, [r0, #20]
  59f7f4:	e590200c 	ldr	r2, [r0, #12]
  59f7f8:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  59f7fc:	e28da01c 	add	sl, sp, #28	; 0x1c
  59f800:	e3a04000 	mov	r4, #0	; 0x0
  59f804:	e0833083 	add	r3, r3, r3, lsl #1
  59f808:	e28d8010 	add	r8, sp, #16	; 0x10
  59f80c:	e5922000 	ldr	r2, [r2]
  59f810:	e28d6004 	add	r6, sp, #4	; 0x4
  59f814:	e1a03103 	lsl	r3, r3, #2
  59f818:	e0821003 	add	r1, r2, r3
  59f81c:	e19230d3 	ldrsb	r3, [r2, r3]
  59f820:	e3530005 	cmp	r3, #5	; 0x5
  59f824:	13a05000 	movne	r5, #0	; 0x0
  59f828:	05915004 	ldreq	r5, [r1, #4]
  59f82c:	e1a00005 	mov	r0, r5
  59f830:	ebffe692 	bl	599280 <_Z10EraseArrayPN7gameswf7ASArrayE>
  59f834:	e59f2090 	ldr	r2, [pc, #144]	; 59f8cc <_Z24NativeGetVehicletypeNameRKN7gameswf12FunctionCallE+0xe0>
  59f838:	e3073aec 	movw	r3, #31468	; 0x7aec
  59f83c:	e1a0000a 	mov	r0, sl
  59f840:	e79f2002 	ldr	r2, [pc, r2]
  59f844:	e3403001 	movt	r3, #1	; 0x1
  59f848:	e5922000 	ldr	r2, [r2]
  59f84c:	e7927003 	ldr	r7, [r2, r3]
  59f850:	e5971050 	ldr	r1, [r7, #80]
  59f854:	e5cd401c 	strb	r4, [sp, #28]
  59f858:	e5cd401d 	strb	r4, [sp, #29]
  59f85c:	eb11e692 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  59f860:	e1a0100a 	mov	r1, sl
  59f864:	e1a00005 	mov	r0, r5
  59f868:	eb0f7e40 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  59f86c:	e1a0000a 	mov	r0, sl
  59f870:	eb11e414 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59f874:	e5971048 	ldr	r1, [r7, #72]
  59f878:	e1a00008 	mov	r0, r8
  59f87c:	e5cd4010 	strb	r4, [sp, #16]
  59f880:	e5cd4011 	strb	r4, [sp, #17]
  59f884:	eb11e688 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  59f888:	e1a01008 	mov	r1, r8
  59f88c:	e1a00005 	mov	r0, r5
  59f890:	eb0f7e36 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  59f894:	e1a00008 	mov	r0, r8
  59f898:	eb11e40a 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59f89c:	e597104c 	ldr	r1, [r7, #76]
  59f8a0:	e1a00006 	mov	r0, r6
  59f8a4:	e5cd4005 	strb	r4, [sp, #5]
  59f8a8:	e5cd4004 	strb	r4, [sp, #4]
  59f8ac:	eb11e67e 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  59f8b0:	e1a00005 	mov	r0, r5
  59f8b4:	e1a01006 	mov	r1, r6
  59f8b8:	eb0f7e2c 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  59f8bc:	e1a00006 	mov	r0, r6
  59f8c0:	eb11e400 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59f8c4:	e28dd02c 	add	sp, sp, #44	; 0x2c
  59f8c8:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  59f8cc:	008ea444 	.word	0x008ea444
