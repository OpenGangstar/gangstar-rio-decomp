/* _Z27NativeSetObjectiveTabIsOpenRKN7gameswf12FunctionCallE
 * NativeSetObjectiveTabIsOpen(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33646
 * Address: 0x005af860  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33646
 * Status: analysis listing
 */

005af860 <_Z27NativeSetObjectiveTabIsOpenRKN7gameswf12FunctionCallE>:
  5af860:	e92d4070 	push	{r4, r5, r6, lr}
  5af864:	e1a04000 	mov	r4, r0
  5af868:	ebf78467 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5af86c:	e594300c 	ldr	r3, [r4, #12]
  5af870:	e5933000 	ldr	r3, [r3]
  5af874:	e1a05000 	mov	r5, r0
  5af878:	e5940014 	ldr	r0, [r4, #20]
  5af87c:	e0800080 	add	r0, r0, r0, lsl #1
  5af880:	e0830100 	add	r0, r3, r0, lsl #2
  5af884:	eb11a2d3 	bl	a183d8 <_ZNK7gameswf7ASValue6toBoolEv>
  5af888:	e5c500c6 	strb	r0, [r5, #198]
  5af88c:	e8bd8070 	pop	{r4, r5, r6, pc}
