/* _Z22NativeGetViewportWidthRKN7gameswf12FunctionCallE
 * NativeGetViewportWidth(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32910
 * Address: 0x005a25f8  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32910
 * Status: analysis listing
 */

005a25f8 <_Z22NativeGetViewportWidthRKN7gameswf12FunctionCallE>:
  5a25f8:	e92d4030 	push	{r4, r5, lr}
  5a25fc:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  5a2600:	e5905000 	ldr	r5, [r0]
  5a2604:	ebf7bc09 	bl	391630 <_ZN11Application16GetViewportWidthEv>
  5a2608:	e28d2010 	add	r2, sp, #16	; 0x10
  5a260c:	e28d4004 	add	r4, sp, #4	; 0x4
  5a2610:	e3a01002 	mov	r1, #2	; 0x2
  5a2614:	e5cd1004 	strb	r1, [sp, #4]
  5a2618:	e3a01000 	mov	r1, #0	; 0x0
  5a261c:	e5cd1005 	strb	r1, [sp, #5]
  5a2620:	e2843004 	add	r3, r4, #4	; 0x4
  5a2624:	ee060a90 	fmsr	s13, r0
  5a2628:	eeb87be6 	fsitod	d7, s13
  5a262c:	ed8d7b04 	vstr	d7, [sp, #16]
  5a2630:	e8920003 	ldm	r2, {r0, r1}
  5a2634:	e8830003 	stm	r3, {r0, r1}
  5a2638:	e1a00005 	mov	r0, r5
  5a263c:	e1a01004 	mov	r1, r4
  5a2640:	eb11d7c5 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5a2644:	e1a00004 	mov	r0, r4
  5a2648:	eb11d89e 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a264c:	e28dd01c 	add	sp, sp, #28	; 0x1c
  5a2650:	e8bd8030 	pop	{r4, r5, pc}
