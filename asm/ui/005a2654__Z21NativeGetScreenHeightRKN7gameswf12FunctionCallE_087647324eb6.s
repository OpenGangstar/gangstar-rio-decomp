/* _Z21NativeGetScreenHeightRKN7gameswf12FunctionCallE
 * NativeGetScreenHeight(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22250
 * Address: 0x005a2654  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22250
 * Status: analysis listing
 */

005a2654 <_Z21NativeGetScreenHeightRKN7gameswf12FunctionCallE>:
  5a2654:	e59f30a0 	ldr	r3, [pc, #160]	; 5a26fc <_Z21NativeGetScreenHeightRKN7gameswf12FunctionCallE+0xa8>
  5a2658:	e92d4030 	push	{r4, r5, lr}
  5a265c:	e79f3003 	ldr	r3, [pc, r3]
  5a2660:	e24dd024 	sub	sp, sp, #36	; 0x24
  5a2664:	e1a05000 	mov	r5, r0
  5a2668:	e28d101c 	add	r1, sp, #28	; 0x1c
  5a266c:	e28d2018 	add	r2, sp, #24	; 0x18
  5a2670:	e5930000 	ldr	r0, [r3]
  5a2674:	e28d4004 	add	r4, sp, #4	; 0x4
  5a2678:	ebf7d9fa 	bl	398e68 <_ZNK11Application19GetScreenDimensionsERiS0_>
  5a267c:	ed9d7a07 	flds	s14, [sp, #28]
  5a2680:	eeb87ac7 	fsitos	s14, s14
  5a2684:	eddf6a1a 	flds	s13, [pc, #104]
  5a2688:	eddf7a1a 	flds	s15, [pc, #104]
  5a268c:	e28d1010 	add	r1, sp, #16	; 0x10
  5a2690:	e5952000 	ldr	r2, [r5]
  5a2694:	e3a00002 	mov	r0, #2	; 0x2
  5a2698:	e5cd0004 	strb	r0, [sp, #4]
  5a269c:	e3a00000 	mov	r0, #0	; 0x0
  5a26a0:	e5cd0005 	strb	r0, [sp, #5]
  5a26a4:	e2843004 	add	r3, r4, #4	; 0x4
  5a26a8:	ee867a87 	fdivs	s14, s13, s14
  5a26ac:	eddd6a06 	flds	s13, [sp, #24]
  5a26b0:	eef86ae6 	fsitos	s13, s13
  5a26b4:	ee467a87 	fmacs	s15, s13, s14
  5a26b8:	eeb77a00 	fconsts	s14, #112
  5a26bc:	ee777a87 	fadds	s15, s15, s14
  5a26c0:	eefd7ae7 	ftosizs	s15, s15
  5a26c4:	eeb86be7 	fsitod	d6, s15
  5a26c8:	edcd7a06 	fsts	s15, [sp, #24]
  5a26cc:	ed8d6b04 	vstr	d6, [sp, #16]
  5a26d0:	e8910003 	ldm	r1, {r0, r1}
  5a26d4:	e8830003 	stm	r3, {r0, r1}
  5a26d8:	e1a00002 	mov	r0, r2
  5a26dc:	e1a01004 	mov	r1, r4
  5a26e0:	eb11d79d 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5a26e4:	e1a00004 	mov	r0, r4
  5a26e8:	eb11d876 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a26ec:	e28dd024 	add	sp, sp, #36	; 0x24
  5a26f0:	e8bd8030 	pop	{r4, r5, pc}
  5a26f4:	44800000 	.word	0x44800000
  5a26f8:	00000000 	.word	0x00000000
  5a26fc:	008e7628 	.word	0x008e7628
