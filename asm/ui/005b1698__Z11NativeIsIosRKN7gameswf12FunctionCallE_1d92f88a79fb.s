/* _Z11NativeIsIosRKN7gameswf12FunctionCallE
 * NativeIsIos(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24186
 * Address: 0x005b1698  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24186
 * Status: analysis listing
 */

005b1698 <_Z11NativeIsIosRKN7gameswf12FunctionCallE>:
  5b1698:	e92d4030 	push	{r4, r5, lr}
  5b169c:	e24dd014 	sub	sp, sp, #20	; 0x14
  5b16a0:	e5905000 	ldr	r5, [r0]
  5b16a4:	ebf7d8df 	bl	3a7a28 <_Z5IsIosv>
  5b16a8:	e28d4004 	add	r4, sp, #4	; 0x4
  5b16ac:	e3a03001 	mov	r3, #1	; 0x1
  5b16b0:	e1a01004 	mov	r1, r4
  5b16b4:	e5cd3004 	strb	r3, [sp, #4]
  5b16b8:	e3a03000 	mov	r3, #0	; 0x0
  5b16bc:	e5cd3005 	strb	r3, [sp, #5]
  5b16c0:	e5cd0008 	strb	r0, [sp, #8]
  5b16c4:	e1a00005 	mov	r0, r5
  5b16c8:	eb119ba3 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5b16cc:	e1a00004 	mov	r0, r4
  5b16d0:	eb119c7c 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5b16d4:	e28dd014 	add	sp, sp, #20	; 0x14
  5b16d8:	e8bd8030 	pop	{r4, r5, pc}
