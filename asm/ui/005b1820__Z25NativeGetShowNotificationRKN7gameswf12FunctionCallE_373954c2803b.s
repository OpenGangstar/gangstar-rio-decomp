/* _Z25NativeGetShowNotificationRKN7gameswf12FunctionCallE
 * NativeGetShowNotification(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18468
 * Address: 0x005b1820  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18468
 * Status: analysis listing
 */

005b1820 <_Z25NativeGetShowNotificationRKN7gameswf12FunctionCallE>:
  5b1820:	e92d4030 	push	{r4, r5, lr}
  5b1824:	e24dd014 	sub	sp, sp, #20	; 0x14
  5b1828:	e5905000 	ldr	r5, [r0]
  5b182c:	ebf77c76 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5b1830:	e28d4004 	add	r4, sp, #4	; 0x4
  5b1834:	e3a02001 	mov	r2, #1	; 0x1
  5b1838:	e1a01004 	mov	r1, r4
  5b183c:	e5d030cc 	ldrb	r3, [r0, #204]
  5b1840:	e1a00005 	mov	r0, r5
  5b1844:	e5cd2004 	strb	r2, [sp, #4]
  5b1848:	e3a02000 	mov	r2, #0	; 0x0
  5b184c:	e5cd2005 	strb	r2, [sp, #5]
  5b1850:	e5cd3008 	strb	r3, [sp, #8]
  5b1854:	eb119b40 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5b1858:	e1a00004 	mov	r0, r4
  5b185c:	eb119c19 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5b1860:	e28dd014 	add	sp, sp, #20	; 0x14
  5b1864:	e8bd8030 	pop	{r4, r5, pc}
