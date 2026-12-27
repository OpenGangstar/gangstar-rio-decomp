/* _Z23NativeGetGameIsFinishedRKN7gameswf12FunctionCallE
 * NativeGetGameIsFinished(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20585
 * Address: 0x005b157c  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20585
 * Status: analysis listing
 */

005b157c <_Z23NativeGetGameIsFinishedRKN7gameswf12FunctionCallE>:
  5b157c:	e92d4030 	push	{r4, r5, lr}
  5b1580:	e24dd014 	sub	sp, sp, #20	; 0x14
  5b1584:	e1a05000 	mov	r5, r0
  5b1588:	ebf77da4 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5b158c:	e28d4004 	add	r4, sp, #4	; 0x4
  5b1590:	e5952000 	ldr	r2, [r5]
  5b1594:	e1a01004 	mov	r1, r4
  5b1598:	e5903680 	ldr	r3, [r0, #1664]
  5b159c:	e1a00002 	mov	r0, r2
  5b15a0:	e3a02001 	mov	r2, #1	; 0x1
  5b15a4:	e5cd2004 	strb	r2, [sp, #4]
  5b15a8:	e1530002 	cmp	r3, r2
  5b15ac:	13a03000 	movne	r3, #0	; 0x0
  5b15b0:	03a03001 	moveq	r3, #1	; 0x1
  5b15b4:	e3a02000 	mov	r2, #0	; 0x0
  5b15b8:	e5cd3008 	strb	r3, [sp, #8]
  5b15bc:	e5cd2005 	strb	r2, [sp, #5]
  5b15c0:	eb119be5 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5b15c4:	e1a00004 	mov	r0, r4
  5b15c8:	eb119cbe 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5b15cc:	e28dd014 	add	sp, sp, #20	; 0x14
  5b15d0:	e8bd8030 	pop	{r4, r5, pc}
