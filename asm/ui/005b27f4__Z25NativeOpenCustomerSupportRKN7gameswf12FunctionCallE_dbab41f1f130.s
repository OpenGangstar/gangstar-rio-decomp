/* _Z25NativeOpenCustomerSupportRKN7gameswf12FunctionCallE
 * NativeOpenCustomerSupport(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4624
 * Address: 0x005b27f4  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4624
 * Status: analysis listing
 */

005b27f4 <_Z25NativeOpenCustomerSupportRKN7gameswf12FunctionCallE>:
  5b27f4:	e92d4010 	push	{r4, lr}
  5b27f8:	ebf779b7 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5b27fc:	e5903014 	ldr	r3, [r0, #20]
  5b2800:	e5902010 	ldr	r2, [r0, #16]
  5b2804:	e0620003 	rsb	r0, r2, r3
  5b2808:	e1b00140 	asrs	r0, r0, #2
  5b280c:	15130004 	ldrne	r0, [r3, #-4]
  5b2810:	ebf94b55 	bl	40556c <_ZN3glf11DynamicCastI12GSInGameMenu9StateBaseEEPT_PT0_>
  5b2814:	e3500000 	cmp	r0, #0	; 0x0
  5b2818:	08bd8010 	popeq	{r4, pc}
  5b281c:	ebf779ae 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5b2820:	e5903014 	ldr	r3, [r0, #20]
  5b2824:	e5902010 	ldr	r2, [r0, #16]
  5b2828:	e0620003 	rsb	r0, r2, r3
  5b282c:	e1b00140 	asrs	r0, r0, #2
  5b2830:	15130004 	ldrne	r0, [r3, #-4]
  5b2834:	ebf94b4c 	bl	40556c <_ZN3glf11DynamicCastI12GSInGameMenu9StateBaseEEPT_PT0_>
  5b2838:	e3a03001 	mov	r3, #1	; 0x1
  5b283c:	e5c03085 	strb	r3, [r0, #133]
  5b2840:	e8bd8010 	pop	{r4, pc}
