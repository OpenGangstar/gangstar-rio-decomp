/* _Z31NativeGetFirstLanguageSelectionRKN7gameswf12FunctionCallE
 * NativeGetFirstLanguageSelection(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19132
 * Address: 0x005b15d4  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19132
 * Status: analysis listing
 */

005b15d4 <_Z31NativeGetFirstLanguageSelectionRKN7gameswf12FunctionCallE>:
  5b15d4:	e92d4030 	push	{r4, r5, lr}
  5b15d8:	e24dd014 	sub	sp, sp, #20	; 0x14
  5b15dc:	e5905000 	ldr	r5, [r0]
  5b15e0:	ebfdcb17 	bl	524244 <_ZN13StringManager33haveToShowLanguageSelectionScreenEv>
  5b15e4:	e28d4004 	add	r4, sp, #4	; 0x4
  5b15e8:	e3a03001 	mov	r3, #1	; 0x1
  5b15ec:	e1a01004 	mov	r1, r4
  5b15f0:	e5cd3004 	strb	r3, [sp, #4]
  5b15f4:	e3a03000 	mov	r3, #0	; 0x0
  5b15f8:	e5cd3005 	strb	r3, [sp, #5]
  5b15fc:	e5cd0008 	strb	r0, [sp, #8]
  5b1600:	e1a00005 	mov	r0, r5
  5b1604:	eb119bd4 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5b1608:	e1a00004 	mov	r0, r4
  5b160c:	eb119cad 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5b1610:	e28dd014 	add	sp, sp, #20	; 0x14
  5b1614:	e8bd8030 	pop	{r4, r5, pc}
