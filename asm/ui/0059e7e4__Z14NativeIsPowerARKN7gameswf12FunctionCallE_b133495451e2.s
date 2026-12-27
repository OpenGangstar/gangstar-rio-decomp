/* _Z14NativeIsPowerARKN7gameswf12FunctionCallE
 * NativeIsPowerA(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28785
 * Address: 0x0059e7e4  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28785
 * Status: analysis listing
 */

0059e7e4 <_Z14NativeIsPowerARKN7gameswf12FunctionCallE>:
  59e7e4:	e59f3060 	ldr	r3, [pc, #96]	; 59e84c <_Z14NativeIsPowerARKN7gameswf12FunctionCallE+0x68>
  59e7e8:	e92d4030 	push	{r4, r5, lr}
  59e7ec:	e79f3003 	ldr	r3, [pc, r3]
  59e7f0:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  59e7f4:	e5905000 	ldr	r5, [r0]
  59e7f8:	e5930000 	ldr	r0, [r3]
  59e7fc:	e28d4004 	add	r4, sp, #4	; 0x4
  59e800:	ebf7cc4a 	bl	391930 <_ZN11Application18getPowerAConnectedEv>
  59e804:	e28d2010 	add	r2, sp, #16	; 0x10
  59e808:	e3a01002 	mov	r1, #2	; 0x2
  59e80c:	e5cd1004 	strb	r1, [sp, #4]
  59e810:	e3a01000 	mov	r1, #0	; 0x0
  59e814:	e5cd1005 	strb	r1, [sp, #5]
  59e818:	e2843004 	add	r3, r4, #4	; 0x4
  59e81c:	ee060a90 	fmsr	s13, r0
  59e820:	eeb87be6 	fsitod	d7, s13
  59e824:	ed8d7b04 	vstr	d7, [sp, #16]
  59e828:	e8920003 	ldm	r2, {r0, r1}
  59e82c:	e8830003 	stm	r3, {r0, r1}
  59e830:	e1a00005 	mov	r0, r5
  59e834:	e1a01004 	mov	r1, r4
  59e838:	eb11e747 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  59e83c:	e1a00004 	mov	r0, r4
  59e840:	eb11e820 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59e844:	e28dd01c 	add	sp, sp, #28	; 0x1c
  59e848:	e8bd8030 	pop	{r4, r5, pc}
  59e84c:	008eb498 	.word	0x008eb498
