/* _Z22NativeActivateDevCheatRKN7gameswf12FunctionCallE
 * NativeActivateDevCheat(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29284
 * Address: 0x005a4548  Size: 0xb8
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29284
 * Status: analysis listing
 */

005a4548 <_Z22NativeActivateDevCheatRKN7gameswf12FunctionCallE>:
  5a4548:	e59f30ac 	ldr	r3, [pc, #172]	; 5a45fc <_Z22NativeActivateDevCheatRKN7gameswf12FunctionCallE+0xb4>
  5a454c:	e92d4010 	push	{r4, lr}
  5a4550:	ed2d8b02 	vstmdb	sp!, {d8}
  5a4554:	e79f3003 	ldr	r3, [pc, r3]
  5a4558:	e1a04000 	mov	r4, r0
  5a455c:	e5d33000 	ldrb	r3, [r3]
  5a4560:	e3530000 	cmp	r3, #0	; 0x0
  5a4564:	1a000001 	bne	5a4570 <_Z22NativeActivateDevCheatRKN7gameswf12FunctionCallE+0x28>
  5a4568:	ecbd8b02 	vldmia	sp!, {d8}
  5a456c:	e8bd8010 	pop	{r4, pc}
  5a4570:	e590200c 	ldr	r2, [r0, #12]
  5a4574:	e5903014 	ldr	r3, [r0, #20]
  5a4578:	e5922000 	ldr	r2, [r2]
  5a457c:	e0833083 	add	r3, r3, r3, lsl #1
  5a4580:	e0820103 	add	r0, r2, r3, lsl #2
  5a4584:	eb11cf4b 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  5a4588:	e5943010 	ldr	r3, [r4, #16]
  5a458c:	e3530002 	cmp	r3, #2	; 0x2
  5a4590:	ec410b17 	vmov	d7, r0, r1
  5a4594:	eebd8bc7 	ftosizd	s16, d7
  5a4598:	0a000007 	beq	5a45bc <_Z22NativeActivateDevCheatRKN7gameswf12FunctionCallE+0x74>
  5a459c:	ebf7b24e 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5a45a0:	ebf7b247 	bl	390ec4 <_ZN12StateMachine8getStateEv>
  5a45a4:	eb003a43 	bl	5b2eb8 <_ZN3glf11DynamicCastI14GSCashShopMenu9StateBaseEEPT_PT0_>
  5a45a8:	ee181a10 	fmrs	r1, s16
  5a45ac:	e3a02000 	mov	r2, #0	; 0x0
  5a45b0:	ecbd8b02 	vldmia	sp!, {d8}
  5a45b4:	e8bd4010 	pop	{r4, lr}
  5a45b8:	eaf869b7 	b	3bec9c <_ZN14GSCashShopMenu11BuyDevCheatEib>
  5a45bc:	e5943014 	ldr	r3, [r4, #20]
  5a45c0:	e594200c 	ldr	r2, [r4, #12]
  5a45c4:	e2433001 	sub	r3, r3, #1	; 0x1
  5a45c8:	e5922000 	ldr	r2, [r2]
  5a45cc:	e0833083 	add	r3, r3, r3, lsl #1
  5a45d0:	e0820103 	add	r0, r2, r3, lsl #2
  5a45d4:	eb11cf7f 	bl	a183d8 <_ZNK7gameswf7ASValue6toBoolEv>
  5a45d8:	e1a04000 	mov	r4, r0
  5a45dc:	ebf7b23e 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5a45e0:	ebf7b237 	bl	390ec4 <_ZN12StateMachine8getStateEv>
  5a45e4:	eb003a33 	bl	5b2eb8 <_ZN3glf11DynamicCastI14GSCashShopMenu9StateBaseEEPT_PT0_>
  5a45e8:	ee181a10 	fmrs	r1, s16
  5a45ec:	e1a02004 	mov	r2, r4
  5a45f0:	ecbd8b02 	vldmia	sp!, {d8}
  5a45f4:	e8bd4010 	pop	{r4, lr}
  5a45f8:	eaf869a7 	b	3bec9c <_ZN14GSCashShopMenu11BuyDevCheatEib>
  5a45fc:	008e4af0 	.word	0x008e4af0
