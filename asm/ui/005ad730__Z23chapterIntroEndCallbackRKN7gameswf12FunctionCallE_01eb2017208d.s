/* _Z23chapterIntroEndCallbackRKN7gameswf12FunctionCallE
 * chapterIntroEndCallback(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15819
 * Address: 0x005ad730  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15819
 * Status: analysis listing
 */

005ad730 <_Z23chapterIntroEndCallbackRKN7gameswf12FunctionCallE>:
  5ad730:	e92d4010 	push	{r4, lr}
  5ad734:	ebf78cb4 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5ad738:	e3a03001 	mov	r3, #1	; 0x1
  5ad73c:	e5c03070 	strb	r3, [r0, #112]
  5ad740:	e8bd8010 	pop	{r4, pc}
