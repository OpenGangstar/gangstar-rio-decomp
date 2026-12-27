/* _ZNK13PlayerCustoms17GetCustomItemByIDEiRKSt6vectorI10CustomItem13GameAllocatorIS1_EE
 * PlayerCustoms::GetCustomItemByID(int, std::vector<CustomItem, GameAllocator<CustomItem> > const&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12215
 * Address: 0x0048821c  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PlayerCustoms
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12215
 * Status: analysis listing
 */

0048821c <_ZNK13PlayerCustoms17GetCustomItemByIDEiRKSt6vectorI10CustomItem13GameAllocatorIS1_EE>:
  48821c:	e8920005 	ldm	r2, {r0, r2}
  488220:	ea000002 	b	488230 <_ZNK13PlayerCustoms17GetCustomItemByIDEiRKSt6vectorI10CustomItem13GameAllocatorIS1_EE+0x14>
  488224:	e510304c 	ldr	r3, [r0, #-76]
  488228:	e1510003 	cmp	r1, r3
  48822c:	0a000004 	beq	488244 <_ZNK13PlayerCustoms17GetCustomItemByIDEiRKSt6vectorI10CustomItem13GameAllocatorIS1_EE+0x28>
  488230:	e1520000 	cmp	r2, r0
  488234:	e2800050 	add	r0, r0, #80	; 0x50
  488238:	1afffff9 	bne	488224 <_ZNK13PlayerCustoms17GetCustomItemByIDEiRKSt6vectorI10CustomItem13GameAllocatorIS1_EE+0x8>
  48823c:	e3a00000 	mov	r0, #0	; 0x0
  488240:	e12fff1e 	bx	lr
  488244:	e2400050 	sub	r0, r0, #80	; 0x50
  488248:	e12fff1e 	bx	lr
