/* _ZNK13PlayerCustoms13GetCustomItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE
 * PlayerCustoms::GetCustomItem(std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9804
 * Address: 0x00488254  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PlayerCustoms
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9804
 * Status: analysis listing
 */

00488254 <_ZNK13PlayerCustoms13GetCustomItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  488254:	e59f2058 	ldr	r2, [pc, #88]	; 4882b4 <_ZNK13PlayerCustoms13GetCustomItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x60>
  488258:	e3073aec 	movw	r3, #31468	; 0x7aec
  48825c:	e92d4070 	push	{r4, r5, r6, lr}
  488260:	e79f2002 	ldr	r2, [pc, r2]
  488264:	e3403001 	movt	r3, #1	; 0x1
  488268:	e1a06000 	mov	r6, r0
  48826c:	e5922000 	ldr	r2, [r2]
  488270:	e1a05001 	mov	r5, r1
  488274:	e7924003 	ldr	r4, [r2, r3]
  488278:	e2842018 	add	r2, r4, #24	; 0x18
  48827c:	eb00000d 	bl	4882b8 <_ZNK13PlayerCustoms19GetCustomItemByNameERKSbIcSt11char_traitsIcE13GameAllocatorIcEERKSt6vectorI10CustomItemS2_IS8_EE>
  488280:	e3500000 	cmp	r0, #0	; 0x0
  488284:	18bd8070 	popne	{r4, r5, r6, pc}
  488288:	e1a00006 	mov	r0, r6
  48828c:	e1a01005 	mov	r1, r5
  488290:	e2842024 	add	r2, r4, #36	; 0x24
  488294:	eb000007 	bl	4882b8 <_ZNK13PlayerCustoms19GetCustomItemByNameERKSbIcSt11char_traitsIcE13GameAllocatorIcEERKSt6vectorI10CustomItemS2_IS8_EE>
  488298:	e3500000 	cmp	r0, #0	; 0x0
  48829c:	18bd8070 	popne	{r4, r5, r6, pc}
  4882a0:	e1a00006 	mov	r0, r6
  4882a4:	e1a01005 	mov	r1, r5
  4882a8:	e2842030 	add	r2, r4, #48	; 0x30
  4882ac:	e8bd4070 	pop	{r4, r5, r6, lr}
  4882b0:	ea000000 	b	4882b8 <_ZNK13PlayerCustoms19GetCustomItemByNameERKSbIcSt11char_traitsIcE13GameAllocatorIcEERKSt6vectorI10CustomItemS2_IS8_EE>
  4882b4:	00a01a24 	.word	0x00a01a24
