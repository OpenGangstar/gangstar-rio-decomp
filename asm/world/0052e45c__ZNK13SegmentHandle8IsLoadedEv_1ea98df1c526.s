/* _ZNK13SegmentHandle8IsLoadedEv
 * SegmentHandle::IsLoaded() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9565
 * Address: 0x0052e45c  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SegmentHandle
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9565
 * Status: analysis listing
 */

0052e45c <_ZNK13SegmentHandle8IsLoadedEv>:
  52e45c:	e92d4010 	push	{r4, lr}
  52e460:	e5903000 	ldr	r3, [r0]
  52e464:	e5901004 	ldr	r1, [r0, #4]
  52e468:	e1a00003 	mov	r0, r3
  52e46c:	e5933000 	ldr	r3, [r3]
  52e470:	e1a0e00f 	mov	lr, pc
  52e474:	e593f048 	ldr	pc, [r3, #72]
  52e478:	e8bd8010 	pop	{r4, pc}
