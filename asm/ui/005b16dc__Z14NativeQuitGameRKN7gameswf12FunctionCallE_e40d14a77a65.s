/* _Z14NativeQuitGameRKN7gameswf12FunctionCallE
 * NativeQuitGame(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27679
 * Address: 0x005b16dc  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27679
 * Status: analysis listing
 */

005b16dc <_Z14NativeQuitGameRKN7gameswf12FunctionCallE>:
  5b16dc:	e92d4010 	push	{r4, lr}
  5b16e0:	ebf77cc9 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5b16e4:	e3a03002 	mov	r3, #2	; 0x2
  5b16e8:	e58030c0 	str	r3, [r0, #192]
  5b16ec:	e3a03001 	mov	r3, #1	; 0x1
  5b16f0:	e5c030bc 	strb	r3, [r0, #188]
  5b16f4:	e8bd8010 	pop	{r4, pc}
