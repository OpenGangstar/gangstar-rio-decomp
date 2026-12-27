/* _Z22NativeGetBodyPartsNameRKN7gameswf12FunctionCallE
 * NativeGetBodyPartsName(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28802
 * Address: 0x0059f708  Size: 0xe4
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28802
 * Status: analysis listing
 */

0059f708 <_Z22NativeGetBodyPartsNameRKN7gameswf12FunctionCallE>:
  59f708:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  59f70c:	e5903014 	ldr	r3, [r0, #20]
  59f710:	e590200c 	ldr	r2, [r0, #12]
  59f714:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  59f718:	e28da01c 	add	sl, sp, #28	; 0x1c
  59f71c:	e3a04000 	mov	r4, #0	; 0x0
  59f720:	e0833083 	add	r3, r3, r3, lsl #1
  59f724:	e28d8010 	add	r8, sp, #16	; 0x10
  59f728:	e5922000 	ldr	r2, [r2]
  59f72c:	e28d6004 	add	r6, sp, #4	; 0x4
  59f730:	e1a03103 	lsl	r3, r3, #2
  59f734:	e0821003 	add	r1, r2, r3
  59f738:	e19230d3 	ldrsb	r3, [r2, r3]
  59f73c:	e3530005 	cmp	r3, #5	; 0x5
  59f740:	13a05000 	movne	r5, #0	; 0x0
  59f744:	05915004 	ldreq	r5, [r1, #4]
  59f748:	e1a00005 	mov	r0, r5
  59f74c:	ebffe6cb 	bl	599280 <_Z10EraseArrayPN7gameswf7ASArrayE>
  59f750:	e59f2090 	ldr	r2, [pc, #144]	; 59f7e8 <_Z22NativeGetBodyPartsNameRKN7gameswf12FunctionCallE+0xe0>
  59f754:	e3073aec 	movw	r3, #31468	; 0x7aec
  59f758:	e1a0000a 	mov	r0, sl
  59f75c:	e79f2002 	ldr	r2, [pc, r2]
  59f760:	e3403001 	movt	r3, #1	; 0x1
  59f764:	e5922000 	ldr	r2, [r2]
  59f768:	e7927003 	ldr	r7, [r2, r3]
  59f76c:	e5971054 	ldr	r1, [r7, #84]
  59f770:	e5cd401c 	strb	r4, [sp, #28]
  59f774:	e5cd401d 	strb	r4, [sp, #29]
  59f778:	eb11e6cb 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  59f77c:	e1a0100a 	mov	r1, sl
  59f780:	e1a00005 	mov	r0, r5
  59f784:	eb0f7e79 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  59f788:	e1a0000a 	mov	r0, sl
  59f78c:	eb11e44d 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59f790:	e597105c 	ldr	r1, [r7, #92]
  59f794:	e1a00008 	mov	r0, r8
  59f798:	e5cd4010 	strb	r4, [sp, #16]
  59f79c:	e5cd4011 	strb	r4, [sp, #17]
  59f7a0:	eb11e6c1 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  59f7a4:	e1a01008 	mov	r1, r8
  59f7a8:	e1a00005 	mov	r0, r5
  59f7ac:	eb0f7e6f 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  59f7b0:	e1a00008 	mov	r0, r8
  59f7b4:	eb11e443 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59f7b8:	e5971058 	ldr	r1, [r7, #88]
  59f7bc:	e1a00006 	mov	r0, r6
  59f7c0:	e5cd4005 	strb	r4, [sp, #5]
  59f7c4:	e5cd4004 	strb	r4, [sp, #4]
  59f7c8:	eb11e6b7 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  59f7cc:	e1a00005 	mov	r0, r5
  59f7d0:	e1a01006 	mov	r1, r6
  59f7d4:	eb0f7e65 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  59f7d8:	e1a00006 	mov	r0, r6
  59f7dc:	eb11e439 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59f7e0:	e28dd02c 	add	sp, sp, #44	; 0x2c
  59f7e4:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  59f7e8:	008ea528 	.word	0x008ea528
