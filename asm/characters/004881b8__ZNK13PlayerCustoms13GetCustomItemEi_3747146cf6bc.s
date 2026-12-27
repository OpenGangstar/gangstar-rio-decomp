/* _ZNK13PlayerCustoms13GetCustomItemEi
 * PlayerCustoms::GetCustomItem(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35141
 * Address: 0x004881b8  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PlayerCustoms
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35141
 * Status: analysis listing
 */

004881b8 <_ZNK13PlayerCustoms13GetCustomItemEi>:
  4881b8:	e59f2058 	ldr	r2, [pc, #88]	; 488218 <_ZNK13PlayerCustoms13GetCustomItemEi+0x60>
  4881bc:	e3073aec 	movw	r3, #31468	; 0x7aec
  4881c0:	e92d4070 	push	{r4, r5, r6, lr}
  4881c4:	e79f2002 	ldr	r2, [pc, r2]
  4881c8:	e3403001 	movt	r3, #1	; 0x1
  4881cc:	e1a06000 	mov	r6, r0
  4881d0:	e5922000 	ldr	r2, [r2]
  4881d4:	e1a05001 	mov	r5, r1
  4881d8:	e7924003 	ldr	r4, [r2, r3]
  4881dc:	e2842018 	add	r2, r4, #24	; 0x18
  4881e0:	eb00000d 	bl	48821c <_ZNK13PlayerCustoms17GetCustomItemByIDEiRKSt6vectorI10CustomItem13GameAllocatorIS1_EE>
  4881e4:	e3500000 	cmp	r0, #0	; 0x0
  4881e8:	18bd8070 	popne	{r4, r5, r6, pc}
  4881ec:	e1a00006 	mov	r0, r6
  4881f0:	e1a01005 	mov	r1, r5
  4881f4:	e2842024 	add	r2, r4, #36	; 0x24
  4881f8:	eb000007 	bl	48821c <_ZNK13PlayerCustoms17GetCustomItemByIDEiRKSt6vectorI10CustomItem13GameAllocatorIS1_EE>
  4881fc:	e3500000 	cmp	r0, #0	; 0x0
  488200:	18bd8070 	popne	{r4, r5, r6, pc}
  488204:	e1a00006 	mov	r0, r6
  488208:	e1a01005 	mov	r1, r5
  48820c:	e2842030 	add	r2, r4, #48	; 0x30
  488210:	e8bd4070 	pop	{r4, r5, r6, lr}
  488214:	ea000000 	b	48821c <_ZNK13PlayerCustoms17GetCustomItemByIDEiRKSt6vectorI10CustomItem13GameAllocatorIS1_EE>
  488218:	00a01ac0 	.word	0x00a01ac0
