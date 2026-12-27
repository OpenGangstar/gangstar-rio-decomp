/* _Z23NativeGetViewportHeightRKN7gameswf12FunctionCallE
 * NativeGetViewportHeight(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22488
 * Address: 0x005a27b8  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22488
 * Status: analysis listing
 */

005a27b8 <_Z23NativeGetViewportHeightRKN7gameswf12FunctionCallE>:
  5a27b8:	e92d4030 	push	{r4, r5, lr}
  5a27bc:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  5a27c0:	e5905000 	ldr	r5, [r0]
  5a27c4:	ebf7bb91 	bl	391610 <_ZN11Application17GetViewportHeightEv>
  5a27c8:	e28d2010 	add	r2, sp, #16	; 0x10
  5a27cc:	e28d4004 	add	r4, sp, #4	; 0x4
  5a27d0:	e3a01002 	mov	r1, #2	; 0x2
  5a27d4:	e5cd1004 	strb	r1, [sp, #4]
  5a27d8:	e3a01000 	mov	r1, #0	; 0x0
  5a27dc:	e5cd1005 	strb	r1, [sp, #5]
  5a27e0:	e2843004 	add	r3, r4, #4	; 0x4
  5a27e4:	ee060a90 	fmsr	s13, r0
  5a27e8:	eeb87be6 	fsitod	d7, s13
  5a27ec:	ed8d7b04 	vstr	d7, [sp, #16]
  5a27f0:	e8920003 	ldm	r2, {r0, r1}
  5a27f4:	e8830003 	stm	r3, {r0, r1}
  5a27f8:	e1a00005 	mov	r0, r5
  5a27fc:	e1a01004 	mov	r1, r4
  5a2800:	eb11d755 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5a2804:	e1a00004 	mov	r0, r4
  5a2808:	eb11d82e 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a280c:	e28dd01c 	add	sp, sp, #28	; 0x1c
  5a2810:	e8bd8030 	pop	{r4, r5, pc}
