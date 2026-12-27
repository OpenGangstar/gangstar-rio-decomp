/* _Z14NativePressMapRKN7gameswf12FunctionCallE
 * NativePressMap(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10990
 * Address: 0x005a5a94  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10990
 * Status: analysis listing
 */

005a5a94 <_Z14NativePressMapRKN7gameswf12FunctionCallE>:
  5a5a94:	e92d4010 	push	{r4, lr}
  5a5a98:	ebf7ad0f 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5a5a9c:	e5903014 	ldr	r3, [r0, #20]
  5a5aa0:	e5902010 	ldr	r2, [r0, #16]
  5a5aa4:	e0620003 	rsb	r0, r2, r3
  5a5aa8:	e1b00140 	asrs	r0, r0, #2
  5a5aac:	15130004 	ldrne	r0, [r3, #-4]
  5a5ab0:	ebf97ead 	bl	40556c <_ZN3glf11DynamicCastI12GSInGameMenu9StateBaseEEPT_PT0_>
  5a5ab4:	e3500000 	cmp	r0, #0	; 0x0
  5a5ab8:	08bd8010 	popeq	{r4, pc}
  5a5abc:	e3a03000 	mov	r3, #0	; 0x0
  5a5ac0:	e5c0307e 	strb	r3, [r0, #126]
  5a5ac4:	e5c0307b 	strb	r3, [r0, #123]
  5a5ac8:	e3a03001 	mov	r3, #1	; 0x1
  5a5acc:	e5c03079 	strb	r3, [r0, #121]
  5a5ad0:	e5c03078 	strb	r3, [r0, #120]
  5a5ad4:	e8bd8010 	pop	{r4, pc}
