/* _Z14NativeIsXperiaRKN7gameswf12FunctionCallE
 * NativeIsXperia(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25338
 * Address: 0x0059e734  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25338
 * Status: analysis listing
 */

0059e734 <_Z14NativeIsXperiaRKN7gameswf12FunctionCallE>:
  59e734:	e92d4030 	push	{r4, r5, lr}
  59e738:	e24dd014 	sub	sp, sp, #20	; 0x14
  59e73c:	e5905000 	ldr	r5, [r0]
  59e740:	ebf75afd 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  59e744:	ebf75b2c 	bl	3753fc <_ZNK3glf3App8isXperiaEv>
  59e748:	e28d4004 	add	r4, sp, #4	; 0x4
  59e74c:	e1a01004 	mov	r1, r4
  59e750:	e3a03001 	mov	r3, #1	; 0x1
  59e754:	e5cd3004 	strb	r3, [sp, #4]
  59e758:	e3a03000 	mov	r3, #0	; 0x0
  59e75c:	e5cd3005 	strb	r3, [sp, #5]
  59e760:	e5cd0008 	strb	r0, [sp, #8]
  59e764:	e1a00005 	mov	r0, r5
  59e768:	eb11e77b 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  59e76c:	e1a00004 	mov	r0, r4
  59e770:	eb11e854 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59e774:	e28dd014 	add	sp, sp, #20	; 0x14
  59e778:	e8bd8030 	pop	{r4, r5, pc}
