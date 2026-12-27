/* _Z20NativeIsKindleFire_1RKN7gameswf12FunctionCallE
 * NativeIsKindleFire_1(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23372
 * Address: 0x005a2700  Size: 0xb4
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23372
 * Status: analysis listing
 */

005a2700 <_Z20NativeIsKindleFire_1RKN7gameswf12FunctionCallE>:
  5a2700:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5a2704:	ed9f7b27 	vldr	d7, [pc, #156]	; 5a27a8 <_Z20NativeIsKindleFire_1RKN7gameswf12FunctionCallE+0xa8>
  5a2708:	e24dd024 	sub	sp, sp, #36	; 0x24
  5a270c:	e1a07000 	mov	r7, r0
  5a2710:	e28d5018 	add	r5, sp, #24	; 0x18
  5a2714:	e28d400c 	add	r4, sp, #12	; 0xc
  5a2718:	ed8d7b06 	vstr	d7, [sp, #24]
  5a271c:	e2843004 	add	r3, r4, #4	; 0x4
  5a2720:	e8950003 	ldm	r5, {r0, r1}
  5a2724:	e3a06002 	mov	r6, #2	; 0x2
  5a2728:	e5972000 	ldr	r2, [r7]
  5a272c:	e5cd600c 	strb	r6, [sp, #12]
  5a2730:	e8830003 	stm	r3, {r0, r1}
  5a2734:	e1a00002 	mov	r0, r2
  5a2738:	e1a01004 	mov	r1, r4
  5a273c:	e3a03000 	mov	r3, #0	; 0x0
  5a2740:	e5cd300d 	strb	r3, [sp, #13]
  5a2744:	eb11d784 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5a2748:	e1a00004 	mov	r0, r4
  5a274c:	eb11d85d 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a2750:	ebfe9209 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  5a2754:	e59f1054 	ldr	r1, [pc, #84]	; 5a27b0 <_Z20NativeIsKindleFire_1RKN7gameswf12FunctionCallE+0xb0>
  5a2758:	e08f1001 	add	r1, pc, r1
  5a275c:	ebf738b5 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  5a2760:	e3500000 	cmp	r0, #0	; 0x0
  5a2764:	1a00000d 	bne	5a27a0 <_Z20NativeIsKindleFire_1RKN7gameswf12FunctionCallE+0xa0>
  5a2768:	eeb77b00 	fconstd	d7, #112
  5a276c:	e5972000 	ldr	r2, [r7]
  5a2770:	e5cd6000 	strb	r6, [sp]
  5a2774:	e28d3004 	add	r3, sp, #4	; 0x4
  5a2778:	e5cd0001 	strb	r0, [sp, #1]
  5a277c:	e1a0400d 	mov	r4, sp
  5a2780:	ed8d7b06 	vstr	d7, [sp, #24]
  5a2784:	e8950003 	ldm	r5, {r0, r1}
  5a2788:	e8830003 	stm	r3, {r0, r1}
  5a278c:	e1a00002 	mov	r0, r2
  5a2790:	e1a0100d 	mov	r1, sp
  5a2794:	eb11d770 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5a2798:	e1a0000d 	mov	r0, sp
  5a279c:	eb11d849 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a27a0:	e28dd024 	add	sp, sp, #36	; 0x24
  5a27a4:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  5a27a8:	00000000 	.word	0x00000000
  5a27ac:	00000000 	.word	0x00000000
  5a27b0:	007ad658 	.word	0x007ad658
