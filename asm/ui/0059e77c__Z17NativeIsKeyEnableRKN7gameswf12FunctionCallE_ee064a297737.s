/* _Z17NativeIsKeyEnableRKN7gameswf12FunctionCallE
 * NativeIsKeyEnable(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29265
 * Address: 0x0059e77c  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29265
 * Status: analysis listing
 */

0059e77c <_Z17NativeIsKeyEnableRKN7gameswf12FunctionCallE>:
  59e77c:	e92d4030 	push	{r4, r5, lr}
  59e780:	e24dd014 	sub	sp, sp, #20	; 0x14
  59e784:	e5905000 	ldr	r5, [r0]
  59e788:	ebf75aeb 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  59e78c:	e59f3048 	ldr	r3, [pc, #72]	; 59e7dc <_Z17NativeIsKeyEnableRKN7gameswf12FunctionCallE+0x60>
  59e790:	e79f3003 	ldr	r3, [pc, r3]
  59e794:	e5d33000 	ldrb	r3, [r3]
  59e798:	e3530000 	cmp	r3, #0	; 0x0
  59e79c:	159f303c 	ldrne	r3, [pc, #60]	; 59e7e0 <_Z17NativeIsKeyEnableRKN7gameswf12FunctionCallE+0x64>
  59e7a0:	179f3003 	ldrne	r3, [pc, r3]
  59e7a4:	15d33000 	ldrbne	r3, [r3]
  59e7a8:	e28d4004 	add	r4, sp, #4	; 0x4
  59e7ac:	e1a00005 	mov	r0, r5
  59e7b0:	e1a01004 	mov	r1, r4
  59e7b4:	e5cd3008 	strb	r3, [sp, #8]
  59e7b8:	e3a03001 	mov	r3, #1	; 0x1
  59e7bc:	e5cd3004 	strb	r3, [sp, #4]
  59e7c0:	e3a03000 	mov	r3, #0	; 0x0
  59e7c4:	e5cd3005 	strb	r3, [sp, #5]
  59e7c8:	eb11e763 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  59e7cc:	e1a00004 	mov	r0, r4
  59e7d0:	eb11e83c 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59e7d4:	e28dd014 	add	sp, sp, #20	; 0x14
  59e7d8:	e8bd8030 	pop	{r4, r5, pc}
  59e7dc:	008e76d4 	.word	0x008e76d4
  59e7e0:	008ea92c 	.word	0x008ea92c
