/* _Z20NativeShowSkipButtonRKN7gameswf12FunctionCallE
 * NativeShowSkipButton(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28319
 * Address: 0x005b194c  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28319
 * Status: analysis listing
 */

005b194c <_Z20NativeShowSkipButtonRKN7gameswf12FunctionCallE>:
  5b194c:	e92d4030 	push	{r4, r5, lr}
  5b1950:	e24dd014 	sub	sp, sp, #20	; 0x14
  5b1954:	e5905000 	ldr	r5, [r0]
  5b1958:	ebf77c2b 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5b195c:	e28d4004 	add	r4, sp, #4	; 0x4
  5b1960:	e5900008 	ldr	r0, [r0, #8]
  5b1964:	eb0036da 	bl	5bf4d4 <_ZN15CinematicLayout17GetShowSkipButtonEv>
  5b1968:	e1a01004 	mov	r1, r4
  5b196c:	e3a03001 	mov	r3, #1	; 0x1
  5b1970:	e5cd3004 	strb	r3, [sp, #4]
  5b1974:	e3a03000 	mov	r3, #0	; 0x0
  5b1978:	e5cd3005 	strb	r3, [sp, #5]
  5b197c:	e5cd0008 	strb	r0, [sp, #8]
  5b1980:	e1a00005 	mov	r0, r5
  5b1984:	eb119af4 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5b1988:	e1a00004 	mov	r0, r4
  5b198c:	eb119bcd 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5b1990:	e28dd014 	add	sp, sp, #20	; 0x14
  5b1994:	e8bd8030 	pop	{r4, r5, pc}
