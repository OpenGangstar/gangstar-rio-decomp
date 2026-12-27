/* _Z20NativeGetIsSavedGameRKN7gameswf12FunctionCallE
 * NativeGetIsSavedGame(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21118
 * Address: 0x005a2538  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21118
 * Status: analysis listing
 */

005a2538 <_Z20NativeGetIsSavedGameRKN7gameswf12FunctionCallE>:
  5a2538:	e92d4030 	push	{r4, r5, lr}
  5a253c:	e24dd014 	sub	sp, sp, #20	; 0x14
  5a2540:	e5905000 	ldr	r5, [r0]
  5a2544:	ebfae7a8 	bl	45c3ec <_ZN8SaveGame6ExistsEv>
  5a2548:	e28d4004 	add	r4, sp, #4	; 0x4
  5a254c:	e3a03001 	mov	r3, #1	; 0x1
  5a2550:	e1a01004 	mov	r1, r4
  5a2554:	e5cd3004 	strb	r3, [sp, #4]
  5a2558:	e3a03000 	mov	r3, #0	; 0x0
  5a255c:	e5cd3005 	strb	r3, [sp, #5]
  5a2560:	e5cd0008 	strb	r0, [sp, #8]
  5a2564:	e1a00005 	mov	r0, r5
  5a2568:	eb11d7fb 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5a256c:	e1a00004 	mov	r0, r4
  5a2570:	eb11d8d4 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a2574:	e28dd014 	add	sp, sp, #20	; 0x14
  5a2578:	e8bd8030 	pop	{r4, r5, pc}
