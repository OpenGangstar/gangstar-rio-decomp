/* _Z20NaviteGetSKTBuildIGPRKN7gameswf12FunctionCallE
 * NaviteGetSKTBuildIGP(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27870
 * Address: 0x0059e8a4  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27870
 * Status: analysis listing
 */

0059e8a4 <_Z20NaviteGetSKTBuildIGPRKN7gameswf12FunctionCallE>:
  59e8a4:	e92d4030 	push	{r4, r5, lr}
  59e8a8:	e24dd014 	sub	sp, sp, #20	; 0x14
  59e8ac:	e5905000 	ldr	r5, [r0]
  59e8b0:	ebf75aa1 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  59e8b4:	e3a03001 	mov	r3, #1	; 0x1
  59e8b8:	e5cd3004 	strb	r3, [sp, #4]
  59e8bc:	e59f3030 	ldr	r3, [pc, #48]	; 59e8f4 <_Z20NaviteGetSKTBuildIGPRKN7gameswf12FunctionCallE+0x50>
  59e8c0:	e28d4004 	add	r4, sp, #4	; 0x4
  59e8c4:	e1a00005 	mov	r0, r5
  59e8c8:	e1a01004 	mov	r1, r4
  59e8cc:	e79f3003 	ldr	r3, [pc, r3]
  59e8d0:	e3a02000 	mov	r2, #0	; 0x0
  59e8d4:	e5cd2005 	strb	r2, [sp, #5]
  59e8d8:	e5d33000 	ldrb	r3, [r3]
  59e8dc:	e5cd3008 	strb	r3, [sp, #8]
  59e8e0:	eb11e71d 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  59e8e4:	e1a00004 	mov	r0, r4
  59e8e8:	eb11e7f6 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59e8ec:	e28dd014 	add	sp, sp, #20	; 0x14
  59e8f0:	e8bd8030 	pop	{r4, r5, pc}
  59e8f4:	008e8aa0 	.word	0x008e8aa0
