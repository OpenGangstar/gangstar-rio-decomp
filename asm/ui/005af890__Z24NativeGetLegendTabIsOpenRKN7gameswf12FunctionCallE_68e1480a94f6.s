/* _Z24NativeGetLegendTabIsOpenRKN7gameswf12FunctionCallE
 * NativeGetLegendTabIsOpen(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25485
 * Address: 0x005af890  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25485
 * Status: analysis listing
 */

005af890 <_Z24NativeGetLegendTabIsOpenRKN7gameswf12FunctionCallE>:
  5af890:	e92d4030 	push	{r4, r5, lr}
  5af894:	e24dd014 	sub	sp, sp, #20	; 0x14
  5af898:	e5905000 	ldr	r5, [r0]
  5af89c:	ebf7845a 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5af8a0:	e28d4004 	add	r4, sp, #4	; 0x4
  5af8a4:	e3a02001 	mov	r2, #1	; 0x1
  5af8a8:	e1a01004 	mov	r1, r4
  5af8ac:	e5d030c4 	ldrb	r3, [r0, #196]
  5af8b0:	e1a00005 	mov	r0, r5
  5af8b4:	e5cd2004 	strb	r2, [sp, #4]
  5af8b8:	e3a02000 	mov	r2, #0	; 0x0
  5af8bc:	e5cd2005 	strb	r2, [sp, #5]
  5af8c0:	e5cd3008 	strb	r3, [sp, #8]
  5af8c4:	eb11a324 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5af8c8:	e1a00004 	mov	r0, r4
  5af8cc:	eb11a3fd 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5af8d0:	e28dd014 	add	sp, sp, #20	; 0x14
  5af8d4:	e8bd8030 	pop	{r4, r5, pc}
