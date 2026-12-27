/* _Z15NativeGetIsShopRKN7gameswf12FunctionCallE
 * NativeGetIsShop(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25439
 * Address: 0x005a2478  Size: 0xc0
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25439
 * Status: analysis listing
 */

005a2478 <_Z15NativeGetIsShopRKN7gameswf12FunctionCallE>:
  5a2478:	e92d4070 	push	{r4, r5, r6, lr}
  5a247c:	e24dd010 	sub	sp, sp, #16	; 0x10
  5a2480:	e5906000 	ldr	r6, [r0]
  5a2484:	ebf7ba94 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5a2488:	e59f40a0 	ldr	r4, [pc, #160]	; 5a2530 <_Z15NativeGetIsShopRKN7gameswf12FunctionCallE+0xb8>
  5a248c:	e08f4004 	add	r4, pc, r4
  5a2490:	e5902010 	ldr	r2, [r0, #16]
  5a2494:	e5903014 	ldr	r3, [r0, #20]
  5a2498:	e0622003 	rsb	r2, r2, r3
  5a249c:	e1b02122 	lsrs	r2, r2, #2
  5a24a0:	0a000013 	beq	5a24f4 <_Z15NativeGetIsShopRKN7gameswf12FunctionCallE+0x7c>
  5a24a4:	e5135004 	ldr	r5, [r3, #-4]
  5a24a8:	e3550000 	cmp	r5, #0	; 0x0
  5a24ac:	0a000010 	beq	5a24f4 <_Z15NativeGetIsShopRKN7gameswf12FunctionCallE+0x7c>
  5a24b0:	e5953000 	ldr	r3, [r5]
  5a24b4:	e1a00005 	mov	r0, r5
  5a24b8:	e1a0e00f 	mov	lr, pc
  5a24bc:	e593f008 	ldr	pc, [r3, #8]
  5a24c0:	e3500000 	cmp	r0, #0	; 0x0
  5a24c4:	0a00000a 	beq	5a24f4 <_Z15NativeGetIsShopRKN7gameswf12FunctionCallE+0x7c>
  5a24c8:	e59f2064 	ldr	r2, [pc, #100]	; 5a2534 <_Z15NativeGetIsShopRKN7gameswf12FunctionCallE+0xbc>
  5a24cc:	e7943002 	ldr	r3, [r4, r2]
  5a24d0:	e1500003 	cmp	r0, r3
  5a24d4:	1a000003 	bne	5a24e8 <_Z15NativeGetIsShopRKN7gameswf12FunctionCallE+0x70>
  5a24d8:	ea000006 	b	5a24f8 <_Z15NativeGetIsShopRKN7gameswf12FunctionCallE+0x80>
  5a24dc:	e7943002 	ldr	r3, [r4, r2]
  5a24e0:	e1500003 	cmp	r0, r3
  5a24e4:	0a000003 	beq	5a24f8 <_Z15NativeGetIsShopRKN7gameswf12FunctionCallE+0x80>
  5a24e8:	e5900004 	ldr	r0, [r0, #4]
  5a24ec:	e3500000 	cmp	r0, #0	; 0x0
  5a24f0:	1afffff9 	bne	5a24dc <_Z15NativeGetIsShopRKN7gameswf12FunctionCallE+0x64>
  5a24f4:	e3a05000 	mov	r5, #0	; 0x0
  5a24f8:	e5d53050 	ldrb	r3, [r5, #80]
  5a24fc:	e28d4004 	add	r4, sp, #4	; 0x4
  5a2500:	e1a00006 	mov	r0, r6
  5a2504:	e1a01004 	mov	r1, r4
  5a2508:	e3a02001 	mov	r2, #1	; 0x1
  5a250c:	e5cd2004 	strb	r2, [sp, #4]
  5a2510:	e5cd3008 	strb	r3, [sp, #8]
  5a2514:	e3a03000 	mov	r3, #0	; 0x0
  5a2518:	e5cd3005 	strb	r3, [sp, #5]
  5a251c:	eb11d80e 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5a2520:	e1a00004 	mov	r0, r4
  5a2524:	eb11d8e7 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a2528:	e28dd010 	add	sp, sp, #16	; 0x10
  5a252c:	e8bd8070 	pop	{r4, r5, r6, pc}
  5a2530:	008e3018 	.word	0x008e3018
  5a2534:	00003ae4 	.word	0x00003ae4
