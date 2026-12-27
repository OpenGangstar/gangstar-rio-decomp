/* _Z17NaviteGetGLSBuildRKN7gameswf12FunctionCallE
 * NaviteGetGLSBuild(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32380
 * Address: 0x0059e8f8  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32380
 * Status: analysis listing
 */

0059e8f8 <_Z17NaviteGetGLSBuildRKN7gameswf12FunctionCallE>:
  59e8f8:	e92d4030 	push	{r4, r5, lr}
  59e8fc:	e24dd014 	sub	sp, sp, #20	; 0x14
  59e900:	e5905000 	ldr	r5, [r0]
  59e904:	ebf75a8c 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  59e908:	e3a03001 	mov	r3, #1	; 0x1
  59e90c:	e5cd3004 	strb	r3, [sp, #4]
  59e910:	e59f3030 	ldr	r3, [pc, #48]	; 59e948 <_Z17NaviteGetGLSBuildRKN7gameswf12FunctionCallE+0x50>
  59e914:	e28d4004 	add	r4, sp, #4	; 0x4
  59e918:	e1a00005 	mov	r0, r5
  59e91c:	e1a01004 	mov	r1, r4
  59e920:	e79f3003 	ldr	r3, [pc, r3]
  59e924:	e3a02000 	mov	r2, #0	; 0x0
  59e928:	e5cd2005 	strb	r2, [sp, #5]
  59e92c:	e5d33000 	ldrb	r3, [r3]
  59e930:	e5cd3008 	strb	r3, [sp, #8]
  59e934:	eb11e708 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  59e938:	e1a00004 	mov	r0, r4
  59e93c:	eb11e7e1 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59e940:	e28dd014 	add	sp, sp, #20	; 0x14
  59e944:	e8bd8030 	pop	{r4, r5, pc}
  59e948:	008e9540 	.word	0x008e9540
