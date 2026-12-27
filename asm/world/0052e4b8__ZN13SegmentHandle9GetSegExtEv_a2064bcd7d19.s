/* _ZN13SegmentHandle9GetSegExtEv
 * SegmentHandle::GetSegExt()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10077
 * Address: 0x0052e4b8  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SegmentHandle
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10077
 * Status: analysis listing
 */

0052e4b8 <_ZN13SegmentHandle9GetSegExtEv>:
  52e4b8:	e92d4010 	push	{r4, lr}
  52e4bc:	ebffffee 	bl	52e47c <_ZN13SegmentHandle12GetExtraDataEv>
  52e4c0:	e5900000 	ldr	r0, [r0]
  52e4c4:	e8bd8010 	pop	{r4, pc}
