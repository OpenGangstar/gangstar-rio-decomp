/* _ZN12BufferStreamD0Ev
 * BufferStream::~BufferStream()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24180
 * Address: 0x00532688  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:BufferStream; source candidate from embedded path
 * Source file candidate: BufferStream.cpp
 * Section: .text
 * Alias symbol indices: 24180
 * Status: analysis listing
 */

00532688 <_ZN12BufferStreamD0Ev>:
  532688:	e92d4010 	push	{r4, lr}
  53268c:	e1a04000 	mov	r4, r0
  532690:	ebffffef 	bl	532654 <_ZN12BufferStreamD1Ev>
  532694:	e1a00004 	mov	r0, r4
  532698:	ebf967f1 	bl	38c664 <_ZdlPv>
  53269c:	e1a00004 	mov	r0, r4
  5326a0:	e8bd8010 	pop	{r4, pc}
