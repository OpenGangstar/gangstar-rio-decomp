/* _Z24NativeSetLegendTabIsOpenRKN7gameswf12FunctionCallE
 * NativeSetLegendTabIsOpen(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13938
 * Address: 0x005af800  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13938
 * Status: analysis listing
 */

005af800 <_Z24NativeSetLegendTabIsOpenRKN7gameswf12FunctionCallE>:
  5af800:	e92d4070 	push	{r4, r5, r6, lr}
  5af804:	e1a04000 	mov	r4, r0
  5af808:	ebf7847f 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5af80c:	e594300c 	ldr	r3, [r4, #12]
  5af810:	e5933000 	ldr	r3, [r3]
  5af814:	e1a05000 	mov	r5, r0
  5af818:	e5940014 	ldr	r0, [r4, #20]
  5af81c:	e0800080 	add	r0, r0, r0, lsl #1
  5af820:	e0830100 	add	r0, r3, r0, lsl #2
  5af824:	eb11a2eb 	bl	a183d8 <_ZNK7gameswf7ASValue6toBoolEv>
  5af828:	e5c500c4 	strb	r0, [r5, #196]
  5af82c:	e8bd8070 	pop	{r4, r5, r6, pc}
