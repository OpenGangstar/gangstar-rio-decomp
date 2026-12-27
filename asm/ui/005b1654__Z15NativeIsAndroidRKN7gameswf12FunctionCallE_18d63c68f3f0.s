/* _Z15NativeIsAndroidRKN7gameswf12FunctionCallE
 * NativeIsAndroid(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23648
 * Address: 0x005b1654  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23648
 * Status: analysis listing
 */

005b1654 <_Z15NativeIsAndroidRKN7gameswf12FunctionCallE>:
  5b1654:	e92d4030 	push	{r4, r5, lr}
  5b1658:	e24dd014 	sub	sp, sp, #20	; 0x14
  5b165c:	e5905000 	ldr	r5, [r0]
  5b1660:	ebf7d8e3 	bl	3a79f4 <_Z9IsAndroidv>
  5b1664:	e28d4004 	add	r4, sp, #4	; 0x4
  5b1668:	e3a03001 	mov	r3, #1	; 0x1
  5b166c:	e1a01004 	mov	r1, r4
  5b1670:	e5cd3004 	strb	r3, [sp, #4]
  5b1674:	e3a03000 	mov	r3, #0	; 0x0
  5b1678:	e5cd3005 	strb	r3, [sp, #5]
  5b167c:	e5cd0008 	strb	r0, [sp, #8]
  5b1680:	e1a00005 	mov	r0, r5
  5b1684:	eb119bb4 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5b1688:	e1a00004 	mov	r0, r4
  5b168c:	eb119c8d 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5b1690:	e28dd014 	add	sp, sp, #20	; 0x14
  5b1694:	e8bd8030 	pop	{r4, r5, pc}
