/* _ZNK13SegmentHandle13GetMeshBufferEv
 * SegmentHandle::GetMeshBuffer() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10756
 * Address: 0x0052e514  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SegmentHandle
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10756
 * Status: analysis listing
 */

0052e514 <_ZNK13SegmentHandle13GetMeshBufferEv>:
  52e514:	e92d4010 	push	{r4, lr}
  52e518:	e5913000 	ldr	r3, [r1]
  52e51c:	e1a04000 	mov	r4, r0
  52e520:	e5912004 	ldr	r2, [r1, #4]
  52e524:	e1a01003 	mov	r1, r3
  52e528:	e5933000 	ldr	r3, [r3]
  52e52c:	e1a0e00f 	mov	lr, pc
  52e530:	e593f050 	ldr	pc, [r3, #80]
  52e534:	e1a00004 	mov	r0, r4
  52e538:	e8bd8010 	pop	{r4, pc}
