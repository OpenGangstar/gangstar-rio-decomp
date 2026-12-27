/* _Z13NativeMoveMapRKN7gameswf12FunctionCallE
 * NativeMoveMap(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8064
 * Address: 0x005a5644  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8064
 * Status: analysis listing
 */

005a5644 <_Z13NativeMoveMapRKN7gameswf12FunctionCallE>:
  5a5644:	e92d4010 	push	{r4, lr}
  5a5648:	ed2d8b02 	vstmdb	sp!, {d8}
  5a564c:	e590200c 	ldr	r2, [r0, #12]
  5a5650:	e5903014 	ldr	r3, [r0, #20]
  5a5654:	e24dd008 	sub	sp, sp, #8	; 0x8
  5a5658:	e1a04000 	mov	r4, r0
  5a565c:	e5922000 	ldr	r2, [r2]
  5a5660:	e0833083 	add	r3, r3, r3, lsl #1
  5a5664:	e0820103 	add	r0, r2, r3, lsl #2
  5a5668:	eb11cb12 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  5a566c:	e5943014 	ldr	r3, [r4, #20]
  5a5670:	e594200c 	ldr	r2, [r4, #12]
  5a5674:	e2433001 	sub	r3, r3, #1	; 0x1
  5a5678:	e5922000 	ldr	r2, [r2]
  5a567c:	e0833083 	add	r3, r3, r3, lsl #1
  5a5680:	ec410b17 	vmov	d7, r0, r1
  5a5684:	e0820103 	add	r0, r2, r3, lsl #2
  5a5688:	eefd8bc7 	ftosizd	s17, d7
  5a568c:	eb11cb09 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  5a5690:	ec410b17 	vmov	d7, r0, r1
  5a5694:	eebd8bc7 	ftosizd	s16, d7
  5a5698:	ebf7ae0f 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5a569c:	e5903014 	ldr	r3, [r0, #20]
  5a56a0:	e5902010 	ldr	r2, [r0, #16]
  5a56a4:	e0620003 	rsb	r0, r2, r3
  5a56a8:	e1b00140 	asrs	r0, r0, #2
  5a56ac:	15130004 	ldrne	r0, [r3, #-4]
  5a56b0:	ebf97fad 	bl	40556c <_ZN3glf11DynamicCastI12GSInGameMenu9StateBaseEEPT_PT0_>
  5a56b4:	e1a0100d 	mov	r1, sp
  5a56b8:	edcd8a00 	fsts	s17, [sp]
  5a56bc:	ed8d8a01 	fsts	s16, [sp, #4]
  5a56c0:	ebf87432 	bl	3c2790 <_ZN12GSInGameMenu9translateEN6glitch4core8vector2dIiEE>
  5a56c4:	e28dd008 	add	sp, sp, #8	; 0x8
  5a56c8:	ecbd8b02 	vldmia	sp!, {d8}
  5a56cc:	e8bd8010 	pop	{r4, pc}
