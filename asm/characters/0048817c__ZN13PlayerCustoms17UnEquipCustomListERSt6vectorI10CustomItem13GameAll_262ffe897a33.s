/* _ZN13PlayerCustoms17UnEquipCustomListERSt6vectorI10CustomItem13GameAllocatorIS1_EE
 * PlayerCustoms::UnEquipCustomList(std::vector<CustomItem, GameAllocator<CustomItem> >&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32154
 * Address: 0x0048817c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PlayerCustoms
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32154
 * Status: analysis listing
 */

0048817c <_ZN13PlayerCustoms17UnEquipCustomListERSt6vectorI10CustomItem13GameAllocatorIS1_EE>:
  48817c:	e92d4070 	push	{r4, r5, r6, lr}
  488180:	e1a05001 	mov	r5, r1
  488184:	e1a06000 	mov	r6, r0
  488188:	e5914000 	ldr	r4, [r1]
  48818c:	ea000000 	b	488194 <_ZN13PlayerCustoms17UnEquipCustomListERSt6vectorI10CustomItem13GameAllocatorIS1_EE+0x18>
  488190:	ebfffd80 	bl	487798 <_ZN13PlayerCustoms7UnEquipEP10CustomItem>
  488194:	e5952004 	ldr	r2, [r5, #4]
  488198:	e1a03004 	mov	r3, r4
  48819c:	e1a00006 	mov	r0, r6
  4881a0:	e2844050 	add	r4, r4, #80	; 0x50
  4881a4:	e1520003 	cmp	r2, r3
  4881a8:	e1a01003 	mov	r1, r3
  4881ac:	1afffff7 	bne	488190 <_ZN13PlayerCustoms17UnEquipCustomListERSt6vectorI10CustomItem13GameAllocatorIS1_EE+0x14>
  4881b0:	e8bd8070 	pop	{r4, r5, r6, pc}
