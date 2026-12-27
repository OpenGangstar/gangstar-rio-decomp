/* _Z25NativeSetMissionTabIsOpenRKN7gameswf12FunctionCallE
 * NativeSetMissionTabIsOpen(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30470
 * Address: 0x005af830  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30470
 * Status: analysis listing
 */

005af830 <_Z25NativeSetMissionTabIsOpenRKN7gameswf12FunctionCallE>:
  5af830:	e92d4070 	push	{r4, r5, r6, lr}
  5af834:	e1a04000 	mov	r4, r0
  5af838:	ebf78473 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5af83c:	e594300c 	ldr	r3, [r4, #12]
  5af840:	e5933000 	ldr	r3, [r3]
  5af844:	e1a05000 	mov	r5, r0
  5af848:	e5940014 	ldr	r0, [r4, #20]
  5af84c:	e0800080 	add	r0, r0, r0, lsl #1
  5af850:	e0830100 	add	r0, r3, r0, lsl #2
  5af854:	eb11a2df 	bl	a183d8 <_ZNK7gameswf7ASValue6toBoolEv>
  5af858:	e5c500c5 	strb	r0, [r5, #197]
  5af85c:	e8bd8070 	pop	{r4, r5, r6, pc}
