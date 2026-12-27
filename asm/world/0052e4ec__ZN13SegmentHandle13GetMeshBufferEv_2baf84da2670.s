/* _ZN13SegmentHandle13GetMeshBufferEv
 * SegmentHandle::GetMeshBuffer()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16931
 * Address: 0x0052e4ec  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SegmentHandle
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16931
 * Status: analysis listing
 */

0052e4ec <_ZN13SegmentHandle13GetMeshBufferEv>:
  52e4ec:	e92d4010 	push	{r4, lr}
  52e4f0:	e5913000 	ldr	r3, [r1]
  52e4f4:	e1a04000 	mov	r4, r0
  52e4f8:	e5912004 	ldr	r2, [r1, #4]
  52e4fc:	e1a01003 	mov	r1, r3
  52e500:	e5933000 	ldr	r3, [r3]
  52e504:	e1a0e00f 	mov	lr, pc
  52e508:	e593f04c 	ldr	pc, [r3, #76]
  52e50c:	e1a00004 	mov	r0, r4
  52e510:	e8bd8010 	pop	{r4, pc}
