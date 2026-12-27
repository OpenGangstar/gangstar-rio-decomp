/* _Z27NativeAnimUnlockPopUpIsOverRKN7gameswf12FunctionCallE
 * NativeAnimUnlockPopUpIsOver(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25369
 * Address: 0x005b14fc  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25369
 * Status: analysis listing
 */

005b14fc <_Z27NativeAnimUnlockPopUpIsOverRKN7gameswf12FunctionCallE>:
  5b14fc:	e92d4010 	push	{r4, lr}
  5b1500:	ebf77d41 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5b1504:	e3a03001 	mov	r3, #1	; 0x1
  5b1508:	e5c030e0 	strb	r3, [r0, #224]
  5b150c:	e8bd8010 	pop	{r4, pc}
