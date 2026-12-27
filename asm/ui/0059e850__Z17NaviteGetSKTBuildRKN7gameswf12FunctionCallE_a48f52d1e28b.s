/* _Z17NaviteGetSKTBuildRKN7gameswf12FunctionCallE
 * NaviteGetSKTBuild(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34168
 * Address: 0x0059e850  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34168
 * Status: analysis listing
 */

0059e850 <_Z17NaviteGetSKTBuildRKN7gameswf12FunctionCallE>:
  59e850:	e92d4030 	push	{r4, r5, lr}
  59e854:	e24dd014 	sub	sp, sp, #20	; 0x14
  59e858:	e5905000 	ldr	r5, [r0]
  59e85c:	ebf75ab6 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  59e860:	e3a03001 	mov	r3, #1	; 0x1
  59e864:	e5cd3004 	strb	r3, [sp, #4]
  59e868:	e59f3030 	ldr	r3, [pc, #48]	; 59e8a0 <_Z17NaviteGetSKTBuildRKN7gameswf12FunctionCallE+0x50>
  59e86c:	e28d4004 	add	r4, sp, #4	; 0x4
  59e870:	e1a00005 	mov	r0, r5
  59e874:	e1a01004 	mov	r1, r4
  59e878:	e79f3003 	ldr	r3, [pc, r3]
  59e87c:	e3a02000 	mov	r2, #0	; 0x0
  59e880:	e5cd2005 	strb	r2, [sp, #5]
  59e884:	e5d33000 	ldrb	r3, [r3]
  59e888:	e5cd3008 	strb	r3, [sp, #8]
  59e88c:	eb11e732 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  59e890:	e1a00004 	mov	r0, r4
  59e894:	eb11e80b 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59e898:	e28dd014 	add	sp, sp, #20	; 0x14
  59e89c:	e8bd8030 	pop	{r4, r5, pc}
  59e8a0:	008eb370 	.word	0x008eb370
