/* _Z23NativeLevelUpAnimIsOverRKN7gameswf12FunctionCallE
 * NativeLevelUpAnimIsOver(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35335
 * Address: 0x005b1510  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35335
 * Status: analysis listing
 */

005b1510 <_Z23NativeLevelUpAnimIsOverRKN7gameswf12FunctionCallE>:
  5b1510:	e92d4010 	push	{r4, lr}
  5b1514:	ebf77d3c 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5b1518:	e3a03001 	mov	r3, #1	; 0x1
  5b151c:	e5c030e1 	strb	r3, [r0, #225]
  5b1520:	e8bd8010 	pop	{r4, pc}
