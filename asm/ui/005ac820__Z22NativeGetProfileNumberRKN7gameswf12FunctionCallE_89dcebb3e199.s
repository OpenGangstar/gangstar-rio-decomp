/* _Z22NativeGetProfileNumberRKN7gameswf12FunctionCallE
 * NativeGetProfileNumber(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28470
 * Address: 0x005ac820  Size: 0xec
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28470
 * Status: analysis listing
 */

005ac820 <_Z22NativeGetProfileNumberRKN7gameswf12FunctionCallE>:
  5ac820:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5ac824:	e5903014 	ldr	r3, [r0, #20]
  5ac828:	e590200c 	ldr	r2, [r0, #12]
  5ac82c:	e24dd010 	sub	sp, sp, #16	; 0x10
  5ac830:	e59f70cc 	ldr	r7, [pc, #204]	; 5ac904 <_Z22NativeGetProfileNumberRKN7gameswf12FunctionCallE+0xe4>
  5ac834:	e0833083 	add	r3, r3, r3, lsl #1
  5ac838:	e59f80c8 	ldr	r8, [pc, #200]	; 5ac908 <_Z22NativeGetProfileNumberRKN7gameswf12FunctionCallE+0xe8>
  5ac83c:	e5922000 	ldr	r2, [r2]
  5ac840:	e08f7007 	add	r7, pc, r7
  5ac844:	e1a03103 	lsl	r3, r3, #2
  5ac848:	e0821003 	add	r1, r2, r3
  5ac84c:	e19230d3 	ldrsb	r3, [r2, r3]
  5ac850:	e3530005 	cmp	r3, #5	; 0x5
  5ac854:	e7973008 	ldr	r3, [r7, r8]
  5ac858:	13a09000 	movne	r9, #0	; 0x0
  5ac85c:	05919004 	ldreq	r9, [r1, #4]
  5ac860:	e5932004 	ldr	r2, [r3, #4]
  5ac864:	e5933000 	ldr	r3, [r3]
  5ac868:	e0632002 	rsb	r2, r3, r2
  5ac86c:	e1a02142 	asr	r2, r2, #2
  5ac870:	e0622182 	rsb	r2, r2, r2, lsl #3
  5ac874:	e0822482 	add	r2, r2, r2, lsl #9
  5ac878:	e0822902 	add	r2, r2, r2, lsl #18
  5ac87c:	e3520000 	cmp	r2, #0	; 0x0
  5ac880:	0a00001d 	beq	5ac8fc <_Z22NativeGetProfileNumberRKN7gameswf12FunctionCallE+0xdc>
  5ac884:	e3a01000 	mov	r1, #0	; 0x0
  5ac888:	e28d5004 	add	r5, sp, #4	; 0x4
  5ac88c:	e1a04001 	mov	r4, r1
  5ac890:	e3a0af49 	mov	sl, #292	; 0x124
  5ac894:	e1a06001 	mov	r6, r1
  5ac898:	e023319a 	mla	r3, sl, r1, r3
  5ac89c:	e1a00005 	mov	r0, r5
  5ac8a0:	e2844001 	add	r4, r4, #1	; 0x1
  5ac8a4:	e59330ac 	ldr	r3, [r3, #172]
  5ac8a8:	e5931000 	ldr	r1, [r3]
  5ac8ac:	e5cd6004 	strb	r6, [sp, #4]
  5ac8b0:	e5cd6005 	strb	r6, [sp, #5]
  5ac8b4:	eb11b27c 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5ac8b8:	e1a01005 	mov	r1, r5
  5ac8bc:	e1a00009 	mov	r0, r9
  5ac8c0:	eb0f4a2a 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  5ac8c4:	e1a00005 	mov	r0, r5
  5ac8c8:	eb11affe 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5ac8cc:	e7973008 	ldr	r3, [r7, r8]
  5ac8d0:	e1a01004 	mov	r1, r4
  5ac8d4:	e5932004 	ldr	r2, [r3, #4]
  5ac8d8:	e5933000 	ldr	r3, [r3]
  5ac8dc:	e0632002 	rsb	r2, r3, r2
  5ac8e0:	e1a02142 	asr	r2, r2, #2
  5ac8e4:	e0622182 	rsb	r2, r2, r2, lsl #3
  5ac8e8:	e0822482 	add	r2, r2, r2, lsl #9
  5ac8ec:	e0822902 	add	r2, r2, r2, lsl #18
  5ac8f0:	e2622000 	rsb	r2, r2, #0	; 0x0
  5ac8f4:	e1540002 	cmp	r4, r2
  5ac8f8:	3affffe6 	bcc	5ac898 <_Z22NativeGetProfileNumberRKN7gameswf12FunctionCallE+0x78>
  5ac8fc:	e28dd010 	add	sp, sp, #16	; 0x10
  5ac900:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5ac904:	008d8c64 	.word	0x008d8c64
  5ac908:	0000429c 	.word	0x0000429c
