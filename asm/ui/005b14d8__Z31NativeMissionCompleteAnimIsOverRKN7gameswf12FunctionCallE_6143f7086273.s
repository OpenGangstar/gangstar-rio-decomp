/* _Z31NativeMissionCompleteAnimIsOverRKN7gameswf12FunctionCallE
 * NativeMissionCompleteAnimIsOver(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23246
 * Address: 0x005b14d8  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23246
 * Status: analysis listing
 */

005b14d8 <_Z31NativeMissionCompleteAnimIsOverRKN7gameswf12FunctionCallE>:
  5b14d8:	e92d4010 	push	{r4, lr}
  5b14dc:	ebf77d4a 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5b14e0:	e5d030de 	ldrb	r3, [r0, #222]
  5b14e4:	e3530000 	cmp	r3, #0	; 0x0
  5b14e8:	08bd8010 	popeq	{r4, pc}
  5b14ec:	ebf77d46 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5b14f0:	e3a03001 	mov	r3, #1	; 0x1
  5b14f4:	e5c030df 	strb	r3, [r0, #223]
  5b14f8:	e8bd8010 	pop	{r4, pc}
